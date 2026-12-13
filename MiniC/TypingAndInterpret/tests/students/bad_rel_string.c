#include "printlib.h"

int main() {
    string a, b;
    a = "abc";
    b = "abd";
    println_bool(a < b);
    return 0;
}

// EXITCODE 2
// EXPECTED
// In function main: Line 7 col 17: invalid type for comparison operands: string and string
