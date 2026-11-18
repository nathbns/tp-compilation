# MiniC Compiler 
LAB4 (simple code generation), MIF08 / CAP 2022-23

# Authors

Robert Barsan

# Contents

- `CodeGen/MiniCCodeGen3AVisitor.py`: visitor walking the (non-decorated) AST
  and producing 3-address RISC-V code using temporaries. Each variable is
  mapped to a temporary in `_symbol_table`; each expression visit returns the
  temporary holding its value.
- `Lib/Allocator.py` (`NaiveAllocator`, provided): maps each temporary to a
  general-purpose register, fails with `AllocationError` when there are too
  many temporaries.
- `CodeGen/AllInMemAllocator.py`: maps every temporary to a stack slot
  (`-8*offset(fp)`) and rewrites each instruction: source temporaries are
  loaded into `s1`/`s2` before the instruction (`ld`), the destination is
  computed into `s3` and stored back afterwards (`sd`).
- `libasm/`: runtime library (printing, exit, crt0) rebuilt with `make libasm`.

# Test design 

Student tests are in `CodeGen/tests/students/`:

- `test_arith.c`: `*`, `/`, `%`, unary minus, negative operands (truncation
  towards zero), precedence and parentheses.
- `test_div0.c`, `test_mod0.c`, `test_div0_var.c`: runtime division / modulo
  by zero (constant and variable divisor, output before the error is kept).
  Marked `SKIP TEST EXPECTED` and `EXECCODE 1`.
- `test_bool_ops.c`: full truth tables of `&&` and `||`, `!` (simple, double,
  on comparisons), `&&`/`||` precedence.
- `test_relational.c`: every relational/equality operator on the three cases
  `<`, `==`, `>`, plus negative numbers and comparisons of booleans.
- `test_nested_if.c`: if without else (taken / not taken), nested if/else,
  else-if chains, boolean variable as condition.
- `test_nested_while.c`: nested loops, loop never executed, if inside a loop,
  compound condition.
- `test_many_temps.c`: more temporaries than registers: skipped by the naive
  allocator, must succeed with all-in-mem.

`make test-lab4` passes all tests, with 100% coverage of
`MiniCCodeGen3AVisitor.py` and `AllInMemAllocator.py`.

# Design choices

- Booleans are represented as 0 / 1, so `&&` and `||` are bitwise `and` / `or`
  (no short-circuit is needed since expressions have no side effects).
- Boolean `not`: `!x` is computed as `xori dest, x, 1` (flips 0 <-> 1). A
  bitwise `not` would give -1 / -2, which is why it can't be used.
- Relational / equality operators: `dest = 0`, then a conditional jump with
  the *negated* condition over `dest = 1`.
- Division / modulo: a `beq divisor, zero, <div_by_zero label>` is emitted
  before every `div` / `rem`.
- Unary minus: `sub dest, zero, x`.
- All-in-mem allocator: destination always in `s3`, sources in `s1` then
  `s2`; only temporaries actually read are loaded and only the written one is
  stored (using `is_read_only()`), so no useless `ld` / `sd`.

Manual completion of Listing 4.1 (temp_1 at -16, temp_3 at -32, temp_4 at -40):

```
# li temp_3, 12
li s2, 12
sd s2, -32(fp)
# add temp_4, temp_3, temp_1
ld s1, -32(fp)
ld s2, -16(fp)
add s3, s1, s2
sd s3, -40(fp)
```

# Known bugs

None known. `float` and `string` are rejected with `MiniCUnsupportedError`
as required.

# Checklists

A check ([X]) means that the feature is implemented 
and *tested* with appropriate test cases.

## Code generation

- [X] Number Atom
- [X] Boolean Atom
- [X] Id Atom
- [X] Additive expression
- [X] Multiplicative expression
- [X] UnaryMinus expression
- [X] Or expression
- [X] And expression
- [X] Equality expression
- [X] Relational expression (! many cases -> many tests)
- [X] Not expression

## Statements

- [X] Prog, assignements
- [X] While
- [X] Cond Block
- [X] If
- [X] Nested ifs
- [X] Nested whiles

## Allocation

- [X] Naive allocation
- [X] All in memory allocation
- [X] Massive tests of memory allocation
