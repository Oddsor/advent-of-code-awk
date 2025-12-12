BEGIN {
    FS="-"
    RS=","
}

{
    for (i=$1;i<=$2;i++) {
        if (substr(i, 0, length(i) / 2) == substr(i, (length(i) / 2) + 1)) {
            sum+=i
        }
    }
} 

END { 
    print sum
}