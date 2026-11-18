#include "printlib.h"

int main() {
    int x, y;
    bool b;
    x = 5;
    y = 10;
    // if without else, true and false branch
    if (x < y) println_int(1);
    if (x > y) println_int(2);
    // nested if/else, with else-if chain
    if (x < y) {
        if (x == 5) {
            println_int(3);
        } else {
            println_int(4);
        }
        if (y == 5) {
            println_int(5);
        } else if (y == 10) {
            println_int(6);
        } else {
            println_int(7);
        }
    } else {
        println_int(8);
    }
    // else branch taken, condition is a boolean variable
    b = x == y;
    if (b) {
        println_int(9);
    } else {
        println_int(10);
    }
    return 0;
}

// EXPECTED
// 1
// 3
// 6
// 10
