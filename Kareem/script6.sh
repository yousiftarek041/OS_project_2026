#!/bin/bash

set -u

base_dir="${1:-.}"
file_name="${2:-book.txt}"



search_file_word() {
    read -p "Enter file name: " filename
    read -p "Enter word to search: " word

    if [ -z "$filename" ] || [ -z "$word" ]; then
        echo "Error: Empty input."
        return 1
    fi

    result=$(find "$base_dir" -type f -name "$filename" -print -quit)

    if [ -n "$result" ]; then
        echo "File found: $result"

        echo "--- Search Results ---"
        grep -in "$word" "$result"

        if [ $? -eq 0 ]; then
            echo "Word found successfully."
        else
            echo "Word not found."
        fi
    else
        echo "File not found!"
    fi
}


system_report() {
    local report_file="$base_dir/system_report.txt"

    if [ -e "$report_file" ]; then
        read -p "Report already exists. Overwrite? (y/n): " answer

        if [ "$answer" != "y" ] && [ "$answer" != "Y" ]; then
            echo "Operation cancelled."
            return 0
        fi
    fi

    {
        echo "========== SYSTEM INFORMATION REPORT =========="

        echo -e "\n--- Current User ---"
        whoami

        echo -e "\n--- Current Date and Time ---"
        date

        echo -e "\n--- Hostname ---"
        hostname

        echo -e "\n--- Current Directory ---"
        pwd

        echo -e "\n--- Disk Usage ---"
        df -h

        echo -e "\n--- Memory Usage ---"
        free -h

        echo -e "\n--- Running Processes ---"
        ps aux

 	       echo -e "\n========== END OF REPORT =========="
    } > "$report_file"

    if [ $? -eq 0 ]; then
        echo "System report created successfully!"
    else
        echo "Error: Failed to create system report."
    fi
}





sort_txt() {
    read -p "Enter file name: " filename

    if [ -z "$filename" ]; then
        echo "Error: Empty file name."
        return 1
    fi

    if [ ! -f "$base_dir/$filename" ]; then
        echo "Error: File does not exist."
        return 1
    fi

    echo "--- Sorted Lines ---"
    sort "$base_dir/$filename"

    echo "--- Unique Lines ---"
    sort "$base_dir/$filename" | uniq

    echo "--- Number of Lines ---"
    wc -l "$base_dir/$filename"
}





copy_file() {

    read -p "File to copy (name): " src
    read -p "Destination name: " dst

    if [ -z "$src" ] || [ -z "$dst" ]; then
        echo "Error: empty input."
        return 1
    fi

    if [ ! -f "$base_dir/$src" ]; then
        echo "Error: $src does not exist."
        return 1
    fi

    if [ -e "$base_dir/$dst" ]; then
        read -p "$dst already exists. Overwrite? (y/n): " answer
        if [ "$answer" != "y" ] && [ "$answer" != "Y" ]; then
            echo "Cancelled."
            return 0
        fi
    fi

    cp "$base_dir/$src" "$base_dir/$dst"
    if [ $? -eq 0 ]; then
        echo "Copied successfully."
    else
        echo "Copy failed."
    fi
}







move_file() {
    read -p "File to move (name): " src
    read -p "Destination name: " dst

    if [ -z "$src" ] || [ -z "$dst" ]; then
        echo "Error: Empty input."
        return 1
    fi

    if [ ! -f "$base_dir/$src" ]; then
        echo "Error: $src does not exist."
        return 1
    fi

    if [ -e "$base_dir/$dst" ]; then
        read -p "$dst already exists. Overwrite? (y/n): " answer

        if [ "$answer" != "y" ] && [ "$answer" != "Y" ]; then
            echo "Cancelled."
            return 0
        fi
    fi

    mv "$base_dir/$src" "$base_dir/$dst"

    if [ $? -eq 0 ]; then
        echo "Moved successfully."
    else
        echo "Move failed."
    fi
}










delete_file() {
    read -p "Enter file name to delete: " filename

    if [ -z "$filename" ]; then
        echo "Error: Empty input."
        return 1
    fi

    if [ ! -f "$base_dir/$filename" ]; then
        echo "Error: File does not exist."
        return 1
    fi

    read -p "Are you sure you want to delete $filename? (y/n): " answer

    if [ "$answer" != "y" ] && [ "$answer" != "Y" ]; then
        echo "Deletion cancelled."
        return 0
    fi

    rm "$base_dir/$filename"

    if [ $? -eq 0 ]; then
        echo "File deleted successfully."
    else
        echo "Delete failed."
    fi
}



















while true

do
	echo -e "Choose an option:\n1. Search for a file and word\n2. Generate System Information Report\n3. Sort and process text files\n4. Copy a file\n5. Move a file\n6. Delete a file\n7. Exit"

	read -p "enter choise: " i

	case $i in

		1)
			search_file_word ;;
		2)
			system_report ;;
		3)
			sort_txt ;;
		4)
			copy_file ;;
		5)
			move_file ;;
		6)
			delete_file ;;
		7)
			echo "Exit"
			break
			;;

		*)
			echo "Invalid options" ;;
	esac
done


# Git diff testing
# Feature branch testing
# Conflict version from main
# Conflict version from conflict branch
