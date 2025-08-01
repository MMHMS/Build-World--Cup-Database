#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Não altere o código acima desta linha. Use a variável PSQL acima para consultar seu banco de dados.

PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"

echo $($PSQL "TRUNCATE games, teams")

cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  if [[ $WINNER != "winner" ]]
  then
    WINNER_EXIST=$($PSQL "SELECT name FROM teams WHERE name='$WINNER'")

    if [[ -z $WINNER_EXIST ]]
    then
      INSERT_TEAMS_VALUES=$($PSQL "INSERT INTO teams(name) VALUES('$WINNER')")
      echo "Inserindo: $WINNER"
    fi

    TEAMS_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")

    if [[ $OPPONENT != "opponent" ]]
    then
      OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")

      if [[ -z $OPPONENT_ID ]]
      then
        INSERT_TEAMS_OPPONENT=$($PSQL "INSERT INTO teams(name) VALUES('$OPPONENT')")
        echo "Inserindo: $OPPONENT"
        OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
      fi
    fi
  INSERT_ALL=$($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES($YEAR, '$ROUND', $TEAMS_ID, $OPPONENT_ID, $WINNER_GOALS, $OPPONENT_GOALS)")
  fi
done
