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

## TODO: Как получить хранилище с ключами и сертификат ? 
