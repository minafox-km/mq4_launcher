package km.obd;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/** The files this program has. */
final class Place {
    static File dir = new File("/data/local/tmp/km-obd");
    /** The settings screen writes the adapter's address here; it is an app and can not write in dir. */
    static File adapter = new File("/data/data/km.obd/files/adapter");
    /** The home launcher's switch, for when it was moved before this program was up. */
    static File wish = new File("/data/data/com.gen5w.launcher/files/km_obd");
    static final long LOG_MAX = 200000;

    private Place() {
    }

    static File off() {
        return new File(dir, "off");
    }

    static File check() {
        return new File(dir, "check.txt");
    }

    /** The chosen adapter as it was written, or null. An update of this app takes the app's own files away: then the copy counts that the service keeps. */
    static String chosen() {
        String s = read(adapter);
        return s != null && s.trim().length() > 0 ? s.trim() : read(kept());
    }

    static File kept() {
        return new File(dir, "adapter");
    }

    static String read(File f) {
        try {
            InputStream in = new FileInputStream(f);
            try {
                return all(in);
            } finally {
                in.close();
            }
        } catch (Throwable e) {
            return null;
        }
    }

    static String all(InputStream in) throws java.io.IOException {
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        byte[] b = new byte[4096];
        for (int n; (n = in.read(b)) > 0; ) {
            o.write(b, 0, n);
        }
        return o.toString("UTF-8");
    }

    /** All of it or nothing: who reads at the same time never sees half a file. */
    static void write(File f, String s) {
        File part = new File(f.getPath() + ".new");
        try {
            FileOutputStream o = new FileOutputStream(part);
            try {
                o.write(s.getBytes("UTF-8"));
            } finally {
                o.close();
            }
            part.setReadable(true, false);
            if (!part.renameTo(f)) {
                log("not written: " + f.getName());
            }
        } catch (Throwable e) {
            log("write " + f.getName() + ": " + e);
        }
    }

    static synchronized void log(String s) {
        try {
            File f = new File(dir, "log.txt");
            if (f.length() > LOG_MAX) {
                f.renameTo(new File(dir, "log.old.txt"));
            }
            FileOutputStream o = new FileOutputStream(f, true);
            try {
                o.write((new SimpleDateFormat("MM-dd HH:mm:ss ", Locale.US).format(new Date()) + s + "\n").getBytes("UTF-8"));
            } finally {
                o.close();
            }
        } catch (Throwable e) {
            System.err.println(s);
        }
    }
}
