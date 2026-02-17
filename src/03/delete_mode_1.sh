#!/bin/bash

delete_mode_1() {
    local log_file
    read -rp "Введите абсолютный путь к лог файлу: " log_file

    if [[ ! -f "$log_file" ]]; then
        echo "Лог файл $log_file не найден!"
        return 1
    fi

    while IFS= read -r line; do
        if [[ "$line" =~ ^Directory:[[:space:]](.+), ]]; then
            local path="${BASH_REMATCH[1]}"
            if [[ -d "$path" ]]; then
                echo "Удаление директории: $path"
                rm -rf "$path"
            else
                echo "Путь не найден или не является директорией: $path"
            fi
        fi
    done < "$log_file"

    echo "Папки записанные в $log_file были успешно удалены!"
}
