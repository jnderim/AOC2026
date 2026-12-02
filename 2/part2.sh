#!/bin/bash

text=$(cat input.txt)

r=0; o=0; y=0; g=0; b=0; v=0

for (( i=0; i<${#text}; i++ )); do
    char=${text:$i:1}
    if [ "$char" == "r" ]; then r=$((r + 1)); fi
    if [ "$char" == "o" ]; then o=$((o + 1)); fi
    if [ "$char" == "y" ]; then y=$((y + 1)); fi
    if [ "$char" == "g" ]; then g=$((g + 1)); fi
    if [ "$char" == "b" ]; then b=$((b + 1)); fi
    if [ "$char" == "v" ]; then v=$((v + 1)); fi
done

pos=0
steps=0
total=$((r + o + y + g + b + v))

for (( i=0; i<total; i++ )); do
    for dist in 6 5 4 3 2 1; do
        target=$(( (pos + dist) % 6 ))

        if [ $target -eq 0 ] && [ $r -gt 0 ]; then
            r=$((r - 1)); steps=$((steps + dist)); pos=0; break
        fi
        if [ $target -eq 1 ] && [ $o -gt 0 ]; then
            o=$((o - 1)); steps=$((steps + dist)); pos=1; break
        fi
        if [ $target -eq 2 ] && [ $y -gt 0 ]; then
            y=$((y - 1)); steps=$((steps + dist)); pos=2; break
        fi
        if [ $target -eq 3 ] && [ $g -gt 0 ]; then
            g=$((g - 1)); steps=$((steps + dist)); pos=3; break
        fi
        if [ $target -eq 4 ] && [ $b -gt 0 ]; then
            b=$((b - 1)); steps=$((steps + dist)); pos=4; break
        fi
        if [ $target -eq 5 ] && [ $v -gt 0 ]; then
            v=$((v - 1)); steps=$((steps + dist)); pos=5; break
        fi
    done
done

echo "Result Part 2: $steps"
