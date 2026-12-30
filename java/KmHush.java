package com.gen5w.launcher.render;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.SystemClock;
import android.util.Log;

/**
 * A screen without anything on it that goes away at once. The car's CarPlay app gives the phone its right to the screen back whenever another
 * activity comes up; after a call during which that right was held back, this is the smallest one that does it.
 */
public final class KmHush extends Activity {
    private static volatile long startedAt;

    /** The home screen need not put its map away for this. */
    static boolean passing() {
        return startedAt != 0 && SystemClock.elapsedRealtime() - startedAt < 1500;
    }

    static void pass(Context c) {
        try {
            startedAt = SystemClock.elapsedRealtime();
            c.startActivity(new Intent(c, KmHush.class).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_NO_ANIMATION | Intent.FLAG_ACTIVITY_EXCLUDE_FROM_RECENTS));
        } catch (Throwable e) {
            startedAt = 0;
            Log.w("KmHush", "" + e);
        }
    }

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        getWindow().addFlags(android.view.WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE | android.view.WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE);
    }

    @Override
    protected void onResume() {
        super.onResume();
        finish();
        overridePendingTransition(0, 0);
    }

    @Override
    protected void onDestroy() {
        startedAt = 0;
        super.onDestroy();
    }
}
