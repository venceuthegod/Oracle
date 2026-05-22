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
echo -e "${WHITE}           ORACLE UPDATE SYSTEM${NC}"
echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

echo -e "${CYAN}[+] Updating repositories...${NC}"

pkg update -y >/dev/null 2>&1
pkg upgrade -y >/dev/null 2>&1

echo -e "${GREEN}[OK] Repositories updated.${NC}"
echo ""

packages=(
curl
wget
git
python
python-pip
openssl
whois
dnsutils
nmap
jq
parallel
tor
)

echo -e "${CYAN}[+] Updating packages...${NC}"
echo ""

for pkgname in "${packages[@]}"; do

echo -ne "${WHITE}→ ${pkgname} ${NC}"

pkg install "$pkgname" -y >/dev/null 2>&1

echo -e "${GREEN}[OK]${NC}"

done

echo ""
echo -e "${CYAN}[+] Updating Python modules...${NC}"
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

pip install --upgrade "$module" --quiet

echo -e "${GREEN}[OK]${NC}"

done

echo ""
echo -e "${CYAN}[+] Cleaning cache...${NC}"

pkg autoclean >/dev/null 2>&1
pkg clean >/dev/null 2>&1

echo -e "${GREEN}[OK] Cache cleaned.${NC}"

echo ""
echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}        ORACLE UPDATED SUCCESSFULLY${NC}"
echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

echo -e "${WHITE}Run ORACLE:${NC}"
echo "./Oracle.sh"
echo ""
