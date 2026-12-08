#!/bin/bash
######################################
# 1. Welcome message
######################################
echo "=============================="
echo "        BASH BATTLE!"
echo "    Rock, Paper, Scissors"
echo "=============================="
echo "Prepare to battle the computer!"
######################################
# 2. Initialize scores
######################################
player_score=0
computer_score=0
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

	read -p "Your choice: " player_choice

	if [[ "$player_choice" == "q" || "$player_choice" == "Q" ]]; then
		break
	fi

done

