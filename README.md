# Compilation (4MMCOMP)  at Ensimag :school: 

![logo](logos/logo_ensimag.png)

Student (public) files for academic year 2026-27

* Course, git, teaching staff: Laure Gonnord `Laure.Gonnord@grenoble-inp.fr`

## Cours :book: et TD :pencil:

Sur [MoodleGrenobleINP](https://moodle.grenoble-inp.fr/course/view.php?id=2863)


## TP :computer: 

* Il est interdit d'utiliser l'IA générative. 
* Les règles de TP sont sur le Moodle du cours.
* Les instructions de rendus sont sur le Moodle du cours.

* Énoncés en pdf sur Moodle -- le code fourni est dans ce git.

- TP1 : ANTLR prise en main + évaluateur (énoncé tp1)
- TP2 : typeur (énoncé tp2)
(répertoires  [TP1](TP01/) ANTLR et [MiniC](MiniC), sous répertoire [MiniC/TypingAndInterpret](MiniC/TypingAndInterpret)
- 3ième séance de TP : on fait Typeur/Evaluateur, et on résoud les pbs de tests.

# Installs

## Lex/Parse ANTLR : voir INSTALL_ANTLR.md

En cas de problème avec le ANTLR des salles de TP, vous pouvez revenir à la version installée dans la salle de TP (et mettez dans le readme).

## Python venv

dans le rép 
``` 
python -m venv compil
```
pour activer
```
source compil/bin/activate
```
et apres les installs ci dessous.

## Python

Si vous avez pip:
```
	python3 -m pip install --upgrade flake8 antlr4-python3-runtime==4.13.2 pytest pytest-cov pytest-xdist coverage iniconfig pygraphviz graphviz networkx
```

Et enfin, `pyright` de la distrib est trop vieux:
	- vous pouvez commenter les lignes pyright du Makefile
	ou 
     - You need to have a recent version of nodejs and npm installed (`apt install npm` on Ubuntu 21.04, but the one provided with 20.04 is too old, otherwise install the tarball from https://nodejs.org/en/). Then, just type:
`sudo npm install -g pyright`


## Compilation et simu (RISCV) 
Paquets:
`gcc-riscv64-unknown-elf`
`qemu-system-riscv`
(et leurs dépendances)

faire `make` dans le répertoire `testqemu/` 
pour vérifier les installations.

Chez moi ça fait tout ça: 
```
riscv64-unknown-elf-gcc -g -mcmodel=medany -c test_print2.c -o test_print2.o
make -C ./libasm
make[1] : on entre dans le répertoire « /home/danthola/Documents/VCS/Teaching/4mmcomp-2627/testqemu/libasm »
riscv64-unknown-elf-gcc -g -mcmodel=medany -c crt0.s -o crt0.o
riscv64-unknown-elf-gcc -g -mcmodel=medany -c exit.s -o exit.o
riscv64-unknown-elf-gcc -g -mcmodel=medany -c libprint.s -o libprint.o
riscv64-unknown-elf-gcc -g -mcmodel=medany -c printf.s -o printf.o
riscv64-unknown-elf-gcc -g -mcmodel=medany -c string.s -o string.o
riscv64-unknown-elf-gcc -g -mcmodel=medany -c tinyalloc.s -o tinyalloc.o
riscv64-unknown-elf-ar rcs libasm.a crt0.o exit.o libprint.o printf.o string.o tinyalloc.o
make[1] : on quitte le répertoire « /home/danthola/Documents/VCS/Teaching/4mmcomp-2627/testqemu/libasm »
riscv64-unknown-elf-ld -T ./libasm/ilm.ld -L./libasm -o test_print2.riscv test_print2.o -u _start --whole-archive -lasm 
riscv64-unknown-elf-ld: warning: test_print2.riscv has a LOAD segment with RWX permissions
```
ie compile une bibliothèque, puis le programme, puis édition de lien. 

Et enfin l'exec du programme
```
qemu-system-riscv64 -machine virt -nographic -bios none -kernel test_print2.risc
91
42
1
coucou
```
