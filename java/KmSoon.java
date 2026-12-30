package @PKG@;

import android.content.Context;
import java.io.File;
import java.io.FileOutputStream;

/** The switch for reaching the phone sooner after a start of the car. The home service looks at these two files (svc.KmFast). */
final class KmSoon {
    private KmSoon() {
    }

    static boolean on(Context c) {
        return !new File(c.getFilesDir(), "km_fast_off").exists();
    }

    static void set(Context c, boolean on) {
        File off = new File(c.getFilesDir(), "km_fast_off");
        File back = new File(c.getFilesDir(), "km_fast_on");
        if (on) {
            off.delete();
            back.delete();
            touch(back);
        } else {
            touch(off);
        }
    }

    private static void touch(File f) {
        try {
            new FileOutputStream(f).close();
        } catch (Exception e) {
            android.util.Log.w("KmSoon", String.valueOf(e));
        }
    }
}
