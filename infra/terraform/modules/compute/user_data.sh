#!/bin/sh
export DEBIAN_FRONTEND=noninteractive
until apt-get install -y openssh-server python3; do
  sleep 5
  apt-get update || true
done
mkdir -p /run/sshd
/usr/sbin/sshd
