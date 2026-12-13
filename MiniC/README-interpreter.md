# MiniC interpreter and typechecker

MIF08 / CAP / CS444 2024-25

# Authors

Nathan BEN SOUSSAN
Robert BARSAN

# Howto

`make test-interpret FILTER='TypingAndInterpret/tests/provided/examples/test_print_int.c'` for a single run

`make test` to test all the files in `*/tests/*` according to `EXPECTED` results.

You can select the files you want to test by using `make test FILTER='TypingAndInterpret/**/*bad*.c'` (`**` means
"any number of possibly nested directories").

# Test design 

On a mis nos tests dans `TypingAndInterpret/tests/students/`.

Les fichiers `test_*.c` sont des programmes corrects, on vérifie ce qu'ils affichent. On a testé les calculs sur les int (avec / et % sur des nombres négatifs, comme en C), les float, les bool, les comparaisons, la concaténation de string, les if et else, les while et les valeurs par défaut des variables. On a aussi testé la division et le modulo par 0.

Les fichiers `bad_*.c` sont des programmes que le typeur doit refuser. On a fait un test pour chaque erreur qui n'était pas déjà dans les tests fournis. Il y a aussi un test avec une erreur de syntaxe (un ; oublié).

Certains tests ont SKIP TEST EXPECTED parce que le C ne donne pas le même résultat que MiniC (string, div par 0, variables non init, affichage des float).

# Design choices

Pour l'interpréteur, on garde la valeur des variables dans un dictionnaire. Chaque variable est initialisée quand elle est déclarée (0, 0.0, false ou "").

En Python // arrondit vers le bas, alors qu'en C la division arrondit vers 0. On fait donc la division sur les valeurs absolues et on remet le signe après. Pareil pour le modulo, qui prend le signe du premier nombre comme en C. Une division ou un modulo par 0 affiche: Division by 0.

Pour le typeur, on garde le type de chaque variable dans un dictionnaire et chaque expression renvoie son type. On vérifie les règles du sujet: les deux côtés d'une opération doivent avoir le même type, % marche seulement sur les int, + marche aussi sur les string, les conditions des if et while doivent être des bool.

# Known bugs

Pas de bug connu, tous les tests passent. On n'a pas fait d'extension.
