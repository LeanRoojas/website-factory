# WF-INFRA-002 — Cierre local condicionado a publicación verificada

El PO aprobó la auditoría de B.1 y autorizó en orden integración, idempotencia y cierre condicionado. B.1 publicada y verificada en d6e1144ee41a9998045e3966cd65f1e76e29a5b0. Luego se ejecutó una sola invocación idempotente autorizada sobre la VM existente y conforme.

Apply idempotente: Conformant; PlannedOperations, ExecutedOperations y CreatedResources vacíos; FailedOperation y Error nulos. Proceso powershell.exe -NoLogo -NoProfile -NonInteractive -File del runner externo: salida 0. El runner invoca el CLI -Mode Apply -Confirm:$true para rechazar creación inesperada; no apareció solicitud. No se invocó ningún proveedor de escritura ni se crearon recursos.

Verify antes, inmediato antes y final: Conformant 21/21 y cero operaciones. Plan/WhatIf existentes también Conformant sin operaciones ni recursos. Doce agrupaciones nativas de identidad/configuración antes/después y siete campos de recursos existentes idénticos: mismo VM ID, DiskIdentifier, VHDX, hardware, dispositivos, firmware, rutas, switches y una sola VM objetivo Off. Docker, WSL y servicios preservados. La diferencia de Timestamp es esperable y está registrada explícitamente en metadata-differences.json; no se ocultan cambios de configuración como irrelevantes.

## Historia preservada

El primer Apply de B terminó en VerificationFailed después de completar diez operaciones de creación/configuración. La divergencia era VmPath plano frente a la configuración anidada producida por Hyper-V. B.1 corrigió el modelo, se auditó, se integró y Verify pasó. Los resultados originales de A, B y B.1 se conservan byte por byte; el resultado fallido no se sustituye por el éxito posterior. La creación original y la nueva demostración de idempotencia son hechos separados.

## Registro y límites

Solo se actualizan BACKLOG.md, ROADMAP.md y SETUP_STATUS.md y se añaden estas evidencias. No se modifica código funcional, perfil .psd1, arquitectura ni documentación fundacional. El commit de cierre autorizado solo es efectivo después de publicar y comprobar igualdad local/remoto, privacidad y árbol/staging limpios. El SHA de ese commit y los resultados posteriores a su publicación se entregan externamente en el ZIP final para evitar una referencia circular dentro de su propio commit.

Los doce criterios originales de B se evalúan de nuevo con evidencia concreta en acceptance-checklist.md. Resultado local: 12/12 PASS. La publicación y verificación externa del cierre se distinguen: la revisión externa permanece pendiente incluso si la publicación termina correctamente. WF-INFRA-003 permanece PENDIENTE y sin autorización; autenticidad oficial de ISO aún pendiente, sin instalación del invitado.

No se crearon otras VM, no se inició/movió/recreó/eliminó el recurso, no se modificó VHDX, no se instalaron Ubuntu/SSH/Docker/Coolify, ni se alteraron Docker/WSL/servicios/proyectos externos. No se eliminaron temporales históricos ni se cambiaron configuraciones globales. No hubo force push, amend o reescritura de historial. El escaneo de secretos por patrones es heurístico, no una garantía exhaustiva.
