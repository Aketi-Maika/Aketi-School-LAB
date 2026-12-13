#!/bin/bash

for ((i=0; i<3; i++)); do
    echo "Input A?B?C?D?E?:"
    read key
    case "$key" in
        B)       echo "Win"; break ;;
        A|C|D|E) echo "lose" ;;
        *)       echo "A〜Eで入力してください" ;;
    esac
done