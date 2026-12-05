#! /usr/bin/bash

set -euo pipefail

# check input file exists
if [ ! -f "$1" ]; then
    exit 1;
fi

IDs=$(sort -n "$1"	|	# make identical IDs contiguous
	  uniq -c	|	# count unique IDs
	  sort -nr	|	# sort descending
	  head -n 3	|	# get first 3
	  sed -E 's/^.* //')    # remove leading whitespace

# multiply result
result=1
for i in $IDs; do
    result=$(($result * $i))
done

echo $result
    

    
