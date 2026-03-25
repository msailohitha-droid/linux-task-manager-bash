#!/bin/bash

file="tasks.txt"

touch "$file"

while true
do
	echo "1. Add Task"
	echo "2. View Tasks"
	echo "3. Exit"
	read -p "Enter Choice: " ch
	echo ""

	if [ $ch -eq 1 ]
	then
		read -p "Enter task: " task
		echo "$task">>$file
		echo "Task added!"
		echo ""

	elif [ $ch -eq 2 ]
	then
		echo "Your Tasks:"
		cat $file
		echo ""

	elif [ $ch -eq 3 ]
	then
		echo "Exiting..."
		break
		echo ""

	else
		echo "Invalid Choice"
		echo ""
	fi
done


