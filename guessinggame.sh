#!/bin/bash

# Function to count files
function file_count {
  echo $(ls -1 | wc -l)
}

echo "Welcome to the Guessing Game!"
actual=$(file_count)

while true; do
  read -p "How many files are in the current directory? " guess
  if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
    echo "Please enter a valid number."
  elif [[ $guess -lt $actual ]]; then
    echo "Too low. Try again."
  elif [[ $guess -gt $actual ]]; then
    echo "Too high. Try again."
  else
    echo "Congratulations! You guessed right."
    break
  fi
done
