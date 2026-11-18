#include "printlib.h"

int main() {
    int a, b, c;
    a = 1;
    b = 2;
    c = 2;
    // operator <
    println_bool(a < b);
    println_bool(b < c);
    println_bool(b < a);
    // operator <=
    println_bool(a <= b);
    println_bool(b <= c);
    println_bool(b <= a);
    // operator >
    println_bool(a > b);
    println_bool(b > c);
    println_bool(b > a);
    // operator >=
    println_bool(a >= b);
    println_bool(b >= c);
    println_bool(b >= a);
    // operator ==
    println_bool(a == b);
    println_bool(b == c);
    println_bool(b == a);
    // operator !=
    println_bool(a != b);
    println_bool(b != c);
    println_bool(b != a);
    // relational on negative numbers and in expressions
    println_bool(-3 < -2);
    println_bool(a + b >= c + 1);
    println_bool((a < b) == (b < c));
    return 0;
}

// EXPECTED
// 1
// 0
// 0
// 1
// 1
// 0
// 0
// 0
// 1
// 0
// 1
// 1
// 0
// 1
// 0
// 1
// 0
// 1
// 1
// 1
// 0
