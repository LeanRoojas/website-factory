# Validación de B — resultado parcial

| Operación | Resultado/código | Estado |
|---|---|---|
| Integración, commit y push A | 0; remoto/local 1d11a01efe913b5903ad15f8d4704fa240147a0d | PASS |
| Preflight administrativo 5.1, recursos, ISO y destino | 0; ISO igual a A y recursos libres | PASS |
| Plan | Planned; envolvente 0; todos los checks PASS | PASS |
| Apply -WhatIf | NotApplied; envolvente 0; cero operaciones/recursos | PASS |
| Comparación inventario después de WhatIf | 0; VM/switch/directorio/VHDX/archivos idénticos | PASS |
| Apply real, única invocación | VerificationFailed; WF.VerificationFailed; envolvente 1 | FAIL |
| Inventario nativo posterior | 0; 20/21 propiedades conformes, VmPath distinto | FAIL en ruta |
| Verify separado posterior | No invocado por condición de parada | NOT RUN |
| Segunda invocación Apply | No autorizada sin conformidad previa | BLOCKED |
| Comparación Docker/WSL/servicios | Identidad/estado iguales | PASS |

Los cmdlets no tienen LASTEXITCODE propio: errores terminantes habilitados y código del comando PowerShell envolvente registrado. Los nativos Git, gh, Docker y WSL se resolvieron como Application y se capturó LASTEXITCODE inmediatamente. No se cambió ExecutionPolicy ni se usó Bypass. Los comandos mutantes de Hyper-V fueron exclusivamente los del Apply auditado; no hubo invocaciones manuales adicionales.

Comandos de B: provision-hyperv-vm.ps1 -Mode Plan; -Mode Apply -WhatIf; -Mode Apply (una vez). Después del fallo: Get-VM, Get-VMProcessor, Get-VMMemory, Get-VMHardDiskDrive, Get-VHD, Get-VMNetworkAdapter, Get-VMDvdDrive y Get-VMFirmware, exclusivamente para inventario de diagnóstico. Las 21 comparaciones y VM ID están en native-verification.json, independientemente del comparador implementado.

Plan y WhatIf no crearon recursos: preapply-nonmutation.json. La creación ocurrió solo en Apply, después de registrar apply-attempted.txt. La VM quedó Off; no se instalaron Ubuntu, SSH, Docker ni Coolify. Las consultas docker ps y wsl --list --verbose son de solo lectura, con códigos y salida en existing-resources-before/after.json. No se ejecutaron consultas a PostgreSQL.

El paquete contiene solo evidencia de B e integración de A, no ISO, VHDX, contenido de VM, credenciales ni datos de proyectos. La evidencia de archivos de infraestructura consiste únicamente en rutas/tamaños/atributos. Git final se registra sin staging/commit/push de B. Los textos nuevos se normalizan en UTF-8/LF para entrega; no se altera evidencia histórica de A.
