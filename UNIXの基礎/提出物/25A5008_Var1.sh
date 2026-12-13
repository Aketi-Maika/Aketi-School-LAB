#!/bin/bash

# ②-1 1列目の平均
awk '{sum+=$1} END{print sum/NR}' 25A5008_data1.txt > av1.txt

# ②-2 2列目の平均
awk '{sum+=$2} END{print sum/NR}' 25A5008_data1.txt > av2.txt

# ②-3 1列目の分散
a1=$(cat av1.txt)
awk -v a="$a1" '{sum+=($1-a)^2} END{print sum/NR}' 25A5008_data1.txt > va1.txt

# ②-4 2列目の分散
a2=$(cat av2.txt)
awk -v a="$a2" '{sum+=($2-a)^2} END{print sum/NR}' 25A5008_data1.txt > va2.txt
