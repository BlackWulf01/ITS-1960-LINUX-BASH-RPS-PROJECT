#!/bin/bash
######################################
# 1. Welcome message
######################################
echo "==============================="
echo "         BASH BATTLE!          "
echo "     Rock, Paper, Scissors     "
echo "==============================="
echo "Prepare to battle the computer!"

######################################
# 9. command substitution
######################################

game_date=$(date "+%m/%d/%Y %H:%M:%S")

echo "Battle started: $game_date"

######################################
# 2. Initialize scores
######################################

player_score=0
computer_score=0
win_streak=0
total_games=0
ties=0

######################################
# 10. Terminal color variables
######################################

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[0;33m'
RESET='\033[0m'

######################################
# 3. Game loop and Player menu
######################################

while true; do

	echo ""
	echo "Choose your weapon!"
	echo "1) Rock"
	echo "2) Paper"
	echo "3) Scissors"
	echo "Q) Quit"
	echo ""

	if ! read -r -p "Your choice: " player_choice; then
		break
	fi

	if [[ "$player_choice" == "q" || "$player_choice" == "Q" ]]; then
		break
	fi

######################################
# 4. Player choice validation
######################################

case "$player_choice" in
	1)
		player="Rock"
		;;
	2)
		player="Paper"
		;;
	3)
		player="Scissors"
		;;
	*)
		echo "Invalid choice. Please try again."
		continue
		;;
esac

echo "You chose: $player"

######################################
# 5. Random computer selection
######################################

computer_choice=$((RANDOM % 3 + 1))
case "$computer_choice" in
	1)
		computer="Rock"
		;;
	2)
		computer="Paper"
		;;
	3)
		computer="Scissors"
		;;
esac

echo "Computer chose: $computer"

######################################
# 6. Determine the winner
######################################

if [[ "$player" == "$computer" ]]; then
	echo -e "${YELLOW}It's a tie!${RESET}"
	echo "Computer: A worthy opponent... for now."
	win_streak=0
	((ties++))

elif [[ "$player" == "Rock" && "$computer" == "Scissors" ]]; then
	echo "Rock crushes Scissors!"
	echo -e "${GREEN}You win!${RESET}"
	echo "Computer: You got lucky! My CPU was distracted."
	((player_score++))
	((win_streak++))

elif [[ "$player" == "Paper" && "$computer" == "Rock" ]]; then
	echo "Paper covers Rock!"
	echo -e "${GREEN}You win!${RESET}"
	echo "Computer: You got lucky! My CPU was distracted."
	((player_score++))
	((win_streak++))

elif [[ "$player" == "Scissors" && "$computer" == "Paper" ]]; then
	echo "Scissors cut Paper!"
	echo -e "${GREEN}You win!${RESET}"
	echo "Computer: You got lucky! My CPU was distracted."
	((player_score++))
	((win_streak++))

else
	echo -e "${RED}The computer wins!${RESET}"
	echo "Computer: Imagine losing to a BASH script!"
	((computer_score++))
	win_streak=0
fi

######################################
# 12. Win streak tracking
######################################

if [[ $win_streak -ge 3 ]]; then
	echo -e "${GREEN}${win_streak}-WIN STREAK! THE TERMINAL FEARS YOU!${RESET}"
fi

echo "Current win streak: $win_streak"

######################################
# 7. Display current scores
######################################

((total_games++))

echo ""
echo "==============================="
echo "Score:"
echo "Player: $player_score"
echo "Computer: $computer_score"
echo "==============================="

done

######################################
# 8. Display final scores
######################################

echo ""
echo "==============================="
echo "         FINAL SCORE           "
echo "==============================="
echo "Player: $player_score"
echo "Computer: $computer_score"
echo "==============================="

if [[ $player_score -gt $computer_score ]]; then
	echo "You are the Bash Battle Champion!!"

elif [[ $player_score -lt $computer_score ]]; then
	echo "The computer is victorious!"

else
	echo "The battle ends in a draw!"

fi

######################################
# 13. Game stats
######################################

if [[ $total_games -gt 0 ]]; then
	win_percentage=$((player_score * 100 / total_games))
else
	win_percentage=0
fi

echo ""
echo "================================"
echo "        GAME STATISTICS         "
echo "================================"
echo "Total games: $total_games"
echo "Wins: $player_score"
echo "Losses: $computer_score"
echo "Ties: $ties"
echo "Win percentage: $win_percentage%"
echo "================================"
echo "Thanks for playing Bash Battle!"
