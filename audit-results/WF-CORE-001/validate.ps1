 $ErrorActionPreference = 'Stop'
 $root = 'C:\Dev\WebsiteFactory\website-factory'
 Set-Location -LiteralPath $root
 $source = 'C:\Dev\WebsiteFactory\docs\Prospecto_Website_Factory_v0.1.md'
 $destination = Join-Path $root 'docs/business/Prospecto_Website_Factory_v0.1.md'
 if (-not (Test-Path -LiteralPath $destination)) { Copy-Item -LiteralPath $source -Destination $destination }
 $sourceHash = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
 $copyHash = (Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash
 if ($sourceHash -ne $copyHash) { throw 'Prospecto distinto' }
 $ErrorActionPreference = 'Continue'
 git rev-parse --show-toplevel 2>$null
 $probeExit = $LASTEXITCODE
 $ErrorActionPreference = 'Stop'
 if ($probeExit -ne 0) {
   git init
   if ($LASTEXITCODE -ne 0) { throw 'git init failed' }
 }
 $gitRoot = git rev-parse --show-toplevel
 if ($LASTEXITCODE -ne 0 -or $gitRoot.Trim().Replace('/','\') -ne $root) { throw 'Raíz Git incorrecta' }
 $registry = Get-Content -Raw -Encoding UTF8 registry/projects.json | ConvertFrom-Json
 if ($registry.projects.Count -ne 3 -or @($registry.projects.id | Sort-Object -Unique).Count -ne 3) { throw 'Registro inválido' }
 $tickets = [regex]::Matches((Get-Content -Raw -Encoding UTF8 BACKLOG.md), '(?m)^## (WF-[A-Z0-9]+-\d{3})\s') | ForEach-Object { $_.Groups[1].Value }
 if ($tickets.Count -ne 16 -or @($tickets | Sort-Object -Unique).Count -ne 16) { throw 'Tickets inválidos' }
 $dirs = @('docs/business','docs/architecture','docs/audits','docs/adr','docs/runbooks','infrastructure/lab','infrastructure/provisioning','infrastructure/monitoring','infrastructure/backups','factory/components','factory/templates','factory/generator','registry','agent-workflows','audit-results/WF-CORE-001')
 foreach ($dir in $dirs) { if (-not (Test-Path -LiteralPath $dir -PathType Container)) { throw "Falta directorio $dir" } }
 if (@(Get-ChildItem docs/adr -Filter ADR-*.md).Count -ne 6) { throw 'ADR faltantes' }
 $ignored = @('.env','.env.production','secrets/token.txt','disk.vhdx','disk.avhdx','installer.iso','node_modules/pkg/index.js','backup.dump','infrastructure/backups/data.dump')
 foreach ($sample in $ignored) { git check-ignore --no-index --quiet -- $sample; if ($LASTEXITCODE -ne 0) { throw "No excluido: $sample" } }
 git check-ignore --no-index --quiet -- infrastructure/backups/.gitkeep
 if ($LASTEXITCODE -ne 1) { throw 'gitkeep de backups excluido' }
 git diff --check
 if ($LASTEXITCODE -ne 0) { throw 'diff check falló' }
 $out = 'audit-results/WF-CORE-001'
 @('# Validación WF-CORE-001', '', 'Fecha de ejecución: ' + (Get-Date -Format o), '', 'PASS: prospecto copiado sin cambios; SHA256 origen y copia: ' + $sourceHash, 'PASS: Git inexistente en carpeta y ancestros antes de git init; raíz local verificada: ' + $gitRoot, 'PASS: JSON parseado con ConvertFrom-Json; tres proyectos e identificadores únicos.', 'PASS: 16 tickets con identificadores únicos; seis ADR y directorios requeridos.', 'PASS: git check-ignore --no-index aplicado a nueve muestras de secretos/discos/ISO/dependencias/dumps; .gitkeep de backups conservado.', 'PASS: git diff --check (sin archivos rastreados todavía; alcance limitado).', '', 'Inspección editorial: alcance, estados y dependencias documentados. No se ejecutaron builds ni pruebas de aplicaciones o infraestructura.', 'Límites: check-ignore verifica muestras; no sustituye un escáner integral de secretos. Hardware, ISO, enlaces históricos, Docker y pilotos no se verificaron. No commits, staging ni pushes.', 'El manifiesto enumera rutas de archivos; omite .git. El estado Git se captura después de generar las evidencias.') | Set-Content -Encoding UTF8 "$out/validation-report.md"
 $all = Get-ChildItem -LiteralPath $root -Recurse -File -Force | Where-Object { -not $_.FullName.StartsWith((Join-Path $root '.git') + '\') }
 $all | ForEach-Object { $_.FullName.Substring($root.Length + 1).Replace('\','/') } | Sort-Object | Set-Content -Encoding UTF8 "$out/files-manifest.txt"
 git status --short --untracked-files=all | Set-Content -Encoding UTF8 "$out/git-status.txt"
 Write-Output "VALIDACION COMPLETA SHA256=$sourceHash; tickets=$($tickets.Count); proyectos=$($registry.projects.Count)"
