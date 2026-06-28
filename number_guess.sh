#!/bin/bash

RANDOM_NUMBER=$((RANDOM % 1000 + 1))
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME

PLAYER=$($PSQL "SELECT * FROM players WHERE username='$USERNAME'")

if [[ -z $PLAYER ]]
  then
    GAMES_PLAYED=0
    BEST_GAME=0
    ADD_PLAYER=$($PSQL "INSERT INTO players(username, games_played, best_game) VALUES('$USERNAME', 0, 0)")
    echo "Welcome, $USERNAME! It looks like this is your first time here."
  else
    GAMES_PLAYED=$($PSQL "SELECT games_played FROM players WHERE username='$USERNAME'")
    BEST_GAME=$($PSQL "SELECT best_game FROM players WHERE username='$USERNAME'")
    echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

ATTEMPTS=0
while [[ $NUMBER != $RANDOM_NUMBER ]]
do
  echo "Guess the secret number between 1 and 1000:"
  read NUMBER
  if [[ $NUMBER =~ ^[0-9]+$ ]]
  then
    ((ATTEMPTS++))
    if [[ $NUMBER -gt $RANDOM_NUMBER ]]
    then
      echo "It's lower than that, guess again:"
    fi
    if [[ $NUMBER -lt $RANDOM_NUMBER ]]
    then
      echo "It's higher than that, guess again:"
    fi
  else
    echo "That is not an integer, guess again:"
  fi
done

((GAMES_PLAYED++))

if [[ $BEST_GAME -eq 0 ]]
then
  BEST_GAME=$ATTEMPTS
else
  if [[ $BEST_GAME -gt $ATTEMPTS ]]
  then
    BEST_GAME=$ATTEMPTS
  fi
fi

UPDATE_PLAYER=$($PSQL "UPDATE players SET best_game=$BEST_GAME, games_played=$GAMES_PLAYED WHERE username='$USERNAME'")
echo "You guessed it in $ATTEMPTS tries. The secret number was $RANDOM_NUMBER. Nice job!"


