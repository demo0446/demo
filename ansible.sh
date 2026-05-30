#!/bin/bash

set -e

# ===== НАСТРОЙКИ =====
HQ_SRV_IP="192.168.100.1"
HQ_CLI_IP="192.168.200.10"

ANSIBLE_USER="root"
ANSIBLE_PASSWORD="P@ssw0rd"

# ===== УСТАНОВКА ANSIBLE =====
apt-get update
apt-get install -y ansible sshpass

# ===== СОЗДАНИЕ КАТАЛОГА =====
mkdir -p /etc/ansible

# ===== КОНФИГ ANSIBLE =====
cat > /etc/ansible/ansible.cfg <<EOF
[defaults]
inventory = /etc/ansible/hosts
host_key_checking = False
interpreter_python = /usr/bin/python3
EOF

# ===== INVENTORY =====
cat > /etc/ansible/hosts <<EOF
[exam]
hq-srv ansible_host=${HQ_SRV_IP} ansible_user=${ANSIBLE_USER} ansible_password=${ANSIBLE_PASSWORD}
hq-cli ansible_host=${HQ_CLI_IP} ansible_user=${ANSIBLE_USER} ansible_password=${ANSIBLE_PASSWORD}

[exam:vars]
ansible_connection=ssh
ansible_ssh_common_args='-o StrictHostKeyChecking=no'
EOF

# ===== ПРОВЕРКА =====
ansible all -m ping
