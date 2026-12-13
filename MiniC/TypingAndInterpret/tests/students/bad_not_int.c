#include "printlib.h"

int main() {
    int x;
    x = 0;
    if (!x) {
        println_int(1);
    }
    return 0;
}

// EXITCODE 2
// EXPECTED
// In function main: Line 6 col 8: invalid type for not expression: integer
