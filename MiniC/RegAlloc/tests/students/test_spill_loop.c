#include "printlib.h"

int main() {
    int a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p, q, r, s, t, x;
    a = 1; b = 2; c = 3; d = 4; e = 5; f = 6; g = 7; h = 8; i = 9; j = 10;
    k = 11; l = 12; m = 13; n = 14; o = 15; p = 16; q = 17; r = 18; s = 19; t = 20;
    x = 0;
    // all variables stay alive through the loop (used after it):
    // spilled temporaries in conditions, branches and loop back-edge.
    while (x < t) {
        if (a < b && c != d) {
            a = a + 1;
        } else {
            b = b + 2;
        }
        x = x + 1;
    }
    println_int(a);
    println_int(b);
    println_int(x);
    println_int(c + d + e + f + g + h + i + j + k + l + m + n + o + p + q + r + s + t);
    return 0;
}

// EXPECTED
// 14
// 16
// 20
// 207
