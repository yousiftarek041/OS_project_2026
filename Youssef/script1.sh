#!/bin/bash
echo "-------------------File Mangement----------"
path=$(pwd)
# 1
Big_folder="${path}/file_mangement"

first="${Big_folder}/object1"
second="${Big_folder}/object2"
third="${Big_folder}/object3"
# 2
if [ -d "$Big_folder" ];then

	echo "Main Directory already exist"
else
	mkdir -p "$Big_folder"

	echo "Main directory created"
fi
# 3

if [ -d "$first" ];then

	echo "Main Directory already exist"
else
	mkdir -p "$first"

	echo "Main directory created"
fi


if [ -d "$second" ];then

	echo "Main Directory already exist"
else
	mkdir -p "$second"

	echo "Main directory created"
fi



if [ -d "$third" ];then

	echo "Main Directory already exist"
else
	mkdir -p "$third"

	echo "Main directory created"
fi

# 4


if [ -f "$first/file1.txt" ]; then

	echo "file1.txt already exist"

else
	echo "this is the first file" > "$first/file1.txt"

fi



if [ -f "$first/file2.txt" ]; then

	echo "file2.txt already exist"

else
	touch "${first}/file2.txt"

fi

echo "Test file created"


#5
cp "$first/file1.txt" "$second/"

echo "File copied successfully."

#6
mv "$first/file2.txt" "$third/"

echo "file moved Successfuly."

#7
mv "$second/file1.txt" "$second/renamed_file.txt"
echo "file renamed seccessfuly."


#8
echo "==========  Directory Structure  =========="
ls -R "$Big_folder"
echo ""
echo ""
echo ""
echo ""
#9
echo "============  Paths  ============"

echo "Relative path : ./$Big_folder"
echo ""
echo "Absolute path : $(realpath "$Big_folder")"
echo ""
echo ""

#10 (testing)
cp "$first/file1.txt" "$second/ayhaga1.txt"
echo "File copied successfully."

cp "$first/file1.txt" "$second/ayhaga2.txt"
echo "File copied successfully."

cp "$first/file1.txt" "$third/ayhaga3.txt"
echo "File copied successfully."

#10.2
rm -i "$second/ayhaga1.txt"
rm -f "$second/ayhaga2.txt"
echo "test files deleted successfuly"

#11
echo "============ final directory structure ============"
ls -R "$Big_folder"

echo "============= script finished ============"

