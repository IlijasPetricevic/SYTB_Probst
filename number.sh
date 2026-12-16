#!/bin/bash

if [ ! -f "$1" ]
then
	echo "Datei existiert nicht"
elif [ ! -r "$1" ]
then
	echo "Datei nicht lesbar"
elif [ ! -s "$1" ]
then
	echo "Datei ist leer"
else
	nl -ba "$1" > temp.txt
	mv temp.txt "$1"
fi