#!/usr/bin/env bash

# Function to count files
count_files() {
  ls -1 | wc -l
}

file_count=$(count_files)
guess=-1

echo "Guess how many files are in the current directory."

while [[ $guess -ne $file_count ]]
do
  read -p "Enter your guess: " guess

  if [[ $guess -lt $file_count ]]
  then
    echo "Too low!"
  elif [[ $guess -gt $file_count ]]
  then
    echo "Too high!"
  else
    echo "Congratulations! You guessed correctly 🎉"
  fi
done
