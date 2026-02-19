#!/bin/bash

 
    
if [[ $# -ne 1 ]]; then
    echo "Введите: $0 {1|2|3|4}"
    exit 1
fi
if [[ ! "$1" =~ ^[1-4]$ ]]; then
    echo "Параметр должен быть числом, 1, 2, 3 или 4"
    exit 1
fi

read -rp "Введите абсолютный путь к лог файлу: " LOG_DIR
    
if [[ ! -d "$LOG_DIR" ]]; then
    echo "Директория не найдена: $LOG_DIR"
    exit 1
fi

case "$1" in
    1)
        awk '{print $0}' "$LOG_DIR"/*.log | sort -k9,9n
        ;;

    2)
        awk '{print $1}' "$LOG_DIR"/*.log | sort | uniq
        ;;

    3)
        awk '$9 ~ /^[45][0-9][0-9]$/ {print $0}' "$LOG_DIR"/*.log
        ;;

    4)
        awk '$9 ~ /^[45][0-9][0-9]$/ {print $1}' "$LOG_DIR"/*.log | sort | uniq
        ;;

    *)
        echo "Неверный параметр. Используйте 1, 2, 3 или 4."
        exit 1
        ;;
esac
