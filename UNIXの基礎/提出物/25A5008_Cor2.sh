#!/bin/bash
awk '{x+=$1;y+=$2;xx+=$1^2;yy+=$2^2;xy+=$1*$2} END{n=NR;printf "%.3f\n",(n*xy-x*y)/sqrt((n*xx-x^2)*(n*yy-y^2))}' 25A5008_data1.txt
