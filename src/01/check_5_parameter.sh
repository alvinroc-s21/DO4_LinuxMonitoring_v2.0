#!/bin/bash

check_5_parameter() {
    local parameter_5="$1"

    if ! [[ "$parameter_5" =~ ^[A-Za-z]{1,7}\.[A-Za-z]{1,3}$ ]]; then
    echo "Ошибка в 5 параметре! Формат: имя.расширение"
      return 1
    fi

    local filename="${parameter_5%.*}"
    local len_filename=${#filename}
    local ext="${parameter_5#*.}"

       local len_ext=${#ext}

       if [ $len_filename -gt 7 ]; then
        echo "Ошибка в 5 параметре! Имя не должно превышать 7 символов"
        return 1
    fi

    if [ $len_ext -eq 0 ]; then
        echo "Ошибка в 5 параметре! Расширение не может быть пустым"
        return 1
    fi

    if [ $len_ext -gt 3 ]; then
        echo "Ошибка в 5 параметре! Расширение — максимум 3 символа"
        return 1
    fi

    for (( o=0; o<len_filename; o++ )); do
        p=$((o+1))
        for (( ; p<len_filename; p++ )); do
            first=${filename:$o:1}
            second=${filename:$p:1}
            if [[ $first == $second ]]; then
                echo "Ошибка в 5 параметре! Повторяющиеся символы в имени файла"
                return 1
            fi
        done
    done

    return 0
}
