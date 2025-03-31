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

### Copy store template from image
docker run --rm  -v /var/www/cprocsp:/mnt --entrypoint cp docker.gtc.su/docker-image/cprocsp:5.0.13000-7 -r /var/opt/cprocsp /mnt/container-alice

### Generate keys
docker run -it --rm  -v /var/www/cprocsp/container-alice:/var/opt/cprocsp docker.gtc.su/docker-image/cprocsp:5.0.13000-7 csptest -keyset -newkeyset -machinekeyset -cont alice

### Generate cert request file
docker run --rm  -v /var/www/cprocsp/container-alice:/var/opt/cprocsp docker.gtc.su/docker-image/cprocsp:5.0.13000-7 cryptcp -creatrqst -dn "CN=alice" -hashalg 1.2.643.7.1.1.2.2 -nokeygen -exprt -both -km -cont alice  /var/opt/cprocsp/alice-cert.req

### Install cert in machine store (-store mmy)
docker run --rm -v /var/www/cprocsp/container-alice:/var/opt/cprocsp docker.gtc.su/docker-image/cprocsp:5.0.13000-7 certmgr -inst -store mmy -file /var/opt/cprocsp/alice.crt -cont alice

### List certs in machine store (-store mmy)
docker run --rm -v /var/www/cprocsp/container-alice:/var/opt/cprocsp docker.gtc.su/docker-image/cprocsp:5.0.13000-7 certmgr -list -store mmy

### Export certificate in base64 format from machine store (-store mmy)
docker run --rm -v /var/www/cprocsp/container-alice:/var/opt/cprocsp docker.gtc.su/docker-image/cprocsp:5.0.13000-7 certmgr -export -store mmy -keyid=46bbf0c289c170b5332e4316acb6c6f91d13858e -base64 -dest /var/opt/cprocsp/alice.cer
