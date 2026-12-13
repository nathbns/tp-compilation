# MiniC Compiler
LAB5 (smart code generation), MIF08 / CAP 2022-23

# Authors

Robert Barsan, Nathan Ben Soussan

# Contents

Le code à 3 adresses du TP4 est transformé en CFG par `CodeGen/BuildCFG.py`, puis remis en code linéaire par `CodeGen/LinearizeCFG.py` (fournis).

Dans `RegAlloc/LivenessDataFlow.py`, on a écrit `set_gen_kill_in_block`, qui calcule les ensembles gen et kill de chaque bloc. Le point fixe fourni calcule ensuite les temporaires vivants en entrée et en sortie des blocs et des instructions.

Dans `RegAlloc/SmartAllocator.py`, on a écrit `build_interference_graph` (graphe d'interférence), `smart_alloc` (allocation à partir de la coloration du graphe) et `replace` (réécriture des instructions).

# Howto

To compile and run a program:
```
$ python3 ./MiniCC.py --reg-alloc=smart CodeGen/tests/provided/step1/test00.c
Code will be generated in file CodeGen/tests/provided/step1/test00.s
$ riscv64-unknown-elf-gcc CodeGen/tests/provided/step1/test00.s libprint.s -o /tmp/a.out
$ spike pk /tmp/a.out
```

To launch the testsuite:
```
make test-smart
```

# Test design

On a mis nos tests dans `RegAlloc/tests/students/`. Ils sont lancés avec l'allocateur all-in-mem et l'allocateur smart. `make test-smart` lance aussi tous les tests de `CodeGen/tests/` avec l'allocateur smart.

`test_spill.c` a 20 variables vivantes en même temps, donc plus que le nombre de registres : certains temporaires doivent aller sur la pile. On teste les chargements et les rangements de ces temporaires, aussi dans une division et un modulo.

`test_spill_loop.c` garde autant de variables vivantes dans un while avec un if/else et un `&&`. On teste les temporaires sur la pile dans les conditions, et la vivacité quand on revient au début de la boucle.

`test_liveness.c` teste une affectation morte (`x = 1` alors que `y` est vivante, l'exemple du sujet), une variable définie dans les deux branches d'un if, et une variable vivante pendant toute une boucle.

# Design choices

Pour gen et kill, on regarde seulement les temporaires. Pour chaque instruction du bloc, les temporaires lus qui ne sont pas déjà dans kill vont dans gen, puis les temporaires écrits vont dans kill. Comme ça, `addi temp1, temp1, 12` met bien temp1 dans gen.

Pour le graphe d'interférence, pour chaque instruction on met une arête entre tous les temporaires vivants après l'instruction, et entre le temporaire écrit par l'instruction et les autres temporaires vivants après.

Pour l'allocation, les couleurs de 0 à `len(GP_REGS)-1` donnent le registre `GP_REGS[couleur]`. Les autres couleurs ont chacune une case de pile (`fresh_offset()`), partagée par tous les temporaires de cette couleur.

Pour la réécriture, un temporaire dans un registre est juste remplacé par ce registre. Un temporaire sur la pile est chargé dans `s1` ou `s2` avant l'instruction s'il est lu. S'il est écrit, le résultat est calculé dans `s3` puis rangé après l'instruction.

# Known bugs

Pas de bug connu, tous les tests passent.
