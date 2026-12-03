#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

# read csv
cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS 
do
  if [[ $YEAR != year ]]
  then
    # consult teams winner
    TEAM_WINNER=$($PSQL "SELECT team_id FROM teams WHERE name = '$WINNER'")
    # if not available winner
    if [[ -z $TEAM_WINNER ]]
    then
      # insert new team winner        
        INSERT_TEAM_WINNER=$($PSQL "INSERT INTO teams(name) VALUES('$WINNER')") 
        echo "Inserted into teams: '$WINNER'"
        TEAM_WINNER=$($PSQL "SELECT team_id FROM teams WHERE name = '$WINNER'")
    fi
    # consult teams opponent
    TEAM_OPPONENT=$($PSQL "SELECT team_id FROM teams WHERE name = '$OPPONENT'")
    # if not available teams opponent
    if [[ -z $TEAM_OPPONENT ]]
    then
      # insert new team opponent
        INSERT_TEAM_OPPONENT=$($PSQL "INSERT INTO teams(name) VALUES('$OPPONENT')") 
        echo "Inserted into teams: '$OPPONENT'"
        TEAM_OPPONENT=$($PSQL "SELECT team_id FROM teams WHERE name = '$OPPONENT'")
    fi
    
    # insert new game
    INSERT_GAME=$($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES('$YEAR', '$ROUND', '$TEAM_WINNER', '$TEAM_OPPONENT', '$WINNER_GOALS', '$OPPONENT_GOALS')") 
    
  fi
done
echo "Fin de prueba"
