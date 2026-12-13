#include "printlib.h"

int main() {
    bool b;
    b = 1 || true;
    return 0;
}

// EXITCODE 2
// EXPECTED
// In function main: Line 5 col 8: invalid type for Boolean operands: integer and boolean
