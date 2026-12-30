/* Car-only Bluetooth volume for Hyundai/Kia Gen5W (Android 4.4.2, Dalvik).
 * The stock Bluetooth app asks one method, com.android.bluetooth.a.L()Z, whether this car ties its volume to the phone's (AVRCP absolute volume); on some
 * stock cars it says no. Here it says no in the memory of the running app: "const/4 v0, 1" at its start becomes "const/4 v0, 0", one byte, after which every
 * way through it returns 0. No file is written, and nothing is left of it after the app starts again.
 * With that alone the car neither does what the phone's "set volume" says (AvrcpControllerService.setAbsoluteVolumeCallback returns at once) nor tells the phone
 * when its own knob is turned (audioVolumeChanged returns at once). But a record from the car (2026-12-28) shows that an iPhone goes on sending "set volume", and
 * shows its bar, as long as the car presents itself as something that is remote controlled. That is one bit (1) of the features that the Bluetooth stack
 * (bplus.default.so, btif_avk_execute_service) gives when Bluetooth goes on: 0x19b, or 0x19a on cars for which the maker has it off (KA4, US4, GZ, ..). The second
 * part makes both 0x19a: one byte of an instruction. An iPhone then does not even ask to be told about the car's volume (four starts). It counts from the next start
 * of Bluetooth on: "late" when the app had been up for more than a moment. The phone then makes its sound
 * louder and softer itself, so the car is as loud as the phone was set (the driver, 2026-12-30): not what is wanted, so the package keeps the stack stock unless the hide-file is there
 * since 1.5.4 unless it is chosen.
 * (1.4.0 to 1.5.2 could also answer the phone, always with the same volume. The phone's bar moves and comes back then, so it is gone.)
 * Nothing is written unless the class, the method, its size and its first instructions are the ones known.
 *   btvol run <off-file> <status-file> [<hide-file>]   watch for the app, keep it so (or stock, while the off-file is there; the stack changed only while the hide-file is there)
 *   btvol off | status | version */
#define _GNU_SOURCE
#define _FILE_OFFSET_BITS 64
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>
#ifndef VERSION /* build.sh gives the number of the package */
#define VERSION "unknown"
#endif
#define APP "com.android.bluetooth"
#define CLASS "Lcom/android/bluetooth/a;"
#define MAXDEX (24u << 20)
typedef struct { int pid; unsigned long long born; uint64_t at, bit; int nobit; } found;

static int slurp(const char *path, char *b, int n) {
    int fd = open(path, O_RDONLY | O_CLOEXEC), r = -1;
    if (fd >= 0) { r = read(fd, b, n - 1); close(fd); }
    b[r > 0 ? r : 0] = 0;
    return r;
}
/* field 22 of stat, after the name in brackets: the same number twice is the same process */
static unsigned long long born(int pid) {
    char p[40], b[1024], *s; int i;
    snprintf(p, sizeof p, "/proc/%d/stat", pid);
    if (slurp(p, b, sizeof b) <= 0 || !(s = strrchr(b, ')'))) return 0;
    for (i = 0; i < 20 && s; i++) s = strchr(s + 1, ' ');
    return s ? strtoull(s, 0, 10) : 0;
}
static int find_app(void) {
    DIR *d = opendir("/proc"); struct dirent *e; char p[300], b[128]; int pid = 0;
    if (!d) return 0;
    while (!pid && (e = readdir(d))) {
        if (e->d_name[0] < '1' || e->d_name[0] > '9') continue;
        snprintf(p, sizeof p, "/proc/%s/cmdline", e->d_name);
        if (slurp(p, b, sizeof b) > 0 && !strcmp(b, APP)) pid = atoi(e->d_name);
    }
    closedir(d);
    return pid;
}
static int all(int fd, uint64_t at, uint8_t *b, uint32_t n) {
    while (n) {
        ssize_t r = pread(fd, b, n, (off_t)at);
        if (r <= 0) return -1;
        b += r; at += r; n -= r;
    }
    return 0;
}
/* a page that can not be read stays empty instead of spoiling the rest; how many of those */
static int pages(int fd, uint64_t at, uint8_t *b, uint32_t n) {
    uint32_t i, k; int lost = 0;
    if (!all(fd, at, b, n)) return 0;
    for (i = 0; i < n; i += k) {
        k = n - i < 4096 ? n - i : 4096;
        if (all(fd, at + i, b + i, k)) { memset(b + i, 0, k); lost++; }
    }
    return lost;
}
static uint32_t n4;
#define U4(o) ((o) <= n4 - 4 && n4 >= 4 ? (uint32_t)(d[o] | d[(o) + 1] << 8 | d[(o) + 2] << 16 | (uint32_t)d[(o) + 3] << 24) : 0xffffffffu)
#define U2(o) ((o) <= n4 - 2 && n4 >= 2 ? (uint32_t)(d[o] | d[(o) + 1] << 8) : 0xffffu)
static uint32_t leb(const uint8_t *d, uint32_t *p) {
    uint32_t r = 0; int s;
    for (s = 0; s < 35 && *p < n4; s += 7) { uint8_t c = d[(*p)++]; r |= (uint32_t)(c & 127) << s; if (c < 128) break; }
    return r;
}
static int is(const uint8_t *d, uint32_t string, const char *want) {
    uint32_t p = U4(U4(60) + 4 * string), k = strlen(want) + 1;
    if (string >= U4(56) || p >= n4) return 0;
    leb(d, &p);
    return p < n4 && k <= n4 - p && !memcmp(d + p, want, k);
}
/* the known start of the method; ffff: a number that differs from build to build */
static const uint16_t KNOWN[] = {0x1012, 0x0112, 0x0213, 0x0041, 0x1071, 0xffff, 0x0002, 0x020a, 0x0238, 0x006a, 0x0071, 0xffff, 0x0000, 0x020a, 0x0238, 0x0003,
    0x000f, 0x0213, 0x0050, 0x1071, 0xffff, 0x0002, 0x020a, 0x0238, 0x0059};
/* where in the dex the first instruction is; *now: 1 stock, 0 changed. 0: not there or not the known one */
static uint32_t look(const uint8_t *d, uint32_t n, int *now) {
    uint32_t i, k, c, cs, p, s, in, dm, m = 0;
    n4 = n;
    if (n < 112 || memcmp(d, "dex\n03", 6)) return 0;
    cs = U4(96); c = U4(100);
    for (i = 0; i < cs; i++, c += 32) {
        if (c > n - 32) return 0;
        if (U4(c) < U4(64) && is(d, U4(U4(68) + 4 * U4(c)), CLASS)) break;
    }
    if (i >= cs || !(p = U4(c + 24)) || p >= n) return 0;
    s = leb(d, &p); in = leb(d, &p); dm = leb(d, &p); leb(d, &p);
    for (i = 0; i < s + in && p < n; i++) { leb(d, &p); leb(d, &p); }
    for (i = 0; i < dm && p < n; i++) {
        uint32_t code, id, proto;
        m += leb(d, &p); leb(d, &p); code = leb(d, &p);
        id = U4(92) + 8 * m;
        if (m >= U4(88) || !is(d, U4(id + 4), "L")) continue;
        proto = U4(76) + 12 * U2(id + 2);
        if (!is(d, U4(proto), "Z") || U4(proto + 8)) continue;
        if (!code || code >= n || U4(code + 12) != 116 || U2(code) != 3 || U2(code + 2) || U2(code + 6)) return 0;
        for (k = 1; k < sizeof KNOWN / 2; k++) if (KNOWN[k] != 0xffff && U2(code + 16 + 2 * k) != KNOWN[k]) return 0;
        k = U2(code + 16);
        if (k != 0x1012 && k != 0x0012) return 0;
        *now = k == 0x1012;
        return code + 16;
    }
    return 0;
}
/* 1 found, 0 the program is not mapped yet, -1 it is another one */
static int locate(int pid, int mem, found *f, int *now) {
    char p[40], l[1024]; FILE *m; int r = 0;
    snprintf(p, sizeof p, "/proc/%d/maps", pid);
    if (!(m = fopen(p, "re"))) return 0;
    while (r <= 0 && fgets(l, sizeof l, m)) {
        unsigned long long a, b, off; char how[8]; uint8_t h[40], *d; uint32_t at = 0, n, x; const char *q = strstr(l, "Bluetooth");
        if (!q || !strstr(q, "dex") || sscanf(l, "%llx-%llx %7s %llx", &a, &b, how, &off) != 4 || off || how[0] != 'r' || all(mem, a, h, 40)) continue;
        if (!memcmp(h, "dey\n036", 7)) { at = h[8] | h[9] << 8 | h[10] << 16 | (uint32_t)h[11] << 24; n = h[12] | h[13] << 8 | h[14] << 16 | (uint32_t)h[15] << 24; }
        else if (!memcmp(h, "dex\n03", 6)) n = h[32] | h[33] << 8 | h[34] << 16 | (uint32_t)h[35] << 24;
        else continue;
        if (n > MAXDEX || at > 4096 || !(d = malloc(n))) { r = -1; continue; }
        pages(mem, a + at, d, n);
        if ((x = look(d, n, now))) { r = 1; memset(f, 0, sizeof *f); f->pid = pid; f->born = born(pid); f->at = a + at + x; }
        else r = -1;
        free(d);
    }
    fclose(m);
    return r;
}
static int openmem(int pid, int how) {
    char p[40];
    snprintf(p, sizeof p, "/proc/%d/mem", pid);
    return open(p, how | O_CLOEXEC);
}
/* 0 as wanted (now), 1 it was so already, -1 no */
static int put(const found *f, int stock) {
    uint8_t b[8], w = stock ? 0x10 : 0x00; int fd = openmem(f->pid, O_RDWR), r = -1;
    if (fd < 0) return -1;
    if (born(f->pid) == f->born && !all(fd, f->at, b, 8) && b[0] == 0x12 && (b[1] == 0x10 || b[1] == 0) && !memcmp(b + 2, "\x12\x01\x13\x02\x41\x00", 6)) {
        if (b[1] == w) r = 1;
        else if (pwrite(fd, &w, 1, (off_t)(f->at + 1)) == 1 && !all(fd, f->at, b, 2) && b[1] == w) r = 0;
    }
    close(fd);
    return r;
}
/* movw rA, #0x19b; cmp rB, #0; ite ne; movne rB, rA; moveq.w rB, #0x19a: with rA = r1, rB = r4 */
static const uint8_t BITS[] = {0x40, 0xf2, 0x9b, 0x11, 0x00, 0x2c, 0x14, 0xbf, 0x0c, 0x46, 0x4f, 0xf4, 0xcd, 0x74};
static int bits(const uint8_t *b) { return !memcmp(b, BITS, 2) && (b[2] == 0x9b || b[2] == 0x9a) && !memcmp(b + 3, BITS + 3, sizeof BITS - 3); }
/* where the byte is in the Bluetooth stack of this process. 1 there, 0 not yet, -1 another stack */
static int stack(found *f) {
    char p[40], l[1024]; FILE *m; int r = 0, fd;
    if (f->bit) return 1;
    if (f->nobit) return -1;
    snprintf(p, sizeof p, "/proc/%d/maps", f->pid);
    if (!(m = fopen(p, "re"))) return 0;
    if ((fd = openmem(f->pid, O_RDONLY)) < 0) { fclose(m); return 0; }
    while (!r && fgets(l, sizeof l, m)) {
        unsigned long long a, b; char how[8]; uint8_t *d; uint32_t i, n; uint64_t at = 0; int seen = 0;
        if (!strstr(l, "/bplus.default.so") || sscanf(l, "%llx-%llx %7s", &a, &b, how) != 3 || how[2] != 'x' || b - a > MAXDEX) continue;
        n = (uint32_t)(b - a);
        if (!(d = malloc(n))) break;
        pages(fd, a, d, n);
        for (i = 0; i + sizeof BITS <= n; i += 2) if (bits(d + i)) { seen++; at = a + i + 2; }
        free(d);
        if (seen == 1) { f->bit = at; r = 1; } else { f->nobit = 1; r = -1; }
    }
    close(fd); fclose(m);
    return r;
}
/* 0 as wanted (now), 1 it was so already, -1 no, -2 the stack is not there yet or another one */
static int present(found *f, int stock) {
    uint8_t b[sizeof BITS], w = stock ? 0x9b : 0x9a; int fd, r = -1;
    if (stack(f) != 1) return -2;
    if ((fd = openmem(f->pid, O_RDWR)) < 0) return -1;
    if (born(f->pid) == f->born && !all(fd, f->bit - 2, b, sizeof b) && bits(b)) {
        if (b[2] == w) r = 1;
        else if (pwrite(fd, &w, 1, (off_t)f->bit) == 1 && !all(fd, f->bit, b, 1) && b[0] == w) r = 0;
    }
    close(fd);
    return r;
}
static double up(void) { struct timespec t; clock_gettime(CLOCK_BOOTTIME, &t); return t.tv_sec + t.tv_nsec / 1e9; }
static void say(const char *file, const char *s) {
    static char last[200]; int fd;
    if (!strcmp(last, s)) return;
    snprintf(last, sizeof last, "%s", s);
    printf("%.1f s up: %s\n", up(), s); fflush(stdout);
    if (file && (fd = open(file, O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC, 0644)) >= 0) { if (write(fd, s, strlen(s)) < 0) {} close(fd); }
}
/* the search goes through all processes: quick for two minutes (a start of the car needs up to 40 s), then once a second, after ten minutes every five */
static useconds_t rest(double gone) { return gone < 120 ? 200000 : gone < 600 ? 1000000 : 5000000; }

/* What the memory does not show any more: that this very Bluetooth process was changed while a phone may have been connected (1 the car's side or the stack
 * late, 2 switched off after it). It has to be known to the next start of this program, and to the one that takes it out, until that process has ended
 * (GitHub PR 4). "boot process born what" */
static const char *leftfile(void) { const char *p = getenv("BTVOL_LEFT"); return p ? p : "/data/local/tmp/km-btvol.left"; }
static void key(const found *f, char *s, size_t n) {
    char b[40] = "?"; int fd = open("/proc/sys/kernel/random/boot_id", O_RDONLY | O_CLOEXEC); ssize_t r;
    if (fd >= 0) { if ((r = read(fd, b, 36)) > 0) b[r] = 0; close(fd); }
    snprintf(s, n, "%s %d %llu", b, f->pid, (unsigned long long)f->born);
}
static int recall(const found *f) {
    char k[100], s[120] = ""; size_t n; int fd = open(leftfile(), O_RDONLY | O_CLOEXEC); ssize_t r;
    if (fd < 0) return 0;
    if ((r = read(fd, s, sizeof s - 1)) > 0) s[r] = 0;
    close(fd); key(f, k, sizeof k); n = strlen(k);
    return !strncmp(s, k, n) && s[n] == ' ' && s[n + 1] >= '1' && s[n + 1] <= '3' ? s[n + 1] - '0' : 0;
}
static void keep(const found *f, int what) {
    char k[120]; int fd;
    if (!what) { unlink(leftfile()); return; }
    key(f, k, sizeof k - 4); snprintf(k + strlen(k), 4, " %d\n", what);
    if ((fd = open(leftfile(), O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC, 0644)) >= 0) { if (write(fd, k, strlen(k)) < 0) {} close(fd); }
}
/* hidefile: the trial is on only while this file is there. Missing, not readable or not given is the usual way: a mark that got lost must not make the car
 * follow how loud the phone is set (GitHub PR 3; until 1.5.4 it was the other way round) */
static __attribute__((noreturn)) void run(const char *offfile, const char *status, const char *hidefile) {
    found f = {0}; int other = 0; unsigned long long otherborn = 0; char s[160];
    say(status, "waiting for the Bluetooth app");
    /* quick while the app or its stack is not there, so that it is done before a phone connects */
    int late = 0, tell = 0, left = 0, kept = 0; /* left: switched off, but this connection of the phone was made the other way, or that is not known */
    double gone = up(); /* since when the app is not there */
    for (;; usleep(f.pid ? (f.bit || f.nobit || up() - f.born / 100.0 > 60 ? 1000000 : 200000) : other && born(other) == otherborn ? 5000000 : rest(up() - gone))) {
        int stock = !access(offfile, F_OK), now = 1, r, fd, pid;
        if (f.pid && born(f.pid) != f.born) { f.pid = 0; gone = up(); }
        if (!f.pid) {
            if (!(pid = find_app()) || (pid == other && born(pid) == otherborn)) continue;
            if ((fd = openmem(pid, O_RDONLY)) < 0) { snprintf(s, sizeof s, "memory of %d: %s", pid, strerror(errno)); say(status, s); continue; }
            r = locate(pid, fd, &f, &now); close(fd);
            if (r < 0) { other = pid; otherborn = born(pid); say(status, "other Bluetooth program: nothing changed"); }
            if (r <= 0) { f.pid = 0; continue; }
            kept = recall(&f); late = kept & 1; left = kept >> 1; tell = 0;
        }
        if (!(r = put(&f, stock)) && !stock && up() - f.born / 100.0 > 30) late = 1;
        /* the stack: once more only while it is not there, and when the wish changes */
        if (f.pid) {
            int was = tell, w = stock || !hidefile || access(hidefile, F_OK), q = present(&f, w);
            tell = q == -2 ? (f.nobit ? 3 : 0) : q < 0 ? 4 : w ? 2 : 1;
            if (q == 0) left = w && up() - f.born / 100.0 > 6;
            else if (q == -1 && was != 2) left = 1;
            if (q == 0 && up() - f.born / 100.0 > 6) late = 1;
            if (was != tell && was) late = 1;
            if (kept != (late | left << 1)) keep(&f, kept = late | left << 1);
        }
        if (r < 0) { snprintf(s, sizeof s, "not taken: %s", strerror(errno)); f.pid = 0; usleep(5000000); }
        else snprintf(s, sizeof s, "%s (process %d)", stock ? "off: stock volume" : "on: car-only volume", f.pid);
        if (!stock && r >= 0) strncat(s, tell == 1 ? ", not presented" : tell == 2 ? ", presented" : tell == 3 ? ", other stack" : tell == 4 ? ", stack not taken" : ", no stack yet", sizeof s - strlen(s) - 1);
        if (late && !stock && r >= 0) strncat(s, ", late", sizeof s - strlen(s) - 1);
        if (stock && r >= 0 && left) strncat(s, ", restart", sizeof s - strlen(s) - 1);
        say(status, s);
    }
}
static int once(int off) {
    found f; int now = 1, pid = find_app(), fd, r;
    if (!pid) { puts("no Bluetooth app"); return 2; }
    if ((fd = openmem(pid, O_RDONLY)) < 0) { perror("mem"); return 3; }
    r = locate(pid, fd, &f, &now); close(fd);
    if (r != 1) { puts(r ? "other Bluetooth program" : "program not mapped"); return 4; }
    if (off) {
        int q = present(&f, 1), k = recall(&f);
        /* each side for itself: 5 the car's stays as it was, 6 what the phone was told in this connection does */
        if ((r = put(&f, 1)) < 0) { puts("not taken, restart"); return 5; }
        if (!q || q == -1) keep(&f, k | 2);
        if (!q || q == -1 || k & 2) { puts("stock volume, restart"); return 6; }
        puts("stock volume"); return 0;
    }
    puts(now ? "stock volume" : "car-only volume");
    return 0;
}
int main(int n, char **a) {
    if (n >= 4 && n <= 5 && !strcmp(a[1], "run")) run(a[2], a[3], n > 4 ? a[4] : 0);
    if (n == 2 && !strcmp(a[1], "off")) return once(1);
    if (n == 2 && !strcmp(a[1], "status")) return once(0);
    if (n == 2 && !strcmp(a[1], "version")) { puts(VERSION); return 0; }
    fputs("btvol run <off-file> <status-file> [<hide-file>] | off | status | version\n", stderr);
    return 1;
}
