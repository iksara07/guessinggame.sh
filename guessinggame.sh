#!/usr/bin/env bash

count_files() {
    ls -A | wc -l
}

nb_files=$(count_files)

echo "Bienvenue dans le jeu de devinettes !"
echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while true
do
    read -p "Entrez votre estimation : " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Veuillez entrer un nombre entier valide."
    elif [[ $guess -lt $nb_files ]]
    then
        echo "Trop bas ! Essayez encore."
    elif [[ $guess -gt $nb_files ]]
    then
        echo "Trop haut ! Essayez encore."
    else
        echo "Félicitations ! Vous avez deviné le bon nombre de fichiers : $nb_files."
        break
    fi
done
