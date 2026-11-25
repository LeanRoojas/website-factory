$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath 'C:\Dev\WebsiteFactory\website-factory'
$utf8 = New-Object System.Text.UTF8Encoding($true)
function Write-Text($path, $value) { [System.IO.File]::WriteAllText((Join-Path (Get-Location) $path), $value, $utf8) }
$source = 'C:\Dev\WebsiteFactory\docs\WORKFLOW_Website_Factory_v0.1.md'
$target = 'docs/WORKFLOW.md'
if (Test-Path -LiteralPath $target) { throw 'Destination already exists; inspect before copying' }
Copy-Item -LiteralPath $source -Destination $target
$hash = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($hash -ne (Get-FileHash -LiteralPath $target -Algorithm SHA256).Hash) { throw 'Workflow hash mismatch' }
$backlog = [System.IO.File]::ReadAllText((Join-Path (Get-Location) 'BACKLOG.md'))
$backlog = $backlog.Replace('- Estado: Pendiente.', '- Estado: PENDIENTE.')
Write-Text 'BACKLOG.md' $backlog
$states = [regex]::Matches($backlog, '(?m)^- Estado: ([A-ZÁÉÍÓÚ ]+?)(?:\.| \()')
if ($states.Count -ne 16) { throw 'Expected 16 ticket states' }
foreach ($state in $states) { if ($state.Groups[1].Value -notin @('LISTO PARA AUDITORÍA','CERRADO','PENDIENTE')) { throw 'Unexpected state' } }
$ids = [regex]::Matches($backlog, '(?m)^## (WF-[A-Z0-9]+-\d{3})\s') | ForEach-Object { $_.Groups[1].Value }
if ($ids.Count -ne 16 -or @($ids | Sort-Object -Unique).Count -ne 16) { throw 'Invalid ticket IDs' }
foreach ($doc in @('AGENTS.md','BACKLOG.md','ROADMAP.md','SETUP_STATUS.md')) {
 $body = Get-Content -Raw -Encoding UTF8 $doc
 if (-not $body.Contains('docs/WORKFLOW.md')) { throw "Missing workflow reference: $doc" }
}
$prospectusHash = (Get-FileHash -LiteralPath 'C:\Dev\WebsiteFactory\docs\Prospecto_Website_Factory_v0.1.md' -Algorithm SHA256).Hash
if ($prospectusHash -ne (Get-FileHash -LiteralPath 'docs/business/Prospecto_Website_Factory_v0.1.md' -Algorithm SHA256).Hash) { throw 'Prospectus mismatch' }
$registry = Get-Content -Raw -Encoding UTF8 registry/projects.json | ConvertFrom-Json
if ($registry.projects.Count -ne 3) { throw 'Project count mismatch' }
$branch = git branch --show-current
if ($LASTEXITCODE -ne 0) { throw 'Branch query failed' }
$head = git rev-parse --verify --quiet HEAD
$headExit = $LASTEXITCODE
if ($headExit -eq 1) { $base = 'HEAD inexistente: repositorio sin commit inicial' } elseif ($headExit -eq 0) { $base = $head } else { throw 'HEAD query failed' }
$out = 'audit-results/WF-CORE-001'
$report = @"

## Ampliación documental de metodología — 2026-11-25
- Lectura íntegra del original externo y de AGENTS/BACKLOG/ROADMAP/SETUP_STATUS realizada antes de editar.
- Se copió literalmente WORKFLOW y se alinearon referencias, estados y separación de roles. La sección 16 de la copia se conserva como snapshot histórico; BACKLOG y SETUP_STATUS registran el avance.
- Changelog de esta ampliación: incorporación de metodología v0.1 sin editarla; reglas operativas subordinadas al proceso; estados canónicos; flujo de auditoría/aprobación/integración; cuatro criterios adicionales y evidencias revisables de archivos nuevos. No se crea una nueva versión de la metodología ni se declara su aprobación final.
- WF-INFRA-001 y sus subtickets .1/.2: CERRADO histórico informado según WORKFLOW; incorporación de evidencia previa pendiente, sin nueva certificación local.
- No se efectuaron operaciones de infraestructura, cambios externos, staging, ramas nuevas, commits, pushes ni integración. Auditoría independiente y aprobación siguen pendientes.
- Evidencia revisable completa: delivery-contents.txt contiene rutas y contenido de todos los archivos de producto y scripts; excluye informes generados para evitar recursión. Es el manifiesto con contenidos previsto en WORKFLOW sección 8 para archivos sin commit inicial.
"@
Add-Content -Encoding UTF8 "$out/implementation-report.md" $report
$checklist = @"
# Criterios de aceptación — WF-CORE-001

Autoevaluación de implementación; no sustituye auditoría independiente ni aprobación humana.

| Criterio | Resultado | Evidencia y límites |
|---|---|---|
| 1. Estructura completa | PASS | Validación original y files-manifest.txt; vacíos con .gitkeep |
| 2. Documentación consistente | PASS | Revisión editorial y delivery-contents.txt; snapshot histórico de WORKFLOW explicado |
| 3. Prospecto literal | PASS | SHA256 origen/copia verificado nuevamente |
| 4. Tres pilotos | PASS | JSON parseado, tres proyectos; validación original de ID únicos |
| 5. Tickets únicos | PASS | 16 tickets principales, ID únicos; subtickets históricos preservados como referencias |
| 6. Seis ADR | PASS | Evidencia original y manifiesto con contenido |
| 7. Git local | PASS | Validación inicial, rama/base/estado final; sin commit |
| 8. Exclusiones | PASS | .gitignore y pruebas originales de nueve muestras; no equivalen a escaneo exhaustivo |
| 9. Alcance | PASS | Solo documentación, evidencias y Git local inicial; sin infraestructura ni proyectos externos |
| 10. Evidencias de auditoría | PASS | Cinco archivos requeridos, scripts y entrega completa con contenidos |
| 11. Metodología incorporada | PASS | docs/WORKFLOW.md idéntico al original por SHA256 |
| 12. Consistencia WORKFLOW/AGENTS | PASS | Referencia rectora explícita, permisos y roles alineados; revisión editorial |
| 13. Estados alineados | PASS | 16 estados canónicos; cierre histórico informado diferenciado de verificación local |
| 14. Flujo establecido | PASS | Implementación, validación, auditoría independiente, aprobación del PO, integración autorizada y cierre documentados |

PASS evalúa la entrega local, no la DoD final. Auditoría independiente, aprobación e integración no han sucedido y siguen pendientes. No se certifica la evidencia histórica de infraestructura.
"@
Write-Text "$out/acceptance-checklist.md" $checklist
$validation = @"

## Validación de ampliación documental
Fecha: $(Get-Date -Format o)
Comando: powershell.exe -NoProfile -File audit-results/WF-CORE-001/validate-workflow.ps1 (preparado en UTF-8 con BOM).
Resultados: todas las comprobaciones internas completadas; el código de salida del comando se registra en la entrega.
- Copy-Item y Get-FileHash SHA256: WORKFLOW origen/copia idénticos: $hash.
- Get-FileHash: prospecto original/copia sigue idéntico: $prospectusHash.
- Regex: 16 tickets únicos y 16 estados canónicos (LISTO PARA AUDITORÍA, CERRADO, PENDIENTE).
- Lectura de cuatro documentos: todos referencian docs/WORKFLOW.md.
- ConvertFrom-Json: registro válido y tres proyectos.
- git branch --show-current: salida 0; rama $branch. git rev-parse --verify --quiet HEAD: salida $headExit; $base.
- Revisión editorial: reglas de permisos, STOP, auditoría independiente, aprobación, integración y cierre alineados. Es una autoevaluación, sin atribuir auditoría externa.
No se repitieron pruebas de infraestructura ni aplicaciones: el cambio es exclusivamente documental. Las pruebas de exclusiones originales siguen vigentes; no se modificó .gitignore. El script de bootstrap original queda como evidencia histórica y no regenera esta checklist ampliada.
"@
Add-Content -Encoding UTF8 "$out/validation-report.md" $validation
$delivery = New-Object System.Text.StringBuilder
$files = Get-ChildItem -Recurse -File -Force | Where-Object { $_.FullName -notmatch '[\\/]\.git[\\/]' } | Sort-Object FullName
foreach ($file in $files) {
 $relative = $file.FullName.Substring((Get-Location).Path.Length + 1).Replace('\','/')
 if ($relative.StartsWith('audit-results/') -and $file.Extension -ne '.ps1') { continue }
 [void]$delivery.AppendLine("===== $relative =====")
 [void]$delivery.AppendLine([System.IO.File]::ReadAllText($file.FullName))
}
Write-Text "$out/delivery-contents.txt" $delivery.ToString()
$files = Get-ChildItem -Recurse -File -Force | Where-Object { $_.FullName -notmatch '[\\/]\.git[\\/]' } | Sort-Object FullName
$manifest = @('Inventario completo al entregar; todos los archivos son nuevos respecto de HEAD inexistente. Ninguna eliminación. Los cuatro documentos rectores y evidencias se revisaron sobre la entrega previa sin commit.', '')
$manifest += $files | ForEach-Object { $_.FullName.Substring((Get-Location).Path.Length + 1).Replace('\','/') }
Write-Text "$out/files-manifest.txt" ($manifest -join "`r`n")
$status = git status --short --untracked-files=all
if ($LASTEXITCODE -ne 0) { throw 'Status failed' }
Write-Text "$out/git-status.txt" ((@("Rama: $branch", "Base: $base", 'Sin staging, commits, pushes o integracion.', '') + $status) -join "`r`n")
Write-Output "PASS workflow SHA256=$hash; tickets=$($ids.Count); states=$($states.Count); projects=$($registry.projects.Count)"
