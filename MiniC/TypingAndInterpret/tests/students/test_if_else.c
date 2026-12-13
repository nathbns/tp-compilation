#include "printlib.h"

int main() {
    int x;
    x = 5;
    if (x > 3) { println_int(1); } else { println_int(2); }
    if (x < 3) { println_int(3); } else { println_int(4); }
    if (x == 5) { println_int(5); }
    if (x != 5) { println_int(6); }
    if (x < 0) {
        println_int(7);
    } else if (x < 10) {
        println_int(8);
    } else {
        println_int(9);
    }
    if (x > 0) {
        if (x > 4) { println_int(10); } else { println_int(11); }
    }
    return 0;
}

// EXPECTED
// 1
// 4
// 5
// 8
// 10
