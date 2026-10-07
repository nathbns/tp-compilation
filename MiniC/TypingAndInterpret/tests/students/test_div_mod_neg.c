#include "printlib.h"

int main() {
    println_int(4 / 3);
    println_int(-4 / 3);
    println_int(4 / -3);
    println_int(-4 / -3);
    println_int(4 % 3);
    println_int(-4 % 3);
    println_int(4 % -3);
    println_int(-4 % -3);
    println_int(0 / 5);
    println_int(0 % 5);
    return 0;
}

// EXPECTED
// 1
// -1
// -1
// 1
// 1
// -1
// 1
// -1
// 0
// 0
