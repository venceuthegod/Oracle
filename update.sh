#!/data/data/com.termux/files/usr/bin/bash

clear

RED='\033[1;31m'
GREEN='\033[1;32m'
CYAN='\033[1;36m'
WHITE='\033[1;37m'
GRAY='\033[0;90m'
NC='\033[0m'

echo -e "${RED}"
echo " ██████╗ ██████╗  █████╗  ██████╗██╗     ███████╗ "
echo "██╔═══██╗██╔══██╗██╔══██╗██╔════╝██║     ██╔════╝ "
echo "██║   ██║██████╔╝███████║██║     ██║     █████╗   "
echo "██║   ██║██╔══██╗██╔══██║██║     ██║     ██╔══╝   "
echo "╚██████╔╝██║  ██║██║  ██║╚██████╗███████╗███████╗ "
echo " ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝╚══════╝╚══════╝ "
echo -e "${NC}"

echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${WHITE}         ORACLE UPDATE SYSTEM${NC}"
echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

echo ""
echo -e "${CYAN}[+] Updating repositories...${NC}"

pkg update -y >/dev/null 2>&1
pkg upgrade -y >/dev/null 2>&1

echo -e "${GREEN}[✓] Termux updated.${NC}"

echo ""
echo -e "${CYAN}[+] Updating installed packages...${NC}"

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
)

for pkgname in "${packages[@]}"; do

echo -ne "${WHITE}→ ${pkgname} ${NC}"

pkg install "$pkgname" -y >/dev/null 2>&1

echo -e "${GREEN}[OK]${NC}"

done

echo ""
echo -e "${CYAN}[+] Updating Python modules...${NC}"

pip install --upgrade pip >/dev/null 2>&1

modules=(
requests
beautifulsoup4
bs4
lxml
urllib3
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

echo -e "${GREEN}[✓] Cache cleaned.${NC}"

echo ""
echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}      ORACLE UPDATED SUCCESSFULLY${NC}"
echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

echo ""
echo -e "${WHITE}Run again with:${NC}"
echo "./Oracle.sh"
echo ""
