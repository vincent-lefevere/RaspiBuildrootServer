#!/bin/bash
apt-get update
apt-get install -y --no-install-recommends build-essential ca-certificates wget pkg-config
apt-get install -y --no-install-recommends libssl-dev default-libmysqlclient-dev zlib1g-dev
wget -c https://github.com/proftpd/proftpd/archive/refs/tags/v1.3.9f.tar.gz
tar -xvzpf v1.3.9f.tar.gz
cd proftpd-1.3.9f
./configure --prefix=/usr --sysconfdir=/etc/proftpd --localstatedir=/run --libexecdir=/usr/lib/proftpd --mandir=/usr/share/man --enable-openssl --enable-ctrls --enable-dso --with-modules=mod_sftp:mod_sql:mod_sql_mysql
make
mkdir -p /tmp/rootfs
make install DESTDIR=/tmp/rootfs
rm -rf /tmp/rootfs/etc/proftpd
mkdir -p /tmp/rootfs/etc/proftpd
touch /tmp/rootfs/etc/proftpd/modules.conf
tar -cvzpf /tmp/proftpd.tar.gz -C /tmp/rootfs .
rm -rf /tmp/rootfs
cd ..
rm -rf proftpd-1.3.9f
rm v1.3.9f.tar.gz

