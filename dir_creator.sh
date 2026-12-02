#!/bin/bash

[ -d "$1" ] && echo "Verzeichnis existiert bereits" && ls "$1" || mkdir "$1"
