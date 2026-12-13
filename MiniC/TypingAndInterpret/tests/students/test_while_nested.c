#include "printlib.h"

int main() {
    int i, j, c;
    i = 0;
    c = 0;
    while (i < 3) {
        j = 0;
        while (j < i) {
            c = c + 1;
            j = j + 1;
        }
        i = i + 1;
    }
    println_int(c);
    return 0;
}

// EXPECTED
// 3
