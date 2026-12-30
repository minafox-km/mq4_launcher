package km.mq4.side;

import android.app.Activity;
import android.content.Intent;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.os.Handler;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;

/** On and off, a look at the panel without the split screen, and whether its parts are there. */
public final class Setup extends Activity {
    private static final int TEXT = 0xfff2f5f8;
    private static final int SOFT = 0xff9aa5b1;
    private final Handler main = new Handler();
    private TextView onOff;
    private TextView words;
    private boolean seen;

    private final Runnable look = new Runnable() {
        @Override
        public void run() {
            if (seen) {
                fill();
                main.postDelayed(this, 1000);
            }
        }
    };

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        LinearLayout l = new LinearLayout(this);
        l.setOrientation(LinearLayout.VERTICAL);
        l.setBackgroundColor(0xff0e1116);
        l.setPadding(48, 36, 48, 36);
        add(l, text("MQ4 사이드 패널", 34, TEXT), 0);
        add(l, text("화면을 나눴을 때 오른쪽 칸에 지도, 음악, 시계·게이지, 차량 제어를 보여 줘요. 위아래로 넘기면 메뉴가 바뀌고, 좌우로 넘기면 그 안의 화면이 바뀌어요.", 20, SOFT), 10);
        onOff = button("", new Runnable() {
            @Override
            public void run() {
                getSharedPreferences("km_side", 0).edit().putBoolean("panel", !Panel.on(Setup.this)).commit();
                start(Panel.CHANGED);
                fill();
            }
        });
        add(l, onOff, 26);
        add(l, button("8초 동안 미리 보기", new Runnable() {
            @Override
            public void run() {
                start(Panel.TRY);
            }
        }), 12);
        words = text("", 20, SOFT);
        add(l, words, 26);
        setContentView(l);
    }

    @Override
    protected void onResume() {
        super.onResume();
        seen = true;
        start(Panel.CHANGED);
        main.post(look);
    }

    @Override
    protected void onPause() {
        seen = false;
        super.onPause();
    }

    private void start(String action) {
        startService(new Intent(this, Panel.class).setAction(action));
    }

    static String words(String state, boolean home) {
        String s = state.startsWith("show") ? "지금 화면이 나뉘어 있어요" : state.equals("clear") ? "화면을 나누면 패널이 나와요" : "후진이나 카메라 화면이거나, 아직 상태를 모르는 중이에요. 이때는 패널을 숨겨요";
        return home ? s : s + "\n홈런처 서비스가 없어서 차량 값과 버튼이 동작하지 않아요. MQ4 홈런처를 설치해 주세요";
    }

    private void fill() {
        onOff.setText(Panel.on(this) ? "패널 켜짐 · 누르면 꺼요" : "패널 꺼짐 · 누르면 켜요");
        ((GradientDrawable) onOff.getBackground()).setColor(Panel.on(this) ? 0xff2fb37a : 0xff2a313c);
        new Thread("km-side-home") {
            @Override
            public void run() {
                final boolean home = HomeCar.vehicle(HomeCar.HOME, 1500) != null;
                main.post(new Runnable() {
                    @Override
                    public void run() {
                        words.setText(words(Panel.state, home));
                    }
                });
            }
        }.start();
    }

    private static void add(LinearLayout l, View v, int above) {
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        p.topMargin = above;
        l.addView(v, p);
    }

    private TextView text(String s, int size, int color) {
        TextView t = new TextView(this);
        t.setText(s);
        t.setTextSize(TypedValue.COMPLEX_UNIT_PX, size);
        t.setTextColor(color);
        return t;
    }

    private TextView button(String s, final Runnable r) {
        TextView t = text(s, 24, TEXT);
        GradientDrawable g = new GradientDrawable();
        g.setColor(0xff2a313c);
        g.setCornerRadius(16);
        t.setBackground(g);
        t.setPadding(26, 18, 26, 18);
        t.setGravity(Gravity.CENTER_VERTICAL);
        t.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                r.run();
            }
        });
        return t;
    }
}
