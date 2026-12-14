# OS_project_2026

Operating Systems course project (KSIU). It has three parts: the shell
scripting lab work, a small task manager written in several languages, and the
screenshots from the Git practice.

## Contents

| Folder | Files | Topic |
| --- | --- | --- |
| `Youssef/` | `script1.sh` | File management: creating folders and files, copying, moving, renaming, printing relative and absolute paths |
| `Youssef/` | `script2.sh` | Text search and pipes: `find`, `grep`, `sort`, `uniq`, building a report file |
| `Abdelaziz/` | `script3.sh` | File permissions (`chmod`) and user information (`whoami`, `id`, `groups`) |
| `Abdelaziz/` | `script5.sh` | Backup and restore: a `tar` archive of a folder, listing the backups, restoring one file from an archive |
| `Kareem/` | `script4.sh` | System information report written to a file and printed |
| `Kareem/` | `script6.sh` | Menu program: word search inside files, system report, sorting text, copying, moving and deleting files |
| `Programs/` | `task_manager.sh`, `task_manager.py`, `task_manager.c`, `task_manager.cpp`, `TaskManager.java` | The same small task manager (add, view and delete tasks) written in Bash, Python, C, C++ and Java |
| `Programs/` | `tracking_test.txt` | A short text file used to practise Git version tracking |
| `Screenshots/Git/` | `*.png` | Screenshots of the Git commands and their output from the branching and conflict practice |

`book.txt` is the sample text used by the search examples
(Alice's Adventures in Wonderland, from Project Gutenberg). It appears both in
the repository root and inside `Kareem/`.

`Youssef/Folder1/` and `Abdelaziz/folder_test/` are the small sample folders
the scripts create, kept in the repository as example output.

## Requirements

- Bash, plus the standard coreutils (`find`, `grep`, `sort`, `uniq`, `wc`, `head`, `tail`, `chmod`, `ls`, `cat`, `rm`, `df`, `free`, `ps`, `whoami`, `id`, `groups`)
- `tar` and `gzip` for `script5.sh`
- Only for `Programs/`: `gcc` for the C version, `g++` for the C++ version,
  `javac`/`java` for the Java version, `python3` for the Python version

Nothing needs to be installed for the shell scripts. Everything they use is
already on a normal Linux system.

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
and writes the result to `report.txt`. The book search looks for `book.txt`
in the parent folder (`find ..`), which is the repository root when the script
is run from `Youssef/`.

### Abdelaziz/script3.sh

```bash
cd Abdelaziz
bash script3.sh
```

Creates `folder_test/`, then asks for two permission codes such as `755` and
`644`. Each code is checked with a regular expression before `chmod` is
applied. At the end it optionally prints `whoami`, `id`, `groups` and
`/etc/passwd`.

### Abdelaziz/script5.sh

```bash
cd Abdelaziz
bash script5.sh
```

Run `script3.sh` first, because it needs the `folder_test/` folder. It packs
`folder_test/` into `backups/backup_<date>.tar.gz`, lists the available
backups, then optionally extracts one chosen file from a chosen archive into
`restored/`.

### Kareem/script4.sh

```bash
cd Kareem
bash script4.sh
```

Collects information about the machine (user, date, host, disk and memory
usage, running processes), writes it to `system_report.txt` and prints the
report.

### Kareem/script6.sh

```bash
cd Kareem
bash script6.sh
```

Shows a menu: search for a word inside a file, generate the system report,
sort the lines of a text file, and copy, move or delete a file. It takes an
optional base folder as the first argument (`bash script6.sh ..`) and works in
the current folder by default.

### Programs/

Each version is a menu with the same four options: add a task, view the tasks,
delete a task, exit. Run the one you need:

```bash
bash Programs/task_manager.sh
python3 Programs/task_manager.py
gcc Programs/task_manager.c -o task_manager && ./task_manager
g++ Programs/task_manager.cpp -o task_manager && ./task_manager
javac Programs/TaskManager.java && java -cp Programs TaskManager
```

## Generated files

Some files here are produced by the scripts themselves and can be deleted and
recreated at any time: `report.txt`, `names.txt`, `Folder1/` (from
`script2.sh`), `folder_test/` (from `script3.sh`), `backups/` and `restored/`
(from `script5.sh`) and `Kareem/system_report.txt` (from `script4.sh`).

`.gitignore` keeps the backup folders, the compiled `Programs/task_manager`
binary and `*.class` files out of the repository.
