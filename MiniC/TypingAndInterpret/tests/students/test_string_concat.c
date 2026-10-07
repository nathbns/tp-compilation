#include "printlib.h"

int main() {
    string a, b, c;
    a = "Hello";
    b = "World";
    c = a + " " + b;
    println_string(c);
    c = c + "!";
    println_string(c);
    return 0;
}

// SKIP TEST EXPECTED
// EXPECTED
// Hello World
// Hello World!
