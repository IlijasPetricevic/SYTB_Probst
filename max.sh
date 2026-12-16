#!/bin/bash

if [ "$1" -gt "$2" ]
then
	echo "$1 ist größer als $2"
elif [ "$2" -gt "$1" ]
then
	echo "$2 ist größer als $1"
fi