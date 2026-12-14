# OS_project_2026

Shell scripting lab work for the Operating Systems course (KSIU).
Each folder holds the scripts written by one student.

## Contents

| Folder | Files | Topic |
| --- | --- | --- |
| `Youssef/` | `script1.sh` | File management: creating folders and files, copying, moving, renaming, printing relative and absolute paths |
| `Youssef/` | `script2.sh` | Text search and pipes: `find`, `grep`, `sort`, `uniq`, building a report file |
| `Abdelaziz/` | `script3.sh` | File permissions (`chmod`) and user information (`whoami`, `id`, `groups`) |
| `Karim/` | `calculator.py`, `calculator.cpp`, `Calculator.java` | A command-line calculator written in three languages |

`book.txt` in the repository root is the sample text used by `script2.sh`
(Alice's Adventures in Wonderland, from Project Gutenberg).

## Requirements

- Bash, plus the standard coreutils (`find`, `grep`, `sort`, `uniq`, `wc`, `head`, `tail`, `chmod`)
- Python 3
- A C++ compiler (`g++`)
- A Java Development Kit (`javac` and `java`), version 8 or newer

Nothing needs to be installed beyond these tools.

## How to run

Run each script from inside its own folder, because the scripts use paths
relative to the current directory.

### Youssef/script1.sh

```bash
cd Youssef
bash script1.sh
```

Creates a `file_mangement/` folder with `object1`, `object2` and `object3`,
then writes, copies, moves and renames files inside it, and prints the result
with `ls -R`. It ends with `rm -i`, so it asks before deleting.

### Youssef/script2.sh

```bash
cd Youssef
bash script2.sh
```

Interactive: it asks for two folder names, a file name and a word, then
searches with `find` and `grep`, counts words with `sort | uniq -c`,
and writes the result to `report.txt`.

### Abdelaziz/script3.sh

```bash
cd Abdelaziz
bash script3.sh
```

Creates `folder_test/`, then asks for two permission codes such as `755` and
`644`. Each code is checked with a regular expression before `chmod` is
applied. At the end it optionally prints `whoami`, `id`, `groups` and
`/etc/passwd`.

### Karim/calculator

Python:

```bash
cd Karim
python3 calculator.py
```

C++:

```bash
cd Karim
g++ -std=c++17 -Wall -Wextra calculator.cpp -o calculator
./calculator
```

Java (the file name must match the class name, including the capital C):

```bash
cd Karim
javac Calculator.java
java Calculator
```

All three versions work the same way:

- `1` addition, `2` subtraction, `3` multiplication, `4` division,
  `5` remainder, `6` power, `0` exit.
- The two operands are read and validated: anything that is not a number is
  rejected and asked for again.
- Division and remainder by zero are refused instead of crashing the program.
- Decimal numbers are supported, and whole results are printed without a
  trailing `.0` (for example `2.5 * 4 = 10`).

Example session:

```
Choose an operation: 3
First number : 2.5
Second number: 4
2.5 * 4 = 10
```

## Generated files

Some files in this repository are produced by the scripts themselves
(`report.txt`, `names.txt`, `Folder1/`, `folder_test/`, and the compiled
`calculator` and `Calculator.class`). They can be deleted and recreated by
running the scripts again.
