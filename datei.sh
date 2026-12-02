#!/bin/bash

groesse=$(stat --printf="%s" "$1")

[ "$groesse" -gt 100 ] && echo "Datei ist zu groß" || echo "Größe OK"
