#!/usr/bin/bash

#Provera da li ima 7 argumenata
if [ $# -ne 7 ];then
	echo "Morate uneti tacno 7 parametara!"
	exit
else

niz=( $1 $2 $3 $4 $5 $6 $7)

#Provera da li su brojevi jedinstveni
for i in {1..7};do
	brojac=0
	for j in {1..7};do
		if [ ${niz[$i - 1]} -eq ${niz[$j - 1]} ];then 
			let brojac++ 
			fi 
		done

		if [ $brojac -gt 1 ];then 
			echo "Brojevi nisu jedinstveni!" 
			exit
		fi 
done

#Provera da li su brojevi iz intervala

for i in {1..7};do
	if [ ${niz[$i - 1]} -lt 1 ] || [ ${niz[$i - 1]} -gt 37 ];then
		echo "Broj ${niz[$i - 1]} nije iz datog intervala!"
		exit
	fi
done

#Generisanje random brojeva
random_niz=($(shuf -i 1-37 -n 7))

#Provera

brojac=0
for i in {1..7};do
	for j in {1..7};do
		if [ ${niz[$i - 1]} -eq ${random_niz[$j - 1]} ];then
			let brojac++
		fi
	done
done

echo -n "User: "
for i in {1..7};do
	echo -n "${niz[$i - 1]} "
done

echo -n "| "
echo -n "Generated: "
for i in {1..7};do
	echo -n "${random_niz[$i - 1]} "
done

echo -n "| "
echo "$brojac "

fi


