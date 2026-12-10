#!/bin/sh

# Instalación OpenSSL (necesita versión con soporte ML-DSA, OpenSSL 3.5+)
apt-get install openssl

# Limitar permisos de los ficheros generados
umask 077

# Generar clave privada ML-DSA-65 para la CA raíz
openssl genpkey -algorithm ML-DSA-65 -out MyRootCA.key

# Generar certificado autofirmado de CA raíz (MyRootCA.pem)
# CN y SAN adaptados a hackingyseguridad.es
openssl req -x509 -new -key MyRootCA.key -days 1024 -out MyRootCA.pem \
  -subj '/CN=hackingyseguridad.es/O=HACKING Y SEGURIDAD .COM/C=ES' \
  -addext 'subjectAltName=DNS:hackingyseguridad.es,DNS:www.hackingyseguridad.es' \
  -addext 'basicConstraints=critical,CA:TRUE' \
  -addext 'keyUsage=critical,keyCertSign,cRLSign'

# Convertir MyRootCA.pem en MyRootCA.crt para Windows (formato DER)
openssl x509 -outform der -in MyRootCA.pem -out MyRootCA.crt

# Convertir MyRootCA.pem en MyRootCA.der
openssl x509 -outform der -in MyRootCA.pem -out MyRootCA.der

# (Opcional) Verificar el certificado generado
openssl x509 -in MyRootCA.pem -text -noout
