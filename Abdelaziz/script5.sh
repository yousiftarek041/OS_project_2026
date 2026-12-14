#!/bin/bash


echo "====================Script #5 ===================="

path=$(pwd)
src="$path/folder_test"
backup_dir="$path/backups"
restore_dir="$path/restored"
backup_name="backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"

#2 check that the source folder exists
if [ ! -d "$src" ]; then
	echo "error: source directory '$src' does not exist"
	exit 1
fi

#3

mkdir -p "$backup_dir"
tar -czf "$backup_dir/$backup_name" -C "$path" "folder_test"

if [ $? -eq 0 ]; then
	echo "backup created successfully : $backup_dir/$backup_name"

else
	echo "backup failed!"
	exit 1
fi

#4
echo "=========================== available backups ======================"
ls -l "$backup_dir"


#5
echo  "do  you want to restore files from a backup ? (yes/no) : "
read choice

if [ "$choice" = "yes" ]; then
	echo "enter backup file name (example : $backup_name) : "
	read chosen

	if [ ! -f "$backup_dir/$chosen" ]; then
		echo "backup file not found"
		exit 1
	fi

	echo "file inside this backup : "
	tar -tzf "$backup_dir/$chosen"

	echo "enter the file path to restore (example : folder_test/file1.txt) : "
	read file

	mkdir -p "$restore_dir"
	tar -xzf "$backup_dir/$chosen" -C "$restore_dir" "$file"

	if [ $? -eq 0 ]; then
		echo "restore succssful -> $restore_dir/$file"
	else
		echo "restore failed, chek the file path."
	fi
else
	echo "restore skipped"
fi

echo "=========================== script finished ==========================="

