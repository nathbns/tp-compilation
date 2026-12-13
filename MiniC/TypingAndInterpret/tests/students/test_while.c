#include "printlib.h"

int main() {
    int i, s;
    i = 0;
    s = 0;
    while (i < 5) {
        s = s + i;
        i = i + 1;
    }
    println_int(s);
    println_int(i);
    while (i < 0) {
        println_int(99);
    }
    i = 3;
    while (i > 0) {
        println_int(i);
        i = i - 1;
    }
    return 0;
}

// EXPECTED
// 10
// 5
// 3
// 2
// 1
