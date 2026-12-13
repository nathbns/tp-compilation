#include "printlib.h"

int main() {
    int x, y, z;
    // x = 1 is a dead assignment, but x and y must not share a location
    y = 2;
    x = 1;
    println_int(y);
    x = 666;
    println_int(x);
    // z is defined in both branches and used after the if
    if (x > y) {
        z = x - y;
    } else {
        z = y - x;
    }
    println_int(z);
    // y is still alive after the loop
    while (z > 600) {
        z = z - y;
    }
    println_int(z);
    println_int(y);
    return 0;
}

// EXPECTED
// 2
// 666
// 664
// 600
// 2
