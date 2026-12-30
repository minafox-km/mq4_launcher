package @PKG@;

/** Only for compiling: what KmStock calls in the real MapCard (code/). */
class MapCard extends android.view.View {
    MapCard(android.content.Context c) {
        super(c);
    }

    static native String ask(MapCard c, int what, Object[] with);

    static void guided(android.view.View v) {
    }

    static void hostPause() {
    }

    static void hostResume() {
    }
    static void pageTurned() {
    }

    static native boolean shows(MapCard c);

    static native void anew(android.view.View v);
}
