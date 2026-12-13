#!/bin/bash

for ((i=0; i<3; i++)); do
    echo "Input A?B?C?D?E?"
    read key
    if [ "$key" = "A" ] || [ "$key" = "C" ] || [ "$key" = "D" ] || [ "$key" = "E" ]; then
        echo "Lose"
    elif [ "$key" = "B" ]; then
        echo "Win"
        break
    fi
done
