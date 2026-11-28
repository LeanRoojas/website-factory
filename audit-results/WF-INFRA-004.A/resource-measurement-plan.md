# Mediciones y umbrales propuestos

El Baseline 0 histórico permanece intacto en WF-INFRA-003.D. resource-baseline.json contiene esa referencia y una nueva muestra pasiva de A con unidades en bytes, fuentes y hora. No reemplazar la historia por el consumo actual.

Muestra invitado 2026-11-27 18:05:39 UTC conservada: RAM usada 500.064.256 bytes, disponible 7.826.190.336; swap usada0; raíz usada7.314.882.560, disponible71.273.070.592; carga0/0/0; cero unidades fallidas. Host de esa muestra: RAM libre7.909.860KiB y C: libre283.406.327.808bytes. No muestras atómicas.

Reanudación: PO informa VHDX físico8.124.366.848bytes (7,56640625GiB), con hora de captura no aportada. Host medido18:52:29UTC: RAM libre5.736.564KiB (5,4708GiB), C: libre283.081.797.632bytes. Invitado18:53:17UTC: RAM usada486.408.192bytes, disponible7.839.846.400; swap0; raíz usada7.314.960.384, disponible71.272.992.768; carga0/0/0; cero unidades fallidas. Fuentes: hyperv-po-output.txt, host-resource-resume.json y guest-resume-raw.txt. Diferencias de consumo entre muestras se registran, no indican por sí mismas una mutación del agente.

## Comparabilidad

Medir Baseline1 Ubuntu+Docker; Baseline2 +Coolify sin proxy/aplicaciones; Baseline3 +Traefik; Baseline4 +app descartable. Para cada etapa: esperar sistema estable después de instalación/pulls/migraciones, sin builds ni mantenimiento concurrente; capturar UTC, uptime, procesos/servicios, versiones/digests y dos muestras separadas 2–5 minutos con igual instrumental ya disponible. Registrar actividad autónoma de APT y cargas host; no detener servicios para mejorar valores.

Datos comparables: CPU/load/tiempo de observación, RAM usada/disponible y swap/I/O, raíz libre/ocupada e inodos, tamaños Docker/Containerd/volúmenes/build cache, VHDX físico/máximo, host RAM/CPU/disco, unidades fallidas y healthchecks. En B–E incluir contenedores por componente, límites y restart counts sin exportar secretos. Herramientas de benchmarking/carga no autorizadas aquí; capacidad máxima se mide en WF-INFRA-007.

## Política preventiva propuesta

Host: conservar al menos4GiB disponibles y40GiB libres al considerar crecimiento restante del VHDX y reservas de recuperación. VM ya Running: no restar otra vez8GiB de RAM. Presupuesto: máximo85.899.345.920 menos físico8.124.366.848 = crecimiento restante77.774.979.072bytes. Disco host proyectado283.081.797.632 menos77.774.979.072 =205.306.818.560bytes (191,2069GiB): PASS frente a40GiB. RAM host5,4708GiB: PASS frente a4GiB. Es presupuesto preventivo, no cota exacta de metadatos VHDX; checkpoints/exports adicionales requieren margen y autorización separados. Repetir antes de B, pues el host puede consumir memoria entre muestras.

Invitado: descontando presupuesto temporal de build15GiB de71.272.992.768bytes libres, quedan55.166.865.408bytes, más de20GiB. No se creó ese espacio ni se ejecutó un build. Crecimiento físico224MiB respecto a D registrado como métrica variable; identidad/capacidad conservadas.

Invitado: advertir con RAM disponible <2 GiB, bloquear nuevas cargas si <1 GiB sostenido; investigar swap creciente, no sumar swap a RAM útil. Advertir raíz libre <25%, bloquear installs/builds si libre <20 GiB o inodos escasos; reservar provisionalmente15 GiB para expansión temporal de builds/imágenes y recalibrar con medidas. No empezar un build que agote esa reserva. Carga sostenida >4 en 4 vCPU o CPU host >80% amerita parar nuevas cargas/investigar. Son umbrales preventivos propuestos, no requisitos oficiales ni automatismos implementados.

Mínimos documentados Coolify (2 CPU, 2 GB RAM, 10 GB de disco) corresponden a la plataforma base. Cumplirlos no prueba capacidad para bases, builds simultáneos ni clientes. No se infiere número de sitios o e-commerce alojables con esta muestra.
