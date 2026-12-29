# Vaja 9: Projekt – Vzpostavitev dveh strežnikov (Web + Work Server)

Avtor: Milan Mlađenović

## 1. Okolje
Zaradi omejitev okolja sta oba strežnika izvedena kot ločena dela na istem sistemu v GitHub Codespaces. Operacijski sistem: Ubuntu 24.04.5 LTS. Vsi skripti in konfiguracijske datoteke so v mapi `lab09`.

## 2. Delovni strežnik (Work Server)

### 2.1 Skupine in uporabniki
Ustvarjenih je šest skupin (vodstvo, racunovodstvo, operativa, logistika, proizvodnja, informatika) in šest uporabnikov (ana, marko, jelena, petar, sara, nikola). Vse naredi skripta `skripte/users.sh`. Uporabnik nikola (informatika) je član skupine `sudo`.

### 2.2 Imeniki in pravice
V mapi `/srv/share/` so mape Vodstvo, Racunovodstvo, Operativa, Logistika, Proizvodnja, Informatika in skupno. Lastništvo je `root:skupina`, pravice 770. Mapa `skupno` ima pravice 777. Delovanje pravic sem preveril z ukazom `runuser` (marko vstopi v Racunovodstvo, v Vodstvo dobi Permission denied).

### 2.3 Varnostno kopiranje (rsync + cron)
Mapa `/var/www/` se kopira z `rsync` v `/root/backup/web/daily`, `weekly` in `monthly`. Opravila so v crontabu (dnevno ob 3:00, tedensko ponedeljek ob 4:00, mesečno 1. v mesecu ob 5:00). Log je v `/root/backup/log.txt` (datum, ura in tip kopije). Konfiguracija: `konfiguracija/crontab.txt`.

### 2.4 Skripta backup_user.sh
Skripta `backup_user.sh USER` sprejme ime uporabnika, z `rsync` kopira `/home/USER` v `/root/backup/operational/USER/` in zapiše operacijo v log.

### 2.5 Monitoring (Glances)
Izbral sem Glances, ker je lahek, ga namestimo z enim ukazom in v realnem času prikazuje obremenitev CPU, porabo RAM-a, diskovne operacije (I/O), mrežni promet in procese, brez dodatne konfiguracije. Primeren je za kontejnersko okolje, kjer so težji sistemi (Netdata, Zabbix) težje izvedljivi.

## 3. Spletni strežnik (Web Server)

### 3.1 LAMP (Apache, MariaDB, PHP)
Nameščeni so Apache 2.4.58, MariaDB 10.11 in PHP 8.3. Delovanje preverjajo strani `test.php`, `info.php` in `db.php` (povezava PHP z bazo `cms_baza`).

### 3.2 WordPress
WordPress je nameščen v `/var/www/html/wordpress` (slovenščina). Baza `cms_baza`, uporabnik `cms_user`. Zaradi proxyja Codespaces sem v `wp-config.php` nastavil `WP_HOME` in `WP_SITEURL` ter upošteval glavo `X-Forwarded-Host`.

### 3.3 Spletna trgovina (WooCommerce)
Nameščen je vtičnik WooCommerce. Dodan je testni izdelek, delujeta ogled izdelka in košarica.

### 3.4 Požarni zid in fail2ban
Požarni zid `ufw`: privzeto zavrni dohodni promet, dovoljeni so porti 22, 80 in 443. `fail2ban` ima aktiven jail `sshd`. Izpisa: `konfiguracija/ufw-status.txt`, `konfiguracija/fail2ban-status.txt`.

## 4. Omejitve okolja
- Strežnika sta izvedena na enem sistemu, zato je `rsync` lokalen.
- Domena in Let's Encrypt nista mogoča; HTTPS zagotavlja proxy Codespaces.
- Pravila `ufw` v kontejnerju morda ne filtrirajo prometa kot na pravem strežniku.
- Storitve (apache2, mariadb, cron) se po vsakem zagonu zaženejo ročno, ker ni systemd.

## 5. Seznam ukazov
Glej datoteko `ukazi.txt` v tej mapi.

## 6. Dostop
- WordPress: uporabnik `admin` (geslo posredujem ločeno)
- Linux uporabniki: ana, marko, jelena, petar, sara, nikola (geslo `Lozinka123`, samo za vajo)
- Baza: `cms_user` / `cms_baza`