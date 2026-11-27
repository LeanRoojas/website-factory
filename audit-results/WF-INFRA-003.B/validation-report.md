# Validación — comandos y resultados reales

- Git/ZIP A: Get-FileHash ZIP, comparación de 25 entradas y 24 hashes: proceso exit 0. ZIP preservado.
- Staging/commit/push A: chequeos de blobs (25/25 y 24/24), git diff --cached --check, commit y push: exit 0. Segundo commit: dos archivos, UTF-8/hash comprobados, commit/push exit 0. git ls-remote y GitHub API PRIVATE comprobados.
- Preflight B: provision-hyperv-vm.ps1 -Mode Verify, Get-VM/Get-VHD/dispositivos/firmware/NIC, Get-CimInstance y Get-FileHash ISO: exit 0, guardas satisfechas. No Apply.
- Start-Process vmconnect y Start-VM sobre WF-SERVER-01 verificada: exit 0; Running observado. No control gráfico automatizado.
- Retirada ISO: intento protegido terminó exit 1 STOP ISO association ANTES de Set-VMDvdDrive; lectura posterior exit 0 confirmó Path=null e ISO existente. No se atribuye al agente la expulsión previa del instalador.
- Apagado sudo poweroff: PO por consola; Off confirmado desde Hyper-V. Set-VMFirmware -FirstBootDevice existente y Start-VM: exit 0; disco primero comprobado antes de arrancar.
- Verificación estricta final: exit 1 por nueva entrada UEFI Ubuntu delante del dispositivo. Diagnóstico inicial: exit 1 por campo BootType nulo; consulta tolerante: exit 0. Ninguna mutación en estas consultas. STOP informado y PO aprobó conservar el orden observado.
- Verificación final con alcance actualizado: exit 0; identidades/hardware/Secure Boot/orden UEFI/DVD/Default Switch conformes.
- Comandos de invitado: ejecutados por PO y observados en capturas. NO se conocen códigos de salida, salvo texto de errores visible; transcripciones no se presentan como logs automáticos.
- sudo sshd -t/-T: NO EJECUTADOS, N/A al diferir OpenSSH a C. No instalaciones adicionales, suites, Apply ni comandos productivos ajenos.
- Paquete: git diff --check y diff HEAD/cached sin cambios; revisión de alcance/UTF-8/secretos; diff no-index por archivos nuevos (exit 1 esperado por diferencias), manifiesto SHA256 y ZIP comprobado entrada por entrada. Resultados de empaquetado en package-validation.json y salida final.

Fuentes criptográficas oficiales: https://releases.ubuntu.com/24.04.5/ y metadatos firmados ya preservados en A; no se repitió descarga ni se cambió anclaje de confianza.
