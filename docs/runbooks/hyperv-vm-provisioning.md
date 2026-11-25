# Aprovisionamiento Hyper-V del laboratorio

## Estado y alcance

WF-INFRA-002.A entrega código, pruebas simuladas y lecturas reales; no crea infraestructura. WF-INFRA-002.B requiere auditoría independiente y autorización expresa del Product Owner. Nunca ejecutar Apply real como parte de una validación de A. No se crean ni cambian switches, credenciales, redes, WSL, Docker Desktop, contenedores o bases de otros proyectos.

Arquitectura: `wf-server-01.psd1` contiene datos; `provision-hyperv-vm.ps1` es la interfaz; `WF.HyperV.psm1` valida, inspecciona, compara y ejecuta la secuencia protegida. El módulo adicional separa el núcleo comprobable del CLI. `Test-ProvisionHyperV.ps1` usa proveedores de lectura/escritura en memoria; no oculta ni reemplaza cmdlets del sistema y no instala frameworks. Los proveedores son una interfaz interna de pruebas del módulo, no parámetros del CLI ni contenido ejecutable de la configuración.

## Precondiciones

- Windows 10 o posterior, Windows PowerShell 5.1 como mínimo; Hyper-V instalado y operativo, cmdlets y parámetros disponibles conjuntamente en sus parameter sets.
- Sesión administradora para el contrato de este aprovisionador. Si no puede leerse el inventario, se bloquea; falta de permisos nunca equivale a VM ausente. No solicita autoelevación.
- Switch existente con nombre exacto y único, ISO existente y legible, volumen local fijo y rutas sin reparse points/junctions. No se instalan módulos ni crean switches.
- `InfrastructureRoot` debe existir. Solo se crea su hijo con el nombre de la VM; no se crean padres implícitamente. Si el padre falta, preparar su creación en un alcance autorizado posterior.
- Recursos actuales suficientes, sin detener procesos ni liberar recursos automáticamente.
- Target, VHDX y cualquier recurso de otra VM sin conflictos. No adoptar residuos ni reconciliar drift.

## Configuración

Ubicación: `infrastructure/lab/wf-server-01.psd1`. Se carga exclusivamente con Import-PowerShellDataFile, nunca Invoke-Expression. Se rechazan claves faltantes/desconocidas y tipos incorrectos antes de leer el host o escribir.

| Propiedad | Contrato |
|---|---|
| SchemaVersion / Name | 1; nombre alfanumérico con guiones/underscore, sin separadores ni comodines |
| Generation | 2; otras generaciones aún no implementadas |
| ProcessorCount | Entero 1..64, no mayor a CPU lógica disponible para nueva VM |
| MemoryStartupBytes | Entero en MiB, 512 MiB..1 TiB; perfil inicial 8 GiB |
| DynamicMemoryEnabled | Boolean false; memoria fija |
| VhdSizeBytes / VhdType | Entero en MiB, 1 GiB..64 TiB; Dynamic, extensión VHDX derivada; perfil inicial 80 GiB |
| InfrastructureRoot | Ruta absoluta local externa al repositorio, no raíz de unidad |
| IsoPath | Ruta absoluta a ISO existente, externa al repo y al nuevo destino; no se copia |
| IsoExpectedSha256 | Vacío por defecto; opcional, exactamente 64 dígitos hexadecimales |
| SwitchName | Nombre exacto del switch existente; Default Switch en el perfil inicial |
| SecureBootEnabled / SecureBootTemplate | Boolean; MicrosoftUEFICertificateAuthority para Ubuntu; MicrosoftWindows también soportado por el contrato |
| AutomaticCheckpointsEnabled | Boolean false |
| AutomaticStartAction | Nothing; nunca se inicia la VM |

El destino se deriva como `InfrastructureRoot\Name` y el disco como `Name.vhdx` dentro del destino. Se rechazan rutas relativas/UNC, traversal, comodines, alternate data streams y rutas dentro del repo. La existencia y los ancestros se inspeccionan de nuevo antes de escribir. Los límites de este primer contrato son deliberados; otros perfiles pueden cambiar recursos y rutas dentro de estos límites mediante otro archivo .psd1 revisado.

El perfil aprobado es WF-SERVER-01, generación 2, 4 vCPU, 8 GiB fijos, VHDX dinámico 80 GiB, Secure Boot habilitado con MicrosoftUEFICertificateAuthority, DVD con Ubuntu Server 24.04.5 AMD64, arranque DVD seguido de VHDX, sin checkpoints automáticos, AutomaticStartAction Nothing y estado final Off. Destino fuera del repositorio: `C:\Dev\WebsiteFactory\lab\virtual-machines\WF-SERVER-01`.

## Uso autorizado en A

Desde la raíz del repositorio en una consola PowerShell:

```powershell
# Plan es el modo predeterminado. Solo lectura.
& .\infrastructure\provisioning\provision-hyperv-vm.ps1
& .\infrastructure\provisioning\provision-hyperv-vm.ps1 -Mode Plan -ConfigPath .\infrastructure\lab\wf-server-01.psd1

# Simulación real solo tras demostrar la barrera con el harness.
& .\tests\infrastructure\Test-ProvisionHyperV.ps1
& .\infrastructure\provisioning\provision-hyperv-vm.ps1 -Mode Apply -WhatIf

# Verify solo consulta; una VM inexistente produce Missing y error terminante.
& .\infrastructure\provisioning\provision-hyperv-vm.ps1 -Mode Verify
```

Cada ejecución calcula SHA256 de la ISO; no se persiste un cache. Sin un checksum confiable comparado, solo se registra identidad local: no autenticidad ni integridad de origen. Un checksum configurado es una referencia aportada por el operador; verificar su fuente oficial y confianza fuera del aprovisionador. A no obtuvo ni validó un checksum oficial.

## Apply real — reservado exclusivamente para B

El siguiente ejemplo es una operación mutante **NO AUTORIZADA en WF-INFRA-002.A**:

```powershell
# Solo después de auditoría y autorización expresa de WF-INFRA-002.B:
& .\infrastructure\provisioning\provision-hyperv-vm.ps1 -Mode Apply -Confirm
```

SupportsShouldProcess protege la transacción completa, incluida la creación del directorio, antes de invocar el proveedor de escritura. WhatIf o una confirmación denegada no ejecutan ninguna etapa. No se confía solo en WhatIf de los cmdlets nativos. Se relee todo el preflight inmediatamente antes de la primera escritura y se revalida la ausencia del nombre antes de New-VM. No usar invocaciones directas del proveedor de escritura fuera de esta barrera.

Secuencia prevista: crear directorio, New-VM generación 2 sin disco y conectado al switch, New-VHD dinámico, asociar disco SCSI 0:0, configurar CPU y memoria fija, Secure Boot, DVD SCSI 0:1 con ISO existente, BootOrder DVD/disco, política de checkpoints e inicio. No hay Start-VM. Después se consulta de nuevo Hyper-V para comparar el estado efectivo. Esta secuencia nativa no fue ejecutada en A; su funcionamiento integral queda NOT RUN hasta B.

## Resultados y errores

La salida es un objeto con Mode, Status, Configuration, Host, Preflight, Verification, PlannedOperations, ExecutedOperations, CreatedResources, FailedOperation y Error. Cada comparación tiene Property, Expected, Observed, Status y Description. `PASS` indica coincidencia de esa propiedad; `BLOCKED` identifica precondición o divergencia, no una prueba omitida.

- Planned: VM ausente, destino libre y preflight conforme; no hay escrituras.
- Conformant: VM existente y 21 propiedades efectivas conformes; no se modifica ni se reserva otra asignación de recursos, incluso en Apply.
- NotApplied: ShouldProcess no autorizó la transacción, incluido WhatIf.
- Blocked: permisos, módulo/compatibilidad, ISO, switch, inventario, recursos o destino impiden crear.
- Missing: Verify no encontró la VM en un inventario completo.
- Drift: VM existente diferente; se detiene Apply, sin reconciliación.
- PartialFailure: una etapa falló; no se ejecutan las siguientes. Se registran las etapas completadas, el paso fallido y los recursos creados o posiblemente creados.
- AppliedAndVerified: solo después de escrituras y comprobación efectiva conforme; nunca se declara basándose en parámetros solicitados.
- VerificationFailed: la consulta posterior no resultó conforme; no hay reparación ni rollback automático.

El CLI emite el resultado y un error terminante para Blocked, Missing, Drift, PartialFailure o VerificationFailed. Un proceso PowerShell hijo que no capture ese error termina con código 1. La propiedad TargetObject del error contiene el resultado estructurado, como muestra el ejemplo siguiente. Un Plan bloqueado no es autorización para omitir las precondiciones.

```powershell
try {
    & .\infrastructure\provisioning\provision-hyperv-vm.ps1 -Mode Verify |
        ConvertTo-Json -Depth 12
} catch {
    $_.TargetObject | ConvertTo-Json -Depth 12
    # No continuar con Apply si Verify encontró un conflicto.
}
```

## Política de recursos e idempotencia

Para una nueva VM: memoria física suficiente, vCPU no superior a CPU lógica, al menos 4 GiB de RAM disponible después de restar la memoria nueva y 40 GiB de disco libre después de restar la capacidad máxima del VHDX, aunque sea dinámico. Son reservas preventivas del laboratorio, no requisitos oficiales de Hyper-V. Los valores exactos del límite son válidos. Se toman de mediciones actuales; no de la auditoría histórica. No se detienen servicios ni contenedores para cumplirlos.

Una VM existente y completamente conforme no consume una segunda reserva en el cálculo. Una VM con drift exige decisión humana. Un directorio o VHDX residual sin VM registrada bloquea la creación, aun vacío; no se adopta, sobrescribe ni elimina. Un inventario inaccesible tampoco se interpreta como destino libre. La revalidación reduce carreras pero no es un bloqueo distribuido frente a otros administradores: evitar operaciones concurrentes durante B.

## Recuperación manual y B

Ante error parcial, detenerse, conservar el resultado y listar VM, discos, directorios y relaciones efectivas en solo lectura. Una llamada nativa puede fallar después de crear parcialmente su recurso; la lista de recursos posibles no certifica que no haya otros archivos generados por Hyper-V bajo el destino. Comparar con inventario previo, comprobar propietarios y rutas y evaluar persistencia. Solicitar al PO un plan específico de recuperación antes de cualquier eliminación, cambio, adopción o nuevo intento. No se proporcionan comandos de borrado automático.

Antes de B: auditoría favorable de A, autorización expresa, baseline actualizado, recursos y permisos actuales, confianza de la ISO evaluada, inventario previo y destino libre comprobados. Repetir harness, Plan y WhatIf, revisar el resultado, autorizar Apply real y verificar la VM apagada mediante consultas efectivas. Registrar cada operación, comparar inventarios y no iniciar Ubuntu/SSH hasta su ticket correspondiente.

El Default Switch puede cambiar de subred/IP; no se fijan direcciones ni dominios en A. La VM permanecerá apagada después de Apply y no tendrá IP de invitado hasta instalar/arrancar el sistema bajo autorización posterior. No se cambia el switch para estabilizar direcciones.

## Evidencia y límites

El harness usa solo PowerShell nativo; no requiere Pester aunque esté instalado. Las simulaciones prueban las decisiones y la barrera de escritura con un proveedor en memoria; no prueban la creación real ni el comportamiento del firmware de una VM inexistente. La compatibilidad de cmdlets/parameter sets se comprobó contra el módulo instalado y los metadatos se guardan con las evidencias. No se modifican ExecutionPolicy ni configuraciones globales.

Referencias oficiales consultadas: [New-VM](https://learn.microsoft.com/en-us/powershell/module/hyper-v/new-vm?view=windowsserver2022-ps), [New-VHD](https://learn.microsoft.com/en-us/powershell/module/hyper-v/new-vhd), [Set-VMFirmware](https://learn.microsoft.com/en-us/powershell/module/hyper-v/set-vmfirmware?view=windowsserver2025-ps). La disponibilidad local de parámetros se valida en tiempo de ejecución; las referencias no sustituyen las pruebas de B.
