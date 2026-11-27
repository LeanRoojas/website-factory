# Aceptación B — alcance actualizado por el PO

| # | Criterio | Estado | Evidencia y alcance |
|---|---|---|---|
| 1 | A integrada/publicada | PASS | 94c5fbe y 60ba9d7 verificados local/remoto, PRIVATE |
| 2 | ISO autenticada/hash local | PASS | A aprobada y iso-hash-verification.txt |
| 3 | Preflight satisfactorio | PASS | preflight-verify.json: Conformant 21/21, cero operaciones; capacidad PASS |
| 4 | Ubuntu en VHDX autorizado | PASS | disco único, resumen y capturas sistema/almacenamiento |
| 5 | VM ID/DiskIdentifier | PASS | hyperv-before/after; valores exactos |
| 6 | Arranque desde disco | PASS | DVD vacío, reinicio, login y lsblk; UEFI Ubuntu primero aprobado explícitamente |
| 7 | Hostname/administrador | PASS | wf-server-01, wfadmin y sudo en consola |
| 8 | Almacenamiento aprobado | PASS | GPT/EFI/ext4 sin LVM/LUKS; swapfile 4 GiB aprobado posteriormente |
| 9 | DHCP privado | PASS | eth0 privada y ruta proto dhcp; Default Switch; IP transitoria |
| 10 | Zona horaria | PASS | America/Argentina/Tucuman (-03) observada |
| 11 | OpenSSH seguro instalado | N/A | PO modificó alcance: omitido en B y trasladado a C; ssh.service no encontrado |
| 12 | Recursos externos preservados | PASS | comandos mutantes limitados a VM autorizada y evidencia; sin cambios WSL/Docker/Karmica/redes. No auditoría profunda externa |
| 13 | Evidencias suficientes | PASS | capturas/transcripciones, JSON antes/después, decisiones, manifiesto y ZIP verificado |

Limitaciones explícitas: no exit codes de comandos de invitado, sin captura de diálogo de formateo; teclado/mirror exactos no verificados adicionalmente. Sin pruebas SSH remotas ni sshd -t/-T por omisión autorizada. Auditoría independiente de B pendiente. No se implementó C.
