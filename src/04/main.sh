#!/bin/bash

DAYS=5
OUTPUT_DIR="./nginx_logs"
START_DATE=$(date -d "4 days ago" +"%Y-%m-%d")

mkdir -p "$OUTPUT_DIR"

STATUS_CODES=(200 201 400 401 403 404 500 501 502 503)
#200 - OK: Запрос успешно выполнен
#201 - Created: Запрос успешно выполнен и в результате был создан новый ресурс
#400 - Bad Request: Сервер не может обработать запрос из-за ошибки клиента(например, неправильный синтаксис, формат или маршрутизация запроса)
#401 - Unauthorized: Требуется аутентификация
#403 - Forbidden: Клиент не имеет прав доступа к контенту
#404 - Not Found: Сервер не может найти запрашиваемый ресурс
#500 - Internal Server Error: На сервере произошла ошибка, в результате которой он не может успешно обработать запрос 
#501 - Not Implemented: Метод запроса не поддерживается сервером 
#502 - Bad Gateway: Сервер получил недопустимый ответ от вышестоящего сервера
#503 - Service Unavaliable: Сервер временно недоступен


METHODS=(GET POST PUT PATCH DELETE)
URLS=(
    "/"
    "/login"
    "/logout"
    "/api/v1/users"
    "/api/v1/orders"
    "/admin"
    "/products"
    "/search?q=test"
    "/cart"
    "/checkout"
)
USER_AGENTS=(
    "Mozilla/5.0"
    "Google Chrome"
    "Opera"
    "Safari"
    "Internet Explorer"
    "Microsoft Edge0"
    "Crawler Bot"
    "library and net tool"
)

generate_ip() {
    echo "$((RANDOM%256)).$((RANDOM%256)).$((RANDOM%256)).$((RANDOM%256))"
}

generate_size() {
    echo $((RANDOM%5000 + 200))
}

for ((d=0; d<DAYS; d++)); do 
  CURRENT_DATE=$(date -d "$START_DATE + $d day" +"%Y-%m-%d")
  LOG_FILE="$OUTPUT_DIR/nginx_log_$CURRENT_DATE.log"
  RECORDS=$((RANDOM%901 + 100)) 
  echo "Создание файла $LOG_FILE. Количество записей: $RECORDS" 
  start_of_day=$(date -d "$CURRENT_DATE 00:00:00" +%s)
  current_timestamp=$start_of_day

for ((i=0; i<RECORDS; i++)); do

   
    increment=$((RANDOM % 200 + 1))
    next_timestamp=$((current_timestamp + increment))


    end_of_day=$((start_of_day + 86399))
    if (( next_timestamp > end_of_day )); then
        next_timestamp=$end_of_day
    fi

    current_timestamp=$next_timestamp

    log_date=$(date -d "@$current_timestamp" +"%d/%b/%Y:%H:%M:%S +0000")

    ip=$(generate_ip)
    status=${STATUS_CODES[$RANDOM % ${#STATUS_CODES[@]}]}
    method=${METHODS[$RANDOM % ${#METHODS[@]}]}
    url=${URLS[$RANDOM % ${#URLS[@]}]}
    agent=${USER_AGENTS[$RANDOM % ${#USER_AGENTS[@]}]}
    size=$(generate_size)

    echo "$ip - - [$log_date] \"$method $url HTTP/1.1\" $status $size \"-\" \"$agent\"" >> "$LOG_FILE"

done
done

echo "Генерация завершена!"
