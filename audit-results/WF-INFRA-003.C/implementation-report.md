# WF-INFRA-003.C — LISTO PARA AUDITORÍA

Baseline C: 511f6b4f8f81cd03b339931db3d778674acf08e9, integración/publicación B verificada. B CERRADO E INTEGRADO. Auditoría independiente de C pendiente, sin staging/commit/push de C.

## Implementado

Cliente existente Windows9.5, OpenSSH Server Ubuntu1:9.6p1-3ubuntu13.20 instalado solo con dependencias necesarias desde APT oficial, con ambas unidades enmascaradas antes/durante instalación y TCP22 sin escucha acreditado. Configuración específica validada antes de activar socket nativo; no modificación global de PAM/sudo/redes/serviciosWindows.

PO generó clave Ed25519 con passphrase no vacía introducida localmente; privada exclusivamenteWindows, ACL limitada verificada, ninguna privada leída ni copiada al repositorio/Ubuntu. Pública autorizada con fingerprint coincidente y permisos700/600. PO autorizó corregir texto de transferencia fallida, sin copias; no eliminar claves previas (archivo originalmente vacío).

Alias wf-server-01 →172.19.114.219, wfadmin, IdentityFile dedicado, IdentitiesOnly yes, StrictHostKeyChecking yes. Config previa preservada como prefijo idéntico y hash antes/después registrado; no sobrescrituras/limpiezas de known_hosts. Host Ed25519 verificado por consola y cliente, confirmado por PO antes de aceptación manual.

Socket enabled/active, servicio disabled pero activo por socket, TCP22 privado. Primera sesión PO, segunda y final independientes agente correctas; autenticación publickey observada directamente. Rechazos sin clave y root exit255; servidor ofrece únicamente publickey, sshd efectivo deshabilita password/keyboard-interactive/root y limita AllowUsers. Sudo con contraseña y consola preservados, sin NOPASSWD.

## Incidentes resueltos dentro del alcance

Typos de rutas/comandos corregidos antes de mutar; transferencia Hyper-V de texto público fallida, corregida manualmente por PO con autorización. /run/sshd ausente al validar servicio bloqueado, creado como root0755 después de corregir modo0075; no activación insegura para resolver. ssh-keyscan Windows falló unsupported KEX; probe ssh.exe Curve25519 obtuvo fingerprint manteniendo rechazo estricto y sin autenticación. Conexiones finales usan alias normal sin overrides criptográficos.

Normalizada serialización de evidencia C de strings Host para excluir metadata recursiva incidental de proveedoresPowerShell; valores relevantes preservados. Ninguna evidencia histórica A/B reescrita.

## Evidencia y límites

Doce capturas revisadas sin contraseñas ni privadas; transcripciones y pruebas directas con códigos. Comandos de instalación/consola/sudo por PO no se presentan como ejecución automatizada del agente; códigos explícitos solo cuando observados. Passphrase confirmada por PO, no inspeccionada. Política efectiva sudo por captura; no acceso privilegiado automatizado ni alteración para facilitarlo.

Identidades/hardware/SecureBoot/UEFI/DVD/DefaultSwitch antes-después conformes, VM Running sin reinicio. Boot ID igual entre lecturas finales, no prueba de persistencia tras reboot. WSL/Docker/Karmica/firewall/router/redes/almacenamiento/swap no modificados; no inventario profundo de proyectos externos. No Docker/Coolify/Traefik. D no iniciado.

Runbook docs/runbooks/ssh-access.md y evidencia audit-results/WF-INFRA-003.C/. ZIP externo focalizado incluye solo esos archivos; manifiesto excluye a sí mismo, diff excluye a sí mismo y manifiesto para evitar recursión. Tamaño/cantidad/hash y verificación de entradas se reportan fuera del ZIP para evitar autorreferencia. Sin publicación C.
