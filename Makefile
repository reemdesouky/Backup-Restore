#Variables
SOURCE=from
DESTINATION=to
MAX_INTERVAL=3
LIMIT=3

all: main

pre_build:
	mkdir -p $(DESTINATION)
	
main: pre_build
	bash backupd.sh $(SOURCE) $(DESTINATION) $(MAX_INTERVAL) $(LIMIT)
	
restore:
	bash restore.sh $(SOURCE) $(DESTINATION)
	
clean: 
	rm -rf $(DESTINATION)/*
	echo "All backups removed."
