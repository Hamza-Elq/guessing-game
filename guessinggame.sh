#!/usr/bin/env bash
# File: guessinggame.sh

function get_file_count {
    ls -1 | wc -l | tr -d ' '
}

function check_guess {
    local user_guess=$1
    local target=$2

    if [[ ! $user_guess =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
    elif [[ $user_guess -lt $target ]]; then
        echo "Your guess is too low. Try again!"
    elif [[ $user_guess -gt $target ]]; then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! You guessed the right number!"
    fi
}

file_count=$(get_file_count)
guess=""

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true; do
    read -p "Enter your guess: " guess
    check_guess "$guess" "$file_count"
    [[ $guess =~ ^[0-9]+$ && $guess -eq $file_count ]] && break
done
