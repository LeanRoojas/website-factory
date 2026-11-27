# WF-INFRA-003.B — LISTO PARA AUDITORÍA

Fecha de consolidación: 2026-11-27T01:31:42.098Z. Revisión propia y evidencias; auditoría independiente de B pendiente. No equivale a aprobación o cierre de B.

## Fase I: A cerrada e integrada

Repositorio C:\Dev\WebsiteFactory\website-factory, main/origin/main. Baseline autorizado 3d9d255d61c257dcfe2324b568cd4b1f7f230642 local/remoto comprobado. ZIP de A inmutable SHA256 F6F88EB27B630561BB134191FCC299055F3CDED59BD82FA86923F11272F84CB1. 25 archivos comparados byte por byte con ZIP y 24 hashes del manifiesto verificados. Auditoría externa/firma GPG favorable comunicadas y aprobadas por el PO.

Primer commit publicado: 94c5fbe653f7b20f5b281421f2d0c847302a34ba, mensaje WF-INFRA-003.A: verify Ubuntu image and prepare installation. Staging explícito de 30 archivos, incluidos solo logs autorizados del ZIP; 25 blobs originales exactos y 24 hashes verificados en índice, git diff --cached --check exit 0. .gitattributes local a evidencia preserva bytes. Registro de auditoría y BACKLOG/ROADMAP/SETUP_STATUS actualizados.

Segundo commit publicado: 60ba9d7cf43ae113c57d8cce11e43a6145702ae8, mensaje WF-INFRA-003: record approved installation profile. Solo runbook y registro de auditoría; UTF-8 validado sin sustitución de acentos. Hash original runbook EDCCA2C2A1B12580DD6E82E72F2FA47D8227BAE0DDB476D2050136CEF2F467B6; nuevo AE9C3FF7194CCBD5C716DA711F01B028005866E658289F69637F20D61C1973BE. Manifiesto histórico de A no recalculado. HEAD local/remoto coincidentes, PRIVATE y clean antes de B.

## Fase II: ejecución y resultados

Preflight real Conformant 21/21 PASS, cero operaciones, VM Off e identidades correctas; ISO autenticada confirmada por SHA256 local. Reservas proyectadas 7,01 GiB RAM y 191,07 GiB disco, ambas PASS. Se inició exclusivamente WF-SERVER-01 y se abrió vmconnect. El PO realizó la instalación por consola; capturas observadas, sin acceso gráfico automatizado ni contraseñas recibidas.

Ubuntu 24.04.5 LTS instalado y arrancado, kernel 6.8.0-151-generic, wf-server-01 y wfadmin con sudo. GPT, EFI y raíz ext4 en disco único 80 GiB, sin LVM/LUKS. Zona America/Argentina/Tucuman, DHCP privado 172.19.116.116/20 y Default Switch. Swapfile /swap.img 4 GiB conservado por autorización explícita del PO, reemplazando el objetivo inicial 2 GiB.

OpenSSH quedó fuera de B por autorización posterior: el instalador no permitía deshabilitar contraseña. Tras STOP el PO aprobó omitirlo y trasladar instalación/configuración segura a C. ssh.service inexistente observado. No claves importadas/generadas, sshd -t/-T ni acceso remoto: N/A por alcance modificado, no PASS ficticio.

El instalador anunció Installation complete. Al pedir retirar medio, Hyper-V ya tenía DVD vacío. La guarda de Set-VMDvdDrive se detuvo antes de mutar por asociación ya vacía; consulta confirmó ISO conservada. El PO continuó y mostró login instalado. Después ejecutó sudo poweroff; Off confirmado. Se aplicó Set-VMFirmware -FirstBootDevice únicamente al VHDX identificado, se verificó y se reinició. Captura final del PO acredita login y GPT/EFI/ext4 tras reinicio.

UEFI presentó luego entrada de archivo Ubuntu primero y VHDX segundo. Se detuvo la comparación estricta y se consultó al PO, quien autorizó expresamente conservar ese orden. No se forzó otra modificación. Secure Boot On, CPU/RAM/disco, VM ID y DiskIdentifier intactos. Snapshot de STOP preservado separado del snapshot final aprobado.

## Recursos y cambios legítimos

VM ID b5e212ab-c1a1-4a1a-8e16-e47e627fd619; DiskIdentifier C8D34136-C112-45BC-AA9F-A43A9F1B786D. Generación 2, 4 vCPU, RAM fija 8 GiB, VHDX dinámico 80 GiB, Secure Boot MicrosoftUEFICertificateAuthority. Running, DVD vacío, entrada UEFI y crecimiento físico del VHDX por instalación son diferencias documentadas. No ejecutar Apply para restaurar el contrato inicial.

No operaciones sobre otros recursos: no WSL/Docker/Karmica, redes nuevas, firewall/router, otros discos, Docker Engine/Coolify/Traefik o claves SSH. Inventario Hyper-V de otras VMs vacío antes/después; no se realizó un inventario profundo ni lectura de datos privados de proyectos externos. No se afirma identidad integral de recursos ajenos no inspeccionados.

## Evidencias y límites

Informes, JSON Hyper-V, transcripciones focalizadas, ocho capturas sin credenciales, checklist, estado Git, diff y manifiesto SHA256. Lista completa en files-manifest.txt; diff excluye a sí mismo y manifiesto de hashes para evitar recursión. ZIP externo WF-INFRA-003.B-audit.zip; cantidad/tamaño/SHA256 y validación entrada por entrada se entregan en consola/final para evitar autorreferencia.

Guest commands ejecutados por el PO: resultados observados en capturas, no exit codes automáticos ni sesión del agente. No captura del diálogo de confirmación de formateo; sí resumen previo, disco único y resultado instalado. Teclado exacto y mirror seleccionado no cuentan con captura/verificación adicional; no se atribuye una selección no observada. Pantalla estándar y ausencia de snaps seleccionados observadas en conversación; ausencia de GUI/snaps opcionales se basa en ese flujo, no en inventario exhaustivo de paquetes. Son limitaciones de evidencia para la auditoría, no operaciones nuevas.

Git final: HEAD 60ba9d7cf43ae113c57d8cce11e43a6145702ae8, main/origin/main; solo evidencia B untracked. Archivos versionados e índice intactos. No staging/commit/push de B. C no iniciada.
