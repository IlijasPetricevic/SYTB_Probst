#!/bin/bash

if [ -d "$1" ]
then
	echo "Directory existiert schon"
	exit 1
else
	mkdir "$1"
	echo "$1" > "$1/$1.txt"
fi