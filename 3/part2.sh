#!/bin/bash

awk '
{
    for (c = 1; c <= length($0); c++) {
        if (substr($0, c, 1) == "#") {
            grid[NR, c] = 1
            n++
            tr[n] = NR
            tc[n] = c
        }
    }
}
END {
    count = 0
    for (i = 1; i <= n; i++) {
        r1 = tr[i]; c1 = tc[i]
        for (j = 1; j <= n; j++) {
            dr = tr[j] - r1
            dc = tc[j] - c1
            if (dr >= 0 && dc > 0) {
                if (((r1 + dr + dc, c1 + dc - dr) in grid) &&
                    ((r1 + dc,      c1 - dr)      in grid)) {
                    count++
                }
            }
        }
    }
    print count
}' "${1:-input.txt}"
