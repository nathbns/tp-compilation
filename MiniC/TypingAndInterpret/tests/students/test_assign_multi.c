#include "printlib.h"

int main() {
    int a, b, c;
    a = 1;
    b = a + 1;
    c = a + b;
    a = c * 10;
    println_int(a);
    println_int(b);
    println_int(c);
    return 0;
}

// EXPECTED
// 30
// 2
// 3
