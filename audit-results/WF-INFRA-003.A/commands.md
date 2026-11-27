# Comandos ejecutados y resultados

Directorio de trabajo: C:\Dev\WebsiteFactory\website-factory.

| Acci?n | Resultado real / c?digo |
|---|---|
| git rev-parse --show-toplevel; git rev-parse HEAD; git remote -v; git branch -vv; git status --short --branch --untracked-files=all; git diff --cached --stat | exit 0; baseline exacto, main/origin/main, clean inicial |
| Get-Content documentos obligatorios, provisionador/perfil; Test-Path destinos | exit 0; nuevos destinos ausentes inicialmente |
| Get-ExecutionPolicy -List; GPG --version | exit 0; scopes Undefined, GPG 2.4.7 existente |
| WebClient.DownloadFile de tres URLs oficiales (ver informe ISO) | ?xito HTTPS, TLS1.2 del proceso; sin descarga ISO |
| provision-hyperv-vm.ps1 -Mode Verify inicial | exit 1, WF.Blocked; segundo proceso captur? TargetObject exit 0 sin ?xito de Verify |
| Get-CimInstance dentro del sandbox | Acceso denegado; resultado num?rico 0 posterior inv?lido y NO usado |
| Get-CimInstance fuera del sandbox tras liberar RAM | exit 0; 17.271 GiB libres, 9.271 tras reserva en esa captura hist?rica |
| Consulta token fuera del sandbox tras reinicio administrativo | exit 0, Administrator true |
| & .\infrastructure\provisioning\provision-hyperv-vm.ps1 -Mode Verify elevado | exit 0, Conformant, 21/21 PASS, cero operaciones, repetido para captura |
| Get-VM -Name WF-SERVER-01; Get-VMHardDiskDrive -VM $vm; Get-VHD -Path $drive[0].Path | exit 0; identidades exactas, Off y disco ?nico |
| Get-CimInstance Win32_OperatingSystem; Win32_LogicalDisk filtro C: | exit 0; medidas actuales en host-identity-capacity.json |
| Get-FileHash ISO dentro de Get-WFHostState de Verify | hash exacto de Host.IsoSha256; no c?lculo alternativo de otra ISO |
| gpg --with-colons --show-keys clave p?blica con homedir aislado | exit 0 en intento completado; fingerprint oficial exacto |
| gpg --dearmor clave p?blica a keyring expl?cito | exit 0; sin importaci?n global |
| gpgv con keyring C:\... | exit 2 por interpretaci?n de ruta MSYS, corregido a /c/... |
| gpgv con rutas /c/... | exit 0 GOODSIG/VALIDSIG; repetido al reanudar |

GPG ejecutables: C:\Program Files\Git\usr\bin\gpg.exe y gpgv.exe. Primer intento sin homedir fall? sin crear configuraci?n global; stderr informativo interrumpi? una inspecci?n, luego repetida sin alterar controles.

## Firma reproducible (ya ejecutada; no reinstala herramientas)

```powershell
$base = '/c/Dev/WebsiteFactory/website-factory/audit-results/WF-INFRA-003.A'
& 'C:\Program Files\Git\usr\bin\gpgv.exe' --homedir ($base+'/gpg-home') --keyring ($base+'/official/ubuntu-cdimage-2012.gpg') --status-fd 1 ($base+'/official/SHA256SUMS.gpg') ($base+'/official/SHA256SUMS')
```

Antes de usar el keyring se ejecut? gpg --batch --no-options --homedir <directorio aislado> --with-colons --show-keys <clave.asc> y se exigi? fingerprint 843938DF228D22F7B3742BC0D94AA3F0EFE21092, contrastado con https://ubuntu.com/tutorials/how-to-verify-ubuntu. Despu?s gpg --batch --no-options --homedir <aislado> --output <keyring.gpg> --dearmor <clave.asc>.

Validaci?n final: git diff --check y git diff --exit-code HEAD (exit 0); diff --no-index --binary /dev/null por archivo nuevo (exit 1 esperado por diferencias); SHA256 por archivo; ZIP comprobado entrada por entrada y contra manifiesto. No suites ni builds: cambio documental/evidencia, sin c?digo runtime.

No se ejecut? Start-VM, Apply, escritura de VHDX, configuraci?n global, parada de servicios ni comandos mutantes del runbook.
