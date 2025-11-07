#!/usr/bin/bash

echo -n "Unesite lozinku: "
read password

#Provera duzine lozinke
if [ ${#password} -lt 8 ];then
	echo "Lozinka nije dovoljno dugacka!"
	exit
else
	br_num=0
	br_znak=0
	for (( i=0; i<${#password}; i++ ));do
		c="${password:$i:1}"
	c_ascii=$(printf "%d" "'$c")
	#echo "$c_ascii"
	if [ $c_ascii -ge 48 ] && [ $c_ascii -le 57 ];then
		let br_num++
	fi

	if [ $c == '#' ] || [ $c == '@' ] || [ $c == '$' ] || [ $c == '%' ] || [ $c == '&' ] || [ $c == '=' ] || [ $c == '+' ] || [ $c == '=' ] || [ $c == '-' ];then
		let br_znak++
	fi

	done

	if [ $br_num -eq 0 ] || [ $br_znak -eq 0 ];then
		echo "Sifra mora da ima bar jedan znak i barem jednu cifru!"
		exit
	fi

	echo -n "Vasa enkriptovana sifra je: "
	echo -n "$password" | sha256sum
fi
