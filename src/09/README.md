### Part 9. Дополнительно. Свой node_exporter

Установим nginx, проверим версию:
`sudo apt update`
`sudo apt install nginx`
`nginx -v`

![nginx -v](nginx -v.png)

Запустим службу, проверим статус:

`sudo systemctl start nginx`
`sudo systemctl enable nginx`
`sudo systemctl status nginx`

![nginx active](nginx active.png)

Создаем сам скрипт:

`sudo nano main.sh` 

![скрипт](скрипт.png)

Теперь нужно в конфигурации nginx добавить локацию для отдачи метрик. Откроем файл с конфигурацией nginx:
`sudo nano /etc/nginx/sites-available/default`

![nginx config](nginx config.png)

Перезагружаем (можно еще проверить синтаксис с помощью команды `nginx -t`) :

`sudo systemctl reload nginx`

- Дальше нужно настроить Prometheus для сбора метрик с nginx:
  `sudo nano /etc/prometheus/prometheus.yml`

![prometheus config](prometheus config.png)

Перезапустим Prometheus и проверим работу службы:
`sudo systemctl restart prometheus`
`sudo systemctl status prometheus`

![prometheus active](C:\Users\gener\Documents\Project\DO4_LinuxMonitoring_v2.0.ID_356280-1\src\09\prometheus active.png)

Проверим появились ли в targets наши метрики:

![targets](targets.png)Создаем новый дашборд с нашими метриками:

![result](result.png)