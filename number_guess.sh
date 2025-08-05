#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read username

user_id=$($PSQL "SELECT user_id FROM users WHERE username='$username'")

if [[ -z $user_id ]]; then
  echo "Welcome, $username! It looks like this is your first time here."
  $PSQL "INSERT INTO users(username) VALUES('$username')" > /dev/null
  user_id=$($PSQL "SELECT user_id FROM users WHERE username='$username'")
else
  games_played=$($PSQL "SELECT COUNT(*) FROM games WHERE user_id=$user_id")
  best_game=$($PSQL "SELECT MIN(guesses) FROM games WHERE user_id=$user_id")
  echo "Welcome back, $username! You have played $games_played games, and your best game took $best_game guesses."
fi
