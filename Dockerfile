FROM lscr.io/linuxserver/webtop:debian-kde

RUN set -eux; \
  apt-get update; \
  apt-get install -y --no-install-recommends ca-certificates curl; \
  install -d -m 755 /etc/apt/keyrings; \
  curl -fsSL https://packages.mozilla.org/apt/repo-signing-key.gpg -o /etc/apt/keyrings/mozilla.asc; \
  echo "deb [signed-by=/etc/apt/keyrings/mozilla.asc] https://packages.mozilla.org/apt mozilla main" > /etc/apt/sources.list.d/mozilla.list; \
  printf 'Package: *\nPin: origin packages.mozilla.org\nPin-Priority: 1000\n' > /etc/apt/preferences.d/mozilla; \
  curl -fsSL https://brave-browser-apt-release.s3.brave.com/brave-browser-archive-keyring.gpg -o /etc/apt/keyrings/brave.gpg; \
  echo "deb [signed-by=/etc/apt/keyrings/brave.gpg] https://brave-browser-apt-release.s3.brave.com/ stable main" > /etc/apt/sources.list.d/brave.list; \
  echo "deb http://deb.debian.org/debian trixie non-free" > /etc/apt/sources.list.d/nonfree.list; \
  apt-get update; \
  apt-get install -y --no-install-recommends chromium firefox brave-browser unrar xarchiver; \
  case "$(dpkg --print-architecture)" in amd64) arch=x86_64 ;; arm64) arch=arm64 ;; *) exit 1 ;; esac; \
  url="$(curl -fsSL -o /dev/null -w '%{url_effective}' https://github.com/anefzaoui/misterdownloadmanager/releases/latest)"; \
  ver="${url##*/v}"; \
  base="https://github.com/anefzaoui/misterdownloadmanager/releases/download/v$ver"; \
  deb="MisterDownloadManager-$ver-linux-$arch.deb"; \
  cd /tmp; \
  curl -fsSLO "$base/$deb"; \
  curl -fsSL "$base/SHA256SUMS.txt" | grep -F "$deb" | sha256sum -c -; \
  apt-get install -y "./$deb"; \
  rm -rf /tmp/* /var/lib/apt/lists/*

COPY wrapped-brave /usr/local/bin/wrapped-brave
RUN chmod +x /usr/local/bin/wrapped-brave \
  && sed -i 's#^Exec=[^ ]*#Exec=/usr/local/bin/wrapped-brave#' /usr/share/applications/*brave*.desktop
