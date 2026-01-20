# Ansible Automation Project

Project ini berisi kumpulan playbook dan role Ansible untuk mengelola infrastruktur server, termasuk setup development environment menggunakan Vagrant.

## Struktur Direktori

*   `ansible.cfg` - Konfigurasi utama Ansible.
*   `Vagrantfile` - Definisi VM untuk local development (AlmaLinux 9 & Ubuntu 24.04/noble64).
*   `playbooks/` - Kumpulan playbook untuk berbagai task otomasi.
*   `roles/` - Reusable roles.
*   `hosts/` - File inventory server (default: `hosts/inventory.ini`).
*   `files/` & `templates/` - Aset statis dan template config.
*   `vaults/` - Penyimpanan variabel rahasia (encrypted).

## Local Development (Vagrant)

Project ini menyertakan konfigurasi Vagrant dengan provider VirtualBox untuk simulasi environment lokal.

### VM yang tersedia:
1.  **instance1** (AlmaLinux 9) - IP: `192.168.56.10`
2.  **instance2** (Ubuntu - Noble64) - IP: `192.168.56.11`
3.  **worker1** (AlmaLinux 9) - IP: `192.168.56.12`

### Cara Menjalankan VM:
```bash
# Menjalankan semua VM
vagrant up

# Menjalankan spesifik VM
vagrant up instance1
```

## Cara Penggunaan

Pastikan Ansible sudah terinstall. Konfigurasi default menunjuk ke inventory di `./hosts/inventory.ini`.

### Menjalankan Playbook
```bash
ansible-playbook playbooks/<nama_playbook>.yml
```

Untuk membatasi ke host tertentu:
```bash
ansible-playbook playbooks/<nama_playbook>.yml -l <target_host>
```

### Daftar Playbook Penting

Berikut adalah beberapa playbook utama dalam folder `playbooks/`:

*   **Setup Server:**
    *   `000.insert-color-root-shell.yml` - Setup color shell untuk root.
    *   `000.update-source.yml` - Update source repo paket.
    *   `01.testing-docker.yml` - Testing & Setup Docker.
    *   `10.install-kubernetes.yaml` - Installasi Kubernetes.

*   **Transfer File (Baru):**
    *   `15.copy-server-to-local.yml` - Download file/folder dari server ke local (Auto archive).
    *   `16.copy-local-to-server.yml` - Upload file/folder dari local ke server.

*   **Backup & Sync:**
    *   `04.backup-database-to-local.yml` - Backup database PostgreSQL.
    *   `09.synchronize-data-server.yaml` - Sinkronisasi data antar server.

## Prasyarat
*   Ansible Core 2.15+
*   Vagrant & VirtualBox (untuk testing lokal)
*   Python 3

## Konfigurasi
Cek `ansible.cfg` untuk pengaturan default. Secara default `host_key_checking` dimatikan untuk kemudahan development.
