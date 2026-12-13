#include "printlib.h"

int main() {
    if (1) {
        println_int(1);
    }
    return 0;
}

// EXITCODE 2
// EXPECTED
// In function main: Line 4 col 4: invalid type for if condition: integer
