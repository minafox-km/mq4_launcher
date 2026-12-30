package km.obd;

import java.io.File;
import java.io.IOException;

/**
 * Reads a file that belongs to another app. The root of NEMESIS can become another user but has no right to open the files of one, so a short process of
 * its own takes the owner's number, prints the file and ends.
 */
final class Peek {
    private Peek() {
    }

    /** In the short process. */
    static void child(String path) throws Exception {
        Object os = Class.forName("libcore.io.Libcore").getField("os").get(null);
        Object stat = Class.forName("libcore.io.Os").getMethod("stat", String.class).invoke(os, path);
        int owner = stat.getClass().getField("st_uid").getInt(stat);
        if (owner < 10000 || (Integer) Class.forName("android.os.Process").getMethod("setUid", int.class).invoke(null, owner) < 0) {
            return;
        }
        String s = Place.read(new File(path));
        if (s != null) {
            System.out.write(s.getBytes("UTF-8"));
            System.out.flush();
        }
    }

    /** null when there is nothing to read. */
    static String read(File f) {
        if (!f.exists()) {
            return null;
        }
        String s = Place.read(f);
        if (s != null) {
            return s;
        }
        try {
            final Process p = new ProcessBuilder("/system/bin/app_process", "/system/bin", Main.class.getName(), "peek", f.getPath()).start();
            Thread end = new Thread("km-obd-peek") {
                @Override
                public void run() {
                    try {
                        sleep(8000);
                        p.destroy();
                    } catch (InterruptedException e) {
                        // it ended by itself
                    }
                }
            };
            end.setDaemon(true);
            end.start();
            try {
                p.getOutputStream().close();
                s = Place.all(p.getInputStream());
            } finally {
                end.interrupt();
                p.destroy();
            }
            return s.length() == 0 ? null : s;
        } catch (IOException e) {
            Place.log("peek: " + e);
            return null;
        }
    }
}
