# Validaciones focalizadas

| Verificación | Esperado | Obtenido | Resultado |
|---|---|---|---|
| Baseline/rama/staging | SHA autorizado, main, staging vacío | Coincidentes | PASS |
| ZIP histórico B | SHA autorizado y 24 entradas idénticas | Coincidentes antes/después | PASS |
| Reproducción antes de editar | Drift por VmPath, sin escrituras | Drift, una divergencia | PASS |
| Harness con OutputPath nuevo | Código 0, todas PASS | 98/98, código 0 | PASS |
| Regresiones originales | Conservar las 86, adaptar solo fixture de ruta | 86/86, nombres y orden preservados | PASS |
| Casos nuevos | 12/12 | 12/12 | PASS |
| Parser Windows PowerShell 5.1 | Cero errores | Parser incluido en harness y verificación final | PASS |
| Verify real | Conformant, 21 PASS, cero operaciones/recursos | Coincidente, comando envolvente 0 | PASS |
| Inspección nativa independiente | 21 propiedades y ConfigurationLocation | 21/21, ruta adicional conforme | PASS |
| Identidad/inventario anterior y posterior | Idénticos, Off | Idénticos | PASS |
| Apply real/idempotencia real | No autorizados | No ejecutados | NOT RUN |

Comandos: Import-Module del módulo anterior e Invoke-WFProvisioning -Mode Verify con ReadState/WriteOperation simulados; evidencia old-defect-reproduction.json. Reproducción confirmada antes de modificar el módulo, comando envolvente código 0 por coincidencia con Drift esperado.

Regresiones: powershell.exe -NoLogo -NoProfile -NonInteractive -File tests/infrastructure/Test-ProvisionHyperV.ps1 -OutputPath audit-results/WF-INFRA-002.B.1/simulation-results.json. LASTEXITCODE leído inmediatamente: 0. El OutputPath de A no se usa ni sobrescribe. simulation-results.json incluye cada caso y resultado; las primeras 86 entradas coinciden en nombre/orden con A.

Nuevos casos: configuración anidada correcta; ruta plana, hijo inesperado, ruta externa, prefijo similar y VHDX incorrecto rechazados; reparse points de configuración y VHDX bloqueados con junctions reales en temporales aislados; Apply simulado existente sin escrituras; creación/verificación simuladas; directorio residual bloqueado; WhatIf sin operaciones.

Validación real autorizada: provision-hyperv-vm.ps1 -Mode Verify, ejecutado con errores terminantes y resultado inspeccionado, envolvente código 0. No se invocó Mode Apply sobre el host. Cmdlets nativos: Get-VM, Get-VMProcessor, Get-VMMemory, Get-VMHardDiskDrive, Get-VHD, Get-VMNetworkAdapter, Get-VMDvdDrive, Get-VMFirmware y Get-VMSwitch. Son cmdlets sin LASTEXITCODE; excepciones terminantes habilitadas y comparaciones explícitas. Inventario y comparación por campo en native-before/after.json e identity-comparison.json.

Git se invoca mediante ruta explícita de git.exe resuelta como Application. El empaquetado registra códigos de diff, whitespace y estado en packaging-validation.txt. No se aplica excepción de whitespace. Los anexos de transporte no se incluyen en sus propios diffs/hashes para evitar recursión; se entregan directamente. El ZIP contiene solo tres archivos modificados y evidencias de B.1, no VHDX/ISO ni el repositorio completo.
