#!/bin/bash

# roygbv traversal

# each waypoint is of the same value?

# struggling to fully understand the problem

# as in, is the robot starting at the *first* red waypoint present, or is it asserting that it must traverse some set of waypoints in order from first start? u
# if so then it's just traversal of oygbv until it hits the next?

# so I could create a lookup table...
# or I could just make it fill in the gaps until it reaches the next one indefinitely..?
     
PROGRESSION=( R O Y G B V )

INPUTFILE="input"

traverseFromTo()
{
    from=$1
    to=$2

    PROGRESSION=( r o y g b v )
    COMPLETED=false
    i=0
    counter=0
    hitStart=false
    hitEnd=true
    upperbound=${#PROGRESSION[@]}
    ((upperbound-=1))

    if [[ $to = "" ]]; then
        echo 0
        return
    fi

    while [ $COMPLETED = false ]; do
        # echo "on ${PROGRESSION[i]}"
        currentChar="${PROGRESSION[i]}"
        if [ $i -eq $upperbound ]; then
            i=0
        else
            ((i++))
        fi
        ((counter++))

        if [ "$currentChar" = "$from" ] && [ $hitStart = false ]; then
            hitStart=true
            counter=0
        fi

        if [ "$currentChar" = "$to" ] && [ $hitStart = true ] && [ $counter -gt 0 ]; then
            # finish condition
            COMPLETED=true
        fi
    done
    echo "$counter"
}


TOTALCOUNTER=0
INITIAL_START="r"
# fromChar=$INITIAL_START

while read -n 1 character; do
    if [ "$TOTALCOUNTER" -eq 0 ]; then
        fromChar="$INITIAL_START"
    else
        fromChar="$toChar"
    fi

    toChar="$character"
    result="$(traverseFromTo $fromChar $toChar)"
    echo "$fromChar to $toChar: $result"
    TOTALCOUNTER=$((TOTALCOUNTER+result))
    #((TOTALCOUNTER+=result))
done < "$INPUTFILE"

echo "$TOTALCOUNTER"

#traverseFromTo "G" "Y"





# STARTINGLETTER="R"

# CURRENT=""
# NEXT=""

# DISTANCE=

# # case CURRENT in
    
# #     R

        
# #     O)
# #     Y)
# #     G)
# #     B)
# #     V)

    
# #     *)
# #         # this is the starting case, we inherently start on R in the problem
# #         NEXT=$STARTINGLETTER
# # esac