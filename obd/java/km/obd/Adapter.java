package km.obd;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothSocket;
import android.os.SystemClock;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.UUID;

/** The Bluetooth adapter (ELM327 or one that does the same), over a serial connection. */
final class Adapter implements Talk {
    private static final UUID SERIAL = UUID.fromString("00001101-0000-1000-8000-00805F9B34FB");
    /** The ways to connect: channel 1 without pairing, the serial service without pairing, the same with it. */
    private static final int WAYS = 3;
    /** The way that worked last is tried first. */
    private static int way;

    private final BluetoothSocket socket;
    private InputStream in;
    private OutputStream out;
    String name = "";

    private Adapter(BluetoothSocket s) {
        socket = s;
    }

    /** One try; throws when it does not work, and the next call tries another way. */
    static Adapter open(BluetoothAdapter radio, String address) throws IOException {
        BluetoothDevice d = radio.getRemoteDevice(address);
        if (way == 2 && d.getBondState() != BluetoothDevice.BOND_BONDED) {
            // it would open the car's pairing window while driving
            way = 0;
        }
        int mine = way;
        final Adapter a = new Adapter(socket(d, mine));
        // connect() can hang on this unit: closing the socket ends it
        final boolean[] over = {false};
        Thread watch = new Thread("km-obd-watch") {
            @Override
            public void run() {
                synchronized (over) {
                    long end = SystemClock.elapsedRealtime() + 12000;
                    try {
                        for (long left; !over[0] && (left = end - SystemClock.elapsedRealtime()) > 0; ) {
                            over.wait(left);
                        }
                    } catch (InterruptedException e) {
                        return;
                    }
                    if (!over[0]) {
                        a.close();
                    }
                }
            }
        };
        watch.setDaemon(true);
        watch.start();
        try {
            a.socket.connect();
            a.in = a.socket.getInputStream();
            a.out = a.socket.getOutputStream();
            return a;
        } catch (IOException e) {
            way = (mine + 1) % WAYS;
            a.close();
            throw new IOException("way " + mine + ": " + e.getMessage());
        } finally {
            synchronized (over) {
                over[0] = true;
                over.notifyAll();
            }
        }
    }

    private static BluetoothSocket socket(BluetoothDevice d, int way) throws IOException {
        if (way == 0) {
            try {
                return (BluetoothSocket) BluetoothDevice.class.getMethod("createInsecureRfcommSocket", int.class).invoke(d, 1);
            } catch (Exception e) {
                throw new IOException("channel: " + e);
            }
        }
        return way == 1 ? d.createInsecureRfcommSocketToServiceRecord(SERIAL) : d.createRfcommSocketToServiceRecord(SERIAL);
    }

    /** Resets the adapter and sets it for this car: CAN with 11 bit and 500 kbit/s, headers shown. */
    void begin() throws IOException {
        say("ATZ", 5000);
        if (!say("ATE0", 3000).contains("OK")) {
            // what it said to the reset can still be on its way
            say("ATE0", 3000);
        }
        name = say("ATI", 2000).trim();
        for (String s : new String[]{"ATL0", "ATS0", "ATH1", "ATAT1", "ATST64", "ATSP6"}) {
            if (!say(s, 2000).contains("OK")) {
                throw new IOException("the adapter does not know " + s);
            }
        }
    }

    @Override
    public String say(String line, int ms) throws IOException {
        while (in.available() > 0) {
            in.read();
        }
        out.write((line + "\r").getBytes("US-ASCII"));
        out.flush();
        StringBuilder s = new StringBuilder();
        long end = SystemClock.elapsedRealtime() + ms;
        while (true) {
            while (in.available() > 0) {
                int c = in.read();
                if (c == '>') {
                    return s.toString();
                }
                if (c < 0) {
                    throw new IOException("closed");
                }
                if (c != 0) {
                    s.append((char) c);
                }
            }
            if (s.length() > 20000 || SystemClock.elapsedRealtime() > end) {
                throw new IOException("no prompt after " + line);
            }
            SystemClock.sleep(4);
        }
    }

    void close() {
        try {
            socket.close();
        } catch (Throwable e) {
            // it is gone anyway
        }
    }
}
