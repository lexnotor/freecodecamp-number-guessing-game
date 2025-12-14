#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# ask username
while [[ -z $USERNAME ]]
do
  echo "Enter your username:"
  read USERNAME
done

# request user_id for db
USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME'")

# print welcome message
if [[ -z $USER_ID ]]
then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
else
  SCORE_RESULT=$($PSQL "SELECT COUNT(*) AS games_played, MIN(guesses) AS best_game FROM users INNER JOIN games USING (user_id) WHERE user_id = $USER_ID GROUP BY user_id")
  echo $SCORE_RESULT | while IFS='|' read GAMES_PLAYED BEST_GAME
  do
    echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
  done
fi

# generate random number
SECRET_NUMBER=$(( ($RANDOM % 1000) + 1  ))
# store number of guesses
GUESSES=0

# start the game
while [[ $INPUT_NUMBER != $SECRET_NUMBER ]]
do
  if [[ -z $INPUT_NUMBER && $GUESSES -eq 0 ]]
  then
    echo "Guess the secret number between 1 and 1000:"
  elif [[ ! $INPUT_NUMBER =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
  elif [[ $INPUT_NUMBER -gt $SECRET_NUMBER ]]
  then
    echo "It's lower than that, guess again:"
  elif [[ $INPUT_NUMBER -lt $SECRET_NUMBER ]]
  then
    echo "It's higher than that, guess again:"
  fi

  # increment tries on each ask
  GUESSES=$(( $GUESSES + 1 ))
  read INPUT_NUMBER
done

# save newcomer only after the game
if [[ -z $USER_ID ]]
then
  SAVE_USER_RESULT=$($PSQL "INSERT INTO users (username) VALUES ('$USERNAME')")
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME'")
fi

# print the result
SAVE_GAME_RESULT=$($PSQL "INSERT INTO games (user_id, guesses, secret_number) VALUES ($USER_ID, $GUESSES, $SECRET_NUMBER)")
# save the game
echo You guessed it in $GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!
