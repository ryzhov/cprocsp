## Использование докер образа с установленным ПО КриптоПРО CSP (далее библиотека)

### Тег образа это версия библиотеки
```
docker.gtc.su/docker-image/cprocsp:5.0.13000-7
```

### Для работы с ключами надо подключить хранилище с ключами
```
--volume /var/opt/cprocsp:/var/opt/cprocsp
```

### Для установки лицензии передать переменную окружения CPROCSP_LICENSE
```
--env CPROCSP_LICENSE=5050N4003001BT72MA83QF3T0
```

### По умолчанию образ отдает номер лицензии
```shell
docker run --rm docker.gtc.su/docker-image/cprocsp:5.0.13000-7
```

### Получить версию библиотеки
```shell
docker run --rm  docker.gtc.su/docker-image/cprocsp:5.0.13000-7 csptest -keyset -verifycontext
```

### Просмотреть список контейнеров с ключами хоста (параметр -machinekeyset)
```shell
docker run --rm --volume /var/opt/cprocsp:/var/opt/cprocsp docker.gtc.su/docker-image/cprocsp:5.0.13000-7 csptest -keyset -machinekeyset -enum -fqcn -unique -silent
```

### Просмотреть список сертификатов в хранилище хоста (параметр -store mmy)
```shell
docker run --rm --volume /var/opt/cprocsp:/var/opt/cprocsp docker.gtc.su/docker-image/cprocsp:5.0.13000-7 certmgr -list -store mmy
```

## Как получить хранилище с ключами и сертификат (пример для сервиса mgtprint) ? 

### Копируем шаблон хранилища из образа
- переходим в рабочий каталог /var/www/cprocsp или любой другой
- копируем из образа каталог /var/opt/cprocsp в хост каталог /var/www/cprocsp/containers/mgtprint или любой другой

```shell
docker run --rm  -v /var/www/cprocsp:/mnt --entrypoint cp docker.gtc.su/docker-image/cprocsp:5.0.13000-7 -r /var/opt/cprocsp /mnt/containers/mgtprint
```

### Генерируем ключи: в интерактивном режиме вводим случайные данные
```shell
docker run -it --rm  -v /var/www/cprocsp/containers/mgtprint:/var/opt/cprocsp docker.gtc.su/docker-image/cprocsp:5.0.13000-7 csptest -keyset -newkeyset -machinekeyset -cont mgtprint
```

### Генерируем файл запроса на сертификат /var/www/cprocsp/containers/mgtprint/mgtprint.req
```shell
docker run --rm  -v /var/www/cprocsp/containers/mgtprint:/var/opt/cprocsp docker.gtc.su/docker-image/cprocsp:5.0.13000-7 cryptcp -creatrqst -dn "CN=mgtprint" -hashalg 1.2.643.7.1.1.2.2 -nokeygen -exprt -both -km -cont mgtprint  /var/opt/cprocsp/mgtprint.req
```

### Идем на сайт тестового УЦ КриптоПро и отправляем запрос на сертификат
- адрес сайта https://www.cryptopro.ru/certsrv/certrqxt.asp
- вставляем содержимое файла /var/www/cprocsp/containers/mgtprint/mgtprint.req в форму
- загружаем сертификат в Base64 кодировке, кладем в хранилище /var/www/cprocsp/containers/mgtprint/mgtprint.crt


### Устанавливаем сертификат в хранилище хоста (-store mmy)
```shell
docker run --rm -v /var/www/cprocsp/containers/mgtprint:/var/opt/cprocsp docker.gtc.su/docker-image/cprocsp:5.0.13000-7 certmgr -inst -store mmy -file /var/opt/cprocsp/mgtprint.crt -cont mgtprint
```

### Получаем список сертификатов в хранилище хоста (-store mmy)
- берем поле SubjectKeyID для экспорта сертификата - следующий шаг

```shell
docker run --rm -v /var/www/cprocsp/containers/mgtprint:/var/opt/cprocsp docker.gtc.su/docker-image/cprocsp:5.0.13000-7 certmgr -list -store mmy
```

### Экспортируем сертификат в кодировке base64 из хранилища хоста (-store mmy)
```shell
docker run --rm -v /var/www/cprocsp/containers/mgtprint:/var/opt/cprocsp docker.gtc.su/docker-image/cprocsp:5.0.13000-7 certmgr -export -store mmy -keyid=06a3284c0c45cfc0c28160690020b488d9ae18fa -base64 -dest /var/opt/cprocsp/mgtprint.cer
```
