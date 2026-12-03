#!/bin/bash

awk '
{
    grid[NR] = $0
    cols = length($0)
}
END {
    count = 0
    for (r = 1; r <= NR; r++) {
        for (c = 1; c <= cols; c++) {
            if (substr(grid[r], c, 1) == "#") {
                for (d = 1; r + d <= NR && c + d <= cols; d++) {
                    if (substr(grid[r], c + d, 1) == "#" &&
                        substr(grid[r + d], c, 1) == "#" &&
                        substr(grid[r + d], c + d, 1) == "#") {
                        count++
                    }
                }
            }
        }
    }
    print count
}' "${1:-input.txt}"
