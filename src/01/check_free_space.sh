#!/bin/bash

check_free_space() {
    local path="$1"
    local free_kb

    free_kb="$(df -k "$path" | awk 'NR==2 {print $4}')"

    if [[ -z "$free_kb" ]]; then
        echo "Ошибка получения свободного места"
        return 1
    fi

    if [[ "$free_kb" -le 1048576 ]]; then
        echo "Свободного места меньше 1 ГБ: $((free_kb/1024)) МБ"
        return 1
    fi

    return 0
}
