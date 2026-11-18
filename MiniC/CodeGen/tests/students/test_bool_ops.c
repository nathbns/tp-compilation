#include "printlib.h"

int main() {
    bool t, f;
    t = true;
    f = false;
    // and: truth table
    println_bool(t && t);
    println_bool(t && f);
    println_bool(f && t);
    println_bool(f && f);
    // or: truth table
    println_bool(t || t);
    println_bool(t || f);
    println_bool(f || t);
    println_bool(f || f);
    // not
    println_bool(!t);
    println_bool(!f);
    println_bool(!!t);
    println_bool(!(t && f));
    println_bool(!(1 < 2));
    // precedence: && binds tighter than ||
    println_bool(t || f && f);
    println_bool((t || f) && f);
    return 0;
}

// EXPECTED
// 1
// 0
// 0
// 0
// 1
// 1
// 1
// 0
// 0
// 1
// 1
// 1
// 0
// 1
// 0
