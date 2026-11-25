# WF-CORE-001.1 - Validacion
Fecha: 2026-11-25T00:31:59.3747693-03:00
Invocacion: PowerShell -NoProfile; & <script temporal externo UTF-8 BOM>. El proceso retorna 0 solo si completa todas las comprobaciones.
Comandos de check-ignore ejecutados en C:\Dev\WebsiteFactory\website-factory mediante git -C <repositorio>. No se crearon las rutas hipoteticas.

| Comando | Esperado | Obtenido | Resultado |
|---|---:|---:|---|
| git check-ignore --no-index --quiet -- .env | 0 | 0 | PASS |
| git check-ignore --no-index --quiet -- .env.production | 0 | 0 | PASS |
| git check-ignore --no-index --quiet -- secrets/token.txt | 0 | 0 | PASS |
| git check-ignore --no-index --quiet -- disk.vhdx | 0 | 0 | PASS |
| git check-ignore --no-index --quiet -- disk.avhdx | 0 | 0 | PASS |
| git check-ignore --no-index --quiet -- installer.iso | 0 | 0 | PASS |
| git check-ignore --no-index --quiet -- node_modules/pkg/index.js | 0 | 0 | PASS |
| git check-ignore --no-index --quiet -- backup.dump | 0 | 0 | PASS |
| git check-ignore --no-index --quiet -- infrastructure/backups/data.dump | 0 | 0 | PASS |
| git check-ignore --no-index --quiet -- infrastructure/backups/db-backup.json | 0 | 0 | PASS |
| git check-ignore --no-index --quiet -- infrastructure/backups/db-backup.csv | 0 | 0 | PASS |
| git check-ignore --no-index --quiet -- infrastructure/backups/snapshot/config.yaml | 0 | 0 | PASS |
| git check-ignore --no-index --quiet -- infrastructure/backups/nested/export.txt | 0 | 0 | PASS |
| git check-ignore --no-index --quiet -- infrastructure/backups/.gitkeep | 1 | 1 | PASS |
| git check-ignore --no-index --quiet -- README.md | 1 | 1 | PASS |
| git check-ignore --no-index --quiet -- docs/WORKFLOW.md | 1 | 1 | PASS |
| git check-ignore --no-index --quiet -- registry/projects.json | 1 | 1 | PASS |
| git check-ignore --no-index --quiet -- infrastructure/provisioning/provision-vm.ps1 | 1 | 1 | PASS |

Resultados auxiliares:
- Lectura ZIP original, comparacion byte a byte, copia temporal y hash SHA256: PASS (API .NET / Get-FileHash; terminan en excepcion ante fallo).
- git diff --no-index --no-prefix --text -- before/.gitignore after/.gitignore: esperado 1, obtenido 1, PASS; delta de una linea.
- git rev-parse --verify --quiet HEAD: esperado 1, obtenido 1, PASS; no existe commit inicial.
- git diff --cached --quiet: esperado 0, obtenido 0, PASS; staging vacio.
- git ls-files --stage: salida 0 y vacia antes/despues. git remote -v: salida 0 y vacia antes/despues. git branch --show-current: salida 0.
- SHA256 de 35 archivos previos ajenos a .gitignore: iguales antes/despues; PASS.

| Criterio | Resultado | Evidencia |
|---|---|---|
| 1. Backups de prueba excluidos | PASS | 13 comprobaciones con salida 0, incluidas JSON/CSV/YAML y anidados |
| 2. .gitkeep disponible | PASS | Salida 1 para infrastructure/backups/.gitkeep |
| 3. Exclusiones originales | PASS | Todas las muestras originales devuelven 0 |
| 4. Documentos y script legitimo | PASS | Cuatro rutas legitimas con salida 1 |
| 5. Alcance | PASS | Una linea agregada; hashes de archivos previos restantes iguales; sin staging |
| 6. Evidencias focalizadas | PASS | Diff contra baseline entregada, esta matriz, informe, estado Git y ZIP |

Limitaciones: comprobaciones sobre rutas hipoteticas; no pruebas de backup/restauracion ni infraestructura. No constituyen auditoria independiente.
ZIP focalizado: cinco entradas (.gitignore y cuatro evidencias). Protocolo final: abrir ZIP, comprobar lista exacta, descomprimir todas las entradas y comparar cada SHA256 con sus archivos fuente. Solo se entrega si pasa. SHA256 final del ZIP se informa fuera del paquete para evitar autorreferencia.
Los fallos de inicio del ejecutor restringido y la escalacion fueron operativos del entorno; no se modificaron las evidencias historicas.