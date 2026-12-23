#!/usr/bin/bash

# Vagrantホスト側：Vagrantfileがあるディレクトリで実行
mkdir -p certs;cd $_

# CA
openssl genrsa -out ca.key 4096
openssl req -x509 -new -sha256 -days 3650 \
  -key ca.key -out ca.crt -subj "/CN=Internal Root CA"

# LB証明書
openssl genrsa -out lb.key 2048
openssl req -new -key lb.key -out lb.csr \
  -subj "/CN=www.example.com"

cat > lb.ext <<'EOF'
basicConstraints=critical,CA:FALSE
keyUsage=critical,digitalSignature,keyEncipherment
extendedKeyUsage=serverAuth
subjectAltName=DNS:www.example.com
EOF

openssl x509 -req -sha256 -days 825 \
  -in lb.csr -CA ca.crt -CAkey ca.key -CAcreateserial \
  -out lb.crt -extfile lb.ext

cat lb.crt lb.key > lb.pem

# Web証明書
openssl genrsa -out web.key 2048
openssl req -new -key web.key -out web.csr \
  -subj "/CN=web.example.com"

cat > web.ext <<'EOF'
basicConstraints=critical,CA:FALSE
keyUsage=critical,digitalSignature,keyEncipherment
extendedKeyUsage=serverAuth
subjectAltName=DNS:web.example.com
EOF

openssl x509 -req -sha256 -days 825 \
  -in web.csr -CA ca.crt -CAkey ca.key -CAserial ca.srl \
  -out web.crt -extfile web.ext

chmod 600 ca.key lb.key web.key lb.pem
cd -
