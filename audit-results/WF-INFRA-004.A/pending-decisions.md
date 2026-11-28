# Decisiones antes de B/C/D

Investigadas durante A; ninguna implementación aprobada por este documento.

| ID | Decisión | Responsable y condición |
|---|---|---|
| D01 | Conjunto exacto de actualizaciones Ubuntu, clasificación pendiente restante, advertencia SQLite y eventual reboot | Auditor + PO antes de B; revisar nueva simulación y recuperación |
| D02 | Versiones APT y dependencias, fingerprint de keyring por fuente oficial y verificación InRelease | Auditor + PO antes de configurar Docker en B |
| D03 | Pools/bridge/subred coolify después de inventariar motores detenidos y VPN | Auditor + PO antes de B/C; no iniciar motores ajenos sin autorización |
| D04 | Método manual Coolify oficial, commit/digests y mantenimiento de overrides | Auditor + PO antes de C |
| D05 | Identidad de servicio root contextual o dedicada root equivalente | Auditor + PO antes de C; compatibilidad con política humana demostrada o STOP |
| D06 | Loopback, túnel, URL/orígenes y registro inicial atendido, MFA y custodia | PO en C antes del primer arranque accesible |
| D07 | Punto de recuperación antes de B y antes de C, destino/cifrado y espacio | PO antes de las instalaciones; sin checkpoint/backup creado en A |
| D08 | Filtrado Docker y proxy privado, certificados, HTTP/3 deshabilitado inicialmente | Auditor + PO antes de D; DNS estable en WF-INFRA-005 |
| D09 | Nueva propuesta ADR si se adopta o revisa ADR-002 | Ticket/aceptación explícitos; no reemplazar ADR histórico |

Bloqueo de identidad Hyper-V resuelto con evidencia administrativa aportada por el PO; no se cambiaron permisos. Límites restantes: asociación del adaptador no consultada directamente, Docker Desktop/WSL detenidos y reglas privilegiadas completas del invitado no capturadas. No resolverlos mediante cambios de permisos o arranque de recursos externos. Las decisiones futuras permanecen pendientes, sin bloquear la preparación documental de A ni autorizar B.
