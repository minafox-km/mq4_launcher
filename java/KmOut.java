package com.gen5w.launcher.svc;

import android.net.LocalSocket;
import java.io.OutputStream;
import java.util.ArrayDeque;

/**
 * The way out to one listener, with a line of its own. A socket takes what is written until it is full, and then the one who writes waits for as long as
 * nobody reads: a single screen that hung kept the car's values from all others and kept newcomers out (GitHub PR 3). Here say() never waits; a thread of
 * the listener's own writes. When too much is waiting, that listener alone is let go; it comes again by itself and is told anew what is known.
 */
final class KmOut {
    /** About a minute of a guidance, on top of what the socket holds. */
    static final int MOST = 64000;
    private final LocalSocket socket;
    private final ArrayDeque<byte[]> line = new ArrayDeque<byte[]>();
    private final Thread writer;
    private int waiting;
    private boolean ended;

    KmOut(LocalSocket s, final String name) {
        socket = s;
        writer = new Thread(name) {
            @Override
            public void run() {
                try {
                    OutputStream w = socket.getOutputStream();
                    for (byte[] b; (b = next()) != null; ) {
                        w.write(b);
                    }
                } catch (Throwable e) {
                    // it is gone
                }
                end();
            }
        };
        writer.setDaemon(true);
        writer.start();
    }

    private synchronized byte[] next() throws InterruptedException {
        while (line.isEmpty() && !ended) {
            wait();
        }
        byte[] b = ended ? null : line.poll();
        waiting -= b == null ? 0 : b.length;
        return b;
    }

    /** In the order of the calls. False when the listener is gone, or is let go now. Never waits. */
    boolean say(String s) {
        byte[] b = s.getBytes();
        synchronized (this) {
            if (ended) {
                return false;
            }
            if (waiting + b.length <= MOST) {
                waiting += b.length;
                line.add(b);
                notifyAll();
                return true;
            }
        }
        System.err.println("[out] " + writer.getName() + " does not listen: let go");
        end();
        return false;
    }

    /** No more in either direction: who reads from it or writes to it at this moment comes back at once. The one who reads then closes it. */
    void end() {
        synchronized (this) {
            if (ended) {
                return;
            }
            ended = true;
            line.clear();
            waiting = 0;
            notifyAll();
        }
        try {
            socket.shutdownInput();
        } catch (Throwable e) {
            // closed already
        }
        try {
            socket.shutdownOutput();
        } catch (Throwable e) {
            // closed already
        }
    }

    /** By the thread that reads, when it has ended. The writer first: its number for the file must not become another one's under its hands. */
    void close() {
        end();
        try {
            writer.join(1000);
        } catch (InterruptedException e) {
            // closed all the same
        }
        HomeSwitcher.closeSocketQuietly(socket);
    }
}
