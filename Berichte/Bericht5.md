- Fach: SYTB
- Thema: [0601_if.md]https://github.com/HTL-Braunau-probst/SYTB-3-LAB-AHITS24/blob/main/0601_if.md
- Name: Ilijas Petricevic
- Klasse: 3AHITS
- Datum der Übung (zu Beginn): 16.12.2026

## Übung (Maximum)
Schreibe ein bash Skript, das 2 Zahlen als Argumente aus der Kommandozeile übernimmt. Die größere der beiden Zahlen soll ausgegeben werden.

Prüfe mit den Zahlenkombinationen:
- 1 2
- 2 2
- 2 1

**In max.sh:**
```sh
#!/bin/bash

if [ "$1" -gt "$2" ]
then
	echo "$1 ist größer als $2"
elif [ "$2" -gt "$1" ]
then
	echo "$2 ist größer als $1"
fi
```

**In Terminal:**
```sh
chmod +x max.sh
./max.sh 5 1
./max.sh 1 6
```

**Ausgabe:**
```
5 ist größer als 1
6 ist größer als 1
```

## Übung (Directory)
Schreibe ein Skript makedir.sh, das mit einem Argument aufgerufen wird.
```$ ./makedir.sh xyz```
Ein Directory mit dem Namen xyz soll angelegt werden, falls es nicht existiert. Im Directory lege eine Datei mit dem Namen xyz.txt und Inhalt xyz an.

Existiert das Directory bereits, soll eine Fehlermeldung ausgegeben werden und das Skript mit Exit-Status 1 beendet werden.

**In makedir.sh:**
```sh
#!/bin/bash

if [ -d "$1" ]
then
	echo "Directory existiert schon"
	exit 1
else
	mkdir "$1"
	echo "$1" > "$1/$1.txt"
fi
```
- -d = Prüft ob Directory existiert

**In Terminal:**
```sh
chmod +x makedir.sh
./makedir.sh xyz
./makedir.sh Berichte
```

**Ausgabe:**
```
xyz nicht vorhanden -> Das heißt es wird erstellt
Berichte vorhanden -> Directory existiert schon exit 1
```

## Übung (Integritätscheck)
Beim Download von Software wird oft ein SHA-256 Hash angegeben. Damit kann geprüft werden, ob die Datei unverändert ist (z.B. nicht durch Angreifer manipuliert wurde).

Schreibe ein Skript checkhash.sh, das einen Dateinamen und den erwarteten Hash als Argumente übernimmt:

```$ ./checkhash.sh datei.txt 32e118ebc71cd84c58bdc61e01179d0bec87bd406c80e8baa9d68f097af162d8```
Stimmt der Hash überein, soll OK: Datei ist unverändert ausgegeben werden.
Stimmt er nicht überein, soll WARNUNG: Datei wurde verändert! ausgegeben werden.
Existiert die Datei nicht, soll ein entsprechender Fehlertext ausgegeben werden.
Teste das Skript: Erzeuge mit echo -n "IF Uebung" > datei.txt eine Datei (Hash siehe oben), prüfe sie, ändere dann ein Zeichen und prüfe erneut.

**In checkhash.sh:**
```sh
#!/bin/bash

if [ ! -f "$1" ]
then
	echo "Datei existiert nicht"
elif [ "$(sha256sum $1) | cut -d ' ' -f 1)" = "$2" ]
then
	echo "Datei ist unverändert"
else
	echo "Datei wurde verändert"
fi
```
- sha256sum = Summe des SHA256 Hash
- cut -d ' ' -f 1 = Ausgabe vom Hash 

**In Terminal:**
```sh
chmod +x makedir.sh
./checkhash.sh datei.txt 32e118ebc71cd84c58bdc61e01179d0bec87bd406c80e8baa9d68f097af162d8
echo -n "IF Uebung" > datei.txt
./checkhash.sh datei.txt 32e118ebc71cd84c58bdc61e01179d0bec87bd406c80e8baa9d68f097af162d8
echo -n "IF UebungTest" > datei.txt
```

**Ausgabe:**
```
Datei existiert nicht
Datei ist unverändert
Datei wurde geändert
```

## Challenge: Übung (Number Lines V1)
Schreibe ein Skript number.sh, das von der Kommandozeile aus aufgerufen werden kann.

Angenommen es gibt die Datei test.txt mit Inhalt:
```
bbb eins
ccc zwei
aaa drei
```
Grundsätzlich kann das Skript mit einer Datei als Argument ausgeführt werden:
```
$ ./number.sh test.txt
$ cat test.txt
```
```
1 bbb eins
2 ccc zwei
3 aaa drei
```
Es werden die einzelnen Zeilen nummeriert (dafür kann das Tool nl verwendet werden). Achtung: Das Skript soll die Datei verändern, nicht ausgeben.

Sollte die Datei nicht existieren, nicht lesbar (keine Leserechte) oder leer sein, soll ein entsprechender Fehlertext ausgegeben werden.

**In number.sh:**
```sh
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
```

