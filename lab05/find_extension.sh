#!/bin/bash

echo "Vnesi končnico datotek:"
read ext

find . -maxdepth 1 -type f -name "*.$ext"
