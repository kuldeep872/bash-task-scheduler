#!/bin/bash
# ----------------------------------------
# Project: Bash Task Scheduler
# Author: Kuldeep Pal
# Description:
#   A simple task scheduler built using Bash.
#   Supports hourly, daily, and weekly scheduling.
#   Demonstrates Linux, Bash scripting, and cron concepts.
# ----------------------------------------
#!/bin/bash

TASK_FILE="tasks.db"

# Ensure task file exists
touch "$TASK_FILE"

show_menu() {
    echo "----------------------------"
    echo " Simple Bash Task Scheduler "
    echo "----------------------------"
    echo "1. Add Task"
    echo "2. List Tasks"
    echo "3. Remove Task"
    echo "4. Exit"
    echo "----------------------------"
}

add_task() {
    read -p "Enter command to schedule: " command
    read -p "Schedule type (hourly/daily/weekly): " schedule

    case $schedule in
        hourly)
            cron="0 * * * *"
            ;;
        daily)
            cron="0 0 * * *"
            ;;
        weekly)
            cron="0 0 * * 0"
            ;;
        *)
            echo "Invalid schedule type!"
            return
            ;;
    esac

    echo "$cron | $command" >> "$TASK_FILE"
    echo "Task added successfully!"
}

list_tasks() {
    if [[ ! -s "$TASK_FILE" ]]; then
        echo "No tasks scheduled."
        return
    fi

    echo "Scheduled Tasks:"
    nl -w2 -s'. ' "$TASK_FILE"
}

remove_task() {
    list_tasks
    read -p "Enter task number to remove: " task_no

    sed -i "${task_no}d" "$TASK_FILE"
    echo "Task removed."
}

while true; do
    show_menu
    read -p "Choose an option: " choice

    case $choice in
        1) add_task ;;
        2) list_tasks ;;
        3) remove_task ;;
        4) echo "Goodbye!"; exit ;;
        *) echo "Invalid choice!" ;;
    esac
done
