# Preflight de idempotencia real

Resultado: PASS. Fase I integrada y verificada antes de comenzar. Baseline main/origin/main: d6e1144ee41a9998045e3966cd65f1e76e29a5b0. Windows PowerShell 5.1 administrativa, sin cambio de ExecutionPolicy ni Bypass. Datos medidos y 21 comparaciones nativas completas en hyperv-before.json.

Se comprobó una única VM objetivo, VM ID b5e212ab-c1a1-4a1a-8e16-e47e627fd619 y DiskIdentifier C8D34136-C112-45BC-AA9F-A43A9F1B786D, estado Off. Generación 2, 4 vCPU, memoria fija 8 GiB, VHDX dinámico 80 GiB, Default Switch, firmware, DVD, ISO, arranque, checkpoints e inicio conformes. Path y ConfigurationLocation coinciden con C:\Dev\WebsiteFactory\lab\virtual-machines\WF-SERVER-01\WF-SERVER-01. El VHDX permanece en el contenedor autorizado.

Inventario nativo independiente mediante Get-VM, Get-VMProcessor, Get-VMMemory, Get-VMHardDiskDrive, Get-VHD, Get-VMNetworkAdapter, Get-VMDvdDrive, Get-VMFirmware y Get-VMSwitch. Docker ps --no-trunc obtiene solo ID/nombre/imagen/estado, sin datos del cliente; wsl --list --verbose y Get-Service son consultas de lectura. Códigos nativos de Docker/WSL registrados junto a su salida, sin secretos. Los NUL de formato de WSL se eliminan solo de la representación textual.

Verify previo Conformant 21/21, sin operaciones ni recursos; Plan existente Conformant y vacío; WhatIf existente Conformant y vacío, no NotApplied. Inventarios después de Plan/WhatIf idénticos. Se repitió inventario y Verify inmediatamente antes del único Apply idempotente; identidad, disco y Off se revalidaron de nuevo antes de invocarlo.

La creación no estaba autorizada. Se añadió el parámetro común Confirm al Apply y se ejecutó el comando en proceso PowerShell no interactivo: una solicitud inesperada de creación se rechazaría sin ejecutar la transacción. No se solicitó confirmación porque la VM fue reconocida como conforme antes de ShouldProcess. Esto no desactiva validaciones, no cambia código/perfil ni configura políticas persistentes.

La comparación de hash local de ISO sigue sin acreditar autenticidad oficial. Esa validación queda pendiente como precondición de WF-INFRA-003, que no tiene autorización de ejecución.
