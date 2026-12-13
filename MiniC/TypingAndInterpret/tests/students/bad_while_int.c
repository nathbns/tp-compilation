#include "printlib.h"

int main() {
    int i;
    i = 3;
    while (i) {
        i = i - 1;
    }
    return 0;
}

// EXITCODE 2
// EXPECTED
// In function main: Line 6 col 4: invalid type for while condition: integer
