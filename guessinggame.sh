#!/usr/bin/env bash

count_files() {
  find . -maxdepth 1 -type f | wc -l | tr -d ' '
}

file_count=$(count_files)
echo "Guess how many files are in the current directory."

while true; do
  read -r -p "Enter your guess: " guess

  if [[ ! "$guess" =~ ^[0-9]+$ ]]; then
    echo "Please enter a whole number."
  elif (( guess < file_count )); then
    echo "Your guess is too low. Try again."
  elif (( guess > file_count )); then
    echo "Your guess is too high. Try again."
  else
    echo "Congratulations! You guessed the correct number of files: $file_count."
    break
  fi
done
