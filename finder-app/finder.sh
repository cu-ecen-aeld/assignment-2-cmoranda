#!/usr/bin/bash

if [ $# != 2 ];
then
	echo "Expected 2 Arguments, got $#"
	exit 1
else
	filesdir="$1"
	searchstr="$2"

	if [ -d "$filesdir" ];
	then
		num_lines=$(grep -r "$searchstr" "$filesdir" | wc -l)
		num_files=$(grep -rl "$searchstr" "$filesdir" | wc -l)
		echo "The number of files are $num_files and the number of matching lines are $num_lines"
		exit 0
	else
		echo "Directory $filesdir does not exist"
		exit 1
	fi
fi
	
	
