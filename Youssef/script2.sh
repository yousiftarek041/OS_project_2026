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

	echo "the ${folder1} exist"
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

result=$(find "$(pwd)" -type f -name "$filename" -print -quit)

if [ -n "$result" ]; then
    echo "File found:"
    echo "$result"
else
    echo "File not found!"
fi






read -p "Enter file name: " filename
read -p "Enter word to search: " word

result=$(find "$(pwd)" -type f -name "$filename" -print -quit)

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

result=$(find .. -type f -name "book.txt" -print -quit)

if [ -n "$result" ]; then
    echo "File found:"
    echo "$result"

    echo "--- Search Results ---"

	grep -in "Alice" "$result"

	echo -e  "\n \n \n \n \n \n Number of lines for book \n  "

	 wc -l "$result"

	echo -e  "\n \n \n \n \n \nfirst ten lines \n  "

	head "$result"

	echo -e  "\n \n \n \n \n \nlast ten lines\n  "

	tail "$result"



else
    echo "File not found!"
fi

#----------------------------SORT---------------------------#
cat << EOF > names.txt
Youssef
Ahmed
Mohamed
Ali
Ahmed
Ziad
Mohamed
Omar
Ali
Youssef
Hassan
Ahmed
EOF


echo "----------------------------------------before  sort--------------------------------------------------"

cat names.txt


echo -e "\n\n\n\-----------------------------after sort-----------------------------------------------------"

grep -oE '[[:alpha:]]+' "names.txt" | sort | uniq -c




echo -e "\n\n--- Most Repeated Words ---"

grep -oE '[[:alpha:]]+' "$result" | sort | uniq -c | sort -nr | head -n 10



echo -e "\n\n--- Number of Matching Lines ---"

grep -ic "$word" "$result"






{
    echo "===== BOOK SEARCH REPORT ====="

    echo "Search Word: $word"

    echo -e "\n--- Search Results ---"
    grep -in "$word" "$result"

    echo -e "\n--- Matching Lines Count ---"
    grep -ic "$word" "$result"

    echo -e "\n--- Total Book Lines ---"
    wc -l "$result"

    echo -e "\n--- First 10 Lines ---"
    head "$result"

    echo -e "\n--- Last 10 Lines ---"
    tail "$result"

    echo -e "\n--- Sorted Unique Words (First 20) ---"
    grep -oE '[[:alpha:]]+' "$result" | sort | uniq | head -n 20

    echo -e "\n--- Top 10 Most Repeated Words ---"
    grep -oE '[[:alpha:]]+' "$result" | sort | uniq -c | sort -nr | head -n 10

} > report.txt



echo -e "report.txt created\n\n\n\n\n\n"



cat report.txt









