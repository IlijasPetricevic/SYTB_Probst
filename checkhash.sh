#!/bin/bash

if [ ! -f "$1" ]
then
	echo "Datei existiert nicht"
elif [ "$(sha256sum) "$1" | cut -d ' ' -f 1)" = "$2" ]
then
	echo "Datei ist unverändert"
else
	echo "Datei wurde verändert"
fi