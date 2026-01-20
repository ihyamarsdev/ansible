#!/bin/bash

# Daftar peran yang akan diinstal
roles=(
    "geerlingguy.repo-epel"
    "geerlingguy.git"
    "geerlingguy.ansible"
    "geerlingguy.docker"
    "geerlingguy.pip"
    "geerlingguy.nodejs"
)

# Direktori tujuan untuk menginstal peran
role_path="roles/"

# Perulangan untuk menginstal setiap peran
for role in "${roles[@]}"; do
    ansible-galaxy role install "$role" -p "$role_path"
done