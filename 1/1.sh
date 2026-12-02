#!/bin/bash

# get the most and least common values

INPUTFILE="input"

SORTEDBIGGEST="$(sort $INPUTFILE | uniq -c | sort -rn | head -3 | awk '{print $2}')"
SORTEDSMALLEST="$(sort $INPUTFILE | uniq -c | sort -n | head -3 | awk '{print $2}')"

calculateResult() {
    RESULT=-1
    while read line; do
    if [[ "$RESULT" = -1 ]]; then
        RESULT="$line"
        continue
    fi
    ((RESULT=RESULT*line))
    done <<< "$1"

    echo "$RESULT"
}

echo "Most common 3 multiplied"
echo "$(calculateResult "$SORTEDBIGGEST")"

echo "Least common 3 multiplied"
echo "$(calculateResult "$SORTEDSMALLEST")"
