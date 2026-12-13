#include "printlib.h"

int main() {
    int a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p, q, r, s, t;
    a = 1; b = 2; c = 3; d = 4; e = 5; f = 6; g = 7; h = 8; i = 9; j = 10;
    k = 11; l = 12; m = 13; n = 14; o = 15; p = 16; q = 17; r = 18; s = 19; t = 20;
    // 20 variables alive at the same time: more than len(GP_REGS),
    // some temporaries must be spilled on the stack.
    println_int(a + b + c + d + e + f + g + h + i + j);
    println_int(k + l + m + n + o + p + q + r + s + t);
    println_int(a * t - s / b + r % c);
    return 0;
}

// EXPECTED
// 55
// 155
// 11
