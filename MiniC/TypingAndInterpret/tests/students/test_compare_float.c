#include "printlib.h"

int main() {
    println_bool(1.5 < 2.5);
    println_bool(2.5 <= 2.5);
    println_bool(3.0 > 2.5);
    println_bool(2.0 >= 2.5);
    return 0;
}

// EXPECTED
// 1
// 1
// 1
// 0
