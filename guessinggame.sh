#!/usr/bin/env bash
# File: guessinggame.sh

function count_files {
    local count=$(ls -1 | wc -l)
    echo "$count"
}

correct_number=$(count_files)
guess=-1

echo "Devinez combien de fichiers se trouvent dans le répertoire actuel :"

while [[ $guess -ne $correct_number ]]
do
    read -p "Entrez votre estimation : " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Veuillez entrer un nombre entier valide."
        guess=-1
    elif [[ $guess -lt $correct_number ]]
    then
        echo "Votre estimation est trop basse. Essayez encore !"
    elif [[ $guess -gt $correct_number ]]
    then
        echo "Votre estimation est trop haute. Essayez encore !"
    else
        echo "Félicitations ! Vous avez trouvé le bon nombre de fichiers ($correct_number)."
    fi
done