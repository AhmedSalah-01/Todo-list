#!/bin/bash

FILE="tasks.csv"
# make file if not exist
if [ ! -f "$FILE" ];
then	
    echo "ID,Title,Status,Date" > "$FILE"
fi    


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
