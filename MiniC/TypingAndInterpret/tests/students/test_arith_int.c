#include "printlib.h"

int main() {
    int a, b;
    a = 7;
    b = 2;
    println_int(a + b);
    println_int(a - b);
    println_int(a * b);
    println_int(a / b);
    println_int(a % b);
    println_int(-a);
    println_int(a - b * 3);
    println_int((a - b) * 3);
    return 0;
}

// EXPECTED
// 9
// 5
// 14
// 3
// 1
// -7
// 1
// 15
