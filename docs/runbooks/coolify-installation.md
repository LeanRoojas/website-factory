# Coolify y Traefik — Procedimiento propuesto

WF-INFRA-004.A, 2026-11-27. Solo diseño. Instalación C, proxy D y cierre E requieren sus autorizaciones. No ejecutar los scripts inspeccionados ni comandos mutantes durante A.

## Precondiciones

Docker convencional validado en B, recursos y pools aprobados, recuperación previa a C, custodia de secretos y decisión independiente de identidad de servicio. Preservar wfadmin, sudo interactivo, su clave Windows y las políticas humanas. No trasladar esa privada a Ubuntu o Coolify.

Fuentes: [self-hosted](https://coolify.io/docs/start-with-self-hosted), [OpenSSH](https://coolify.io/docs/core/infrastructure/servers/openssh), [usuario no root](https://coolify.io/docs/core/infrastructure/servers/non-root-user). El modelo localhost también administra mediante SSH. La política actual AllowUsers wfadmin/PermitRootLogin no y sudo interactivo no permite esa automatización sin una decisión adicional. STOP antes de C mientras no se apruebe y pruebe una alternativa específica.

## Método recomendado para revisión

Preparación manual con Compose y componentes oficiales fijados al commit `fb4bf6a3671e423e02e93591cd339b80f008d4f3` de v4.7.9. Hashes de los archivos inspeccionados en installer-source-hashes.json. No ejecutar upgrade.sh como atajo: descarga componentes mutables y puede reemplazar contenedores.

En C, obtener y contrastar los archivos fijados, revisar las diferencias con la documentación vigente y resolver digests según version-compatibility-matrix.md. El Compose oficial define coolify, PostgreSQL 15 y Redis 7; realtime/terminal están integrados en coolify. La entrada soketi de compatibilidad tiene cero réplicas: no agregar un servicio realtime antiguo. Helper 1.0.19 es un componente operativo separado que requiere inspección y pin si se utiliza.

Aprobar creación de `/data/coolify/source`, ssh, applications, databases, services, proxy/dynamic, backups e images, con propietario/permisos conforme a los componentes (UID 9999 donde corresponda). No aplicar chown recursivo genérico a datos de aplicaciones. Crear secretos solo localmente en C y custodiar copia cifrada; nunca mostrar .env, APP_KEY o contraseñas mediante Compose config/logs. Se necesita conservar APP_KEY para descifrar configuración restaurada.

Preparar red externa `coolify` con subred aprobada; no aceptar el pool genérico 10.0.0.0/8 del instalador. Renderizar la combinación base/prod/custom con variables de prueba no secretas antes de usar secretos, verificar imágenes/digests, redes, volúmenes, listeners y healthchecks. Usar Compose moderno con `ports: !override` o equivalente probado para reemplazar, sin acumular publicaciones heredadas:

```yaml
services:
  coolify:
    ports: !override
      - "127.0.0.1:8000:8080"
      - "127.0.0.1:6001:6001"
      - "127.0.0.1:6002:6002"
```

Es ejemplo de diseño, no archivo efectivo ni configuración ya validada. Comprobar soporte de override, composición final y escucha real antes de abrir el registro. No publicar PostgreSQL ni Redis. Actualizaciones automáticas deshabilitadas por configuración soportada y comprobada en C; el control de versiones requiere también controlar helper, proxy y actualizaciones iniciadas desde el panel.

## Registro y acceso

Antes de iniciar servicios, preparar ventana atendida por el PO y validar restricciones de listeners. Túnel propuesto desde Windows, con StrictHostKeyChecking habilitado:

```powershell
ssh -N -o ExitOnForwardFailure=yes -L 127.0.0.1:8000:127.0.0.1:8000 -L 127.0.0.1:6001:127.0.0.1:6001 -L 127.0.0.1:6002:127.0.0.1:6002 wf-server-01
```

No ejecutado en A. No usar ClearAllForwardings en esta invocación futura: su propósito es precisamente el túnel. Browser en localhost; el salto Windows–VM queda cifrado por SSH. Validar URL/origen/WebSocket de realtime, terminal, cookies y comportamiento seguro en esa versión. Si exige HTTPS, detener y preparar HTTPS privado de confianza bajo autorización, sin degradar políticas ni publicar para resolverlo.

PO registra el administrador sin secretos en terminal/historial; contraseña única larga (mínimo local propuesto 20 caracteres), gestor de contraseñas, TOTP y códigos de recuperación en custodia externa. Passkeys requieren dominio HTTPS y validación del RP; no asumir que una IP privada sirve. Deshabilitar registro abierto inmediatamente tras crear la cuenta mediante opción soportada verificada. Probar acceso permitido y rechazo desde otro origen antes de considerar C conforme.

## Proxy, actualizaciones y recuperación

En D, permitir que Coolify gestione Traefik, con candidato v3.8.0 fijado por digest. No instalar otro Traefik por APT ni ejecutar proxy paralelo. Verificar configuración generada, acceso Docker del proxy, red y puertos; no publicar su dashboard/API. HTTP/HTTPS privados según plan y sin HTTP/3 inicialmente. No solicitar certificados públicos para nombres privados ni habilitar ACME como efecto colateral. DNS estable se resuelve en WF-INFRA-005.

Probar primero aplicación descartable y persistencia sin datos reales. Registrar versiones y baselines 1–4; comprobación de salud no reemplaza prueba de restauración. Antes de cada actualización revisar scripts, cambios de Compose, migraciones y recuperación; publicar versiones no concede permiso de actualización. Si falla, preservar evidencia, detener el avance y solicitar decisión. Restaurar base/configuración/APP_KEY/claves y volúmenes consistentes; no eliminar volúmenes, recrear VM ni ejecutar rollback automático. Procedimiento completo en persistence-and-recovery-plan.md; restore integral antes de Karmica en WF-INFRA-006.
