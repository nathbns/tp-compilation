#include "printlib.h"

int main() {
    println_string(42);
    return 0;
}

// EXITCODE 2
// EXPECTED
// In function main: Line 4 col 4: invalid type for println_string statement: integer
