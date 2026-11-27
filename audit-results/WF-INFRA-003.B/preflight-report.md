# WF-INFRA-003.B — Preflight PASS

A integrada y publicada en 94c5fbe653f7b20f5b281421f2d0c847302a34ba; perfil documental en 60ba9d7cf43ae113c57d8cce11e43a6145702ae8. HEAD local/remoto iguales, main/origin/main, repositorio privado y working tree limpio verificados antes de crear B.

Verify real Conformant, 21/21 PASS, cero operaciones; VM Off. VM ID y DiskIdentifier exactos. ISO local SHA256 coincide con el autenticado en A. DVD asociado y primero; Secure Boot y hardware conforme. Ver preflight-verify.json, hyperv-before.json e iso-hash-verification.txt.

RAM disponible 15,01 GiB; después de reservar 8 GiB quedan 7,01 GiB >=4. Disco proyectado conservador después de restar los 80 GiB máximos completos: 191,07 GiB >=40. Valores transitorios, no garantías de capacidad futura. Sin detención automática de servicios.

Comandos ejecutados en sesión administrativa: provision-hyperv-vm.ps1 -Mode Verify, Get-VM, Get-VMHardDiskDrive, Get-VHD, Get-VMDvdDrive, Get-VMFirmware, Get-VMNetworkAdapter, Get-CimInstance de sistema/volumen y Get-FileHash ISO. Código 0, validaciones explícitas satisfechas. No Apply ni modificación de hardware.
