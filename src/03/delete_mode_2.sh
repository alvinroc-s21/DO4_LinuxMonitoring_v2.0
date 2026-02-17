#!bin/bash

delete_mode_2()
{
read -rp "Введите абсолютный путь к директории для очистки: " dir
if ! [[ -d "$dir" ]]; then
echo "Директория $dir не найдена!"
return 1
fi

read -rp "Введите время начала (ГГГГ-MM-ДД ЧЧ:MM): " start_td
read -rp "введите время окончания   (ГГГГ-MM-ДД ЧЧ:MM): " end_td

start_sec=$(date -d "$start_td" +%s)
end_sec=$(date -d "$end_td" +%s)

if [[ "$start_sec" -ge "$end_sec" ]]; then
echo "Ошибка! Время начала должно быть меньше времени окончания!"
return 1
fi

find "$dir" -mindepth 1 -depth -type d -newermt "$start_td" ! -newermt "$end_td" -exec rm -rf {} \;
echo "Папки с файлами, созданные в директории $dir между $start_td и $end_td были успешно удалены!"
}



