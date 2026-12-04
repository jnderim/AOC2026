#!/bin/bash

total=0

while IFS= read -r line || [[ -n "$line" ]]; do
    line=${line//$'\r'/}
    [[ -z "$line" ]] && continue
    len=${#line}

    for ((p=1; p<=len; p++)); do
        ok=1
        for ((r=0; r<p; r++)); do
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
            ((total += p))
            break
        fi
    done
done < "${1:-input.txt}"

echo "$total"
