# Comandos y resultados de las fases II/III

Ejecutables nativos resueltos con Get-Command de tipo Application, operador & y LASTEXITCODE capturado inmediatamente. No se definen funciones Git/GH ni se cambia ExecutionPolicy.

| Comando/comprobación | Resultado |
|---|---|
| Consultas Get-* nativas del inventario previo | Sin errores terminantes; 21/21 PASS y ConfigurationLocation conforme |
| provision-hyperv-vm.ps1 -Mode Verify | Conformant, 21/21, envolvente PowerShell salida 0 |
| provision-hyperv-vm.ps1 -Mode Plan | Conformant, listas planned/executed/created vacías; envolvente 0 |
| provision-hyperv-vm.ps1 -Mode Apply -WhatIf | Conformant por retorno temprano, listas vacías; envolvente 0 |
| Inventario posterior a WhatIf | Sin diferencias de configuración o recursos preexistentes; envolvente 0 |
| Inventario y Verify inmediatos antes de Apply | Identidad exacta, 21/21, Off, sin diferencias; runner código 0 |
| powershell.exe -NoLogo -NoProfile -NonInteractive -File runner externo | Salida nativa 0; log idempotency-console.txt |
| Apply interno del runner: -Mode Apply -Confirm:$true | Conformant; planned=0, executed=0, created=0; Error/FailedOperation nulos |
| Inventario posterior y Verify final | Sin diferencias; Verify Conformant 21/21, envolvente 0 |

Los cmdlets PowerShell no tienen LASTEXITCODE propio: se emplean errores terminantes, comparación explícita de resultados y código del proceso/comando envolvente. Los códigos Docker/WSL se registran en ExistingResources de cada inventario. Las lecturas de servicios no tienen código nativo.

Fase III: staging explícito limitado a estas evidencias y los tres documentos de estado. git diff --cached --check debe devolver 0, sin excepciones; delta completo guardado en el paquete externo. El commit, push y verificaciones posteriores se documentan fuera del repo en los anexos del ZIP para no modificar evidencia ya versionada.
