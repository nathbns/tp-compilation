#include "printlib.h"

int main() {
    float x, y;
    x = 7.5;
    y = 2.0;
    println_float(x + y);
    println_float(x - y);
    println_float(x * y);
    println_float(x / y);
    println_float(-x);
    println_float(1.0 / 3.0);
    return 0;
}

// SKIP TEST EXPECTED
// EXPECTED
// 9.50
// 5.50
// 15.00
// 3.75
// -7.50
// 0.33
