# WF-INFRA-002.A — Criterios de aceptación

Autoevaluación de implementación; aprobación independiente pendiente. PASS de A no significa que Apply real haya sido probado.

| ID | Resultado | Evidencia |
|---|---|---|
| AC-01 | PASS | Perfil .psd1, CLI y módulo completos; separación de configuración, inspección, comparación y escritura |
| AC-02 | PASS | Parser 5.1; 86 simulaciones; procesos nuevos con -File comprobados tras corregir PSScriptRoot |
| AC-03 | PASS | Perfil WF-SERVER-01 con generación 2, 4 vCPU, 8 GiB fijos, VHDX dinámico 80 GiB, políticas y firmware aprobados |
| AC-04 | PASS | Plan predeterminado real y simulado, sin llamadas de escritura |
| AC-05 | PASS | Verify simulado conforme/drift y real Missing, sin mutaciones |
| AC-06 | PASS | SupportsShouldProcess, Apply explícito, transacción completa protegida; WhatIf simulado y real sin operaciones |
| AC-07 | PASS | 86 simulaciones, incluidos VM conforme, baja disponibilidad sin reasignación y repetición de Apply |
| AC-08 | PASS | Drift en 21 propiedades, directorio/VHDX residual, preflight y carreras bloqueados, sin sobrescritura |
| AC-09 | PASS | Preflight administrativo real y metadatos; límites del ejecutor estándar documentados |
| AC-10 | PASS | Runbook: tres modos, WhatIf, reservas, idempotencia, conflictos, recuperación manual y B |
| AC-11 | PASS | Inventario real antes/después y contraste final; cero VM y ausencia de destino/VHDX |
| AC-12 | PASS | Ninguna operación dirigida a WSL/Docker/contendores/bases/proyectos externos; sin instalaciones |
| AC-13 | PASS | Delta rastreado y archivos nuevos sin diagnósticos de whitespace; packaging-validation.txt; sin excepción histórica |
| AC-14 | PASS | Cinco evidencias requeridas, resultados, inventarios, diffs sin staging, hashes y ZIP focalizado verificado |

NOT RUN: creación efectiva, Apply nativo, instalación de invitado y verificación integral de dispositivos de una VM creada. No autorizados en A. WF-INFRA-002.B PENDIENTE; el padre WF-INFRA-002 no está cerrado. Los PASS de empaquetado son efectivos únicamente si finaliza satisfactoriamente la verificación del paquete.
