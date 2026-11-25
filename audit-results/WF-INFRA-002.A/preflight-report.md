# WF-INFRA-002.A — Preflight

Baseline autorizado: f51053575b6aa8d795bf0b10c0a60cc41fa21dbc, rama main, origin HTTPS LeanRoojas/website-factory, upstream origin/main. Comprobados localmente y mediante git ls-remote antes de editar; working tree y staging iniciales vacíos. Se repite la comprobación de baseline/remoto/staging al empaquetar. No se cambian refs ni remoto.

## Host real

Windows 10 Pro 10.0.19045; Windows PowerShell 5.1.19041.6456; Hyper-V 2.0.0.0. CPU lógica 16; RAM física utilizable reportada por CIM 33.413.619.712 bytes. Hipervisor presente. El parent de infraestructura ya existía; destino y VHDX ausentes. Inventario administrativo inicial: cero VM y Default Switch existente. Las medidas actuales de memoria disponible y espacio libre figuran en Host de plan-output.txt.

El Plan inicial exitoso dejó 5.251.117.056 bytes disponibles tras considerar la RAM nueva y 208.510.283.776 bytes después de restar el máximo del disco nuevo, superando las reservas preventivas de 4/40 GiB. Son instantáneas, no garantías futuras ni requisitos oficiales de Hyper-V. Ningún proceso/servicio se detuvo para liberar recursos.

El ejecutor inicialmente no administrador no pudo listar VM. Después del cambio de sesión del PO se comprobó Administrator=True y se obtuvo inventario real. El ejecutor estándar continúa restringido: executor-policy-readonly.json es lectura de políticas, no un cambio. El parser y los metadatos pudieron comprobarse sin ejecutar el módulo local; no se utilizó Bypass.

## ISO

Ruta: C:\Dev\ISO\ubuntu-24.04.5-live-server-amd64.iso. Archivo existente y legible, 4.080.486.400 bytes. SHA256 local: 97F3D7FFB032C3EB3B23D2C8BE9CC76E60C2C1F2C0146BA5BA9FE01CAFAE0FD8. No se copió ni se empaqueta. Comparación con checksum oficial confiable: NOT RUN; no se declara autenticidad de origen.

## Compatibilidad y conflictos

17 cmdlets Hyper-V y parameter sets comprobados; metadatos en cmdlet-compatibility.json. Se validan antes de escribir administración, hipervisor, switch, ISO, volumen, ancestros, inventario, nombre y recursos. Los planes negativos reales de switch/ISO producen Blocked. Una lectura denegada no equivale a ausencia de VM. No hubo creación, adopción, reconciliación, limpieza ni rollback. B permanece pendiente.
