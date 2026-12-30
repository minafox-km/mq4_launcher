package @PKG@;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.View;

/** AUTO HOLD over the middle column of the home and OBD pages: white while it is on, green while it holds the car, nothing while it is off. Only shows. */
final class KmHold extends View {
    static final float W = 260f;
    static final float H = 56f;
    private static final String WORDS = "AUTO HOLD";
    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF r = new RectF();
    private boolean asked;
    private boolean window;

    KmHold(Context c) {
        super(c);
    }

    private void ask(boolean on) {
        if (on != asked) {
            asked = on;
            KmGuide.want(this, on);
        }
    }

    @Override
    protected void onVisibilityChanged(View v, int how) {
        super.onVisibilityChanged(v, how);
        ask(window && isShown());
    }

    @Override
    protected void onWindowVisibilityChanged(int how) {
        super.onWindowVisibilityChanged(how);
        window = how == VISIBLE;
        ask(window && isShown());
    }

    @Override
    protected void onDetachedFromWindow() {
        ask(false);
        super.onDetachedFromWindow();
    }

    static int colour(int hold, boolean day) {
        return hold == 2 ? day ? 0xff12813f : 0xff35d07f : day ? 0xff1e272d : 0xfff1f5f9;
    }

    @Override
    protected void onDraw(Canvas c) {
        int hold = KmGuide.hold();
        if (hold <= 0 || getWidth() <= 0) {
            return;
        }
        c.save();
        c.scale(getWidth() / W, getHeight() / H);
        p.setColor(colour(hold, DayTheme.isDay()));
        p.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        p.setTextAlign(Paint.Align.LEFT);
        p.setTextSize(23f);
        float words = p.measureText(WORDS);
        float x = (W - 48f - 12f - words) / 2f + 24f;
        p.setStyle(Paint.Style.FILL);
        c.drawText(WORDS, x + 36f, 36.4f, p);
        p.setTextAlign(Paint.Align.CENTER);
        p.setTextSize(20f);
        c.drawText("A", x, 35.2f, p);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(2.6f);
        p.setStrokeCap(Paint.Cap.ROUND);
        c.drawCircle(x, 28f, 14.6f, p);
        r.set(x - 21.5f, 6.5f, x + 21.5f, 49.5f);
        c.drawArc(r, -42f, 84f, false, p);
        c.drawArc(r, 138f, 84f, false, p);
        c.restore();
    }
}
