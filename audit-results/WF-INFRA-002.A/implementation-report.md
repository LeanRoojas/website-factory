# WF-INFRA-002.A — Implementación

Estado: LISTO PARA AUDITORÍA; no es aprobación ni cierre del padre WF-INFRA-002. Baseline f51053575b6aa8d795bf0b10c0a60cc41fa21dbc, rama main, origin/main.

## Cambios

- infrastructure/lab/wf-server-01.psd1: perfil declarativo aprobado, sin secretos; carga con Import-PowerShellDataFile y validación estricta de propiedades, tipos, rangos y rutas.
- infrastructure/provisioning/provision-hyperv-vm.ps1: CLI 5.1, Plan predeterminado, Apply explícito con WhatIf y Verify. Las rutas relativas al script se resuelven después del binding para compatibilidad real con powershell.exe -File.
- infrastructure/provisioning/WF.HyperV.psm1: núcleo separado para inspección, comparación de 21 propiedades, política preventiva y secuencia de escritura protegida. El módulo adicional evita mezclar la interfaz con los proveedores de pruebas.
- tests/infrastructure/Test-ProvisionHyperV.ps1: harness nativo con 86 casos simulados, sin dependencias ni funciones que oculten cmdlets. Simula proveedores internos, no Hyper-V real.
- docs/runbooks/hyperv-vm-provisioning.md: operación, reservas, límites, idempotencia, conflictos, recuperación manual y preparación de B.
- BACKLOG.md, ROADMAP.md y SETUP_STATUS.md: cambios mínimos para registrar A y mantener B pendiente y el padre sin cerrar. No cambian dependencias ni criterios de otros tickets.

## Decisiones y seguridad

ShouldProcess protege la transacción completa antes de toda escritura, incluido el directorio; no depende de WhatIf de cada cmdlet. Se revalida el preflight inmediatamente antes de escribir y la ausencia de nombre antes de New-VM. Plan y Verify no llaman al proveedor de escritura. Una VM conforme no recibe una segunda asignación de recursos. Drift y residuos bloquean sin adopción ni reconciliación. Los errores parciales identifican pasos completados y recursos posibles, sin rollback destructivo.

El padre de infraestructura debe existir: solo se crearía el directorio objetivo. No se permiten rutas dentro del repo, relativas, UNC, traversal, ADS, reparse points ni componentes ambiguos. La primera versión admite generación 2, memoria fija, VHDX dinámico, AutomaticStartAction Nothing y checkpoints automáticos deshabilitados. Otros perfiles pueden variar recursos/rutas dentro del contrato validado.

La lectura SHA256 utiliza un stream .NET de solo lectura: evita que Get-FileHash suprima la resolución ProviderPath bajo WhatIf en un proceso 5.1 nuevo. No cambia preferencias de WhatIf ni ExecutionPolicy. Hash local de la ISO: 97F3D7FFB032C3EB3B23D2C8BE9CC76E60C2C1F2C0146BA5BA9FE01CAFAE0FD8. No se comparó contra fuente oficial confiable ni se afirma autenticidad.

## Incidentes resueltos y límites

Se corrigieron errores iniciales de parser, conversión de List[object] en 5.1, resolución prematura de PSScriptRoot en parámetros bajo -File y resolución de hash bajo WhatIf en un proceso nuevo. La evidencia real-plan-error.txt documenta el fallo preliminar de colección, superado por las pruebas finales. El PO reprodujo el defecto de PSScriptRoot y luego confirmó WhatIf NotApplied sin recursos creados; user-validation.md distingue esta evidencia de la ejecución local.

El ejecutor estándar no tiene administración y bloquea scripts locales por ExecutionPolicy. No se cambió la política. Las pruebas reales exitosas se ejecutaron en el ejecutor elevado y en consola administradora del PO. La inspección de metadatos y parser no requiere crear infraestructura. No se instaló nada; Pester 3.4 estaba presente pero se prefirió harness nativo sin dependencia de su versión.

Apply real, creación efectiva y verificación de dispositivos/firmware de una VM creada: NOT RUN y no autorizados. Las simulaciones no prueban que los cmdlets mutantes funcionen integralmente. Carreras entre administradores y fallos nativos después de una creación parcial requieren revisión manual en B; no se promete atomicidad ni recuperación automática.

No hubo staging, ramas, commits, push, cambios remotos, Hyper-V mutante, WSL, Docker, contenedores, PostgreSQL ni proyectos externos. No se inició WF-INFRA-002.B. Los parches y hashes de entrega se generan sin staging; se excluyen de los parches sus propios anexos de transporte para evitar autorreferencia. Textos de evidencia nuevos se normalizan a UTF-8/LF sin espacios finales antes de auditar; no se normalizan archivos históricos.
