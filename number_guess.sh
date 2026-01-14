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
  if [[ $USERNAME_INSERT_RESULT == "INSERT 0 1" ]]
  then
    echo "Added new user: $USERNAME"
  fi
  echo "Welcome, $USERNAME! It looks like this is your first time here."
fi

#generate secret number
SECRET_NUMBER=$(( $RANDOM % 1000 + 1 ))

