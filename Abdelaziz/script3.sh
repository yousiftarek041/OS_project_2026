#!/bin/bash

path=$(pwd)
echo "=========== Script #3============"


#1
dir="$path/folder_test"

if [ -d "$dir" ]; then
	echo "directory already exists."
else
	mkdir -p "$dir"
	echo "directory created"
fi

#2
touch "$dir/file1.txt"
echo "this is a test file2." > "$dir/file2.txt"

#3
echo "enter permissions for file1 : "
read perm1

echo "enter permissions for file2 : "
read perm2

#4
if [[ "$perm1" =~ ^[0-7]{3}$ ]] && [[ "$perm2" =~ ^[0-7]{3}$ ]]; then
	chmod "$perm1" "$dir/file1.txt"
	chmod "$perm2" "$dir/file2.txt"

	echo "permission set successfuly"

else
	echo "invalid permissions! use 3 digits from 0 to 7"
fi

#5
echo "=======================file permissins ====================="
ls -l "$dir"


#6
echo "do you want to display user information ? (yes/no) : "
read choice

if [ "$choice" = "yes" ]; then

	echo "current user : "
	whoami
	echo "user id : "
	id
	echo "groups : "
	groups
else
	echo "ok"
fi

#7
echo "Do you want to display system users? (yes/no) : "
read answer

if [ "$answer" = "yes" ] ; then
	cat /etc/passwd
else
	echo "skipped"
fi

echo "=============== script finished ==============="

