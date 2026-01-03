#!/bin/sh

DIRPATH=$(dirname "$1")

if [ $# -eq 2 ]
then
	if [ -d ${DIRPATH} ]
  then
		echo "$1 is exist"
  	echo "$2" > "$1"	
		exit 0
	else
		echo "$1 isn't exist"
		mkdir -p ${DIRPATH}

		if [ $? -eq 0 ]
		then
  		echo "$2" > "$1"	
			exit 0
		else
			exit 1
		fi
	fi
else
	echo "Please enter at least 2 arguments"
	exit 1
fi

