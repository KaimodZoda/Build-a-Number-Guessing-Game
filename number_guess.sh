#!/bin/bash

#Number Guessing Game

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

#get username
echo "Enter your username:"
read USERNAME
USERNAME_RESULT=$($PSQL "SELECT username from users WHERE username = '$USERNAME'")

#if username not exist
if [[ -z $USERNAME_RESULT ]]
then
  #insert username
  USERNAME_INSERT_RESULT=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")
  # if [[ $USERNAME_INSERT_RESULT == "INSERT 0 1" ]]
  # then
  #   echo "Added new user: $USERNAME"
  # fi
  echo "Welcome, $USERNAME! It looks like this is your first time here."

#if username exist
else
  GAME_PLAYED=$($PSQL "SELECT COUNT(game_id) from games JOIN users USING (user_id) WHERE username = '$USERNAME'")
  BEST_GAME=$($PSQL "SELECT MIN(number_of_guesses) from games JOIN users USING (user_id) WHERE username = '$USERNAME'")
  echo "Welcome back, $USERNAME! You have played $GAME_PLAYED games, and your best game took $BEST_GAME guesses."
fi

#generate secret number
# SECRET_NUMBER=$(( $RANDOM % 1000 + 1 ))
SECRET_NUMBER=5
GUESS_COUNT=0

#guessing loop
until [[ $GUESS -eq $SECRET_NUMBER ]]
do
  #get user's guess
  echo "Guess the secret number between 1 and 1000:"
  read GUESS

  #if not integer
  if [[ ! $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    continue
  fi

  #add guess count
  (( GUESS_COUNT++ ))

  #if secret number < guess
  if [[ $SECRET_NUMBER -lt $GUESS ]]
  then
    echo "It's lower than that, guess again:"

  #if secret number > guess
  elif [[ $SECRET_NUMBER -gt $GUESS ]]
  then
    echo "It's higher than that, guess again:"
  fi
done
echo "You guessed it in $GUESS_COUNT tries. The secret number was $SECRET_NUMBER. Nice job!"

#get user_id
USER_ID=$($PSQL "SELECT user_id from users WHERE username = '$USERNAME'")

#insert game record
GAME_INSERT_RESULT=$($PSQL "INSERT INTO games(user_id, number_of_guesses) VALUES($USER_ID, $GUESS_COUNT)")
  # if [[ $GAME_INSERT_RESULT == "INSERT 0 1" ]]
  # then
  #   echo "New record - User: $USERNAME Count: $GUESS_COUNT"
  # fi


