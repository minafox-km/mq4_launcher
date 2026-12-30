package @PKG@;

/** Only for compiling: the parts of the real FlatMap (code/) that KmRoute uses. */
class FlatMap extends android.view.View {
    double fromX, toX, fromY, toY;
    float fromH, toH, speed;
    long fixAt;
    boolean fixed;
    int level;
    Sheet sheet;
    volatile MapPack pack;
    static android.os.Handler worker;

    FlatMap() {
        super(null);
    }

    static float turn(float a, float b) {
        return 0;
    }

    static void access$400(FlatMap f) {
    }

    static class Sheet {
        double scale;
        double y;
        int level;
    }
}
