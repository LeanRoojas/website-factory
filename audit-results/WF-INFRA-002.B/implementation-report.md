# WF-INFRA-002.B — BLOQUEADO tras Apply

A fue integrada y publicada correctamente. B realizó preflight, Plan y WhatIf satisfactorios, luego una única invocación de Apply real autorizada. No se modificó código ni configuración auditados.

Resultado real: VerificationFailed. Las diez operaciones de creación/configuración terminaron y la comprobación posterior identificó una divergencia de VmPath. El CLI emitió WF.VerificationFailed y el comando envolvente terminó con código 1. No se reporta AppliedAndVerified ni se declara B lista para auditoría favorable.

VM creada: WF-SERVER-01, ID b5e212ab-c1a1-4a1a-8e16-e47e627fd619, estado Off. Recursos creados: directorio objetivo, VM y WF-SERVER-01.vhdx. VHDX dinámico de 80 GiB, 4 vCPU, 8 GiB fijos, Default Switch, Secure Boot MicrosoftUEFICertificateAuthority, DVD con ISO, arranque DVD/disco, checkpoints automáticos deshabilitados e inicio Nothing: conformes según consultas nativas.

Fallo exacto: después de SetVMPolicy, al comparar el estado efectivo. VmPath esperado C:\Dev\WebsiteFactory\lab\virtual-machines\WF-SERVER-01; observado C:\Dev\WebsiteFactory\lab\virtual-machines\WF-SERVER-01\WF-SERVER-01. Hyper-V ubicó la configuración en un subdirectorio con el nombre de la VM. El VHDX conserva su ruta autorizada. FailedOperation es nulo en el resultado porque no falló un cmdlet de escritura, sino la verificación posterior. No se infiere una reparación autorizada.

Se detuvo la ejecución inmediatamente. No se repitió Apply, no se invocó Verify después del fallo, no se inició la VM, no se hizo corrección manual ni rollback. Idempotencia real: BLOCKED, sin segunda invocación. Solo se obtuvieron inventarios y propiedades nativas en lectura. Docker, WSL y servicios comparados conservan estado/identidad; no se consultaron datos de los proyectos.

Pendiente: decisión del arquitecto/PO sobre la semántica de ruta de New-VM y tratamiento del recurso ya creado, mediante alcance explícito. No cambiar script, configuración o VM ni eliminar recursos por cuenta propia. La observación A-F02 produjo este hallazgo real; F01 (autenticidad oficial ISO) sigue pendiente. El padre WF-INFRA-002 permanece sin cerrar y WF-INFRA-003 no iniciado.
