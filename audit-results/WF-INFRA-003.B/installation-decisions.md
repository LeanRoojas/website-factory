# Decisiones aprobadas por el Product Owner — B

Ubuntu Server 24.04.5 LTS AMD64 estándar, English; teclado por confirmar con el PO (preferencia Spanish Latin American). Hostname wf-server-01, usuario wfadmin, zona America/Argentina/Tucuman, DHCP Default Switch.

Único VHDX dinámico existente de 80 GiB, GPT/UEFI, particionado guiado, EFI del instalador y raíz ext4 con el espacio restante. Sin LVM/LUKS; swapfile objetivo 2 GiB. Si el resumen o swap difieren: consultar antes de confirmar/modificar. Solo se autoriza formatear ese disco vacío tras comprobarlo con el PO.

OpenSSH Server sin paquetes/snaps opcionales ni escritorio. Deshabilitar autenticación SSH por contraseña desde el instalador; sin root remoto ni importación de claves externas. Claves nuevas y validación remota pertenecen a C. Contraseña local introducida por el PO en consola, jamás solicitada/capturada por el agente.

Instalación supervisada: el agente no tiene control gráfico confirmado. Cada pantalla se valida con evidencia del PO; no se declara ejecutado lo no observado. Runbook aprobado en docs/runbooks/ubuntu-server-installation.md. Sin Apply, WSL/Docker/Karmica, cambios de red global, servicios futuros ni publicación de evidencia B.

## Cambios aprobados durante la supervisión

- PO autorizó continuar sin instalar OpenSSH y trasladar instalación/configuración segura a WF-INFRA-003.C. La opción de deshabilitar contraseña estaba inactiva sin clave importada; no se importaron ni generaron claves. ssh.service no encontrado en consola del invitado.
- PO autorizó conservar el swapfile /swap.img de 4 GiB creado por el instalador en lugar del objetivo inicial de 2 GiB. No se modificó swap ni particionado después de esa aprobación.
- Pendiente de decisión PO: conservar o revisar entrada UEFI Ubuntu delante del dispositivo VHDX, aparecida después de reiniciar con VHDX primero comprobado. No cambiar silenciosamente el criterio.

## Decisión final sobre UEFI — aprobada expresamente

El PO respondió «Sí» a conservar el orden efectivo: entrada de archivo Ubuntu (\EFI\ubuntu\shimx64.efi) primero y VHDX después. La observación de STOP quedó preservada en hyperv-uefi-stop-observation.json; hyperv-after.json registra la conformidad con esta aprobación. No se realizó otro ajuste de firmware para forzar el orden inicial.

Cambios definitivos respecto del perfil original: swapfile 4 GiB autorizado; OpenSSH omitido en B y reservado a C; arranque UEFI Ubuntu primero, VHDX segundo, DVD vacío. C sigue sin autorización de ejecución.
