#include "printlib.h"

int main() {
    int a, b, c;
    a = 7;
    b = 3;
    // multiplication, division, modulo
    println_int(a * b);
    println_int(a / b);
    println_int(a % b);
    // unary minus, and negative operands (C truncates towards zero)
    c = -a;
    println_int(c);
    println_int(-a / b);
    println_int(-a % b);
    println_int(a / -b);
    println_int(a % -b);
    println_int(-(-a));
    // precedence and parentheses
    println_int(a + b * 2);
    println_int((a + b) * 2);
    println_int(a - b - 1);
    println_int(a * b % 5 - -1);
    println_int(0 - 5);
    return 0;
}

// EXPECTED
// 21
// 2
// 1
// -7
// -2
// -1
// -2
// 1
// 7
// 13
// 20
// 3
// 2
// -5
