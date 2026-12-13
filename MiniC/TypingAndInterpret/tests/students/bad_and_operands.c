#include "printlib.h"

int main() {
    println_bool(true && "yes");
    return 0;
}

// EXITCODE 2
// EXPECTED
// In function main: Line 4 col 17: invalid type for Boolean operands: boolean and string
