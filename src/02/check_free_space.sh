#!/bin/bash

check_free_space() {
    local path="$1"
    local free_space

    free_space="$(df -h "$path" | awk 'NR==2 {print $4}')" 

    if [[ -z "$free_space" ]]; then
        echo "Ошибка получения свободного места"
        return 1
    fi

    local space_num="${free_space%G}"
    if (( $(echo "$space_num < 1" | bc -l) )); then
        echo "Свободного места меньше 1 ГБ (доступно: $free_space)"
        return 1
    fi

    echo "Места достаточно: $free_space"
    return 0
}
