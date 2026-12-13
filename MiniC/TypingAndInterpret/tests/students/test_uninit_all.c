#include "printlib.h"

int main() {
    int a;
    float b;
    bool c;
    string d;
    println_int(a);
    println_float(b);
    println_bool(c);
    println_string(d + "!");
    return 0;
}

// SKIP TEST EXPECTED
// EXPECTED
// 0
// 0.00
// 0
// !
