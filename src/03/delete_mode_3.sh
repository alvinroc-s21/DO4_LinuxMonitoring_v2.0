#!/bin/bash

delete_mode_3()
{

read -rp "Введите абсолютный путь к директории для очистки: " dir
if ! [[ -d "$dir" ]]; then
echo "Директория $dir не найдена!"
return 1
fi

read -rp "Введите маску имени (символы_дата, например az_120226): " mask

 if [[ ! "$mask" =~ ^[a-zA-Z]+_[0-9]{6}$ ]]; then
  echo "Маска должна быть формата символы_дата, например az_120226"
 return 1
 fi
 
 
 prefix="${mask%%_*}"
 date="${mask##*_}"

 char_class="[$prefix]"
 regex=".*/${prefix}${char_class}*_${date}$"

 mapfile -t matches < <(
 find "$dir" -mindepth 1 -maxdepth 1 -type d \
 -regextype posix-extended -regex "$regex"
 )
  if [[ ${#matches[@]} -eq 0 ]]; then
  echo "Папки с маской имени $mask не найдены!"
  return 1
 fi
for folder in "${matches[@]}"; do
  rm -rf "$folder"
done
echo "Папки с маской имени $mask успешно удалены!"
}
