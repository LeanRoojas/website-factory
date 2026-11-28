# Comandos y resultados

Fecha: 2026-11-27. Las capturas raw SSH contienen cada comando, salida y EXIT; esos códigos prevalecen sobre este resumen. Los cmdlets PowerShell no tienen LASTEXITCODE propio: se registra éxito/excepción de su invocación; los ejecutables nativos se comprobaron inmediatamente. No se definieron wrappers Git/GH ni se ejecutaron scripts históricos validate.

| Comando / grupo ejecutado | Resultado / código observado | Evidencia |
|---|---|---|
| git.exe rev-parse --show-toplevel / branch --show-current / rev-parse HEAD | 0 cada uno; raíz/main/baseline esperados | git-preflight.txt |
| git.exe remote -v / rev-parse --abbrev-ref main@{upstream} | 0; origin y origin/main | git-preflight.txt |
| git.exe diff --cached --name-only / diff --name-only | 0, sin salida | git-preflight.txt |
| git.exe ls-remote origin refs/heads/main | 0; 1ad7b58cc7abdc4ea658f09312ad536f94e665ef | Herramienta/preflight-report; recaptura final |
| gh.exe repo view LeanRoojas/website-factory --json nameWithOwner,isPrivate,defaultBranchRef | 0; propietario esperado, true, main | Herramienta/preflight-report; recaptura final |
| Get-VM -Name WF-SERVER-01 -ErrorAction Stop | Excepción de permisos Hyper-V; invocación PowerShell1 | Bloqueo registrado en preflight-report; consulta detenida |
| Get-CimInstance Win32_OperatingSystem / Win32_LogicalDisk; Get-NetIPAddress / Get-NetRoute; Test-Path vmconnect.exe | Invocación0 | host-network-resources.json |
| wsl.exe --list --verbose | 0; Ubuntu y docker-desktop Stopped | Salida de herramienta, resumida en network-inventory.json |
| docker.exe network ls --format {{.Name}} | 1; pipe engine inexistente | Salida de herramienta; no se arrancó motor |
| ssh.exe -G wf-server-01 con perfil sandbox | 0, pero alias no pertenecía al usuario real | Se descartó para conectar; no cambio a config |
| SSH estricto con perfil real, bash -s y consultas | Proceso SSH0 en las tres capturas guardadas | guest-readonly-raw.txt, guest-after-apt-raw.txt, guest-final-raw.txt y stderr respectivos |
| dpkg-query -W paquetes Docker/Containerd/Podman | 1 esperado por paquetes ausentes | guest-readonly-raw.txt y stderr |
| sudo -n ufw status verbose / sudo -n sshd -T | 1 cada uno; contraseña requerida | guest-readonly-raw.txt y stderr; se pidió intervención PO |
| sudo apt-get update, ejecutado localmente por PO | Código explícito0; única mutación autorizada | po-interactive-results.md y mensaje original PO |
| apt list --upgradable / apt-mark showhold / apt-get --simulate dist-upgrade | 0 cada uno; 35, vacío, 35/0/0/0 | Capturas antes/después |
| test -e /var/run/reboot-required | 1 esperado: ausencia | Tres capturas SSH; no fallo del script |
| sudo ufw / sshd -T contextual del PO | Salidas inactive/config esperada; código numérico no aportado | po-interactive-results.md |
| curl -4 --head --silent --show-error --max-time 15 HTTPS Docker/Coolify | 0 cada uno y HTTP200, sin -k | guest-final-raw.txt |
| Invoke-RestMethod GitHub releases/latest Coolify/Traefik | HTTPS exitoso; cmdlet sin código nativo | coolify-release.json, traefik-release.json |
| Invoke-WebRequest raw.githubusercontent.com fijado/índice Docker/CDN/changelogs | HTTP200; hashes públicos registrados | installer-source-hashes, docker-apt-candidates, coolify-versions, ubuntu-changelog-sources |
| Primera consulta HTTPS Windows dentro de sandbox | Excepción conexión; invocación1 | Se repitió con autorización fuera del sandbox, sin modificar TLS global ni instalar herramientas |
| Consulta índice Packages con Content binario | Primera selección vacía, no utilizada | Se descargó copia Windows/decodificó y se exigieron candidatos; matriz derivada de 5 entradas verificadas |
| Consulta de manifiestos registry-1.docker.io | HTTPS200; 5 índices con linux/amd64 | image-manifest-digests.json; sin capas, pull ni tokens registrados |
| Comparación de intervalos CIDR candidatos frente a rutas host no-default | Invocación0; 84 pares, 0 cruces | network-overlap-check.json |
| Get-FileHash de 289 archivos históricos | Invocación0 | historical-files-hashes.json; instantánea de protección tomada durante A |
| Comparación SHA256 guest después de APT/final | Invocación0; 2/2 iguales | guest-state-comparison.json |

Se inspeccionó texto mediante Get-Content -Encoding UTF8 y rg -n; búsqueda de patrones exit0 cuando hubo coincidencias. No se ejecutaron installers ni el contenido de las copias temporales. TLS1.2 se seleccionó únicamente en el proceso de consulta HTTPS Windows, sin editar configuración global de PowerShell/Windows/Git.

Los comandos auxiliares de UTF-8/JSON/links/secretos/diff/manifiesto/ZIP y sus resultados definitivos se registran en validation-report.md, document-validation.json y recibo externo de empaquetado. El diff --no-index devuelve1 cuando hay diferencias: resultado esperado para archivos nuevos, no fallo de validación.

## Reanudación con evidencia nativa

- Get-VM/Get-VMHardDiskDrive/Get-VHD/Get-VMSwitch: salida aportada por PO desde PowerShell administrador en hyperv-po-output.txt; no códigos numéricos ni timestamp aportados. No se inventan ni se vuelven a ejecutar con cambios de permisos.
- Parseo local y comparación de propiedades contra D/contrato: 13/13 PASS; reservas RAM/disco PASS, invocación PowerShell0. Un primer comando auxiliar tuvo ParserError por una llave faltante (invocación1), sin ejecución/escrituras; se corrigió el comando temporal, sin scripts funcionales nuevos.
- Get-CimInstance de recursos host y Test-Path vmconnect: invocación0; host-resource-resume.json.
- SSH estricto bash -s de muestra pasiva: proceso0, cada consulta EXIT0, fingerprint conforme y hashes dpkg/snippet2/2 iguales. guest-resume-raw.txt y resume-guest-state-comparison.json. Sin nuevo apt update ni investigación repetida.
- git ls-remote y gh repo view: códigos0, remoto privado/main/baseline conformes; resume-remote-validation.json.
- Manifiesto parcial original46/46 verificado y SHA del ZIP parcial esperado confirmado antes de editar; archivos externos preservados al regenerar el paquete. Validación documental/diff/manifiesto/ZIP final registrada en document-validation.json y recibo externo.
