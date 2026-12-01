#!/bin/bash

for (( rida = 1; rida <= 5; rida++ )); do
    printf '%d.' "$rida"
    for (( veerg = 1; veerg <= 5; veerg++ )); do
        printf ' *'
    done
    printf '\n'
done
