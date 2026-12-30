package km.mq4.side;

import android.content.Context;
import android.content.SharedPreferences;
import android.widget.FrameLayout;

/** What stands in the panel: map, music, clock and gauges, car controls. Up and down goes from one to the next. */
final class Board extends FrameLayout {
    static final int DIAL = 2;
    private final Deck menus;
    private final DialPage dial;
    private final Speed speed = new Speed(this);

    Board(Context c) {
        super(c);
        KmPanel.bg(this, 0);
        menus = new Deck(c, true);
        menus.addView(new Map(c));
        menus.addView(new MusicPage(c));
        dial = new DialPage(c);
        menus.addView(dial);
        menus.addView(new CarPage(c));
        final SharedPreferences kept = c.getSharedPreferences("km_side", 0);
        menus.go(Math.max(0, Math.min(3, kept.getInt("menu", DIAL))), false);
        menus.listen(new Deck.Listener() {
            @Override
            public void onPage(int page) {
                kept.edit().putInt("menu", page).apply();
            }
        });
        addView(menus, new LayoutParams(-1, -1));
    }

    /** Whether a speed can be seen now. */
    boolean dial() {
        return menus.page() == DIAL && dial.gauge();
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        CarFeed.use(true);
        menus.active(true);
        menus.marks(1600);
        speed.start();
    }

    @Override
    protected void onDetachedFromWindow() {
        speed.stop();
        menus.active(false);
        CarFeed.use(false);
        super.onDetachedFromWindow();
    }

    private static final class Map extends FrameLayout implements Deck.Page {
        private final MapCard map;

        Map(Context c) {
            super(c);
            map = new MapCard(c);
            LayoutParams p = new LayoutParams(-1, -1);
            p.setMargins(14, 14, 14, 14);
            addView(map, p);
        }

        @Override
        public void active(boolean on) {
            map.active(on);
        }
    }
}
