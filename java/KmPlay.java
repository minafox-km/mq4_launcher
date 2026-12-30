package com.gen5w.launcher.svc;

import android.os.SystemClock;
import java.io.File;
import java.io.FileOutputStream;

/**
 * Music goes on after a start of the car when it was playing over CarPlay before. The car does that by itself only when its own note says so, and that note
 * is often wiped while the phone leaves (12-28: CarPlay was there at 105 s, silent until something was tapped at 149 s). What is known here comes from the
 * log lines that the service reads anyway (KmPhone.sound); the command goes through the launcher (render.KmAgain), when it is in front.
 */
final class KmPlay {
    private static final File LAST = new File("/data/local/tmp/km-carplay-music");
    private static boolean asks;
    private static final Rule RULE = new Rule(SystemClock.elapsedRealtime(), LAST.exists());

    private KmPlay() {
    }

    static synchronized void sound(int n) {
        RULE.sound(SystemClock.elapsedRealtime(), n);
        keep();
    }

    /** About once a second. */
    static synchronized void step() {
        long now = SystemClock.elapsedRealtime();
        if (RULE.step(now, KmCall.calling()) && !KmFast.off()) {
            int r = KmRoad.music(KmRoad.CARPLAY, RULE.until());
            asks = r != KmAsk.DONE && r != KmAsk.NO;
            if (!asks) {
                RULE.done();
                System.err.println("[bt] " + now / 1000 + " s up: music asked for" + (r == KmAsk.NO ? ": " + KmRoad.said() : ""));
            }
        } else if (asks) {
            // it plays, a call has come, or it is too late
            asks = false;
            KmRoad.noMusic(KmRoad.CARPLAY);
        }
        keep();
    }

    /** Music was playing over CarPlay when the car was switched off, or later. */
    static synchronized boolean before() {
        return RULE.last;
    }

    private static boolean kept = LAST.exists();

    private static void keep() {
        if (RULE.last == kept) {
            return;
        }
        kept = RULE.last;
        try {
            if (kept) {
                new FileOutputStream(LAST).close();
            } else {
                LAST.delete();
            }
        } catch (Throwable e) {
            System.err.println("[bt] music: " + e);
        }
    }

    /** The decision alone. */
    static final class Rule {
        /** The car's own attempt comes within a second. */
        private static final long WAIT = 4000;
        private static final long LATE = 60000;
        /** Silent so long with the car on: the driver wants it so. */
        private static final long REST = 60000;
        boolean last;
        /** A start of the car that has not had its music yet. */
        private boolean fresh;
        private long playAt;
        private long restAt;

        Rule(long now, boolean last) {
            this.last = last;
            fresh = now < 240000;
        }

        /** 2 the phone has the car's sound, 1 it is there without it, 0 the car is being switched off. */
        void sound(long now, int n) {
            if (n == 2) {
                last = true;
                fresh = false;
                playAt = restAt = 0;
            } else if (n == 1) {
                if (!fresh) {
                    restAt = restAt == 0 ? now + REST : restAt;
                } else if (last && playAt == 0) {
                    playAt = now + WAIT;
                }
            } else if (n == 0) {
                // the head unit stays up for some minutes: a short stop counts as a start too
                fresh = true;
                playAt = restAt = 0;
            }
        }

        /** True as long as the command is wanted. Not during a call: after it, if that is not too late. */
        boolean step(long now, boolean call) {
            if (restAt > 0 && now >= restAt) {
                restAt = 0;
                last = false;
            }
            if (playAt > 0 && now >= playAt + LATE) {
                done();
            }
            return playAt > 0 && now >= playAt && !call;
        }

        /** From then on it is too late. */
        long until() {
            return playAt + LATE;
        }

        void done() {
            playAt = 0;
            fresh = false;
        }
    }
}
