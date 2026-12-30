package @PKG@;

import android.os.SystemClock;
import java.io.File;

/**
 * This package also changes the car's CarPlay app, so its install ends with a restart of the car's unit, often within seconds (12-29: the driver
 * pressed yes after four). The launcher app is put in by this service just then, and a restart in the middle of that would cut it off. So when a restart is
 * asked for, the app waits for it and is put in after it; when the driver puts the restart off, NEMESIS takes the mark away and it goes on at once.
 */
final class KmWait {
    static File mark = new File("/data/nemesis/queue/reboot.req");
    /** A mark that a power cut left behind does not hold it up for longer. */
    static final long MOST = 120000;
    private static long since;

    private KmWait() {
    }

    static boolean restartComes() {
        return restartComes(SystemClock.elapsedRealtime());
    }

    static synchronized boolean restartComes(long now) {
        if (!mark.exists()) {
            since = 0;
            return false;
        }
        if (since == 0) {
            since = Math.max(1, now);
            System.out.println("[HomeSwitcher] a restart comes: the app is put in after it");
        }
        return now - since < MOST;
    }
}
