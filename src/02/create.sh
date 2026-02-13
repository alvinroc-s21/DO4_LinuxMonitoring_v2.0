#!/bin/bash

source generate_name.sh
source dd.sh
source check_free_space.sh

create() {

    local dir="$(pwd)"
    local how_many_folders="$((RANDOM % 100 + 1))"
    local folder_symbols="$1"
    local how_many_files="$((RANDOM % 100 + 1))"
    local file_symbols="${2%.*}"
    local file_ext="${2#*.}"
    local size_number="${3%Mb}"

    local log_file
    local foldername=""
    local filename=""

   
    log_file="$dir/log.log"

    for (( i=0; i<how_many_folders; i++ )); do

        foldername="$(generate_name "$folder_symbols" "$i")"

        echo "Directory: $dir/$foldername, Created: $(date '+%Y-%m-%d %H:%M:%S')" >> "$log_file"

        local new_dir="$dir/$foldername"
        mkdir -p "$new_dir"

        for (( j=0; j<how_many_files; j++ )); do

            filename="$(generate_name "$file_symbols" "$j")"

            if ! check_free_space "$new_dir"; then
                echo "Недостаточно свободного места. Остановка."
                return 1
            fi

            if ! create_with_size_in_Mb "$new_dir/$filename.$file_ext" "$size_number"; then
                echo "Ошибка создания файла $new_dir/$filename.$file_ext"
                return 1
            fi

            echo "File: $new_dir/$filename.$file_ext, Created: $(date '+%Y-%m-%d %H:%M:%S'), Size: $size_number Mbytes" >> "$log_file"

        done
    done

    return 0
}
