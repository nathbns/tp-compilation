#include "printlib.h"

int main() {
    int a, b;
    float x, y;
    bool p, q;
    a = 3;
    b = 3;
    x = 1.5;
    y = 2.5;
    p = true;
    q = false;
    println_bool(a == b);
    println_bool(a != b);
    println_bool(x == y);
    println_bool(x != y);
    println_bool(p == q);
    println_bool(p != q);
    return 0;
}

// EXPECTED
// 1
// 0
// 0
// 1
// 0
// 1
