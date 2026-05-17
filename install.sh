#!/data/data/com.termux/files/usr/bin/bash

clear

echo "[+] Updating Termux..."
pkg update -y && pkg upgrade -y

echo ""
echo "[+] Installing packages..."

pkg install -y \
bash \
curl \
wget \
git \
python \
python-pip \
openssl \
openssl-tool \
whois \
dnsutils \
nmap \
jq \
grep \
sed \
coreutils \
findutils \
tar \
zip \
unzip \
nano \
vim \
termux-tools \
inetutils \
net-tools \
procps

echo ""
echo "[+] Installing Python modules..."

pip install --upgrade pip

pip install \
requests \
beautifulsoup4 \
bs4 \
lxml \
urllib3 \
dnspython \
httpx \
fake-useragent \
colorama \
rich \
pyfiglet

echo ""
echo "[+] Creating directories..."

mkdir -p ~/oracle/reports
mkdir -p ~/oracle/logs
mkdir -p ~/oracle/temp

echo ""
echo "[+] Giving permissions..."

chmod -R 777 ~/oracle

echo ""
echo "[✓] INSTALL COMPLETE!"
echo ""
echo "Run with:"
echo "./Oracle.sh"
