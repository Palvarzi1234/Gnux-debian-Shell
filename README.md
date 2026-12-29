# webtop-debian13-kde

Debian 13 + KDE di browser, dengan Chromium, Firefox, Brave, unrar, Xarchiver, dan
[Mister Download Manager](https://github.com/anefzaoui/misterdownloadmanager).
Berbasis [LinuxServer Webtop](https://github.com/linuxserver/docker-webtop).

## Menjalankan

```bash
DURATION=1h bash startlinux.sh      # Cloud Shell: Web Preview port 3000
docker compose up -d --build        # PC: http://localhost:3000
```

Build pertama butuh beberapa menit.

## Jalankan lewat curl

```bash
mkdir -p Gnux-debian-Shell && curl -fsSL https://github.com/Palvarzi1234/Gnux-debian-Shell/archive/refs/heads/main.tar.gz | tar -xz --strip-components=1 -C Gnux-debian-Shell && DURATION=1h bash Gnux-debian-Shell/startlinux.sh
```

Setelah build selesai, buka port 3000 (Cloud Shell: Web Preview > Change port).

## Catatan

- Login dan pengaturan tersimpan di `~/webtop-debian13-kde` (atau `./config` untuk Compose). Jangan dibagikan atau di-commit.
- Brave dijalankan dengan `--no-sandbox`; hindari membuka situs yang tidak tepercaya.
- Port hanya terbuka di localhost. Jangan dibuka ke jaringan tanpa password.
- Ekstensi MDM dipasang sendiri dari toko ekstensi di tiap browser.
