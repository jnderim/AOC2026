#!/bin/bash
LC_ALL=C

line=$(tr -d '[:space:]' < "${1:-input.txt}")
len=${#line}

for ((p=1; p<=len; p++)); do
    ok=1
    for ((r=0; r<p && r+p<len; r++)); do
        color=""
        for ((i=r; i<len; i+=p)); do
            ch=${line:i:1}
            if [[ "$ch" != "?" ]]; then
                if [[ -z "$color" ]]; then
                    color="$ch"
                elif [[ "$color" != "$ch" ]]; then
                    ok=0
                    break 2
                fi
            fi
        done
    done

    if ((ok)); then
        echo "$p"
        exit 0
    fi
done
