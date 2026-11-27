# Preflight C — PASS

B integrada/publicada, baseline 511f6b4f8f81cd03b339931db3d778674acf08e9, main/origin/main PRIVATE y clean antes de C.

Windows: OpenSSH_for_Windows_9.5p1 LibreSSL 3.8.2, ssh.exe y ssh-keygen.exe existentes. Usuario DESKTOP-28O206U\Leandro, .ssh existente sin reparse points; directorio y config revisados. Clave objetivo/archivo público ausentes al comienzo. Alias wf-server-01 sin conflicto; Host vps/github.com preservados, sin Include/Match/ProxyCommand/LocalCommand. ssh-agent ya Running/Automatic, no modificado.

Hyper-V: Running, VM ID/DiskIdentifier/hardware/Secure Boot/Default Switch/DVD vacío y orden UEFI aprobado conforme. No exigir Verify del contrato inicial ni ejecutar Apply. JSON antes/después.

Ubuntu por consola del PO: wf-server-01/wfadmin, IP 172.19.114.219/20, gateway 172.19.112.1 proto dhcp; DNS archive.ubuntu.com resuelve. OpenSSH Server no instalado, cliente 1:9.6p1-3ubuntu13.20. ssh.service/socket no encontrados, TCP22 no escucha, solo DNS local visible; UFW inactivo. Repositorios oficiales Ubuntu noble/noble-updates/backports/security con Signed-By ubuntu-archive-keyring. APT update exit 0 acreditó conectividad/repositorios sin errores de firma. No actualización general.

Ausencia de archivos de máscaras comprobada en /etc/systemd/system y /run/systemd/system tras corregir typos. Protección específica aplicada antes de instalación, ambas masked /dev/null.
