#include "printlib.h"

int main() {
    println_int(2 + 3 * 4);
    println_int((2 + 3) * 4);
    println_int(10 - 4 - 3);
    println_int(100 / 10 / 5);
    println_int(-(3 + 4));
    println_bool(!(1 < 2) || 3 == 3);
    return 0;
}

// EXPECTED
// 14
// 20
// 3
// 2
// -7
// 1
