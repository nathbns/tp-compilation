#include "printlib.h"

int main() {
    int i, j, sum;
    i = 0;
    sum = 0;
    // nested loops: sum of i*j for 0 <= j < i < 4
    while (i < 4) {
        j = 0;
        while (j < i) {
            sum = sum + i * j;
            j = j + 1;
        }
        i = i + 1;
    }
    println_int(sum);
    // loop whose body is never executed
    while (false) println_int(99);
    // loop with an if inside and a compound condition
    i = 0;
    while (i < 10 && !(i == 6)) {
        if (i % 2 == 0) println_int(i);
        i = i + 1;
    }
    println_int(i);
    return 0;
}

// EXPECTED
// 11
// 0
// 2
// 4
// 6
