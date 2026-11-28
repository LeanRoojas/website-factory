# Evaluación de seguridad

Estado: diseño, sin instalación o hardening aplicado en A. Fuentes y fecha en source-references.md. Los controles propuestos deben aprobarse y comprobarse en las etapas respectivas.

| Riesgo | Evidencia / control propuesto | Decisión pendiente |
|---|---|---|
| Secuestro del administrador inicial | Compose oficial publica tres puertos sin IP limitada; reemplazar por loopback antes del primer arranque y PO atendiendo registro | C debe probar config final, listeners y bloqueo externo antes de abrir navegador |
| Coolify o clave de servicio comprometidos | Automatización root equivalente; no reutilizar clave humana ni convertir wfadmin a NOPASSWD | Aprobar identidad y excepción SSH contextual; sin alternativa compatible C bloqueado |
| Socket Docker | Acceso administrativo permite controlar el host; Unix local y sudo humano, sin 2375/2376 ni grupo docker humano | Revisar montajes del socket de helper/proxy y reducir superficie compatible |
| Publicación de puertos y UFW | UFW está inactivo; aun activo no protege por sí solo todo NAT Docker | Diseño y prueba DOCKER-USER/loopback en C/D sin desactivar firewall backend |
| Suministro mutable | Pin de Compose/scripts/imagen y digest; revisión por actualización | Firmas APT verificadas en B y procedencia/digests contrastados en C |
| Datos/secretos | .env, APP_KEY, DB, Redis, claves, tokens y backups fuera de Git | Custodia cifrada externa antes de depender del panel |
| DHCP/VPN | Rutas actuales verificadas, redes de motores detenidos desconocidas | Completar inventario antes de B y estabilidad en WF-INFRA-005 |
| Sistema base | 35 pendientes de mantenimiento; clasificación de seguridad parcial | Revisión de avisos y ventana de actualizaciones autorizada en B |
| Aislamiento multiusuario | Un solo host/control root, redes lógicas no equivalen a VM por cliente | Capacidad/riesgo de clientes reales requiere decisiones posteriores |

## Dashboard y transporte

Proponer túnel SSH con binds loopback Windows y VM para 8000/6001/6002. El tráfico entre host y VM se cifra con SSH; HTTP termina solo en loopback, no en la LAN. No habilitar registro público temporal ni confiar exclusivamente en NAT del Default Switch. Antes de registrar administrador verificar reachability permitida y rechazo desde otra IP, coherencia de URL/WebSockets y cookies. HTTPS privado si la versión/función lo exige; no desactivar verificación TLS como solución.

PO crea la cuenta localmente, sin contraseñas en prompts de chat, variables de comandos persistidas, ejemplos o logs. Política propuesta: contraseña única de al menos 20 caracteres, gestor de contraseñas, TOTP y códigos de recuperación offline. Según documentación oficial, [2FA](https://coolify.io/docs/core/security/authentication/2fa) se configura por usuario; [passkeys](https://coolify.io/docs/core/security/authentication/passkeys) requieren dominio HTTPS (IP no soportada, localhost es excepción documentada). Validar soporte/configuración efectiva en v4.7.9 antes de adoptarlas; passkey no equivale a solicitar además código TOTP.

Cerrar registro abierto por mecanismo soportado tras primer usuario; comprobar usuarios y acceso externo. No crear API tokens ni integraciones GitHub en A/C sin alcance. Deshabilitar auto-update mediante opción soportada verificada, manteniendo revisión de seguridad y ventanas de parches; pinning no justifica demoras indefinidas.

Logs: registrar operaciones/códigos y metadatos sin cuerpos de .env, docker inspect completo con Environment, DB dumps, privadas o parámetros de autenticación. Sanitizar antes de entregar evidencias, preservando bytes de las transcripciones originales permitidas. No convertir una copia de log con secretos en evidencia pública por agregarle hash. C necesita revisar también logs de registro/upgrade, permisos y rotación.

## Sin cambios en A

No cuentas/claves/contraseñas nuevas, excepciones sudo, cambios SSH/firewall, socket Docker, snapshots o servicios publicados. El PO ejecutó solo actualización de índices APT y consultas privilegiadas. Verificaciones negativas de aplicación, contenedores, MFA real y restore: NOT RUN, reservadas a etapas autorizadas.
