[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/eZm3ZHfi)
# backup-restore-script
## Description
The backup-restore script is a shell project that monitors a directory, do checks over time, and backup the directory when needed.

## Folder Hierarchy
- backupd.sh
- restore.sh
- Makefile
- README.md
- tests
- SourceDir
	- file 1 
	- file 2
- DestinationDir

## Detailed Functions
As clarified in the Folder Hierarchy, the code is implements in two shell files:

**1. backupd.sh**

User needs to enter source directory, destination directory, maximum backups to exist, and time for program to wait between checks. The program does the following tasks sequentially:

- Checks if arguments are given correctly and gives appropriate messages if not.
- Checks if the given directories are found and gives a message if not.
- Checks for past information about source directory and backups, if found, checks if backups are up-to-date and backup the latest version if required.
- If no information about past backups found, program backup the source directory and update directory information.
- Program loops forever and do the following inside the loop:
	- Wait the given interval of time between checks.
	- Get new information about source directory and compare it with the past information.
	- If directory was updated, program backup the directory, if not, program does nothing.
	- Program count backups and if it exceeds the max number given by user, it deletes the oldest to maintain the max number.
	
**2. restore.sh**

User needs to enter source directory, and destination directory while running the program. The program does the following tasks sequentially:

- Checks if arguments are given correctly and gives appropriate messages if not.
- Checks if the given directories are found and gives a message if not.
- Program loops forever and do the following inside the loop:
	- Gives user option of 3: to retrieve the version before the current, after the current, or to exit.
	- Read user's choice, and call a function that gets the index of the current version if backup.
	- If current version of source directory not found in backups, program is terminated.
	- If user chose first option, program check if there exists a backup that is older than the current version.
	- If so, program copies the backup before current into the source directory. If not, program print appropriate message.
	- If user chose second option, program check if there exists a backup that is newer than the current version.
	- If so, program copies the backup after current into the source directory. If not, program print appropriate message.
	- If user chose third option, program is terminated.

**3. Makefile**

To automate the process of running codes with arguments needed, a Makefile is implemented for that. Makefile ensures backup directory is implemented, ensures easy way to run code and change aruments easily, and ensures easy deletion of all backups.

**4. README.md**

README file is implemented to present an overview of how the program works, file hierarchy, and how to use the program.

## Prerequisites Needed

In order to run the program, a package need to be install by the following commands:
- sudo apt update
- sudo apt upgrade
- sudo apt install build-essential


## Instructions for Running Program

First, Makefile must be customized, variables found in the first 5 lines in Makefiles need to be changed according to user preferences. source directory name must be written in "SOURCE", destination directory name must be written in "DESTINATION", no need to previously create destination directory, the program will automatically create the destination folder. Preferences for the max interval to wait need to be determined at "MAX_INTERVAL", and max backups needed at "LIMIT". Nothing else in the Makefile or codes should be altered. 

To run the code, the following command need to be written in terminal:

- make 

This command will automatically run the backupd.sh script, and if the restore script is meant to be run, then the following command should be used:

- make restore

If backups are no longer needed, to remove all of them, the following command needs to be run:

- make clean

## Sample Runs

**Part one**

![Image](part1.png "Part 1")

**Part Two**

![Image](part2.png "Part 2")

