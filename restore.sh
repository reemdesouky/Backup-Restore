#! /bin/bash

######################
# YOUR CODE HERE VVVVV
get_current(){
	source=$1
	parent_destination=$2
	index=0
	backups=($(ls -d "$parent_destination"/* | sort))
	for backup in "${backups[@]}"; do
		((index++))
		if diff -rq "$source" "$backup" > /dev/null; then
			echo "$index"
			return
		fi
	done
	echo 0
}


if [ $# -lt 2 ]
then
	echo "$0 needs 2 arguments, Usage:"
	echo "	restore.sh dir backupdir"
	echo "	dir the source directory that have list of file we need to backup."
	echo "	backupdir the destination directory that will have the backup"
	exit 1
	
elif [ $# -gt 2 ]
then
	echo "Too much arguments"
	exit 1
	
elif [ ! -d $1 ]; then
	echo "does not exist"
	exit 1
	
elif [ ! -d $2 ]; then
	echo "does not exist"
	exit 1
else
	source=$1
	parent_destination=$2
	while [ 1 ]
	do
		echo "Enter 1 to restore back, 2 to restore forward, or 3 to exit :"
		read choice
		index=$(get_current "$source" "$parent_destination")
		
		if [ "$index" -eq 0 ]; then
			echo "No matching backup found for current state"
			break
		fi
		
		if [ "$choice" -eq 1 ]; then
			((index--))
			if [ "$index" -eq 0 ]; then
				echo "No older backup available to restore."
			else 
				older=$(ls -dt "$parent_destination"/* | sort | head -n "$index" | tail -n 1)
				rm -r "$source"/*
				cp -r "$older"/* "$source"
				echo "Restored to previous version ./"$older""
			fi

		elif [ "$choice" -eq 2 ]; then
			((index++))			
			if [ $(ls -l ./"$parent_destination" | grep ^d | wc -l) -lt "$index" ]; then 
				echo "No newer backup available to restore."
			else 
				new=$(ls -dt "$parent_destination"/* | sort | head -n "$index" | tail -n 1)
				rm -r "$source"/*
				cp -r "$new"/* "$source"
				echo "Restored to next version ./"$new""
			fi
			
		elif [ "$choice" -eq 3 ]; then
			echo "Exiting..."
			break
		else 
			echo "Invalid Choice"
		fi
	done		
fi
######################
