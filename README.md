# Compiler Design Lab

**Author:** Anuruddha Saha

Programs from my **Compiler Design Lab** covering the first phase of a compiler, **lexical analysis**: reading source text and breaking it into tokens such as keywords, identifiers, numbers, operators and comments. The same tasks are done two ways: by hand in C, and with **Lex/Flex**, which generates the scanner from pattern rules.

## Contents

| Folder | What's inside |
|--------|---------------|
| [C-Labs](C-Labs/) | 6 lab programs that scan text character by character in plain C |
| [Lex-Programs](Lex-Programs/) | 7 Lex programs that do the same kind of scanning with regular-expression rules |

## C labs

| Lab | Program | What it does |
|-----|---------|--------------|
| 1 | [Lab1-Read-File-Count-Characters](C-Labs/Lab1-Read-File-Count-Characters.c) | Prints the contents of `test.txt` and counts its non-whitespace characters |
| 2 | [Lab2-Remove-Whitespace](C-Labs/Lab2-Remove-Whitespace.c) | Prints `test.txt` with all whitespace removed |
| 3 | [Lab3-Detect-Comment](C-Labs/Lab3-Detect-Comment.c) | Checks whether a line is a comment (starts with `//` or `/*`) |
| 4 | [Lab4-Validate-Identifier](C-Labs/Lab4-Validate-Identifier.c) | Checks whether a word is a valid C identifier (starts with a letter or `_`, then letters, digits or `_`) |
| 5 | [Lab5-Count-Operators](C-Labs/Lab5-Count-Operators.c) | Lists and counts the operators in an expression |
| 6 | [Lab6-Extract-Numbers](C-Labs/Lab6-Extract-Numbers.c) | Collects the digits found in a string |

Labs 1 and 2 read [test.txt](C-Labs/test.txt), which must be in the folder you run them from.

## Lex programs

| # | Program | What it does | Example |
|---|---------|--------------|---------|
| 0 | [Lex0-Count-Words](Lex-Programs/Lex0-Count-Words.l) | Counts the words in a line | `hello world foo` → `Total 3 words` |
| 1 | [Lex1-Vowels-Consonants](Lex-Programs/Lex1-Vowels-Consonants.l) | Counts vowels and consonants | `Programming` → `Vowels: 3, Consonants: 8` |
| 2 | [Lex2-Keywords-Identifiers-Numbers](Lex-Programs/Lex2-Keywords-Identifiers-Numbers.l) | Classifies each token as a C keyword, an identifier or a number | `int count = 10;` → `Keyword: int`, `Identifier: count`, `Number: 10` |
| 3 | [Lex3-Detect-Comment](Lex-Programs/Lex3-Detect-Comment.l) | Recognises `//` and `/* */` comments | `// hello` → `It is a comment` |
| 4 | [Lex4-Remove-Comments](Lex-Programs/Lex4-Remove-Comments.l) | Removes every comment from [input.c](Lex-Programs/input.c) and writes the result to `clean_program.c` | 4 comments removed |
| 5 | [Lex5-Count-Numbers](Lex-Programs/Lex5-Count-Numbers.l) | Counts positive, negative and fractional numbers | `12 -4 3.5 -0.25 +7` → `Positive: 2, Negative: 1, Fractions: 2` |
| 6 | [Lex6-Capitalized-Words](Lex-Programs/Lex6-Capitalized-Words.l) | Finds words that start with a capital letter and end with a lowercase letter | `Hello world ApPle Xyz` → 3 patterns |

## How to run

**C labs** (GCC, or [MSYS2](https://www.msys2.org/)/MinGW on Windows):

```bash
cd C-Labs
gcc Lab1-Read-File-Count-Characters.c -o lab1
./lab1
```

**Lex programs** need [Flex](https://github.com/westes/flex) (on Windows, *Flex for Windows* or `pacman -S flex` in MSYS2):

```bash
cd Lex-Programs
flex Lex2-Keywords-Identifiers-Numbers.l    # generates lex.yy.c
gcc lex.yy.c -o lex2
./lex2
```

Type a line and press Enter to see the result. Press `Ctrl+Z` then Enter on Windows (`Ctrl+D` on Linux/macOS) to finish. Run `Lex4-Remove-Comments` from the `Lex-Programs` folder so it can find `input.c`.

## Related

- [C](https://github.com/rwodh/C): the rest of my C programs
- More of my work: [github.com/rwodh](https://github.com/rwodh)
