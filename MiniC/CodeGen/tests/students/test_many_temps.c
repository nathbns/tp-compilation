#include "printlib.h"

int main() {
    // more temporaries than general purpose registers:
    // the naive allocator must give up (test skipped),
    // the all-in-mem allocator must handle it.
    int a, b, c, d, e, f, g, h;
    a = 1; b = 2; c = 3; d = 4; e = 5; f = 6; g = 7; h = 8;
    println_int(a + (b + (c + (d + (e + (f + (g + (h + (1 + (2 + (3 + 4)))))))))));
    println_int(a * b * c * d * e * f * g * h);
    return 0;
}

// EXPECTED
// 46
// 40320
