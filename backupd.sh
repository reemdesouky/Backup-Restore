#! /bin/bash

######################
# YOUR CODE HERE VVVVV

if [ $# -lt 4 ]
then
	echo "$0 needs 3 arguments :"
	echo "	backupd.sh dir backupdir interval-secs max-backups"
	echo "	dir: source directory"
	echo "	backupdir: destination directory"
	echo "	interval-secs: time to wait between checks"
	echo "	max-backups: maximum number of backups"
	exit -1
	
elif [ $# -gt 4 ]
then
	echo "Too much arguments"
	exit -1
	
elif [ ! -d $1 ]; then
	echo "$1 directory not found"
	exit -1
	
elif [ ! -d $2 ]; then
	echo "$2 directory not found"
	exit -1
	
elif [[ ! "$3" =~ ^[0-9]+$ ]]; then
	echo "Interval must be a number because it represents seconds."
	exit -1
	
elif [[ ! "$4" =~ ^[0-9]+$ ]]; then
	echo "Max-backups must be decimal number."
	exit -1
else
	source=$1
	parent_destination=$2
	interval=$3
	max_backups=$4
	
	if [ -f directory-info.last ]; then
		ls -lR "$source" > directory-info.new
		if ! diff -q directory-info.last directory-info.new > /dev/null
		then
			timestamp=$(date '+%Y-%m-%d-%H-%M-%S')
			cp -r "$source" "$parent_destination/$timestamp"
			echo "Backup created at ./"$parent_destination/$timestamp""
			cp directory-info.new directory-info.last
		fi
	else
		ls -lR "$source" > directory-info.last
		timestamp=$(date '+%Y-%m-%d-%H-%M-%S')
		cp -r "$source" "$parent_destination/$timestamp"
	fi
	
	while [ 1 ]
	do
		sleep "$interval"
		
		ls -lR "$source" > directory-info.new
		if ! diff -q directory-info.last directory-info.new > /dev/null
		then
			timestamp=$(date '+%Y-%m-%d-%H-%M-%S')
        		cp -r "$source" "$parent_destination/$timestamp"
        		echo "Backup created at ./"$parent_destination/$timestamp""
			cp directory-info.new directory-info.last
		fi
		
		file_count=$(ls -l "$parent_destination" |grep "^d" | wc -l)
		while [ "$file_count" -gt "$max_backups" ]
		do
			oldest=$(ls -dt "$parent_destination"/* | tail -n 1)
			rm -rf "$oldest"
			file_count=$(ls -l "$parent_destination" |grep "^d" | wc -l)
		done
	done
fi
######################
