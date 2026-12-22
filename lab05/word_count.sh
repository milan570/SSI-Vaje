#!/bin/bash

echo "Vnesi ime datoteke:"
read file

echo "Vnesi iskano besedo:"
read word

count=$(grep -o "$word" "$file" | wc -l)

echo "Beseda se pojavi $count-krat."
