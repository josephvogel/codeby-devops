#!/bin/bash
set -e
#Deploy web server with self-signed ssl crt
#
ROLE="${1:-}"
M_DOME=myplace.local
CERT_FILE=/vagrant/ssl/apache-selfsigned.crt
HEAD_HOST="127.0.0.1 localhost
192.168.1.103 myplace.local www.myplace.local
192.168.1.103 server.myplace.local server
192.168.1.104 client.myplace.local client
# The following lines are desirable for IPv6 capable hosts
::1     ip6-localhost ip6-loopback
fe00::0 ip6-localnet
ff00::0 ip6-mcastprefix
ff02::1 ip6-allnodes
ff02::2 ip6-allrouters
127.0.2.1 $(hostname).myplace.local $(hostname)
127.0.1.1 $(hostname).myplace.local $(hostname)
"
#
if [ "$ROLE" = "server" ]; then
#
   echo "$HEAD_HOST" > /etc/hosts
   apt update && apt upgrade -y
   apt install -y apache2
   openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
   -keyout /vagrant/ssl/apache-selfsigned.key \
   -out /vagrant/ssl/apache-selfsigned.crt \
   -subj "/CN=myplace.local" \
   -config <(printf "[req]\ndistinguished_name=req\nx509_extensions=san\nprompt=no\n[san]\nsubjectAltName=@alt_names\n[alt_names]\nDNS.1=*.myplace.local\nDNS.2=myplace.local\nDNS.3=www.myplace.local\n")
# ssl options for apache
   a2enmod ssl
   a2enmod rewrite
   a2ensite default-ssl.conf

#Add path 2 certs&key
sed -i '
  s|SSLCertificateFile[[:space:]]*/etc/ssl/certs/ssl-cert-snakeoil.pem|SSLCertificateFile /vagrant/ssl/apache-selfsigned.crt|g
  s|SSLCertificateKeyFile[[:space:]]*/etc/ssl/private/ssl-cert-snakeoil.key|SSLCertificateKeyFile /vagrant/ssl/apache-selfsigned.key|g
' /etc/apache2/sites-available/default-ssl.conf
#

sed -i "
2iServerName ${M_DOME}
2iServerAlias www.${M_DOME}
2iRedirect permanent / https://${M_DOME}/
" /etc/apache2/sites-available/000-default.conf

sed -i "
2iServerName ${M_DOME}
" /etc/apache2/sites-available/default-ssl.conf

apache2ctl configtest && systemctl restart apache2

fi

 if [ "$ROLE" = "client" ]; then
    
    echo "$HEAD_HOST" > /etc/hosts

    for i in $(seq 1 80); do
        [ -f "$KEY_FILE.pub" ] && break
        echo "Waiting for public key from client... ($i)"
        sleep 2
    done

    if [ ! -f "$CERT_FILE" ]; then
        echo "ERROR: public key not found in /vagrant/ssl" >&2
        exit 1
    fi
install -m 600 ${CERT_FILE} /usr/local/share/ca-certificates/
update-ca-certificates

 fi

exit 0
