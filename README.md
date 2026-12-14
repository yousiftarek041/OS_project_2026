# OS_project_2026

Shell scripting lab work for the Operating Systems course (KSIU).
Each folder holds the scripts written by one student.

## Contents

| Folder | Files | Topic |
| --- | --- | --- |
| `Youssef/` | `script1.sh` | File management: creating folders and files, copying, moving, renaming, printing relative and absolute paths |
| `Youssef/` | `script2.sh` | Text search and pipes: `find`, `grep`, `sort`, `uniq`, building a report file |
| `Abdelaziz/` | `script3.sh` | File permissions (`chmod`) and user information (`whoami`, `id`, `groups`) |
| `Kareem/` | `script4.sh` | System information report written to a file and printed |
| `Kareem/` | `script6.sh` | Menu program: word search inside files, system report, sorting text, copying, moving and deleting files |

`book.txt` is the sample text used by the search examples
(Alice's Adventures in Wonderland, from Project Gutenberg). It appears both in
the repository root and inside `Kareem/`.

## Requirements

- Bash, plus the standard coreutils (`find`, `grep`, `sort`, `uniq`, `wc`, `head`, `tail`, `chmod`, `df`, `free`, `ps`)
- Nothing needs to be installed beyond these tools. Every script in this
  repository is a shell script.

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
sort the lines of a text file, and copy, move or delete a file.

## Generated files

Some files here are produced by the scripts themselves and can be deleted and
recreated at any time: `report.txt`, `names.txt`, `Folder1/` (from
`script2.sh`), `folder_test/` (from `script3.sh`) and `Kareem/system_report.txt`
(from `script4.sh`).
