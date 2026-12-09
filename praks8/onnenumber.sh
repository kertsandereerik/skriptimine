#!/bin/bash

for ((arv=1000; arv<=9999; arv++)); do
    n=$arv

    while ((n > 9)); do
        summa=0

        while ((n > 0)); do
            summa=$((summa + n % 10))
            n=$((n / 10))
        done

        n=$summa
    done

    if ((n == 7)); then
        echo "$arv"
    fi
done


