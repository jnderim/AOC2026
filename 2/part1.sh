text=$(cat input.txt)

pos=0
steps=0

for (( i=0; i<${#text}; i++ )); do
    char=${text:$i:1}

    if [ "$char" == "r" ]; then target=0; fi
    if [ "$char" == "o" ]; then target=1; fi
    if [ "$char" == "y" ]; then target=2; fi
    if [ "$char" == "g" ]; then target=3; fi
    if [ "$char" == "b" ]; then target=4; fi
    if [ "$char" == "v" ]; then target=5; fi

    if [ $target -gt $pos ]; then
        dist=$((target - pos))
    else
        dist=$((target - pos + 6))
    fi

    steps=$((steps + dist))
    pos=$target
done

echo "Result Part 1: $steps"
