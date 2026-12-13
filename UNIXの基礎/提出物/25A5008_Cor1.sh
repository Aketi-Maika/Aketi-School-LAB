#!/bin/bash

# ⑤-1 平均値を読み込み、共分散を計算する
a1=$(cat av1.txt)
a2=$(cat av2.txt)
cov=$(awk -v m1="$a1" -v m2="$a2" '{sum+=($1-m1)*($2-m2)} END{printf "%.3f", sum/NR}' 25A5008_data1.txt)

# ⑤-2 分散を読み込み、相関係数を計算して保存する
v1=$(cat va1.txt)
v2=$(cat va2.txt)
awk -v c="$cov" -v v1="$v1" -v v2="$v2" 'BEGIN{printf "%.3f\n", c/sqrt(v1*v2)}' > 25A5008_cor1.txt
