# WF-INFRA-002.A — Validación

## Resultado final

- PASS: 86/86 simulaciones; simulation-results.json y simulation-console.txt.
- PASS: parser PowerShell 5.1 de CLI, módulo, configuración y harness; parser-results.json.
- PASS: 17 cmdlets Hyper-V y parámetros usados coexistentes en parameter sets instalados; cmdlet-compatibility.json. New-Item dispone de Path e ItemType.
- PASS: Plan real predeterminado Planned, sin escrituras; plan-output.txt y plan-cli-console.txt.
- PASS: Apply real invocado exclusivamente con WhatIf, resultado NotApplied, cero operaciones/recursos; apply-whatif-output.json y whatif-cli-console.txt.
- PASS: Verify real informa Missing por VM inexistente sin operaciones; verify-output.json y verify-cli-console.txt. Missing no significa que se haya verificado una VM conforme real.
- PASS: Plan negativo con switch inexistente y con ISO inexistente bloqueados; real-missing-switch.json y real-missing-iso.json.
- NOT RUN: Apply real y creación/configuración efectiva. Prohibidos en A.

## Comandos y códigos

Desde C:\Dev\WebsiteFactory\website-factory, ejecutable powershell.exe resuelto como Application, sin funciones Git/GH ni cambios de ExecutionPolicy:

| Comando | Esperado | Obtenido final | Resultado |
|---|---:|---:|---|
| powershell.exe -NoLogo -NoProfile -NonInteractive -File tests/infrastructure/Test-ProvisionHyperV.ps1 | 0 | 0 | PASS, 86 simulaciones |
| powershell.exe -NoLogo -NoProfile -NonInteractive -File infrastructure/provisioning/provision-hyperv-vm.ps1 | 0 | 0 | PASS, Plan predeterminado |
| mismo CLI -Mode Apply -WhatIf | 0 | 0 | PASS, sin escrituras |
| mismo CLI -Mode Verify | 1 | 1 | PASS, WF.Missing esperado |
| Invoke-WFProvisioning con Mode Plan y SwitchName de prueba inexistente | Blocked | Blocked | PASS, función simulada no; consulta real |
| Invoke-WFProvisioning con Mode Plan e IsoPath de prueba inexistente | Blocked | Blocked | PASS, consulta real |

Los códigos de procesos hijos se capturaron inmediatamente en LASTEXITCODE; cli-exit-codes.txt. Las llamadas de función/parser/metadatos no tienen código nativo propio: se validan sus resultados o excepciones. Los comandos envolventes concluyeron con código 0 cuando coincidieron con el resultado esperado. La primera prueba nativa del PO devolvió 1/1/1 por el defecto de PSScriptRoot: FAIL histórico corregido, no confundido con WF.Missing.

Cobertura simulada: configuración válida/inválida, rangos, nombres/rutas peligrosas, recursos insuficientes y límites exactos, switch/ISO/permisos/compatibilidad fallidos, inventario incompleto, Plan predeterminado, WhatIf interceptando el proveedor completo, Verify sin cambios, VM conforme con pocos recursos libres, repetición de Apply, 21 tipos de drift, residuos, orden de etapas, fallo en cada etapa, revalidación ante carrera y verificación posterior usando observaciones. Prueba AST: escrituras de infraestructura solo en el proveedor protegido, sin Start/Stop/Remove ni Invoke-Expression.

## Preflight, ausencia de mutaciones y Git

Inventarios reales antes/después en hyperv-before.json y hyperv-after.json; se comparan VM, switches, destino, VHDX y archivos. filesystem-final.json confirma ausencia de artefactos al entregar. host-nonmutation.json registra el contraste final. No se creó infraestructura.

La comprobación final de Git, del delta rastreado y de cada archivo nuevo se registra en packaging-validation.txt. git diff --check sobre baseline debe devolver 0. Para archivos nuevos se usa git diff --no-index --check contra /dev/null: salida 1 esperada por contenido nuevo, sin diagnósticos; no se acepta salida con defectos de whitespace. No se aplica WF-CORE-001-WE-001. Sin staging para generar parches.

## Limitaciones

El modo Apply nativo no está probado ni autorizado. Un SHA256 local no valida origen oficial de la ISO. Los valores de memoria/disco son instantáneas y se releen en cada ejecución. Se observaron limitaciones de permisos/ExecutionPolicy del ejecutor estándar; las lecturas reales finales se ejecutaron en contexto administrativo sin cambiar políticas. Los mensajes de alias bajo WhatIf son inicialización de módulos, no creación de VM. La revisión propia no sustituye auditoría independiente.
