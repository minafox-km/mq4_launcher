package com.gen5w.launcher.render;

import android.content.Context;
import java.io.FileOutputStream;

/** The map choice and nearness for the side launcher: a file others may read (its service cannot open this app's own settings). */
final class KmShare {
    static final String NAME = "km_share.xml";
    private static int last = -1;

    private KmShare() {
    }

    static synchronized void map(Context c) {
        try {
            int kind = c.getSharedPreferences("km_center_ring", 0).getInt("map_kind", 0);
            int zoom = KmZoom.step(c);
            int guide = KmStock.auto(c) ? 1 : 0;
            int paint = KmPaint.say(c);
            int all = paint * 1000 + guide * 100 + kind * 10 + zoom;
            if (all == last) {
                return;
            }
            FileOutputStream o = c.openFileOutput(NAME, Context.MODE_WORLD_READABLE);
            try {
                o.write(("<map>\n    <int name=\"map_kind\" value=\"" + kind + "\" />\n    <int name=\"map_zoom\" value=\"" + zoom + "\" />\n    <int name=\"map_guide\" value=\"" + guide + "\" />\n    <int name=\"map_paint\" value=\"" + paint + "\" />\n</map>\n").getBytes("UTF-8"));
            } finally {
                o.close();
            }
            last = all;
        } catch (Throwable t) {
            android.util.Log.w("KmShare", "map: " + t);
        }
    }
}
