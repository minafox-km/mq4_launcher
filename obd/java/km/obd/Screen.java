package km.obd;

import android.app.Activity;
import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.os.Handler;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.File;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.util.LinkedHashMap;
import java.util.Map;

/** Choosing the adapter: from the paired devices, by a search, or by typing its address. */
public final class Screen extends Activity {
    private static final int BACK = 0xff0e1116;
    private static final int CARD = 0xff1a1f27;
    private static final int KEY = 0xff2a313c;
    private static final int TEXT = 0xfff2f5f8;
    private static final int SOFT = 0xff9aa5b1;
    private static final int GOOD = 0xff2fb37a;

    private final Handler main = new Handler();
    private final Map<String, String> found = new LinkedHashMap<String, String>();
    private TextView now;
    private TextView words;
    private TextView search;
    private LinearLayout list;
    private TextView typed;
    private String hex = "";
    private boolean seen;
    private boolean on = true;
    private TextView link;

    private final BroadcastReceiver radio = new BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent i) {
            if (BluetoothDevice.ACTION_FOUND.equals(i.getAction())) {
                BluetoothDevice d = i.getParcelableExtra(BluetoothDevice.EXTRA_DEVICE);
                String n = i.getStringExtra(BluetoothDevice.EXTRA_NAME);
                found.put(d.getAddress(), n == null ? "이름 없는 기기" : n);
                fill();
            } else {
                search.setText("주변에서 찾기");
            }
        }
    };

    private final Runnable look = new Runnable() {
        @Override
        public void run() {
            if (seen) {
                state();
                main.postDelayed(this, 1500);
            }
        }
    };

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        LinearLayout both = new LinearLayout(this);
        both.setBackgroundColor(BACK);
        both.setPadding(36, 24, 36, 24);

        LinearLayout left = column();
        left.addView(text("MQ4 OBD", 34, TEXT));
        now = text("", 20, TEXT);
        words = text("상태를 보는 중", 20, SOFT);
        left.addView(now, room(14));
        left.addView(words, room(6));
        link = button("연결 끄기", KEY, new Runnable() {
            @Override
            public void run() {
                tell(Doors.SWITCH, on ? "D" : "E");
            }
        });
        left.addView(link, room(18));
        left.addView(button("5분 동안 다시 찾기", KEY, new Runnable() {
            @Override
            public void run() {
                tell(Doors.AGAIN, null);
            }
        }), room(10));
        left.addView(text("주소 직접 입력", 22, TEXT), room(22));
        typed = text("", 26, TEXT);
        left.addView(typed, room(4));
        left.addView(keys(), room(8));
        ScrollView l = new ScrollView(this);
        l.addView(left);
        both.addView(l, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1));

        LinearLayout right = column();
        right.addView(text("어댑터 고르기", 26, TEXT));
        right.addView(text("ELM327 방식의 블루투스 OBD2 어댑터를 누르세요. 목록에 없으면 어댑터를 꽂고 전원을 켠 뒤 찾아보세요.", 18, SOFT), room(6));
        search = button("주변에서 찾기", KEY, new Runnable() {
            @Override
            public void run() {
                BluetoothAdapter a = BluetoothAdapter.getDefaultAdapter();
                boolean ok = a != null && (a.isDiscovering() ? a.cancelDiscovery() : a.startDiscovery());
                search.setText(!ok ? "블루투스를 켠 뒤 다시 누르세요" : a.isDiscovering() ? "찾는 중 · 누르면 멈춤" : "주변에서 찾기");
            }
        });
        right.addView(search, room(12));
        list = column();
        ScrollView r = new ScrollView(this);
        r.addView(list);
        right.addView(r, room(12));
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1);
        p.leftMargin = 40;
        both.addView(right, p);
        setContentView(both);
        type("");
    }

    @Override
    protected void onResume() {
        super.onResume();
        seen = true;
        IntentFilter f = new IntentFilter(BluetoothDevice.ACTION_FOUND);
        f.addAction(BluetoothAdapter.ACTION_DISCOVERY_FINISHED);
        registerReceiver(radio, f);
        fill();
        main.post(look);
    }

    @Override
    protected void onPause() {
        seen = false;
        main.removeCallbacks(look);
        unregisterReceiver(radio);
        stop();
        super.onPause();
    }

    /** A search takes the radio's time from the phone. */
    private void stop() {
        BluetoothAdapter a = BluetoothAdapter.getDefaultAdapter();
        if (a != null && a.isDiscovering()) {
            a.cancelDiscovery();
        }
    }

    private File file() {
        return new File(getFilesDir(), "adapter");
    }

    private void choose(String address) {
        stop();
        Place.write(file(), address + "\n");
        type("");
        fill();
        state();
    }

    private void fill() {
        list.removeAllViews();
        String mine = Place.chosen();
        mine = mine == null ? "" : mine.trim();
        now.setText(mine.length() > 0 ? "쓰는 어댑터  " + mine : "아직 고른 어댑터가 없어요");
        Map<String, String> all = new LinkedHashMap<String, String>();
        BluetoothAdapter a = BluetoothAdapter.getDefaultAdapter();
        if (a != null && a.getBondedDevices() != null) {
            for (BluetoothDevice d : a.getBondedDevices()) {
                all.put(d.getAddress(), (d.getName() == null ? "이름 없는 기기" : d.getName()) + " · 페어링됨");
            }
        }
        for (Map.Entry<String, String> e : found.entrySet()) {
            if (!all.containsKey(e.getKey())) {
                all.put(e.getKey(), e.getValue());
            }
        }
        if (all.isEmpty()) {
            list.addView(text("아직 보이는 기기가 없어요", 20, SOFT));
        }
        for (final Map.Entry<String, String> e : all.entrySet()) {
            list.addView(button(e.getValue() + "\n" + e.getKey(), e.getKey().equals(mine) ? GOOD : CARD, new Runnable() {
                @Override
                public void run() {
                    choose(e.getKey());
                }
            }), room(8));
        }
    }

    private View keys() {
        LinearLayout all = column();
        String[] rows = {"0123456", "789ABCD", "EF←✓"};
        for (String row : rows) {
            LinearLayout l = new LinearLayout(this);
            for (int i = 0; i < row.length(); i++) {
                final char k = row.charAt(i);
                TextView v = button(k == '←' ? "지움" : k == '✓' ? "이 주소 쓰기" : "" + k, k == '✓' ? GOOD : KEY, new Runnable() {
                    @Override
                    public void run() {
                        if (k == '✓') {
                            if (hex.length() == 12) {
                                choose(shown(hex));
                            }
                        } else {
                            type(k == '←' ? hex.substring(0, Math.max(0, hex.length() - 1)) : hex.length() < 12 ? hex + k : hex);
                        }
                    }
                });
                v.setGravity(Gravity.CENTER);
                LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(0, 64, k == '✓' ? 3.4f : k == '←' ? 1.6f : 1);
                p.setMargins(0, 0, 8, 8);
                l.addView(v, p);
            }
            all.addView(l);
        }
        return all;
    }

    private void type(String s) {
        hex = s;
        typed.setText(s.length() == 0 ? "_ _ : _ _ : _ _ : _ _ : _ _ : _ _" : shown(s));
        typed.setTextColor(s.length() == 0 ? SOFT : TEXT);
    }

    static String shown(String hex) {
        return hex.replaceAll("(..)(?=.)", "$1:");
    }

    /** What the service says, in words. */
    static String words(String state, String fault) {
        if (state == null) {
            return "수집 서비스가 아직 켜지지 않았어요";
        }
        String s = state.equals("on") ? "연결됨 · 값을 읽고 있어요" : state.equals("paused") ? "차량 점검 중" : state.equals("connecting") ? "어댑터에 연결하는 중"
            : state.equals("starting") ? "폰이 먼저 연결되기를 기다리는 중" : state.equals("nocar") ? "어댑터는 연결됐지만 차가 응답하지 않아요" : state.equals("idle") ? "찾지 않는 중 · 다시 찾기를 누르세요"
            : state.equals("disabled") ? "연결이 꺼져 있어요" : "어댑터를 골라 주세요";
        return fault.length() > 0 && !state.equals("none") ? s + "\n" + fault : s;
    }

    private void state() {
        new Thread("km-obd-state") {
            @Override
            public void run() {
                final String s = ask(Doors.VALUES, null);
                main.post(new Runnable() {
                    @Override
                    public void run() {
                        String state = part(s, "obd");
                        words.setText(words(state, state == null || part(s, "obdErr") == null ? "" : part(s, "obdErr")));
                        words.setTextColor("on".equals(state) ? GOOD : SOFT);
                        on = !"disabled".equals(state);
                        link.setText(on ? "연결 끄기" : "연결 켜기");
                    }
                });
            }
        }.start();
    }

    static String part(String all, String name) {
        for (String p : all == null ? new String[0] : all.split(";")) {
            if (p.startsWith(name + "=")) {
                return p.substring(name.length() + 1).trim();
            }
        }
        return null;
    }

    private void tell(final int port, final String what) {
        new Thread("km-obd-tell") {
            @Override
            public void run() {
                ask(port, what);
                state();
            }
        }.start();
    }

    private static String ask(int port, String what) {
        Socket s = new Socket();
        try {
            s.connect(new InetSocketAddress("127.0.0.1", port), 500);
            s.setSoTimeout(2000);
            if (what != null) {
                s.getOutputStream().write(what.getBytes("US-ASCII"));
            }
            return Place.all(s.getInputStream());
        } catch (Throwable e) {
            return null;
        } finally {
            try {
                s.close();
            } catch (Throwable e) {
                // nothing to do
            }
        }
    }

    // ---- the looks

    private LinearLayout column() {
        LinearLayout l = new LinearLayout(this);
        l.setOrientation(LinearLayout.VERTICAL);
        return l;
    }

    private static LinearLayout.LayoutParams room(int above) {
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        p.topMargin = above;
        return p;
    }

    private TextView text(String s, int size, int color) {
        TextView t = new TextView(this);
        t.setText(s);
        t.setTextSize(android.util.TypedValue.COMPLEX_UNIT_PX, size);
        t.setTextColor(color);
        return t;
    }

    private TextView button(String s, int color, final Runnable r) {
        TextView t = text(s, 21, Color.WHITE);
        GradientDrawable g = new GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(14);
        t.setBackground(g);
        t.setPadding(22, 14, 22, 14);
        t.setMinHeight(64);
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
