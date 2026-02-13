#!/bin/bash

check_2_parameter() {
    local parameter_2="$1"

    if ! [[ "$parameter_2" =~ ^[A-Za-z]{1,7}\.[A-Za-z]{1,3}$ ]]; then
    echo "Ошибка во 2 параметре! Формат: имя.расширение"
      return 1
    fi

    local filename="${parameter_2%.*}"
    local len_filename=${#filename}
    local ext="${parameter_2#*.}"

       local len_ext=${#ext}

       if [ $len_filename -gt 7 ]; then
        echo "Ошибка во 2 параметре! Имя не должно превышать 7 символов"
        return 1
    fi

    if [ $len_ext -eq 0 ]; then
        echo "Ошибка во 2 параметре! Расширение не может быть пустым"
        return 1
    fi

    if [ $len_ext -gt 3 ]; then
        echo "Ошибка во 2 параметре! Расширение — максимум 3 символа"
        return 1
    fi

    for (( o=0; o<len_filename; o++ )); do
        p=$((o+1))
        for (( ; p<len_filename; p++ )); do
            first=${filename:$o:1}
            second=${filename:$p:1}
            if [[ $first == $second ]]; then
                echo "Ошибка во 2 параметре! Повторяющиеся символы в имени файла"
                return 1
            fi
        done
    done
    return 0
}
