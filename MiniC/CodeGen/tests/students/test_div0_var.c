#include "printlib.h"

int main() {
    // the divisor is only known to be 0 at runtime;
    // output before the error must still be printed
    int x, y;
    x = 10;
    y = 2;
    println_int(x / y);
    y = y - 2;
    println_int(x / y);
    println_int(42);
    return 0;
}

// SKIP TEST EXPECTED
// EXECCODE 1
// EXPECTED
// 5
// Division by 0
