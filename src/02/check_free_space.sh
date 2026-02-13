#!/bin/bash

check_free_space() {

    local free_space
    free_space=$(df -h / | awk 'NR==2 {print $4}')

    if [[ -z "$free_space" ]]; then
        echo "Ошибка получения свободного места"
        return 1
    fi

   
    local number unit
    number="${free_space%[KMGTP]}"
    unit="${free_space: -1}"

   
    local free_mb

    case "$unit" in
        T)
            free_mb=$(awk "BEGIN {print $number * 1024 * 1024}")
            ;;
        G)
            free_mb=$(awk "BEGIN {print $number * 1024}")
            ;;
        M)
            free_mb="$number"
            ;;
        K)
            free_mb=$(awk "BEGIN {print $number / 1024}")
            ;;
        *)
            echo "Неизвестная единица измерения: $free_space"
            return 1
            ;;
    esac

    # 1 ГБ = 1024 МБ
    if awk "BEGIN {exit !($free_mb > 1024)}"; then
        return 0
    else
        return 1
    fi
}