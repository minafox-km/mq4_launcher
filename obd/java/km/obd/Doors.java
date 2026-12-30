package km.obd;

import java.io.InputStream;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;

/** The ports of the unit itself where the home launcher gets the values and leaves its wishes. Nobody outside reaches them. */
final class Doors {
    static final int VALUES = 47820;
    static final int CHECK = 47823;
    static final int CLEAR = 47825;
    static final int SWITCH = 47826;
    static final int AGAIN = 47830;

    private final Live live;
    volatile long readAt = -1000000;

    Doors(Live live) {
        this.live = live;
    }

    void open() throws Exception {
        for (final int port : new int[]{VALUES, CHECK, CLEAR, SWITCH, AGAIN}) {
            final ServerSocket s = new ServerSocket(port, 8, InetAddress.getByName("127.0.0.1"));
            Thread t = new Thread("km-obd-" + port) {
                @Override
                public void run() {
                    while (true) {
                        try {
                            Socket c = s.accept();
                            try {
                                c.setSoTimeout(2000);
                                c.getOutputStream().write((answer(port, c.getInputStream()) + "\n").getBytes("UTF-8"));
                                c.getOutputStream().flush();
                            } finally {
                                c.close();
                            }
                        } catch (Throwable e) {
                            if (s.isClosed()) {
                                return;
                            }
                        }
                    }
                }
            };
            t.setDaemon(true);
            t.start();
        }
    }

    private String answer(int port, InputStream in) throws Exception {
        switch (port) {
            case VALUES:
                readAt = System.nanoTime() / 1000000;
                return live.text();
            case CHECK:
                return live.wish(false);
            case CLEAR:
                return live.wish(true);
            case AGAIN:
                live.again();
                return "다시 찾습니다";
            default:
                int c = in.read();
                if (c != 'E' && c != 'D') {
                    return "?";
                }
                turn(c == 'E');
                live.again();
                return c == 'E' ? "enabled" : "disabled";
        }
    }

    /** The switch: off stays off after the next start as well. */
    static void turn(boolean on) {
        if (on) {
            Place.off().delete();
        } else {
            Place.write(Place.off(), "off\n");
        }
        Place.log(on ? "switched on" : "switched off");
    }
}
