package @PKG@;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.lang.reflect.Method;

/**
 * Carries an app's own settings over one new install (new signing key).
 * NEMESIS's root may only change its uid (no CHOWN, no DAC_OVERRIDE, no KILL), so a short process of its own
 * becomes the app's uid and copies the files: "save" before the uninstall (postinstall.sh), "back" after the install.
 */
public final class KmKeep {
    static String keep = "/data/local/tmp/km-keep", data = "/data/data", proc = "/proc";
    static String[] run = {"/system/bin/app_process", "/system/bin", KmKeep.class.getName()};

    private KmKeep() {
    }

    public static void main(String[] a) {
        int rc = 1;
        try {
            if (a.length == 2 && a[0].equals("save")) {
                rc = save(a[1]) > 0 ? 0 : 1;
            } else if (a.length == 2 && a[0].equals("back")) {
                rc = put(a[1]) > 0 ? 0 : 1;
            }
        } catch (Throwable t) {
            System.out.println("[keep] " + t);
        }
        System.out.flush();
        System.exit(rc);
    }

    /** The service (root): true when settings were waiting and have been put back. */
    static synchronized boolean back(String pkg) {
        try {
            File kept = new File(keep, pkg);
            if (count(kept) == 0 || !new File(data, pkg).isDirectory()) {
                return false;
            }
            File tries = new File(keep, pkg + ".tries");
            if (tries.length() >= 3) {
                return false;
            }
            FileOutputStream o = new FileOutputStream(tries, true);
            o.write('x');
            o.close();
            String[] c = new String[run.length + 2];
            System.arraycopy(run, 0, c, 0, run.length);
            c[run.length] = "back";
            c[run.length + 1] = pkg;
            final Process p = new ProcessBuilder(c).redirectErrorStream(true).start();
            p.getOutputStream().close();
            Thread end = new Thread("km-keep-end") {
                @Override
                public void run() {
                    try {
                        Thread.sleep(40000);
                        p.destroy();
                    } catch (InterruptedException e) {
                        // done in time
                    }
                }
            };
            end.setDaemon(true);
            end.start();
            InputStream in = p.getInputStream();
            byte[] b = new byte[2048];
            int n;
            while ((n = in.read(b)) > 0) {
                System.out.write(b, 0, n);
            }
            int rc = p.waitFor();
            end.interrupt();
            System.out.println("[keep] " + pkg + ": settings back, rc " + rc);
            return rc == 0;
        } catch (Throwable t) {
            System.err.println("[keep] " + pkg + ": " + t);
            return false;
        }
    }

    /** Old app -> kept folder. */
    static int save(String pkg) throws Exception {
        File kept = new File(keep, pkg);
        kept.mkdirs();
        open(new File(keep), false);
        open(kept, true);
        new File(keep, pkg + ".tries").delete();
        become(pkg);
        return copy(new File(new File(data, pkg), "shared_prefs"), kept, false);
    }

    /** Kept folder -> new app. The app is stopped before and after, so it reads the files anew. */
    static int put(String pkg) throws Exception {
        File kept = new File(keep, pkg);
        become(pkg);
        stop(pkg);
        File dir = new File(new File(data, pkg), "shared_prefs");
        dir.mkdirs();
        dir.setExecutable(true, false);
        int n = copy(kept, dir, true);
        stop(pkg);
        if (n > 0) {
            File[] f = kept.listFiles();
            for (int i = 0; f != null && i < f.length; i++) {
                f[i].delete();
            }
        }
        return n;
    }

    private static int count(File dir) {
        File[] f = dir.listFiles();
        int n = 0;
        for (int i = 0; f != null && i < f.length; i++) {
            if (f[i].getName().endsWith(".xml") && f[i].length() > 0) {
                n++;
            }
        }
        return n;
    }

    private static void open(File dir, boolean write) {
        dir.setReadable(true, false);
        dir.setExecutable(true, false);
        if (write) {
            dir.setWritable(true, false);
        }
    }

    private static int copy(File from, File to, boolean app) throws Exception {
        File[] f = from.listFiles();
        int n = 0;
        for (int i = 0; f != null && i < f.length; i++) {
            String name = f[i].getName();
            if (!f[i].isFile() || !name.endsWith(".xml") || f[i].length() == 0) {
                continue;
            }
            File part = new File(to, name + ".km");
            FileInputStream in = new FileInputStream(f[i]);
            try {
                FileOutputStream out = new FileOutputStream(part);
                try {
                    byte[] b = new byte[8192];
                    int k;
                    while ((k = in.read(b)) > 0) {
                        out.write(b, 0, k);
                    }
                    out.getFD().sync();
                } finally {
                    out.close();
                }
            } finally {
                in.close();
            }
            part.setReadable(true, !app ? false : true);
            File out = new File(to, name);
            new File(to, name + ".bak").delete();
            if (part.length() == f[i].length() && part.renameTo(out)) {
                n++;
            }
        }
        System.out.println("[keep] " + from + " -> " + to + ": " + n + " files");
        return n;
    }

    /** From root to the uid that owns the app's data folder. */
    private static void become(String pkg) throws Exception {
        Object os = Class.forName("libcore.io.Libcore").getField("os").get(null);
        Method stat = Class.forName("libcore.io.Os").getMethod("stat", String.class);
        Object st = stat.invoke(os, new File(data, pkg).getPath());
        int uid = st.getClass().getField("st_uid").getInt(st);
        if (uid < 10000) {
            throw new IllegalStateException("owner " + uid);
        }
        if (android.os.Process.myUid() == uid) {
            return;
        }
        Class<?> p = Class.forName("android.os.Process");
        p.getMethod("setGid", int.class).invoke(null, uid);
        p.getMethod("setUid", int.class).invoke(null, uid);
        if (android.os.Process.myUid() != uid) {
            throw new IllegalStateException("still uid " + android.os.Process.myUid());
        }
    }

    private static void stop(String pkg) {
        String[] pids = new File(proc).list();
        for (int i = 0; pids != null && i < pids.length; i++) {
            if (pids[i].charAt(0) < '0' || pids[i].charAt(0) > '9') {
                continue;
            }
            try {
                FileInputStream in = new FileInputStream(new File(proc, pids[i] + "/cmdline"));
                byte[] b = new byte[128];
                int n;
                try {
                    n = in.read(b);
                } finally {
                    in.close();
                }
                int end = 0;
                while (end < n && b[end] != 0) {
                    end++;
                }
                if (new String(b, 0, end, "UTF-8").equals(pkg)) {
                    android.os.Process.killProcess(Integer.parseInt(pids[i]));
                }
            } catch (Throwable t) {
                // gone already
            }
        }
    }
}
