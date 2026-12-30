#!/usr/bin/env python3
"""AndroidManifest.xml(이진)에 빈 화면 KmHush를 넣는다: addscreen.py <들어온 파일> <나갈 파일>. 이미 있으면 그대로 둔다."""
import struct, sys
D = open(sys.argv[1], 'rb').read()
u16 = lambda o: struct.unpack_from('<H', D, o)[0]
u32 = lambda o: struct.unpack_from('<I', D, o)[0]
assert u16(0) == 3
at = 8
chunks = []
while at < len(D):
    n = u32(at + 4)
    chunks.append(D[at:at + n])
    at += n
pool = chunks[0]
count, styles, flags, start = struct.unpack_from('<IIII', pool, 8)
assert styles == 0
off = struct.unpack_from('<%dI' % count, pool, 28)
wide = not flags & 256
words = []
for o in off:
    p = start + o
    if wide:
        n = struct.unpack_from('<H', pool, p)[0]
        words.append(pool[p + 2:p + 2 + 2 * n].decode('utf-16le'))
    else:
        p += 2 if pool[p] & 128 else 1
        n = pool[p]
        p += 1
        words.append(pool[p:p + n].decode('utf-8'))
NAME = '.render.KmHush'
if NAME in words:
    open(sys.argv[2], 'wb').write(D)
    sys.exit()
ids = struct.unpack_from('<%dI' % ((len(chunks[1]) - 8) // 4), chunks[1], 8)
assert struct.unpack_from('<H', chunks[1])[0] == 0x180
words.append(NAME)
new = len(words) - 1
attr = {i: k for k, i in enumerate(ids)}
ns = words.index('http://schemas.android.com/apk/res/android')
head = tail = None
for k, c in enumerate(chunks):
    t = struct.unpack_from('<H', c)[0]
    if t == 0x102 and words[struct.unpack_from('<I', c, 20)[0]] == 'activity' and head is None:
        head = k
    if t == 0x103 and words[struct.unpack_from('<I', c, 20)[0]] == 'activity':
        tail = k
line = struct.unpack_from('<I', chunks[tail], 8)[0]
activity = words.index('activity')
A = [(0x01010000, 1, 0x01030010), (0x01010003, 3, new), (0x01010010, 0x12, 0), (0x01010017, 0x12, 0xffffffff), (0x0101001d, 0x10, 3), (0x0101001e, 0x10, 0), (0x0101001f, 0x11, 0x4f7), (0x0101040f, 0x12, 0xffffffff)]
body = b''.join(struct.pack('<IIIHBBI', ns, attr[i], v if k == 3 else 0xffffffff, 8, 0, k, v) for i, k, v in A)
one = struct.pack('<HHIII', 0x102, 16, 36 + len(body), line, 0xffffffff) + struct.pack('<IIHHHHHH', 0xffffffff, activity, 20, 20, len(A), 0, 0, 0) + body
two = struct.pack('<HHIII', 0x103, 16, 24, line, 0xffffffff) + struct.pack('<II', 0xffffffff, activity)
data = b''
offs = []
for w in words:
    offs.append(len(data))
    b = w.encode('utf-16le')
    data += struct.pack('<H', len(w)) + b + b'\0\0'
data += b'\0' * (-len(data) % 4)
h = 28 + 4 * len(words)
pool = struct.pack('<HHIIIIII', 1, 28, h + len(data), len(words), 0, 0, h, 0) + struct.pack('<%dI' % len(offs), *offs) + data
chunks = [pool] + chunks[1:tail + 1] + [one, two] + chunks[tail + 1:]
out = b''.join(chunks)
open(sys.argv[2], 'wb').write(struct.pack('<HHI', 3, 8, 8 + len(out)) + out)
