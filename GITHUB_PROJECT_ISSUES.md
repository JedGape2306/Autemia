# 📋 Guía Maestra de Issues para GitHub Projects
## Proyecto: Autemia Tech Solutions · Sistema Modular de Automatización y Chatbots
### Instituto Tecnológico de Ciudad Valles | Caso: Cosméticos Valles / Divas Accesorios

Esta guía contiene la lista oficial de **15 Issues** del proyecto estructurados por Épicas y Paquetes de Trabajo de la EDT, listos para importarse o crearse directamente en **GitHub Issues** y gestionarse en el tablero de **GitHub Projects**.

---

## 📌 Configuración y Distribución en Tablero Kanban

Para tu demostración docente y gestión ágil del sprint, organiza el tablero de GitHub Projects en las siguientes **5 columnas**, ubicando cada issue según el estado real de sus artefactos de código y documentación:

| Columna en Kanban | Cant. | Issues Asignados | Justificación Técnica / Entregable Asociado |
| :--- | :---: | :--- | :--- |
| **`✅ Terminado (Done)`** | **10** | • **Issue #1**: [DOC] EDT y Diccionario de la EDT<br>• **Issue #2**: [DOC] Estimación Costos PERT ($1,550 MXN)<br>• **Issue #3**: [DOC] Matriz de Riesgos 5x5 y Mitigación<br>• **Issue #4**: [DOC] Cronograma de Actividades y Gantt (260.6h)<br>• **Issue #5**: [DB] Esquema Relacional PostgreSQL 16<br>• **Issue #6**: [DB] Bloqueo de Fila (SELECT FOR UPDATE)<br>• **Issue #7**: [INT] Sincronización Google Sheets (=MAX(0, F-G))<br>• **Issue #8**: [N8N] Webhook Meta Cloud API con HMAC<br>• **Issue #9**: [BOT] Enrutador de Intenciones (Router Switch)<br>• **Issue #12**: [PWA] Salida en Mostrador en 2 Toques | Tienen código fuente ejecutable en el repo (`database/schema.sql`, `n8n-workflows/`, `index.html`) o documentos PDF/Excel formales validados en la carpeta `docs/`. |
| **`🧪 En Pruebas / QA`** | **2** | • **Issue #10**: [BOT] Manejo Automatizado de Falta de Stock<br>• **Issue #14**: [QA] Pruebas de Estrés y Cero Sobreventas | La lógica está codificada en el simulador interactivo y se encuentra en validación de estrés con 4 peticiones simultáneas sobre MAY-F120. |
| **`⚙️ En Progreso`** | **2** | • **Issue #11**: [BOT] Despliegue de Catálogo Interactivo Completo<br>• **Issue #15**: [DEPLOY] Despliegue en GitHub Pages | El catálogo base está operativo; se están ajustando datasheets adicionales y activando el flujo de GitHub Actions para el link público. |
| **`📌 Por Hacer / To Do`** | **1** | • **Issue #13**: [PWA] Bandeja de Gestión de Apartados en Vivo con Temporizador | La vista del mostrador ya descuenta stock; la bandeja de pendientes con expiración visual a 24 horas está programada para la siguiente iteración. |
| **`📋 Backlog`** | **2** | • **Issue #16**: [FEAT] Pasarela de Pagos (Stripe/Mercado Pago)<br>• **Issue #17**: [HARDWARE] Lector Láser USB y Ticketera ESC/POS | Mejoras fuera del alcance del MVP piloto; contempladas para la Fase de Expansión Comercial. |

---

## 🏷️ Campos Personalizados Recomendados (Custom Fields)
- **`Prioridad`**: P0 (Crítica / Bloqueante), P1 (Alta), P2 (Media).
- **`Módulo`**: Gestión/PM, Base de Datos, n8n Middleware, WhatsApp Bot, Terminal PWA, DevOps/QA.
- **`Estimación (Horas PERT)`**: Valor numérico según el modelo probabilístico $T_e = \frac{T_o + 4T_m + T_p}{6}$ (Total: 260.6h).
- **`Objetivo Alineado`**: Obj 3.1, Obj 3.2.1, Obj 3.2.2, Obj 3.2.3, Obj 3.2.4, Obj 3.2.5.

---

## 🔹 ÉPICA 1: PLANIFICACIÓN, GESTIÓN Y ANÁLISIS DE RIESGOS (FASE 1 EDT)

### Issue #1: [DOC] Elaboración de Estructura de Desglose de Trabajo (EDT) y Diccionario de la EDT
- **Módulo**: Gestión/PM
- **Prioridad**: P0 (Crítica)
- **Estimación**: 20.0 horas PERT
- **Objetivo**: Obj 3.1 (Solución modular de automatización)
- **Responsables**: Jesús Eduardo García Pérez (Coordinador)
- **Estado Kanban**: `✅ Terminado (Done)`
- **Descripción**:
  Modelar y documentar la EDT formal en 4 niveles jerárquicos (Planificación, Diseño & Arquitectura, Desarrollo & Middleware, Pruebas & Despliegue Cloud) cumpliendo la regla del 100% para Cosméticos Valles.
- **Criterios de Aceptación**:
  - [x] Documento formal en formato Word/PDF con tabla de paquetes de trabajo (`docs/EDT_Estructura_Desglose_Trabajo_Autemia.pdf`).
  - [x] Regla del 100% verificada para el alcance total de Autemia.
  - [x] Diccionario de la EDT con descripción operativa, responsables y criterios de aceptación auditables.

### Issue #2: [DOC] Estimación Probabilística de Costos PERT y Presupuesto Operativo
- **Módulo**: Gestión/PM
- **Prioridad**: P1 (Alta)
- **Estimación**: 18.5 horas PERT
- **Objetivo**: Obj 3.2.4 (Solución escalable y mantenible)
- **Responsables**: Jesús Eduardo García Pérez / Henry Alejandro Aguilar Torres
- **Estado Kanban**: `✅ Terminado (Done)`
- **Descripción**:
  Calcular el presupuesto del proyecto piloto ($1,550 MXN) y modelar las horas probabilísticas PERT $T_e = (T_o + 4T_m + T_p)/6$ totalizando 260.6 horas-hombre distribuidas entre los 4 integrantes del equipo.
- **Criterios de Aceptación**:
  - [x] Desglose de costos directos (reutilización de laptop-servidor $0, hosting Docker local, Mini-UPS de respaldo).
  - [x] Costos indirectos y reserva de contingencia del 10%.
  - [x] Documento PDF entregable con firmas y fórmulas explícitas (`docs/Documento_Costos_Proyecto_Autemia.pdf`).

### Issue #3: [DOC] Matriz de Gestión de Riesgos y Plan de Respuesta a Contingencias (5x5)
- **Módulo**: Gestión/PM
- **Prioridad**: P0 (Crítica)
- **Estimación**: 22.0 horas PERT
- **Objetivo**: Obj 3.2.4 (Escalabilidad y resiliencia operativa)
- **Responsables**: Jesús Eduardo García Pérez / Jesús Rodríguez Velarde
- **Estado Kanban**: `✅ Terminado (Done)`
- **Descripción**:
  Identificar, evaluar y categorizar 12 amenazas operativas/tecnológicas y 7 oportunidades. Diseñar planes de contingencia para caídas de Meta Cloud API, bloqueos de números y sobreventas de inventario.
- **Criterios de Aceptación**:
  - [x] Matriz cuantitativa de probabilidad e impacto 5x5 con semaforización rojo/amarillo/verde.
  - [x] Plan de mitigación con disparadores, acciones inmediatas y responsables asignados.
  - [x] Libro Excel auditado (`docs/Registro_de_Riesgos_y_Oportunidades_Autemia.xlsx`) y PDF formal (`docs/Documento_Analisis_Riesgos_Autemia.pdf`).

### Issue #4: [DOC] Cronograma de Actividades, Diagrama de Gantt y Ruta Crítica (CPM/PERT 260.6h)
- **Módulo**: Gestión/PM
- **Prioridad**: P1 (Alta)
- **Estimación**: 16.0 horas PERT (Total Proyecto: 260.6 horas / 30 días hábiles en 6 a 10 semanas)
- **Objetivo**: Obj 3.2.4 (Planificación operativa, escalabilidad y control de hitos)
- **Responsables**: Jesús Eduardo García Pérez / Henry Alejandro Aguilar Torres
- **Estado Kanban**: `✅ Terminado (Done)`
- **Descripción**:
  Modelar la secuencia temporal, dependencias lógicas, holguras y cálculo de la Ruta Crítica (CPM) de las 20 actividades del proyecto para Divas Accesorios, distribuyendo el esfuerzo PERT (260.6 h) entre los 4 ingenieros del equipo y fijando los 5 hitos contractuales clave (H1 a H5).
- **Criterios de Aceptación**:
  - [x] Cronograma tabulado con 20 actividades, predecesoras, duraciones en días hábiles y responsables (`cronograma.md`).
  - [x] Identificación de 11 actividades en Ruta Crítica (CPM sin holgura) desde arquitectura técnica hasta acta de cierre.
  - [x] Definición formal de los 5 Hitos Contractuales (H1 Infraestructura, H2 Bot WhatsApp, H3 Terminal PWA, H4 Capacitación, H5 Marcha Blanca) con Definition of Done (DoD).
  - [x] Balance de cargas de trabajo (~23% a 28% por integrante, promedio de 10.8 hrs/semana).

---

## 🔹 ÉPICA 2: DISEÑO DE ARQUITECTURA Y BASE DE DATOS (FASE 2 EDT)

### Issue #5: [DB] Diseño del Esquema Relacional PostgreSQL 16 para Inventario y Apartados
- **Módulo**: Base de Datos
- **Prioridad**: P0 (Crítica)
- **Estimación**: 24.0 horas PERT
- **Objetivo**: Obj 3.2.3 (Centralización e integración de datos)
- **Responsables**: Henry Alejandro Aguilar Torres
- **Estado Kanban**: `✅ Terminado (Done)`
- **Descripción**:
  Crear el modelo de datos relacional en Tercera Forma Normal (3FN) con tablas `inventario` y `apartados`, llaves foráneas, índices por teléfono y folio, y restricciones de integridad.
- **Criterios de Aceptación**:
  - [x] Script DDL `database/schema.sql` y `database/seed.sql` ejecutables en PostgreSQL 16.
  - [x] Restricción de verificación `CHECK (stock_apartado <= stock_fisico)`.
  - [x] Vista relacional `v_disponibilidad_mostrador` con semáforo dinámico Óptimo / Bajo / Agotado.

### Issue #6: [DB] Implementación de Bloqueo a Nivel de Fila (SELECT FOR UPDATE ACID)
- **Módulo**: Base de Datos
- **Prioridad**: P0 (Crítica)
- **Estimación**: 26.0 horas PERT
- **Objetivo**: Obj 3.2.3 (Cero inconsistencias y eliminación de sobreventas)
- **Responsables**: Henry Alejandro Aguilar Torres
- **Estado Kanban**: `✅ Terminado (Done)`
- **Descripción**:
  Desarrollar la función PL/pgSQL `procesar_apartado_atomico` que adquiere bloqueo exclusivo sobre el registro del SKU para validar existencias físicas antes de confirmar cualquier reserva proveniente del bot o mostrador.
- **Criterios de Aceptación**:
  - [x] Bloqueo estricto de fila mediante `SELECT ... FOR UPDATE` en nivel de aislamiento Read Committed.
  - [x] Reversión automática (Rollback transaccional) cuando `disponible <= 0`.
  - [x] Generación garantizada de folios únicos consecutivos `#AP-XXXX` con timestamp de expiración a 24 horas.

### Issue #7: [INT] Sincronización Bidireccional con Google Sheets API (Fórmula =MAX(0, F-G))
- **Módulo**: Integración
- **Prioridad**: P1 (Alta)
- **Estimación**: 16.0 horas PERT
- **Objetivo**: Obj 3.2.2 (Disminución de carga operativa y visibilidad en tiempo real)
- **Responsables**: Henry Alejandro Aguilar Torres / Jesús Rodríguez Velarde
- **Estado Kanban**: `✅ Terminado (Done)`
- **Descripción**:
  Conectar los eventos del mostrador y del bot a una hoja de cálculo en la nube de Google Sheets para mantener una copia espejo accesible para la dueña del negocio sin requerir acceso directo a PostgreSQL.
- **Criterios de Aceptación**:
  - [x] Columnas exactas sincronizadas: SKU, Marca, Producto, Tono, Precio, Stock Físico (F), Apartados (G), Disp. Bot (H).
  - [x] Fórmula nativa reactiva protegida: `=MAX(0, F - G)`.
  - [x] Resaltado visual en verde en cada actualización entrante y persistencia bidireccional.

---

## 🔹 ÉPICA 3: MIDDLEWARE N8N Y CHATBOT WHATSAPP (FASE 3 EDT)

### Issue #8: [N8N] Configuración de Webhook Receptor para Meta Cloud API con Cifrado HMAC
- **Módulo**: n8n Middleware
- **Prioridad**: P0 (Crítica)
- **Estimación**: 18.0 horas PERT
- **Objetivo**: Obj 3.2.1 (Tiempos de respuesta < 2s y automatización de consultas)
- **Responsables**: Henry Alejandro Aguilar Torres
- **Estado Kanban**: `✅ Terminado (Done)`
- **Descripción**:
  Configurar el nodo Webhook en n8n para recibir el payload JSON de Meta Cloud API (`messages.upsert`), validar firma criptográfica HMAC-SHA256 y procesar eventos dentro del SLA estricto de respuesta.
- **Criterios de Aceptación**:
  - [x] Nodo Webhook funcional recibiendo eventos de WhatsApp con latencia inferior a 1.4s.
  - [x] Flujo exportado y versionado en el repositorio (`n8n-workflows/workflow_meta_whatsapp_pwa.json`).
  - [x] Manejo de handshake de verificación inicial `hub.challenge`.

### Issue #9: [BOT] Enrutador de Intenciones (Router Switch) para Consultas, Catálogo y Apartados
- **Módulo**: WhatsApp Bot
- **Prioridad**: P0 (Crítica)
- **Estimación**: 22.0 horas PERT
- **Objetivo**: Obj 3.2.5 (Claridad, coherencia y tono cordial en la atención)
- **Responsables**: Ángel Velázquez Orozco / Henry Alejandro Aguilar Torres
- **Estado Kanban**: `✅ Terminado (Done)`
- **Descripción**:
  Crear el árbol conversacional que clasifica solicitudes de clientas en tres intenciones principales: consulta de disponibilidad de tono específico, solicitud de catálogo completo o confirmación de apartado comercial.
- **Criterios de Aceptación**:
  - [x] Reconocimiento de SKUs y palabras clave de clientas (Maybelline 120, 220, 310, Bissú 04, 09, Yuya).
  - [x] Botones interactivos nativos (`quick-reply`) para agilizar la interacción.
  - [x] Respuestas formateadas con swatch de tono, precio oficial y reglas claras de apartado (24 horas).

### Issue #10: [BOT] Manejo Automatizado de Falta de Stock (Stock Out) y Sugerencias Alternativas
- **Módulo**: WhatsApp Bot
- **Prioridad**: P1 (Alta)
- **Estimación**: 16.0 horas PERT
- **Objetivo**: Obj 3.2.5 (Experiencia de atención comprensible y reducción de abandono)
- **Responsables**: Ángel Velázquez Orozco
- **Estado Kanban**: `🧪 En Pruebas / QA`
- **Descripción**:
  Cuando una clienta intente apartar un producto con 0 unidades disponibles, el bot debe rechazar la solicitud transparentemente explicando el motivo y ofreciendo inmediatamente tonos o productos alternativos del catálogo.
- **Criterios de Aceptación**:
  - [x] Alerta visual roja `🚫 NO SE PUDO APARTAR: SIN EXISTENCIAS DISPONIBLES`.
  - [x] Desglose didáctico de piezas físicas vs apartados activos retenidos en mostrador.
  - [x] Botones de un clic para consultar tonos similares con disponibilidad real en inventario.

### Issue #11: [BOT] Despliegue de Catálogo Interactivo Completo (Multi-producto del Datasheet)
- **Módulo**: WhatsApp Bot
- **Prioridad**: P1 (Alta)
- **Estimación**: 18.0 horas PERT
- **Objetivo**: Obj 3.2.5 (Experiencia comercial interactiva)
- **Responsables**: Ángel Velázquez Orozco / Jesús Rodríguez Velarde
- **Estado Kanban**: `⚙️ En Progreso`
- **Descripción**:
  Al solicitar el catálogo digital, desplegar los 6 productos oficiales del datasheet con sus existencias actualizadas en tiempo real y opciones de apartado directo, junto con enlace al PDF optimizado (< 2.5 MB).
- **Criterios de Aceptación**:
  - [x] Despliegue de los 6 SKUs oficiales (Maybelline, Bissú, Yuya).
  - [x] Indicador numérico de existencias calculado al instante.
  - [ ] Enlace directo a descarga de PDF liviano optimizado para redes celulares 4G/5G.

---

## 🔹 ÉPICA 4: TERMINAL DE VENTAS PWA DE MOSTRADOR (FASE 3 EDT)

### Issue #12: [PWA] Registro de Salidas Físicas de Mostrador en 2 Toques (Botón Rojo Gigante)
- **Módulo**: Terminal PWA
- **Prioridad**: P0 (Crítica)
- **Estimación**: 20.0 horas PERT
- **Objetivo**: Obj 3.2.2 (Disminución de carga operativa y registros rápidos)
- **Responsables**: Henry Alejandro Aguilar Torres / Ángel Velázquez Orozco
- **Estado Kanban**: `✅ Terminado (Done)`
- **Descripción**:
  Construir la interfaz web móvil de mostrador para que la dependienta registre la venta física de cosméticos en exactamente 2 toques táctiles, con selector numérico rápido y confirmación visual inmediata.
- **Criterios de Aceptación**:
  - [x] Botón de acción prominente (*Registrar Salida / Venta Física*).
  - [x] Descuento atómico del inventario físico y recálculo automático de disponibilidad para el bot.
  - [x] Registro histórico inmediato de salidas con timestamp y cantidad.
  - [x] Bloqueo preventivo si se intenta vender más piezas de las físicamente disponibles.

### Issue #13: [PWA] Bandeja de Gestión de Apartados en Vivo con Temporizador de 24 Horas
- **Módulo**: Terminal PWA
- **Prioridad**: P0 (Crítica)
- **Estimación**: 22.0 horas PERT
- **Objetivo**: Obj 3.2.2 (Seguimiento de prospectos y apartados)
- **Responsables**: Henry Alejandro Aguilar Torres
- **Estado Kanban**: `📌 Por Hacer (Sprint 1 / To Do)`
- **Descripción**:
  Bandeja de tarjetas dinámicas en la PWA de mostrador para visualizar en tiempo real los apartados confirmados por el bot, con temporizador regresivo de 24 horas y botones para *Cobrar y Entregar* o *Liberar Stock*.
- **Criterios de Aceptación**:
  - [x] Inyección visual reactiva al confirmarse un nuevo folio de apartado vía webhook.
  - [x] Señal auditiva POS Chime y banner de notificación flotante.
  - [ ] Filtro por estado: *Activo*, *Por Expirar (< 4h)*, *Entregado*, *Cancelado*.
  - [ ] Botón de un toque para liberar inventario si la clienta no acude dentro de las 24 horas.

---

## 🔹 ÉPICA 5: PRUEBAS DE CONCURRENCIA, DESPLIEGUE Y QA (FASE 4 EDT)

### Issue #14: [QA] Pruebas de Estrés y Validación de Cero Sobreventas (Zero Oversell)
- **Módulo**: DevOps/QA
- **Prioridad**: P0 (Crítica)
- **Estimación**: 19.5 horas PERT
- **Objetivo**: Obj 3.2.3 y Obj 3.2.4 (Fiabilidad e integridad transaccional)
- **Responsables**: Jesús Eduardo García Pérez (QA & Coordinador)
- **Estado Kanban**: `🧪 En Pruebas / QA`
- **Descripción**:
  Ejecutar el protocolo de pruebas de estrés intentando apartar 4 veces consecutivas el producto `MAY-F120` (stock inicial = 3 piezas) para verificar que la cuarta solicitud sea rechazada de manera atómica sin corromper el balance de inventario.
- **Criterios de Aceptación**:
  - [x] Confirmación exitosa de los apartados 1, 2 y 3 (#AP-1001, #AP-1002, #AP-1003).
  - [x] Rechazo estricto de la 4ª petición con código `REJECTED_ZERO_STOCK`.
  - [x] Verificación de integridad en Google Sheets: Físico = 3, Apartados = 3, Disp. Bot = 0.
  - [x] Validación de concurrencia simultánea entre venta en mostrador y apartado por WhatsApp.

### Issue #15: [DEPLOY] Configuración de GitHub Pages y Despliegue Cloud en Vivo
- **Módulo**: DevOps/QA
- **Prioridad**: P1 (Alta)
- **Estimación**: 8.6 horas PERT
- **Objetivo**: Obj 3.2.4 (Solución accesible en la nube y demostrable)
- **Responsables**: Jesús Rodríguez Velarde / Jesús Eduardo García Pérez
- **Estado Kanban**: `⚙️ En Progreso`
- **Descripción**:
  Configurar GitHub Actions workflow para alojar el ecosistema interactivo completo (`index.html`) en GitHub Pages de forma pública, permitiendo que evaluadores, docentes y el cliente final interactúen en vivo desde cualquier dispositivo.
- **Criterios de Aceptación**:
  - [x] Archivo `index.html` autónomo, responsivo y sin dependencias externas bloqueantes en la raíz.
  - [x] Workflow `.github/workflows/deploy.yml` configurado para compilación y publicación automática.
  - [ ] Enlace público https://jedgape2306.github.io/Autemia activo y verificado en smartphones y desktop.

---

## 🔹 ÉPICA 6: BACKLOG DE EXPANSIÓN FUTURA (POST-LANZAMIENTO)

### Issue #16: [FEAT] Pasarela de Pagos en Línea (Stripe / Mercado Pago) para Cobro de Anticipos
- **Módulo**: Innovación Comercial
- **Prioridad**: P2 (Media)
- **Estimación**: 30.0 horas PERT
- **Estado Kanban**: `📋 Backlog`
- **Descripción**:
  Permitir que las clientas que apartan productos puedan pagar un anticipo del 20% o el total mediante link de pago generado directamente en la conversación de WhatsApp.

### Issue #17: [HARDWARE] Integración con Lector Láser USB Físico y Ticketera Térmica ESC/POS
- **Módulo**: Terminal PWA / Hardware
- **Prioridad**: P2 (Media)
- **Estimación**: 20.0 horas PERT
- **Estado Kanban**: `📋 Backlog`
- **Descripción**:
  Conectar la Web HID / Web Serial API de la PWA para leer códigos de barras EAN-13 desde escáner láser USB e imprimir tickets de compra físicos en impresoras térmicas de 58mm.
