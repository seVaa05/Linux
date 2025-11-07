#!/usr/bin/bash

podaci=$(curl -s "https://the-trivia-api.com/v2/questions/?limit=1")

pitanje=$(echo "$podaci" | jq -r '.[0].question.text')

tacan_odgovor=$(echo "$podaci" | jq -r '.[0].correctAnswer')
odgovor_1=$(echo "$podaci" | jq -r '.[0].incorrectAnswers.[0]')
odgovor_2=$(echo "$podaci" | jq -r '.[0].incorrectAnswers.[1]')
odgovor_3=$(echo "$podaci" | jq -r '.[0].incorrectAnswers.[2]')


odgovori=("$tacan_odgovor" "$odgovor_1" "$odgovor_2" "$odgovor_3")

echo "$pitanje"
touch odg.txt

for i in "${odgovori[@]}";do
	echo $i >> odg.txt
done
shuf odg.txt -o odg.txt

mapfile -t izmesani_odgovori < odg.txt
for i in "${!izmesani_odgovori[@]}"; do
    echo "$((i + 1)). ${izmesani_odgovori[i]}"
done

read -p "Unesite broj vaseg odgovora (1-4): " izbor

if [[ $izbor -ge 1 && $izbor -le 4 ]]; then
    odabrani_odgovor="${izmesani_odgovori[$((izbor - 1))]}"
    if [[ "$odabrani_odgovor" == "$tacan_odgovor" ]]; then
        echo "Tacno! '$tacan_odgovor' je ispravan odgovor."
    else
        echo "Netacno! Tacan odgovor je: '$tacan_odgovor'."
    fi
else
    echo "Unos nije validan. Pokusajte ponovo."
fi
rm odg.txt
