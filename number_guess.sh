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


secret_number=$(( RANDOM % 1000 + 1 ))
guesses=0

echo "Guess the secret number between 1 and 1000:"

while true; do
  read guess

  if [[ ! $guess =~ ^[0-9]+$ ]]; then
    echo "That is not an integer, guess again:"
    continue
  fi

  ((guesses++))

  if [[ $guess -eq $secret_number ]]; then
    echo "You guessed it in $guesses tries. The secret number was $secret_number. Nice job!"
    $PSQL "INSERT INTO games(user_id, guesses, secret_number) VALUES($user_id, $guesses, $secret_number)" > /dev/null
    break
  elif [[ $guess -gt $secret_number ]]; then
    echo "It's lower than that, guess again:"
  else
    echo "It's higher than that, guess again:"
  fi
done
# Number guessing game
