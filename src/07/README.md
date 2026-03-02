## Part 7.  Prometheus и Grafana



Установи и настрой Prometheus и Grafana на виртуальную машину.

Prometheus 

`sudo apt install prometheus`
`sudo systemctl start prometheus`

`sudo systemctl enable prometheus`

![1](1.png)

Grafana

`curl https://packagecloud.io/gpg.key | sudo apt-key add -`
`sudo add-apt-repository "deb https://packagecloud.io/grafana/stable/debian/ stretch main"`
`sudo apt-cache policy grafana`
`sudo apt install grafana`
`sudo systemctl start grafana-server`

`sudo systemctl enable grafana-server`

![2](2.png)

Получи доступ к веб-интерфейсам Prometheus и Grafana с локальной машины.

http://192.168.2.68:3000

![grafana](grafana.png)

http://192.168.2.68:9090

![prometheus](prometheus.png)

Добавь на дашборд **Grafana** отображение ЦПУ, доступной оперативной памяти, свободное место и кол-во операций ввода/вывода на жестком диске.



![dashboard](dashboard.png)

Запусти свой bash-скрипт из Части 2

Посмотри на нагрузку жесткого диска (место на диске и операции чтения/записи).

![после запуска скрипта](после запуска скрипта.png)

Установи утилиту **stress** и запусти команду `stress -c 2 -i 1 -m 1 --vm-bytes 32M -t 10s`

Посмотри на нагрузку жесткого диска, оперативной памяти и ЦПУ.

`stress -c 2 -i 1 -m 1 --vm-bytes 32M -t 10s`

![s](s.png)

-c 2 — нагрузка на 2 CPU ядра (вычислительная нагрузка)
-i 1 — 1 поток для нагрузки ввода/вывода (I/O стресс)
-m 1 — 1 поток для нагрузки на память (выделение и освобождение памяти)
--vm-bytes 32M — использовать 32 мегабайта памяти для стресс-теста
-t 10s — продолжительность теста 10 секунд

![stress](stress.png)
