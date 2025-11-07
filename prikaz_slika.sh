#!/usr/bin/bash
# Provera broja argumenata
if [ $# -lt 1 ] || [ $# -gt 2 ]; then
    echo "Uputstvo: $0 <sirina> [visina]"
    exit
fi

# Provera da li su argumenti validni brojevi

if [ $# -eq 1 ];then
	if ! [[ $1 =~ ^[0-9]+$ ]];then
  	  echo "Dimenzije moraju biti brojevi!"
 	   exit 
	fi
elif [ $# -eq 2 ];then
	if ! [[ $2 =~ ^[0-9]+$ ]];then
		echo "Dimenzije moraju biti brojevi!"
		exit
	fi
fi
# Priprema URL-a
if [ $# -eq 1 ]; then
    url="https://picsum.photos/$1"
else
    url="https://picsum.photos/$1/$2"
fi

# Preuzimanje slike
slika="nasumicna_slika.jpg"
curl -s -o "$slika" "$url"

# Provera da li je preuzimanje uspešno
if [ $? -ne 0 ]; then
    echo "Greška prilikom preuzimanja slike!"
    exit 
fi
# Prikaz slike
w3m "$slika"

# Brisanje slike nakon prikaza
rm "$slika"
