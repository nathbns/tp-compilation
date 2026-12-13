#include "printlib.h"

int main() {
    bool t, f;
    t = true;
    f = false;
    println_bool(t && f);
    println_bool(t || f);
    println_bool(f || f);
    println_bool(t && t);
    println_bool(!t);
    println_bool(!f);
    println_bool(t == f);
    println_bool(t != f);
    println_bool(1 < 2 && 3 > 2);
    println_bool(1 > 2 || 2 >= 2);
    return 0;
}

// SKIP TEST EXPECTED
// EXPECTED
// 0
// 1
// 0
// 1
// 0
// 1
// 0
// 1
// 1
// 1
