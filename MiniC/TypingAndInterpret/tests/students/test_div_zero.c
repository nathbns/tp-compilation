#include "printlib.h"

int main() {
    int a;
    a = 0;
    println_int(1);
    println_int(5 / a);
    println_int(2);
    return 0;
}

// SKIP TEST EXPECTED
// EXPECTED
// 1
// Division by 0
// EXECCODE 1
