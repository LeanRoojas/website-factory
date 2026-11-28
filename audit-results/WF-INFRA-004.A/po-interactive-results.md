# Comprobaciones interactivas del Product Owner

Origen: salida pegada por el PO en la conversación el 2026-11-27, después de solicitar sudo local. No es ejecución privilegiada directa del agente ni un archivo externo cuyos bytes originales puedan certificarse. Se conserva este extracto literal de resultados; las consultas APT posteriores del agente están capturadas separadamente en guest-after-apt-raw.txt, sin normalizar sus bytes.

```text
wfadmin@wf-server-01:~$ sudo apt-get update
Hit:1 http://archive.ubuntu.com/ubuntu noble InRelease
Get:2 http://security.ubuntu.com/ubuntu noble-security InRelease [126 kB]
Get:3 http://archive.ubuntu.com/ubuntu noble-updates InRelease [126 kB]
Hit:4 http://archive.ubuntu.com/ubuntu noble-backports InRelease
Get:5 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 Packages [1,492 kB]
Get:6 http://archive.ubuntu.com/ubuntu noble-updates/universe amd64 Packages [1,716 kB]
Fetched 3,461 kB in 3s (1,269 kB/s)
Reading package lists... Done
APT_UPDATE_EXIT=0
35 upgraded, 0 newly installed, 0 to remove and 0 not upgraded.
REBOOT_REQUIRED_ABSENT
Status: inactive
```

La línea de 35 paquetes pertenece a `apt-get --simulate dist-upgrade`, no a un upgrade efectivo. `apt-mark showhold` no imprimió paquetes. El único código numérico aportado explícitamente por el PO fue APT_UPDATE_EXIT=0; no inventar códigos para las otras consultas humanas.

El PO ejecutó también:

```sh
sudo ufw status verbose
set -- $SSH_CONNECTION
sudo /usr/sbin/sshd -T -C "user=wfadmin,addr=$1,host=$1"
```

Extracto literal de configuración efectiva devuelta:

```text
port 22
listenaddress [::]:22
listenaddress 0.0.0.0:22
permitrootlogin no
pubkeyauthentication yes
passwordauthentication no
kbdinteractiveauthentication no
permitemptypasswords no
gatewayports no
allowtcpforwarding yes
allowagentforwarding yes
allowusers wfadmin
authenticationmethods publickey
```

No se registró contraseña, privada ni tokens. Estas consultas no modificaron la política. UFW inactive no prueba ausencia de reglas nftables/iptables de otro origen; su inventario privilegiado completo queda como limitación, sin lectura directa disponible al agente.
