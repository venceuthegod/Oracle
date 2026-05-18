#!/data/data/com.termux/files/usr/bin/bash

RED='\033[1;31m'
GREEN='\033[1;32m'
WHITE='\033[1;37m'
CYAN='\033[1;36m'
GRAY='\033[0;90m'
NC='\033[0m'

clear

echo -e "${RED}"

cat << "EOF"

 ██████╗ ██████╗  █████╗  ██████╗██╗     ███████╗
██╔═══██╗██╔══██╗██╔══██╗██╔════╝██║     ██╔════╝
██║   ██║██████╔╝███████║██║     ██║     █████╗
██║   ██║██╔══██╗██╔══██║██║     ██║     ██╔══╝
╚██████╔╝██║  ██║██║  ██║╚██████╗███████╗███████╗
 ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝╚══════╝╚══════╝

EOF

echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${WHITE}          ORACLE INSTALLER SYSTEM${NC}"
echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

echo -e "${CYAN}[+] Updating repositories...${NC}"

pkg update -y >/dev/null 2>&1
pkg upgrade -y >/dev/null 2>&1

echo -e "${GREEN}[OK] Repositories updated.${NC}"
echo ""

packages=(
bash
curl
wget
git
python
python-pip
openssl
openssl-tool
whois
dnsutils
nmap
jq
grep
sed
coreutils
findutils
tar
zip
unzip
nano
vim
termux-tools
inetutils
net-tools
procps
parallel
tor
)

echo -e "${CYAN}[+] Installing packages...${NC}"
echo ""

for pkgname in "${packages[@]}"; do

echo -ne "${WHITE}→ ${pkgname} ${NC}"

pkg install "$pkgname" -y >/dev/null 2>&1

echo -e "${GREEN}[OK]${NC}"

done

echo ""
echo -e "${CYAN}[+] Installing Python modules...${NC}"
echo ""

pip install --upgrade pip >/dev/null 2>&1

modules=(
requests
urllib3
beautifulsoup4
bs4
lxml
dnspython
httpx
fake-useragent
colorama
rich
pyfiglet
)

for module in "${modules[@]}"; do

echo -ne "${WHITE}→ ${module} ${NC}"

pip install "$module" --quiet

echo -e "${GREEN}[OK]${NC}"

done

echo ""
echo -e "${CYAN}[+] Creating directories...${NC}"

mkdir -p reports
mkdir -p logs
mkdir -p temp
mkdir -p screenshots

chmod -R 777 reports logs temp

echo -e "${GREEN}[OK] Directories created.${NC}"

echo ""
echo -e "${CYAN}[+] Giving execution permissions...${NC}"

chmod +x Oracle.sh
chmod +x install.sh
chmod +x update.sh

echo -e "${GREEN}[OK] Permissions configured.${NC}"

echo ""
echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}        ORACLE INSTALLED SUCCESSFULLY${NC}"
echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

echo -e "${WHITE}Run ORACLE:${NC}"
echo "./Oracle.sh"
echo ""
