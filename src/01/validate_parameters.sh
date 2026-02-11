#!/bin/bash
source check_5_parameter.sh
source check_6_parameter.sh

validate() {
    local dir=$1
    local abcdir=$3

   
    [[ $# -ne 6 ]] && { echo "Ошибка! Вы должны ввести 6 параметров"; return 1; }

    
    [[ ! -d "$dir" ]] && { echo "Ошибка: Директория '$dir' не существует"; return 1; }

   
    [[ ! "$2" =~ ^[0-9]+$ ]] || [[ ! "$4" =~ ^[0-9]+$ ]] && { echo "Ошибка: Параметры 2 и 4 должны быть числами"; return 1; }

    
    [[ ! "$abcdir" =~ ^[a-zA-Z]{1,7}$ ]] && { echo "Ошибка: Параметр 3 должен содержать только английские буквы, 1-7 символов"; return 1; }

   
    if [[ $(echo "$abcdir" | grep -o . | sort | uniq -d) ]]; then
        echo "Ошибка в 3 параметре! Замените повторяющиеся символы"
        return 1
    fi

   
    check_5_parameter "$5" || return 1
    check_6_parameter "$6" || { echo "Ошибка! Параметр 6 должен быть числом, формата ЧИСЛОкб, не больше 100кб"; return 1; }

    return 0
}
