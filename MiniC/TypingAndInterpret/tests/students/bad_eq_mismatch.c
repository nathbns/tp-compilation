#include "printlib.h"

int main() {
    bool b;
    b = 1 == 1.0;
    return 0;
}

// EXITCODE 2
// EXPECTED
// In function main: Line 5 col 8: type mismatch for equality operands: integer and float
