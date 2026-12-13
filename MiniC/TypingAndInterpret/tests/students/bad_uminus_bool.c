#include "printlib.h"

int main() {
    bool b;
    b = -true;
    return 0;
}

// EXITCODE 2
// EXPECTED
// In function main: Line 5 col 8: invalid type for unary minus operands: boolean
