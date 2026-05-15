pkg update -y
pkg upgrade -y

echo "[+] Installing Oracle Dependencies..."

pkg install git -y
pkg install curl -y
pkg install whois -y
pkg install dnsutils -y
pkg install exiftool -y
pkg install python -y
pkg install ruby -y

echo "[+] Installing Sherlock..."

pip install sherlock-project

echo "[+] Creating Reports Folder..."

mkdir -p reports

echo "[+] Giving Permissions..."

chmod +x Oracle.sh

echo "[+] Creating Global Command..."

cp Oracle.sh $PREFIX/bin/oracle
chmod +x $PREFIX/bin/oracle

echo ""
echo "[+] ORACLE INSTALLED SUCCESSFULLY"
echo "[+] Start using with: oracle"
