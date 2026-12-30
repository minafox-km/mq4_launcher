package com.gen5w.launcher.svc;

/**
 * A question to the home launcher for music, until it is answered. The home and the side launcher listen on the same socket, and only the home launcher can do
 * it: with the side launcher alone there, a question used to count as done and the music stayed away (GitHub issue 1). So it goes to the home launcher only,
 * with a number; it counts as done when that says so, and is sent again with the same number while there is no answer. One question at a time.
 *
 * The question itself is no leave to do it. A line can lie in the socket or in the launcher for as long as the processor is busy, and what takes it back lies
 * behind it: a call came, or the minute was over, and the music was asked for all the same (GitHub PR 3 and 4). The leave is given beside the socket, where
 * the launcher looks at the moment when it acts: "number|until", for a moment only, given anew as long as all is well and taken away at once when a call
 * comes. When this service hangs or ends, the leave runs out by itself.
 *
 * The leave for the way back from the Bluetooth player does not wait for the answer "ok": the player covers the home screen, which then lets go of the
 * socket, and the answer can be lost (GitHub PR 4). From the leave to open it on, the screen may be open. The launcher uses it only when it has opened it.
 */
final class KmAsk {
    /** The home launcher is not in front. */
    static final int NONE = 0;
    static final int WAIT = 1;
    static final int DONE = 2;
    /** Not now (a call, another screen): again a little later. */
    static final int LATER = 3;
    /** Something else plays: no more. */
    static final int NO = 4;
    private static final long AGAIN = 3000;
    /** A question of the other kind that nobody asks about any more. */
    private static final long LEFT = 10000;
    /** So long the screen that was opened may be sent back again. */
    static final long BACK = 20000;

    interface Home {
        /** False when it is not there. */
        boolean send(String line);

        /** The leave to do it, or (back) to bring the home screen back: "number|until", "" for none. Seen by the launcher at once. */
        void leave(boolean back, String s);

        /** A reason that is known here at once why nothing may happen now. */
        boolean call();
    }

    private final Home home;
    private int last;
    private int kind;
    private int id;
    private long lookedAt;
    private long sentAt;
    private String answer;
    private String said = "";
    private boolean given;
    /** The question whose screen is open, or may be. */
    private int opened;
    private long openedAt;
    private boolean backGiven;

    /** first: the launcher remembers the last number, so another start of this service begins elsewhere. */
    KmAsk(Home home, int first) {
        this.home = home;
        last = first;
    }

    /** until: from then on nobody wants it. lease: the leave for so long, asked about again before that. */
    synchronized int ask(int kind, long now, long until, long lease) {
        if (this.kind != 0 && this.kind != kind && now - lookedAt < LEFT) {
            return WAIT;
        }
        if (this.kind != kind) {
            back();
            this.kind = kind;
            id = ++last;
            sentAt = 0;
            answer = null;
        }
        lookedAt = now;
        if (answer != null) {
            take();
            said = answer;
            this.kind = 0;
            return said.equals("ok") ? DONE : said.startsWith("later") ? LATER : NO;
        }
        give(now, until, lease);
        if (sentAt == 0 || now - sentAt >= AGAIN) {
            if (home.send("M|" + kind + "|" + id + "\n")) {
                sentAt = now;
                mayOpen(now);
            } else if (sentAt == 0) {
                take();
                this.kind = 0;
                return NONE;
            }
        }
        return WAIT;
    }

    /** All is still well with the open question of this kind. False when there is none, or it has been answered. */
    synchronized boolean renew(int kind, long now, long until, long lease) {
        if (this.kind != kind || sentAt == 0 || answer != null) {
            return false;
        }
        give(now, until, lease);
        return true;
    }

    /** The same for the way back from the screen that was opened. False when it is back, or too late. */
    synchronized boolean renewBack(boolean well, long now, long lease) {
        if (opened == 0 || now - openedAt >= BACK) {
            opened = 0;
            takeBack();
            return false;
        }
        if (well && !home.call()) {
            backGiven = true;
            home.leave(true, opened + "|" + (now + lease));
        } else {
            takeBack();
        }
        return true;
    }

    /** A call has come: nothing from now on, whatever is on its way. Not under a lock of the one who says it. */
    synchronized void hush() {
        take();
        takeBack();
    }

    private void give(long now, long until, long lease) {
        // asked here, under the lock: a call that comes at this moment takes away what was given just before, or is seen
        if (home.call() || now >= until) {
            take();
        } else {
            given = true;
            home.leave(false, id + "|" + Math.min(until, now + lease));
            if (sentAt > 0) {
                mayOpen(now);
            }
        }
    }

    private void mayOpen(long now) {
        if (kind == KmRoad.BLUETOOTH && given) {
            opened = id;
            openedAt = now;
        }
    }

    private void take() {
        if (given) {
            given = false;
            home.leave(false, "");
        }
    }

    private void takeBack() {
        if (backGiven) {
            backGiven = false;
            home.leave(true, "");
        }
    }

    /** "id|ok", "id|later ...", "id|no ...". */
    synchronized void answer(String s, long now) {
        int i = s.indexOf('|');
        if (kind != 0 && sentAt > 0 && answer == null && i > 0 && s.substring(0, i).equals("" + id)) {
            answer = s.substring(i + 1);
            take();
            if (kind == KmRoad.BLUETOOTH && answer.equals("ok")) {
                opened = id;
                openedAt = now;
            } else {
                closed("" + id);
            }
        }
    }

    /** "id": the home screen is back, or stays away for good. */
    synchronized void closed(String s) {
        if (s.equals("" + opened)) {
            opened = 0;
            takeBack();
        }
    }

    /** Nobody wants it any more. */
    synchronized void drop(int kind) {
        if (this.kind == kind) {
            back();
            this.kind = 0;
        }
    }

    private void back() {
        take();
        if (kind != 0 && sentAt > 0 && answer == null) {
            home.send("N|" + id + "\n");
        }
    }

    synchronized String said() {
        return said;
    }
}
