#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Não altere o código acima desta linha. Use a variável PSQL acima para consultar seu banco de dados.
: '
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
'
cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  # Ignorar a linha do cabeçalho
  if [[ $WINNER != "winner" ]]
  then
    # Verificar se o time vencedor já existe na tabela teams
    WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
    
    # Se não existir, inserir o time vencedor
    if [[ -z $WINNER_ID ]]
    then
      $PSQL "INSERT INTO teams(name) VALUES('$WINNER')"
    fi

    # Verificar se o time adversário já existe na tabela teams
    OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")

    # Se não existir, inserir o time adversário
    if [[ -z $OPPONENT_ID ]]
    then
      $PSQL "INSERT INTO teams(name) VALUES('$OPPONENT')"
    fi
  fi
done

cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  # Pula o cabeçalho
  if [[ $YEAR != "year" ]]
  then
    # Busca winner_id na tabela teams
    WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")

    # Busca opponent_id na tabela teams
    OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")

    # Insere os dados na tabela games
    $PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES($YEAR, '$ROUND', $WINNER_ID, $OPPONENT_ID, $WINNER_GOALS, $OPPONENT_GOALS)"
  fi
done
