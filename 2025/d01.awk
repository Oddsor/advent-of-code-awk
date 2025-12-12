BEGIN {
    pos = 50
    numzero1 = 0
    numzero2 = 0
}

{
    dir = substr($1, 0, 1) == "L" ? -1 : 1
    turns = substr($1, 2) + 0
    for (i = 0; i < turns; i++) {
        pos = pos + dir
        if (pos == -1) pos = 99
        if (pos == 100) pos = 0
        if (pos == 0) numzero2+=1
    }
    if (pos == 0) numzero1+=1
}

END {
    print "Part 1:" numzero1
    print "Part 2:" numzero2
}