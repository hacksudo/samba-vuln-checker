#!/bin/bash

# Colors
RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
RESET="\e[0m"

echo -e "${YELLOW}========================================${RESET}"
echo -e "${YELLOW}         SAMBA Vulnerability Check       ${RESET}"
echo -e "${YELLOW}========================================${RESET}"

# -------------------------------
# 1. CHECK SAMBASHARE GROUP
# -------------------------------
echo -e "\n${YELLOW}[*] Checking sambashare group membership...${RESET}"

if groups | grep -q "sambashare"; then
    echo -e "${RED}[ VULNERABLE ]${RESET} User is in sambashare group."
    echo -e "${RED}Impact:${RESET} User can manage Samba shares, risk of misconfiguration."
    echo -e "${RED}Relevant CVEs:${RESET}"
    echo -e " - CVE-2021-44142  → vfs_fruit RCE"
    echo -e " - CVE-2017-7494   → Samba RCE via shared library upload"
else
    echo -e "${GREEN}[ SAFE ]${RESET} User is NOT in sambashare group."
fi


# -------------------------------
# 2. CHECK SAMBA VERSION
# -------------------------------
echo -e "\n${YELLOW}[*] Checking Samba version...${RESET}"

if dpkg -l | grep -q samba; then
    SAMBA_VER=$(smbd -V 2>/dev/null | awk '{print $2}')
    echo -e "Samba Version: ${YELLOW}$SAMBA_VER${RESET}"
else
    echo -e "${RED}[ NOT INSTALLED ]${RESET} Samba is not installed."
    exit 0
fi

# CVE-2021-44142 check (affects < 4.13.17 and < 4.16.2)
if dpkg --compare-versions "$SAMBA_VER" lt "4.13.17"; then
    echo -e "${RED}[ VULNERABLE ]${RESET} Affected by CVE-2021-44142 (RCE vulnerability)"
fi

# CVE-2017-7494 check (affects Samba 3.5+)
if dpkg --compare-versions "$SAMBA_VER" ge "3.5"; then
    echo -e "${RED}[ VULNERABLE ]${RESET} Samba may be affected by CVE-2017-7494"
fi


# -------------------------------
# 3. CHECK SMB PORT EXPOSURE
# -------------------------------
echo -e "\n${YELLOW}[*] Checking if port 445 is exposed...${RESET}"

EXPOSED=$(ss -tulpn | grep ":445" | awk '{print $5}' | cut -d':' -f1)

if [[ "$EXPOSED" == "0.0.0.0" ]]; then
    echo -e "${RED}[ VULNERABLE ]${RESET} Samba exposed on 0.0.0.0:445 (public risk)"
else
    echo -e "${GREEN}[ SAFE ]${RESET} Samba is not exposed publicly."
fi


# -------------------------------
# 4. CHECK SMB CONFIG FOR WEAK SETTINGS
# -------------------------------
echo -e "\n${YELLOW}[*] Checking smb.conf for weak configurations...${RESET}"

if grep -q "guest ok = yes" /etc/samba/smb.conf 2>/dev/null; then
    echo -e "${RED}[ VULNERABLE ]${RESET} Anonymous guest access enabled"
else
    echo -e "${GREEN}[ SAFE ]${RESET} Guest access disabled"
fi

if grep -q "writeable = yes" /etc/samba/smb.conf 2>/dev/null; then
    echo -e "${YELLOW}[ WARNING ]${RESET} Writable share detected (check CVE-2017-7494 risk)"
fi


echo -e "\n${YELLOW}========================================${RESET}"
echo -e "${YELLOW}            SCAN COMPLETE                ${RESET}"
echo -e "${YELLOW}========================================${RESET}"
