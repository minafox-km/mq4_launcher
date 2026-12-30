package km.obd;

import java.io.IOException;

/** One request to the adapter and what it says until its prompt. The program uses a Bluetooth adapter for this, the tests a record. */
interface Talk {
    String say(String line, int ms) throws IOException;
}
