#!/bin/bash


# Подключаем только функции
source validate_parameters.sh
source created_folders_and_files.sh

# Проверка параметров
validate "$@" || exit 1

# Создание
create "$1" "$2" "$3" "$4" "$5" "$6" || exit 1

exit 0
