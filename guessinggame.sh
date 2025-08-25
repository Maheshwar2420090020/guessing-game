#!/usr/bin/env bash
# guessinggame.sh
# A simple game to guess the number of files in the current directory.

# Function to count regular files
file_count() {
  find . -maxdepth 1 -type f | wc -l
}

# Function to prompt user for a valid number
ask_guess() {
  while true; do
    read -r -p "Enter your guess: " guess
    if [[ $guess =~ ^[0-9]+$ ]]; then
      break
    else
      echo "‚ùå Invalid input. Please enter a number."
    fi
  done
}

target=$(file_count)

echo "Ì≥Ç Welcome to the Guessing Game!"
echo "How many regular files do you think are in the current directory?"

ask_guess
while [[ $guess -ne $target ]]; do
  if [[ $guess -lt $target ]]; then
    echo "‚¨áÔ∏è Too low! Try a higher number."
  else
    echo "‚¨ÜÔ∏è Too high! Try a lower number."
  fi
  ask_guess
done

echo "Ìæâ Congratulations! You guessed correctly: $target file(s)."
