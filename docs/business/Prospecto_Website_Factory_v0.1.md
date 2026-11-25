# Website Factory — Prospecto fundacional

**Versión:** 0.1 · 24 de noviembre de 2026  
**Estado:** Hipótesis de negocio y arquitectura inicial; pendiente de validación comercial y técnica.  
**Mercado inicial:** San Miguel de Tucumán, Argentina.  
**Nombre de trabajo:** Website Factory (no constituye una marca definitiva).

## 01 · Visión y modelo de negocio

### Propuesta de valor
Construir una agencia de desarrollo web asistida por agentes de IA que produzca sitios personalizados de forma repetible, rápida y rentable. El diferencial es presentar al prospecto una demostración funcional de su futura web, en lugar de una propuesta genérica, y convertir la venta en una relación de mantenimiento recurrente.

- **Cliente objetivo:** comercios y profesionales independientes con presencia digital inexistente, desactualizada o dependiente de redes sociales.
- **Problema:** falta de tiempo, conocimiento técnico y presupuesto para construir y mantener una presencia propia.
- **Solución:** diseño adaptado al rubro, sitio responsive, contacto directo, SEO técnico básico, publicación y soporte centralizados.
- **Ingresos:** cargo inicial por implementación + abono mensual por alojamiento y mantenimiento + extras cotizados por separado.
- **Ventaja:** biblioteca de componentes, perfiles de negocio estructurados, generación con agentes, QA automatizado y despliegue reproducible.

### Oferta inicial (precios de prueba, USD)
| Producto | Implementación | Abono/mes | Alcance |
|---|---:|---:|---|
| Esencial | 150–250 | 15–25 | Landing, servicios, contacto, mapa y WhatsApp |
| Profesional | 300–500 | 30–50 | 3–6 páginas, SEO básico, formulario y cambios acotados |
| Dinámico (fase 2) | 600–1.200 | 60–120 | Catálogo editable, panel, autenticación o integración |

El MVP comercial se concentra en Esencial y Profesional. No se promete posicionamiento en Google, ventas ni disponibilidad absoluta. El dominio, correo corporativo, redacción especializada, fotografía, nuevas funciones e integraciones se presupuestan aparte. Definir por contrato cantidad de revisiones, horas de soporte, plazo, propiedad del dominio, alcance, cancelación y exportación del sitio. Cobro sugerido: 50% al aceptar, 50% al aprobar antes de publicación; abono por adelantado.

**Hipótesis a probar:** un prospecto que ve una propuesta personalizada está más dispuesto a conversar que uno que recibe una presentación genérica. La disposición a pagar en Tucumán todavía no fue medida. Precios en USD como referencia interna; facturación, moneda, conversión e impuestos a definir con asesoría contable local.

## 02 · Adquisición de leads y ventas

### Segmentación inicial
| Rubro | Necesidad visible | Demo propuesta |
|---|---|---|
| Gastronomía | Menú difícil de encontrar | Menú, horarios, ubicación |
| Servicios del hogar | Contacto disperso | Servicios, cobertura, presupuesto |
| Profesionales | Escasa presencia propia | Perfil, especialidades, consulta |
| Estética y gimnasios | Dependencia de redes | Servicios, planes y contacto |
| Comercios minoristas | Catálogo informal | Vitrina y consulta por producto |

Comenzar con dos rubros (por ejemplo, gastronomía y servicios del hogar), evitando inicialmente comercio electrónico completo, turnos con datos sensibles y sistemas críticos. Comparar los segmentos con la misma metodología.

### Embudo operativo
1. Identificar negocios mediante fuentes públicas permitidas: directorios, búsqueda manual, cámaras, referencias y perfiles comerciales. Guardar fuente y fecha; respetar condiciones de uso, licencias y cuotas de API.
2. Calificar y deduplicar. Puntaje de 0 a 10: necesidad digital (0–3), encaje con producto (0–3), canal comercial legítimo (0–2), calidad de información (0–2). Generar demo para puntaje ≥ 7, siempre con datos suficientes.
3. El agente propone perfil, contenido y diseño. Un humano valida identidad, hechos, derechos sobre imágenes y utilidad. No inventar reseñas, horarios, precios ni credenciales.
4. Publicar una demo privada o con acceso controlado, rotulada «Propuesta no oficial», sin formularios activos ni captación de datos de consumidores. Aplicar noindex adicional y vencimiento de 30 días.
5. Preparar un contacto individual y pertinente: explicar quién ofrece el servicio, qué mejora concreta propone y cómo ver la demo. Revisión humana previa; contacto solo por canales y bases jurídicas permitidos. Registrar rechazo y baja.
6. Si hay interés, reunión breve, presupuesto, aprobación de contenido, anticipo, contrato y migración a producción. Si no hay interés, archivar y eliminar demo según política de retención.

### CRM mínimo y cumplimiento
Estados: descubierto → calificado → demo lista → aprobado para contacto → contactado → interesado → propuesta → ganado/perdido; supresión independiente. Datos: lead_id, rubro, fuente, URL, contacto comercial, permiso/base aplicable, puntaje, costo, estado, próxima acción y motivo de pérdida.

Respetar Ley 25.326 art. 27, Decreto 1558/01, Disposición 4/2009 y Registro No Llame (Ley 26.951). Revisar obligaciones de registro, avisos de publicidad directa, derechos de retiro/bloqueo y transferencias de datos. No automatizar WhatsApp frío: utilizarlo con consentimiento y conforme a sus políticas; verificar No Llame cuando corresponda. Mantener lista de supresión y política de minimización/borrado. Validar cumplimiento antes de cualquier campaña; no hacer scraping prohibido ni envíos masivos indiscriminados. [7–11]

## 03 · Economía unitaria y piloto comercial

### Presupuesto mensual inicial (USD, supuestos)
| Concepto | Rango/mes | Base piloto |
|---|---:|---:|
| VPS compartido (4–8 GB) | 10–50 | 24 |
| Backups y almacenamiento | 3–10 | 5 |
| Dominio propio prorrateado | 1–3 | 2 |
| IA y generación de demos | 10–60 | 20 |
| Herramientas comerciales / correo | 0–15 | 5 |
| Monitoreo y contingencia | 5–15 | 9 |
| **Total efectivo estimado** | **29–153** | **65** |

Dominio propio estimado USD 12–36/año. Dominios de clientes y licencias específicas aparte. Coolify autohospedado y herramientas OSS pueden reducir licencias, pero no eliminan mantenimiento. Los importes son presupuestos de planificación, no cotizaciones. Referencias de VPS: DigitalOcean publica planes Basic de 4 y 8 GiB; Hetzner publica planes económicos y tarifas por región. Comparar latencia desde Tucumán, IPv4, impuestos, backups y renovación antes de comprar. [1–3]

### Piloto de 100 prospectos descubiertos (no datos observados)
| Etapa | Cantidad | Conversión etapa anterior |
|---|---:|---:|
| Descubiertos | 100 | — |
| Calificados | 50 | 50% |
| Demos producidas | 30 | 60% |
| Contactos permitidos realizados | 25 | 83% |
| Respuestas con interés | 8 | 32% |
| Propuestas enviadas | 5 | 63% |
| Ventas | 2 | 40% |

Supuesto por demo: USD 0,50 de IA y 10 min de revisión; 30 demos = USD 15 (incluidos en la partida de IA) y 5 h. CAC de piloto imputando los USD 65 del presupuesto completo a adquisición: USD 32,50 por venta, sin horas. Con 12 h comerciales/generación/QA a USD 10/h, CAC económico ilustrativo = USD 92,50. No es un CAC observado ni debe sumarse otra vez al presupuesto mensual.

### Escenarios de un mes (USD)
| Escenario | Activos facturados | Altas | MRR | Implementación | Costos efectivos* | Horas valoradas** | Resultado*** |
|---|---:|---:|---:|---:|---:|---:|---:|
| Piloto | 2 | 2 | 50 | 400 | 65 | 210 | 175 |
| Base | 20 | 4 | 500 | 800 | 110 | 460 | 730 |
| Escala | 50 | 8 | 1.250 | 1.600 | 220 | 920 | 1.710 |

Supuestos: USD 200 de alta y USD 25/mes por sitio; activos incluyen las altas, todos facturados el mes completo. *Efectivos incluyen infraestructura, IA y herramientas; escalan por hipótesis. **Valor hora USD 10; horas = 12/20/35 comerciales y administración + 4 h por alta + 0,5 h por activo (21/46/92 h). ***Resultado = MRR + altas − efectivo − horas; antes de impuestos, comisiones, impagos, bajas y amortizaciones. No es utilidad neta.

Con costos fijos piloto de USD 65 y abono de USD 25, equilibrio efectivo recurrente: 3 clientes. Incluyendo USD 5 de soporte por cliente, 4 clientes (sin horas comerciales fijas). Medir MRR, churn, CAC, conversión, tiempo por demo, tiempo por alta, tickets y margen por cliente; revisar precio y alcance tras primeras ventas.

## 04 · Arquitectura de ingeniería

### Decisión principal: hosting híbrido
No ejecutar un monolito por cada demo. Los sitios de información se compilan a HTML/CSS/JS y se sirven como archivos; los sistemas con lógica de servidor pueden usar monolitos modulares en Docker. Mantener clientes y dominios independientes, con servicios operativos compartidos.

```text
Agentes → Perfil JSON → Website Factory → QA → Artefacto versionado
                                             │
                 ┌───────────────────────────┴────────────────────┐
                 ▼                                                ▼
          DEMOS / ESTÁTICOS                                 PRODUCCIÓN DINÁMICA
          Nginx o Pages                                     Cloudflare DNS / TLS
          acceso controlado                                 Traefik (80/443)
          TTL + borrado                                     VPS + Docker
                                                             ├─ Cliente A
                                                             ├─ Cliente B
                                                             └─ Cliente C + DB
                            Coolify: control y despliegues
```

| Capa | Propuesta inicial |
|---|---|
| Generación estática | Astro, TypeScript, Tailwind CSS |
| Interactividad | Vue; JS mínimo en sitios estáticos |
| Aplicación dinámica (fase 2) | Nuxt / Node.js, PostgreSQL, Docker Compose |
| Sistema de diseño | Componentes, tokens, variantes, Storybook opcional |
| Configuración | JSON + Zod; esquema versionado |
| Hosting estático | Nginx en VPS; Cloudflare Pages como alternativa |
| Plataforma / proxy | Coolify + Traefik, DNS/CDN Cloudflare |
| CI/CD | GitHub Actions, imágenes OCI y registro si aplica |
| QA | Playwright, lint, build, accesibilidad y Lighthouse |
| Operación | Uptime Kuma, métricas y backup remoto compatible S3 |

Coolify administra aplicaciones y servidores conectados por SSH; no convierte automáticamente Docker en un clúster de alta disponibilidad. Su modalidad de múltiples réplicas tiene limitaciones para Compose y almacenamiento persistente. [4–5] Cloudflare Pages tiene cuotas de proyectos y builds; no asumir proyectos ilimitados. [6]

### Fábrica de sitios: contrato de entrada y salida
Entrada: perfil validado, identidad, rubro, servicios, datos autorizados, tema, secciones, idioma, SEO, funcionalidades, estado legal y versión de esquema. Salida: artefacto estático o imagen OCI, manifiesto con commit y versión de plantilla, resultados QA y registro de despliegue. La IA propone configuración y cambios controlados; el pipeline determinista compila y valida. Mantener rutas base y assets compatibles con demos bajo subrutas.

## 05 · Infraestructura, seguridad y escala

### Topología por etapa
| Etapa | Topología | Condición para avanzar |
|---|---|---|
| Lab / piloto | 1 VPS 2–4 vCPU / 4–8 GB, Coolify, proxy y servidor estático | 3 sitios con HTTPS, rollback y restauración probados |
| Consolidación | 2 VPS: administración/operaciones y producción | Saturación, builds que afectan latencia o necesidad de separar riesgo |
| Escala | Varios VPS de ejecución, builds fuera de producción, almacenamiento externo | Métricas y SLA justifican separación, réplicas y redundancia |

Un único VPS puede servir múltiples dominios por la misma IP. Traefik enruta según hostname; solo el proxy publica 80/443; el panel administrativo se restringe a red de gestión. Para sitios dinámicos, redes y credenciales por cliente, bases aisladas lógicamente o por instancia según riesgo; no publicar puertos de DB. No elegir un VPS por cliente salvo aislamiento contractual, recursos o riesgo. Para la fase 1 es válido publicar las demos en un único servicio de archivos con rutas independientes; para producción estática, servir por virtual host o artefacto individual.

### Automatización de despliegue
Git push / solicitud de generación → validación de esquema → build → pruebas → artefacto inmutable → aprobación → despliegue → health check → registro y rollback al artefacto previo ante fallo. Usar credenciales de mínimo privilegio, secrets fuera de Git y un identificador idempotente por despliegue. Mantener inventario cliente/dominio/servidor/versión y separar demo de producción.

### Controles operativos iniciales
- SSH por clave, firewall, actualizaciones, permisos mínimos, MFA y panel no público; evitar acceso directo al socket Docker por los agentes.
- Contenedores no privilegiados, límites de recursos, redes separadas, dependencias auditadas y secretos aislados.
- Backup externo diario de datos y configuración; restauración ensayada. Objetivos iniciales internos: RPO 24 h y RTO 4 h, sujetos a prueba; no SLA contractual hasta validarlos.
- Alertas de disponibilidad, vencimiento TLS, disco, CPU y RAM; umbrales orientativos: RAM/disco > 75% sostenido o CPU > 70% en picos repetidos. Carga de prueba con tráfico representativo; no asumir cantidad fija de sitios por VPS.
- Demos con acceso controlado y noindex, caducidad, sin datos de terceros no autorizados. Producción con consentimiento de cliente, TLS, protección de formularios, backups y proceso de baja/exportación.

Riesgo principal: VPS único = punto único de fallo. La separación por servidores reduce impacto, pero requiere backups y procedimientos; alta disponibilidad real exige diseño adicional y no se promete en el piloto.

## 06 · Proyecto local y trabajo con agentes

### Repositorio inicial sugerido
```text
website-factory/
├── README.md                 # visión, arranque y enlaces
├── AGENTS.md                 # reglas operativas
├── docs/
│   ├── prospecto.md          # este documento
│   ├── architecture/         # diagramas y ADRs
│   ├── business/             # pricing, funnel, métricas
│   └── runbooks/             # despliegue, backup, rollback
├── apps/
│   ├── factory/              # generador Astro
│   ├── demo-host/            # publicación y expiración
│   └── agency-console/       # futuro, no MVP
├── packages/
│   ├── ui/                   # componentes y tokens
│   ├── schemas/              # Zod + fixtures
│   └── templates/            # presets de rubros
├── infra/                    # Compose, proxy, scripts
├── workflows/                # prompts y contratos agentes
├── tests/                    # E2E y smoke tests
└── .github/workflows/        # CI/CD
```

Monorepo pnpm para la fábrica y herramientas compartidas; clientes pagos en repositorios privados independientes cuando necesiten personalización o transferencia. Las demos se identifican por ID y artefacto, no por repositorios nuevos. Los datos comerciales y secretos no se versionan en Git; usar almacenamiento privado y acceso limitado.

### Responsabilidades de agentes
| Agente | Entrega | Restricción |
|---|---|---|
| Research | Perfil y evidencias | Fuentes permitidas; sin inventar datos |
| Design | Tema y composición | Tokens y componentes aprobados |
| Builder | Configuración o código | Stack fijo; cambios acotados |
| QA | Informe y pruebas | Independiente del constructor |
| Deploy | Artefacto y registro | Producción solo con aprobación |
| Sales | Borrador y seguimiento | Sin envío autónomo en piloto |

Reglas para AGENTS.md: una tarea por ticket; rama de trabajo; revisar ADR y alcance; no cambiar dependencias, infraestructura ni contratos públicos sin autorización; no exponer secretos; pruebas focalizadas y generales; informar archivos modificados, comandos, resultados, riesgos y rollback. Todo agente opera con permisos limitados; publicación y contacto comercial necesitan aprobación explícita. No declarar PASS sin evidencia.

## 07 · Roadmap y criterios de aceptación

| Ticket / fase | Entregable y criterio de salida |
|---|---|
| WF-001 · Infra Lab | VPS + DNS + TLS; 3 sitios separados, rollback y restore documentados |
| WF-002 · Design System | 2 rubros, 3 composiciones distintas, responsive y tokens reutilizables |
| WF-003 · Generator | JSON validado → build reproducible; error claro ante configuración inválida |
| WF-004 · QA | CI con build, lint, Playwright (320/768/1440 px), links y accesibilidad básica |
| WF-005 · Demo Hosting | Publicación por ID, acceso controlado, noindex, caducidad y borrado verificable |
| WF-006 · Lead CRM | CSV o DB privada con dedupe, scoring, estado, supresión y registro de costos |
| WF-007 · Piloto | 100 prospectos, hasta 30 demos, contactos autorizados y métricas reales |
| WF-008 · Producción | Alta, dominio, contenido aprobado, respaldo, monitoreo y baja/exportación |
| WF-009 · Escala | Solo tras validación: panel propio, agentes orquestados y segundo VPS |

**Primer hito:** publicar tres sitios ficticios en un único VPS, cada uno con dominio o subdominio independiente, usando Git como fuente de despliegue. Probar una caída y recuperación, medir latencia y consumo base, y documentar comandos. No adquirir infraestructura adicional ni construir CRM completo antes de este hito.

### Puertas de decisión
- Técnica: 3 demos funcionales, compilación reproducible, HTTPS, restauración, sin credenciales en repo.
- Comercial: objetivo exploratorio de 2 ventas de 100 descubiertos; revisar si hay cero ventas, demo lenta o precio rechazado. No escalar envíos por volumen sin aprender.
- Económica: medir horas reales; buscar margen de contribución positivo por alta y por abono. Si soporte excede 30 min por cliente/mes de forma sostenida, ajustar oferta.
- Operativa: incorporar más VPS según métricas y criticidad, no por cantidad arbitraria de clientes.

### Fuera de alcance inicial
Kubernetes, microservicios, ecommerce propio, multi-tenant complejo, CRM completo, facturación automatizada, IA sin supervisión, campañas masivas, alta disponibilidad y proveedor de VPS definitivo. Revisar mediante ADR después de validar demanda y operación.

## 08 · Continuidad del proyecto y referencias

### Prompt para abrir un proyecto dedicado en ChatGPT
> Actuá como socio técnico y asesor de negocio de Website Factory, una agencia web asistida por agentes de IA en San Miguel de Tucumán. Usá el prospecto v0.1 adjunto como baseline, no como decisión irreversible. Priorizá rentabilidad, velocidad, seguridad, simplicidad y validación comercial. Mantené separados negocio, adquisición, fábrica, infraestructura y operaciones. Registrá decisiones en ADR, supuestos, riesgos, tickets y criterios de aceptación. No escales infraestructura ni automatices contacto comercial sin aprobación. Trabajá iterativamente: propuesta, implementación acotada, pruebas, revisión y cierre. Primera tarea: preparar WF-001 (Infrastructure Lab), sin contratar servicios ni modificar repositorios sin mi autorización.

### Arranque local (PowerShell)
```powershell
mkdir website-factory
cd website-factory
git init
mkdir docs
# Copiar este archivo a docs/prospecto.md
# Crear README.md y AGENTS.md con las reglas de la sección 06
# Primer ticket: WF-001; mantener .env y datos privados fuera de Git
```

Usar el MD como documento vivo y el PDF como fotografía de la versión. Para el proyecto web de ChatGPT, crear un proyecto dedicado, adjuntar ambos archivos y pegar el prompt anterior en sus instrucciones. Para el proyecto local, mantener Git como fuente de verdad técnica y actualizar el prospecto con cambios de alcance y resultados medidos. No se creó ni publicó un proyecto, repo o VPS desde esta conversación.

### Referencias y verificación (24/11/2026)
1. DigitalOcean, tarifas de Droplets: https://www.digitalocean.com/pricing/droplets
2. Hetzner, cloud económico: https://www.hetzner.com/cloud/cost-optimized/
3. Hetzner, ajuste de tarifas 2026: https://docs.hetzner.com/general/infrastructure-and-availability/price-adjustment/
4. Coolify, plataforma y servidores: https://coolify.io/docs/core/what-is-coolify
5. Coolify, escalado y restricciones: https://coolify.io/docs/core/infrastructure/scaling/overview
6. Cloudflare Pages, límites: https://developers.cloudflare.com/pages/platform/limits/
7. Ley 25.326: https://www.argentina.gob.ar/normativa/nacional/ley-25326-64790/actualizacion
8. Decreto 1558/01: https://www.argentina.gob.ar/normativa/nacional/70368/actualizacion
9. Disposición 4/2009: https://www.argentina.gob.ar/normativa/nacional/disposici%C3%B3n-4-2009-151221/texto
10. AAIP, Registro No Llame: https://nollame.aaip.gob.ar/faqs.html
11. WhatsApp Business, políticas: https://business.whatsapp.com/policy

**Decisiones abiertas:** nombre comercial, rubros piloto finales, proveedor y región del VPS, precios en ARS, impuestos, obligaciones de protección de datos, canales comerciales y nivel de soporte. No hay relevamiento de competencia local, medición de rendimiento ni ventas reales todavía.
