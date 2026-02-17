#!/bin/bash

check () {
if [[ $# -ne 1 ]]; then
    echo "ќшибка! ¬ведите один параметр, 1, 2 или 3"
    return 1
fi

local mode="$1"

if [[ ! "$mode" =~ ^[1-3]$ ]]; then
    echo "ѕараметр должен быть числом, 1, 2 или 3"
    return 1
fi
return 0
}