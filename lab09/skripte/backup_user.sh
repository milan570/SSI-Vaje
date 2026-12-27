#!/bin/bash
# backup_user.sh - varnostna kopija domačega imenika uporabnika
# Uporaba: sudo ./backup_user.sh uporabnik

if [ -z "$1" ]
then
    echo "Uporaba: $0 uporabnik"
    exit 1
fi

uporabnik=$1
izvor=/home/$uporabnik/
cilj=/root/backup/operational/$uporabnik/
log=/root/backup/log.txt

if [ ! -d "$izvor" ]
then
    echo "Uporabnik $uporabnik nima domačega imenika."
    exit 1
fi

mkdir -p "$cilj"
rsync -a "$izvor" "$cilj"

echo "$(date '+%Y-%m-%d %H:%M:%S') operational $uporabnik" >> $log
echo "Varnostna kopija za $uporabnik je končana."
