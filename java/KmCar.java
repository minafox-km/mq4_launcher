package @PKG@;

import android.graphics.Bitmap;
import java.lang.ref.WeakReference;

/** The car cut out of the photo for the weather on the front page: the one of the screen before is used again when the screen is made anew in other colours. */
final class KmCar {
    private static WeakReference<Bitmap> last = new WeakReference<Bitmap>(null);
    private static int of;

    private KmCar() {
    }

    /** Which photo it is: its size and some of its points. */
    private static int key(Bitmap photo) {
        int w = photo.getWidth();
        int h = photo.getHeight();
        int k = w * 31 + h;
        for (int i = 1; i < 60; i++) {
            k = k * 31 + photo.getPixel(w * i / 60, h * (i * 7 % 60) / 60);
        }
        return k;
    }

    static Bitmap have(Bitmap photo) {
        Bitmap b = last.get();
        return b == null || b.isRecycled() || key(photo) != of ? null : b;
    }

    static void keep(Bitmap photo, Bitmap car) {
        of = key(photo);
        last = new WeakReference<Bitmap>(car);
    }
}
