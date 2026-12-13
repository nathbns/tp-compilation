# MiniC Compiler 
LAB4 (simple code generation), MIF08 / CAP 2022-23

# Authors

Robert Barsan, Nathan Ben Soussan

# Contents

Le visiteur `CodeGen/MiniCCodeGen3AVisitor.py` parcourt l'arbre et produit du code RISC-V à 3 adresses avec des temporaires. Chaque variable a son temporaire, rangé dans `_symbol_table`, et chaque expression renvoie le temporaire qui contient sa valeur.

Ensuite un allocateur remplace les temporaires. L'allocateur naïf (`Lib/Allocator.py`, fourni) met chaque temporaire dans un registre et s'arrête quand il n'y a plus assez de registres. L'allocateur all-in-mem (`CodeGen/AllInMemAllocator.py`) met chaque temporaire dans une case de la pile et réécrit chaque instruction avec des `ld` et des `sd`.

Le dossier `libasm/` contient la bibliothèque utilisée par le code généré (affichage, exit...).

# Test design 

On a mis nos tests dans `CodeGen/tests/students/`.

On a testé les calculs (`*`, `/`, `%`, moins unaire, nombres négatifs, priorités et parenthèses), les opérateurs `&&`, `||` et `!` avec tous les cas, et tous les opérateurs de comparaison. On a aussi testé les if avec et sans else, les if imbriqués, les while imbriqués et un while qui ne s'exécute jamais.

Les tests de division et de modulo par 0 (`test_div0.c`, `test_mod0.c`, `test_div0_var.c`) ont SKIP TEST EXPECTED et EXECCODE 1, parce que gcc ne donne pas le même résultat.

`test_many_temps.c` utilise plus de temporaires qu'il n'y a de registres : il est ignoré par l'allocateur naïf et doit marcher avec all-in-mem.

Avec `make test-lab4` tous les tests passent, et la couverture est de 100 % sur `MiniCCodeGen3AVisitor.py` et `AllInMemAllocator.py`.

# Design choices

Les booléens valent 0 ou 1. Du coup `&&` et `||` sont faits avec `and` et `or` bit à bit (pas besoin de court-circuit car les expressions n'ont pas d'effet de bord).

Pour le not, on fait `xori dest, x, 1`, ce qui échange 0 et 1. On ne peut pas utiliser le `not` bit à bit car il donne -1 ou -2.

Pour les comparaisons, on met 0 dans le résultat, on saute à la fin si la condition est fausse, sinon on met 1.

Avant chaque `div` et `rem`, on ajoute un `beq` vers le label de division par 0 quand le diviseur vaut 0.

Le moins unaire est fait avec `sub dest, zero, x`.

Dans l'allocateur all-in-mem, le résultat est calculé dans `s3` puis rangé en mémoire, et les opérandes sont chargés dans `s1` puis `s2`. On charge seulement les temporaires lus et on range seulement celui qui est écrit (avec `is_read_only()`), donc il n'y a pas de `ld` ou de `sd` en trop.

On n'a pas fait d'extension.

Listing 4.1 complété à la main (temp_1 en -16, temp_3 en -32, temp_4 en -40) :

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

Pas de bug connu, tous les tests passent. Les float et les string sont refusés avec `MiniCUnsupportedError`, comme demandé.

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

