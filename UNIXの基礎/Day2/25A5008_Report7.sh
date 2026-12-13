#!/bin/bash

for ((i=0 ; i<3 ; i++))
	do
		echo "Input A?B?C?D?E?";
		read key
		case "$key" in
			"A"|"C"|"D"|"E") echo "Lose";;
			"B") echo "Win";
				break;;
			esac
	done
