# Baseline pasivo Ubuntu + OpenSSH

No prueba de capacidad máxima. Sin Docker/Coolify, instalaciones de herramientas o carga artificial. Primera muestra después de recuperar SSH con identidad verificada; el trámite DHCP demoró esa captura (uptime 583.41s). Segunda muestra 157.3s después, actividad estabilizada.

| Métrica | Muestra 1 | Muestra 2 |
|---|---|---|
| UTC | 2026-11-27T04:42:41.614965+00:00 | 2026-11-27T04:45:18.935871+00:00 |
| Uptime s | 583.41 | 740.72 |
| RAM usada MiB | 443.0 | 456.9 |
| RAM disponible GiB | 7.32 | 7.31 |
| Swap usada bytes | 0 | 0 |
| Raíz usada GiB | 6.79 | 6.79 |
| Raíz disponible GiB | 66.40 | 66.40 |
| Load average | 0/0/0 | 0/0/0 |
| VHDX físico GiB | 7.35 | 7.35 |
| Hyper-V RAM asignada GiB | 8.00 | 8.00 |
| Host RAM libre GiB | 8.89 | 9.02 |
| Host disco libre GiB | 264.95 | 264.94 |

Ubuntu Ubuntu 24.04.5 LTS, kernel 6.8.0-151-generic, RAM total 7.75 GiB, swap total 4.00 GiB. Cero unidades fallidas en ambas muestras. Procesos/servicios y valores exactos en JSON; mediciones transitorias y redondeos de GiB, no SLA.
