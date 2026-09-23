Démo de la génération d'un analyseur lex/synt pour le langage L(a^nb^n).
Équipe pédagogique compil-lyon.

- suppose une distribution ANTLR + backend java installée dans le _classpath_ Java
- l'option -tree permet d'afficher l'arbre de dérivation de la chaîne parsée sius forme textuelle
remplacer -tree par -gui permet d'afficher un dessin 


```
>antlr4 *.g4
>javac *.java
>java org.antlr.v4.gui.TestRig AnBn prog -tree
aabb

rule S applied
rule S applied
(prog (s a (s a s b) b) <EOF>)

```
