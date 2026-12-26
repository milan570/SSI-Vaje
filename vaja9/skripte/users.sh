#!/bin/bash
# users.sh - pravi grupe, korisnike i lozinke

grupe="vodstvo racunovodstvo operativa logistika proizvodnja informatika"

# 1. grupe (ako ne postoje)
for g in $grupe
do
    getent group $g > /dev/null || groupadd $g
done

# 2. korisnici: ime:grupa
korisnici="ana:vodstvo marko:racunovodstvo jelena:operativa petar:logistika sara:proizvodnja nikola:informatika"

for par in $korisnici
do
    ime=${par%%:*}
    grupa=${par##*:}

    if id $ime > /dev/null 2>&1
    then
        echo "Uporabnik $ime že obstaja, preskakujem."
    else
        useradd -m -g $grupa -s /bin/bash $ime
        echo "$ime:Lozinka123" | chpasswd
        echo "Ustvarjen uporabnik $ime v skupini $grupa."
    fi
done

# 3. informatika dobija sudo
usermod -aG sudo nikola
echo "Končano."
