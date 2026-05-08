#!/bin/bash

FILE="tasks.csv"

# make file if not exist
if [ ! -f "$FILE" ];
then	
    echo "ID,Title,Status,Date" > "$FILE"
fi    

#Get next id
get_next_id(){
	tail -n +2 "$FILE" | wc -l
}

#Add task
add_task(){
	read -p "Enter task title: " title
	read -p "Enter due date (YYYY-MM-DD): " date
	
	if [[ -z "$title" ]]; then
        echo "Title cannot be empty"
        return
        fi

        id=$(get_next_id)
        id=$((id + 1))

        echo "$id,$title,Pending,$date" >> "$FILE"
        echo "Task added successfully!"
}
#View task
view_task() {
    echo "----------------------------------------"
    echo "ID | Title | Status | Date"
    echo "----------------------------------------"

    tail -n +2 "$FILE" | while IFS=',' read -r id title status date; do
        echo "$id | $title | $status | $date"
    done

    echo "----------------------------------------"

}


# Edit Task
edit_task() {
    view_task
    read -p "Enter Task ID to edit: " id

    if ! grep -q "^$id," "$FILE"; then
        echo "Task not found!"
        return
    fi

    read -p "New title: " new_title
    read -p "New date: " new_date

    awk -F',' -v id="$id" -v t="$new_title" -v d="$new_date" '
    BEGIN {OFS=","}
    $1 == id {$2=t; $4=d}
    {print}
    ' "$FILE" > temp && mv temp "$FILE"

    echo "Task updated!"
}

delete_task() {
    view_task
    read -p "Enter Task ID to delete: " id

    if ! grep -q "^$id," "$FILE"; then
        echo "Task not found!"
        return
    fi

    grep -v "^$id," "$FILE" > temp && mv temp "$FILE"
    echo "Task deleted!"
}

# Mark as completed

complete_task() {
    view_task
    read -p "Enter Task ID to mark completed: " id

    if ! grep -q "^$id," "$FILE"; then
        echo "Task not found!"
        return
    fi

    awk -F',' -v id="$id" '
    BEGIN {OFS=","}
    $1 == id {$3="Completed"}
    {print}
    ' "$FILE" > temp && mv temp "$FILE"

    echo "Task marked as completed!"
}


# Load tasks into array

load_toArray () {
    tasks=()
    while IFS= read -r line; do
        tasks+=("$line")
    done < <(tail -n +2 "$FILE")

    echo "Loaded ${#tasks[@]} tasks into array"
}


#Menu
menu(){
echo "=====To-Do-List====="
echo "1- Add task"
echo "2- View task"
echo "3- Edit task"
echo "4- Delete task"
echo "5- Mark as completed"
echo "6- Load into Array"
echo "7- Exit"
echo "====================="
}
while true;
do
	menu
	read -p "Choose option: " choice
	case $choice in
	1) add_task ;;
	2) view_task ;;
	3) edit_task ;;
	4) delete_task ;;
	5) complete_task ;;
	6) load_toArray ;;
	7) echo "Goodbye "; exit ;;
	*) echo "Invalid Input" ;;
	esac
done
