#include "printlib.h"

int main() {
    int i;
    i = 0;
    while (i < 4)
        i = i + 1;
    println_int(i);
    if (i == 4)
        println_int(1);
    else
        println_int(0);
    return 0;
}

// EXPECTED
// 4
// 1
