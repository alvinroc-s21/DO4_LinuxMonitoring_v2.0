#!/bin/bash

source check_2_parameter.sh
source check_3_parameter.sh

validate() {

    echo "Параметры внутри validate: '$1' '$2' '$3'" >&2
    
     [[ $# -ne 3 ]] && { echo "Ошибка! Вы должны ввести 3 параметра"; return 1; }
     
    local dir
    dir="$(pwd)"
    local abcdir
    abcdir=$1
    
   if [[ "$dir" == *bin* ]] || [[ "$dir" == *sbin* ]]; then
        echo "Ошибка! Текущая директория не должна содержать bin/sbin!"
        return 1
    fi

    if [[ ! "$abcdir" =~ ^[a-zA-Z]{1,7}$ ]]; then
        echo "Ошибка: Параметр 1 должен содержать только английские буквы, 1-7 символов"
        echo "Вы ввели: '$abcdir'"
        return 1
    fi
    
    
    if [[ $(echo "$abcdir" | grep -o . | sort | uniq -d) ]]; then
        echo "Ошибка в 1 параметре! Замените повторяющиеся символы"
        return 1
    fi
   
    check_2_parameter "$2" || return 1
    check_3_parameter "$3" || { echo "Ошибка! Параметр 3 должен быть числом, формата ЧИСЛОкб, не больше 100кб"; return 1; }

    return 0
}
