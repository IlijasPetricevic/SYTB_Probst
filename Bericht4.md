- Fach: SYTB
- Thema: [0502_test_ue](https://github.com/HTL-Braunau-probst/SYTB-3-LAB-AHITS24/blob/main/0502_test_ue.md)
- Name: Ilijas Petricevic
- Klasse: 3AHITS
- Datum der Übung (zu Beginn): 01.12.2026

## Übung (Datei zu groß V1)
Schreibe ein Skript, das einen Dateinamen als Argument übernimmt. Hat die Datei mehr als 100 Bytes, soll der Text Datei ist zu groß ausgegeben werden.

**In datei.sh**
```sh
#!/bin/bash

groesse=$(stat --printf="%s" "$1")

[ "$groesse" -gt 100 ] && echo "Datei ist zu groß"
```

**Im Terminal**
```sh
chmod +x datei.sh
./datei.sh test2.txt
```
Ausgabe: Es wird nix ausgegeben da test2.txt nix drinnen hat und kleiner als 100Byte ist
```
./datei.sh wordlist.txt
```
Ausgabe: Datei ist zu groß  <br> //Diese Textdatei ist von der vorigen Aufgabe

## Übung (Datei zu groß V2)
Erweitere das Skript: Hat die Datei nicht mehr als 100 Bytes, soll der Text Größe OK ausgegeben werden.

**In datei.sh**
```sh
#!/bin/bash

groesse=$(stat --printf="%s" "$1")

[ "$groesse" -gt 100 ] && echo "Datei ist zu groß" || echo "Größe OK"
```

**Im Terminal**
```sh
./datei.sh test2.txt
```
Ausgabe: Größe OK

## Übung (Dir Creator)
Schreibe ein Skript, das den Namen eines Verzeichnisses als Argument übernimmt. Das Verzeichnis soll angelegt werden, wenn es noch nicht existiert. Gibt es das Verzeichnis schon, soll eine Warnung und der Inhalt des Verzeichnisses angezeigt werden.

**In dir_creator.sh**
```sh
#!/bin/bash

[ -d "$1" ] && echo "Verzeichnis existiert bereits" && ls "$1" || mkdir "$1"
```
- -d = Prüft ob der Pfad ein Verzeichnis ist<br>
**Das wurde mit KI herausgefunden**

**Im Terminal**
```sh
chmod +x dir_creator.sh
```
Ordner namens testordner angelegt
```
./dir_creator.sh testordner
```
Ausgabe: Verzeichnis existiert bereits
```sh
./dir_creator.sh Testordner
```
Ausgabe: nix aber der neue Ordner Testordner wurde nun angelegt

## Challenge: Übung (Klassenkassa)
Erstelle ein Skript filter_list.sh, das aus einer Liste nur die Einträge ausgibt, deren Betrag in einem vorgegebenen Bereich liegt.

Argumente:
- Textdatei
- Betrag min
- Betrag max
- Verwende zum Testen die Datei klassenkassa.csv.

**In filter_list.sh**
```sh
#!/bin/bash

awk -F',' -v min="$2" -v max="$3" '$3 >= min && $3 <= max' "$1"
```
- awk = Dateien zeilenweise durchsuchen,filtern und bearbeiten
- -F',' = Legt das Komma als Spaltentrenner fest
- -v = Um Variablen von außen an das awk zu übergeben<br>
**Das alles wurde mit KI herausgefunden**

**Im Terminal**
```sh
chmod +x filter_list.sh
./filter_list.sh klassenkassa.csv 5 10
```
Ausgabe:
```
Timo,25.11.2023,5,Walter
Janina,30.10.2023,5,Werkstatt
Adrian,02.10.2023,7,Kino
Felix,11.11.2023,10,Walter
Jana,22.09.2023,8,Bus
Emma,26.10.2023,10,Walter
leNa,18.09.2023,9,Kopierkosten
Janina,02.10.2023,10,Walter
Adrian,02.11.2023,5,Kino
Anna,15.10.2024,8,Walter
Sophie,02.11.2024,5,Kopierkosten
Emma,21.11.2024,7,Bus
LeNa,26.09.2024,6,Kino
Sophia,17.09.2024,9,Bus
Emily,23.10.2024,7,Bus
Amelia,11.11.2024,6,Werkstatt
Luca,26.11.2024,5,Bus
Sophie,10.09.2024,10,Kino
Elias,04.10.2024,8,Bus
Finn,22.10.2024,7,Werkstatt
Anna,15.10.2024,8,Walter
Sophie,02.11.2024,5,Kopierkosten
Emma,21.11.2024,7,Bus
leNA,26.09.2024,6,Kino
Sophia,17.09.2024,9,Bus
Emily,23.10.2024,7,Bus
Amelia,11.11.2024,6,Werkstatt
Luca,26.11.2024,5,Bus
Sophie,10.09.2024,10,Kino
Tom,16.09.2024,6,Werkstatt
Lea,27.09.2024,9,Kino
Sophie,22.11.2024,5,Werkstatt
Timothy,13.10.2024,7,Kopierkosten
Vincent,19.09.2024,10,Werkstatt
Elena,26.10.2024,6,Kino
Sophie,15.10.2024,8,Kopierkosten
Emilia,10.09.2024,7,Kino
Oscar,03.11.2024,9,Walter
Emma,22.11.2024,7,Kino
Laura,27.09.2024,9,Kino
Clara,21.10.2024,5,Werkstatt
Noah,12.10.2024,7,Walter
Emma,01.11.2024,6,Kopierkosten
Mia,13.10.2024,10,Kopierkosten
Max,30.11.2024,7,Walter
Alexander,22.09.2024,5,Bus
Hannah,06.10.2024,6,Kopierkosten
Finn,23.10.2024,9,Kino
Ben,29.09.2024,7,Walter
Jonas,26.11.2024,5,Kopierkosten
Emily,03.11.2024,6,Werkstatt
Sophie,13.09.2024,8,Werkstatt
Emma,22.10.2024,7,Bus
```