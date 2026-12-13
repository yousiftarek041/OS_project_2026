#!/bin/bash

path=$(pwd)

#sampel folder

echo "Enter the name of the firs folder"

read folder1

echo "Enter the name of the second folder"

read folder2


folder1="${path}/${folder1}"

folder2="${path}/${folder2}"

if [ -d "$folder1" ] ; then

	echo "the ${folder} exist"
else

	mkdir -p "$folder1"
	echo "the ${folder1}  created"
fi





if [ -d "$folder2" ] ; then

	echo "the ${folder2} exist"
else

	mkdir -p "$folder2"

	echo "the ${folder2}  created"
fi



#_____________________________________sampel files_________________________________________#



echo "os" > "$folder1/file1.txt"

echo "Neural" > "$folder1/file2.txt"

echo "Algorithm" > "$folder1/file3.txt"

echo "Optimization" > "$folder1/file4.txt"

echo "Data Mining" > "$folder1/file5.txt"


echo "---------------------------------------files created--------------------------------\n\n"

#------------------------------------------Find---------------------------------------#

find . -name "*.txt"


read -p "Enter file name: " filename

result=$(find "$(pwd)" -type f -name "$filename")

if [ -n "$result" ]; then
    echo "File found:"
    echo "$result"
else
    echo "File not found!"
fi






read -p "Enter file name: " filename
read -p "Enter word to search: " word

result=$(find "$(pwd)" -type f -name "$filename")

if [ -n "$result" ]; then
    echo "File found:"
    echo "$result"

    echo "--- Search Results ---"
    grep -i -n "$word" "$result"

else
    echo "File not found!"
fi

echo -e  "\n \n \n \n \n \n \n "

#-------------------------------------------Pipe-------------------------------------#

read -p "Enter word to search in Alice's Adventures in Wonderland: " word

result=$(find "$(pwd)" -type f -name "book.txt")

if [ -n "$result" ]; then
    echo "File found:"
    echo "$result"

    echo "--- Search Results ---"

	grep -in "Alice" book.txt

else
    echo "File not found!"
fi


echo -e  "\n \n \n \n \n \n Number of lines for book \n  "

   wc -l book.txt

echo -e  "\n \n \n \n \n \nfirst ten lines \n  "

head book.txt

echo -e  "\n \n \n \n \n \nlast ten lines\n  "

tail book.txt




















