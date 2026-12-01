#!/bin/bash

# Linux Task Manager using Bash Shell Scripting
# Stores tasks in tasks.txt in the current working directory.

file="tasks.txt"
touch "$file"

while true
do
    echo "========== LINUX TASK MANAGER =========="
    echo "1. Add Task"
    echo "2. View Tasks"
    echo "3. Delete Task"
    echo "4. Exit"
    read -r -p "Enter Choice: " ch
    echo ""

    case "$ch" in
        1)
            read -r -p "Enter task: " task
            if [[ -z "$task" ]]; then
                echo "Task cannot be empty."
            else
                printf '%s\n' "$task" >> "$file"
                echo "Task added!"
            fi
            echo ""
            ;;
        2)
            echo "Your Tasks:"
            if [[ ! -s "$file" ]]; then
                echo "No tasks found."
            else
                nl -ba "$file"
            fi
            echo ""
            ;;
        3)
            if [[ ! -s "$file" ]]; then
                echo "No tasks available to delete."
            else
                echo "Your Tasks:"
                nl -ba "$file"
                read -r -p "Enter the task number to delete: " task_no

                if [[ "$task_no" =~ ^[0-9]+$ ]] &&
                   (( task_no >= 1 && task_no <= $(wc -l < "$file") )); then
                    sed -i "${task_no}d" "$file"
                    echo "Task deleted successfully."
                else
                    echo "Invalid task number."
                fi
            fi
            echo ""
            ;;
        4)
            echo "Exiting..."
            break
            ;;
        *)
            echo "Invalid Choice. Please enter 1, 2, 3, or 4."
            echo ""
            ;;
    esac
done
