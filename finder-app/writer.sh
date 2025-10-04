#!/usr/bin/bash

if [ $# != 2 ];
then
	echo "Expected 2 Arguments, got $#"
	exit 1
else
	writefile="$1"
	writestr="$2"

	FILEPATH=$writefile
	DIRPATH=$(dirname "$FILEPATH")
	mkdir -p "$DIRPATH"
	touch "$writefile"
	echo "$writestr" > $writefile
	exit 0
fi

