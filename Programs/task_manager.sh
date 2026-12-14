
#!/bin/bash

tasks=()
count=0

while true
do
    echo ""
    echo "===== Task Manager ====="
    echo "1. Add Task"
    echo "2. View Tasks"
    echo "3. Delete Task"
    echo "4. Exit"

    read -p "Enter your choice: " choice

    if [ "$choice" -eq 1 ] 2>/dev/null; then

        read -p "Enter task name: " task

        tasks[count]="$task"
        ((count++))

        echo "Task added successfully!"

    elif [ "$choice" -eq 2 ] 2>/dev/null; then

        if [ "$count" -eq 0 ]; then
            echo "No tasks available."
        else
            for ((i=0; i<count; i++))
            do
                echo "$((i+1)). ${tasks[i]}"
            done
        fi

    elif [ "$choice" -eq 3 ] 2>/dev/null; then

        if [ "$count" -eq 0 ]; then
            echo "No tasks to delete."
            continue
        fi

        for ((i=0; i<count; i++))
        do
            echo "$((i+1)). ${tasks[i]}"
        done

        read -p "Enter task number to delete: " number

        if [[ "$number" =~ ^[0-9]+$ ]] && [ "$number" -ge 1 ] && [ "$number" -le "$count" ]; then

            for ((i=number-1; i<count-1; i++))
            do
                tasks[i]=${tasks[i+1]}
            done

            unset 'tasks[count-1]'
            ((count--))

            echo "Task deleted successfully!"

        else
            echo "Invalid task number."
        fi

    elif [ "$choice" -eq 4 ] 2>/dev/null; then

        echo "Goodbye!"
        break

    else
        echo "Invalid choice!"
    fi

done
