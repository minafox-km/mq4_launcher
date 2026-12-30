package km.mq4.side.svc;

import java.util.Arrays;

/** On a PC. An argument is a real "dumpsys window windows". */
public final class JudgeTest {
    static int failed;

    static void is(String what, Object got, Object want) {
        boolean ok = want == null ? got == null : want.equals(got);
        failed += ok ? 0 : 1;
        System.out.println((ok ? "ok   " : "FAIL ") + what + (ok ? "" : ": " + got + ", not " + want));
    }

    static String window(int n, String name, boolean on, String frame) {
        return "  Window #" + n + " Window{42aa" + n + " u0 " + name + "}:\n    mAttrs=WM.LayoutParams{(0,0)(640xfill) ty=2045}\n    mHasSurface=" + on + " mShownFrame=[1500.0,0.0][2140.0,720.0] isReadyForDisplay()=" + on
            + "\n    mFrame=" + frame + " last=[0,0][0,0]\n";
    }

    public static void main(String[] a) throws Exception {
        String p = Judge.PANE;
        is("home", Judge.of(Arrays.asList("StatusBar", "com.gen5w.launcher/com.gen5w.launcher.MainActivity"), false), "clear");
        is("split", Judge.of(Arrays.asList("StatusBar", p), false), "pane");
        is("split and camera", Judge.of(Arrays.asList(p, "AvmCamera"), false), "stop");
        is("camera first", Judge.of(Arrays.asList("AvmCamera", p), false), "stop");
        is("other cameras", Judge.of(Arrays.asList(p, "com.hkmc.system.app.rearcamera/x"), false) + Judge.of(Arrays.asList(p, "RvmView"), false) + Judge.of(Arrays.asList(p, "ParkingGuide"), false), "stopstopstop");
        is("reverse", Judge.of(Arrays.asList(p), true), "stop");
        is("reverse not known", Judge.of(Arrays.asList(p), null), "stop");
        is("no list", Judge.of(Judge.list(""), false) + Judge.of(null, false), "stopstop");
        is("only a name like it", Judge.of(Arrays.asList(p + "er"), false), "clear");
        String on = window(9, p, true, "[1280,0][1920,720]");
        String off = window(9, p, false, "[1280,0][1920,720]");
        String cam = window(8, "AvmCamera", true, "[0,0][1920,720]");
        String no = window(8, "AvmCamera", false, "[0,0][1920,720]");
        is("windows", Judge.windows(on + no).toString(), "[" + p + "]");
        is("windows with the camera", Judge.of(Judge.windows(on + cam), false), "stop");
        is("place, also while it slides in", Judge.place(no + on), "show 1280 0 1920 720");
        is("hidden", Judge.place(off + cam), null);
        is("another one's place", Judge.place(off + window(3, "x", true, "[0,0][1920,720]")), null);
        is("too narrow", Judge.place(window(9, p, true, "[1900,0][1920,720]")), null);
        is("nothing", Judge.place(null) + Judge.windows(null), "null[]");
        if (a.length > 0) {
            String s = new String(java.nio.file.Files.readAllBytes(java.nio.file.Paths.get(a[0])), "UTF-8");
            System.out.println("seen: " + Judge.windows(s) + "\nplace: " + Judge.place(s) + ", " + Judge.of(Judge.windows(s), false));
            String t = s.replaceAll("(?s)(splitscreen.right\\}:.*?mHasSurface=)false(.*?isReadyForDisplay\\(\\)=)false", "$1true$2true");
            System.out.println("with the split screen: " + Judge.place(t) + ", " + Judge.of(Judge.windows(t), false));
        }
        System.out.println(failed == 0 ? "all good" : failed + " failed");
        System.exit(failed);
    }
}
