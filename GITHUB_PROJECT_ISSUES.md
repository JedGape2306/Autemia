# 📋 Guía Maestra de Issues para GitHub Projects
## Proyecto: Autemia Tech Solutions · Sistema Modular de Automatización y Chatbots
### Instituto Tecnológico de Ciudad Valles | Caso: Cosméticos Valles / Divas Accesorios

Esta guía contiene la lista completa de **14 Issues** ordenados por Épicas y Fases de la EDT. Puedes copiarlos directamente a la sección de **Issues** o **Projects** en tu repositorio de GitHub.

---

## 📌 Configuración Inicial Recomendada en GitHub Projects
- **Vista**: Tablero tipo Kanban (*Board*).
- **Columnas**:
  1. `📋 Backlog`
  2. `📌 Por Hacer (Sprint 1)`
  3. `⚙️ En Progreso`
  4. `🧪 En Pruebas / QA`
  5. `✅ Terminado (Done)`
- **Campos Personalizados (Custom Fields)**:
  - `Prioridad`: P0 (Crítica), P1 (Alta), P2 (Media).
  - `Módulo`: Gestión/PM, Base de Datos, n8n Middleware, WhatsApp Bot, Terminal PWA, DevOps/QA.
  - `Estimación (Horas PERT)`: Valor numérico según el modelo probabilístico.
  - `Objetivo Alineado`: Obj 3.1, Obj 3.2.1, Obj 3.2.2, Obj 3.2.3, Obj 3.2.4, Obj 3.2.5.

---

## 🔹 ÉPICA 1: PLANIFICACIÓN, GESTIÓN Y ANÁLISIS DE RIESGOS (FASE 1 EDT)

### Issue #1: [DOC] Elaboración de Estructura de Desglose de Trabajo (EDT) y Diccionario de la EDT
- **Módulo**: Gestión/PM
- **Prioridad**: P0 (Crítica)
- **Estimación**: 20.0 horas PERT
- **Objetivo**: Obj 3.1 (Solución modular)
- **Descripción**:
  Modelar y documentar la EDT formal en 4 niveles jerárquicos (Planificación, Diseño & Arquitectura, Desarrollo & Middleware, Pruebas & Despliegue Cloud).
- **Criterios de Aceptación**:
  - [x] Documento formal en formato Word/PDF con tabla de paquetes de trabajo.
  - [x] Regla del 100% verificada para el alcance total de Autemia.
  - [x] Diccionario de la EDT con criterios de aceptación y entregables auditables.

### Issue #2: [DOC] Estimación Probabilística de Costos PERT y Presupuesto Operativo
- **Módulo**: Gestión/PM
- **Prioridad**: P1 (Alta)
- **Estimación**: 18.5 horas PERT
- **Objetivo**: Obj 3.2.4 (Solución escalable y mantenible)
- **Descripción**:
  Calcular el presupuesto del proyecto piloto (\$1,550 MXN) y modelado de horas probabilísticas PERT Te = (To + 4Tm + Tp)/6 totalizando 260.6 horas hombre.
- **Criterios de Aceptación**:
  - [x] Desglose de costos directos (mano de obra técnica, hosting Docker local/VPS).
  - [x] Costos indirectos y reserva de contingencia del 10%.
  - [x] Documento PDF entregable con firmas y fórmulas explícitas.

### Issue #3: [DOC] Matriz de Gestión de Riesgos y Plan de Respuesta a Contingencias (5x5)
- **Módulo**: Gestión/PM
- **Prioridad**: P0 (Crítica)
- **Estimación**: 22.0 horas PERT
- **Objetivo**: Obj 3.2.4 (Escalabilidad y resiliencia en la nube)
- **Descripción**:
  Identificar, evaluar y categorizar 12 amenazas y 7 oportunidades. Diseñar planes de contingencia para caídas de Meta Cloud API, bloqueos de números y sobreventas.
- **Criterios de Aceptación**:
  - [x] Matriz de probabilidad e impacto 5x5.
  - [x] Plan de mitigación con disparadores y responsables.
  - [x] Libro Excel `Registro_de_Riesgos_y_Oportunidades_Autemia.xlsx` con semaforización.

---

## 🔹 ÉPICA 2: DISEÑO DE ARQUITECTURA Y BASE DE DATOS (FASE 2 EDT)

### Issue #4: [DB] Diseño del Esquema Relacional PostgreSQL 16 para Inventario y Apartados
- **Módulo**: Base de Datos
- **Prioridad**: P0 (Crítica)
- **Estimación**: 24.0 horas PERT
- **Objetivo**: Obj 3.2.3 (Centralización e integración de datos)
- **Descripción**:
  Crear el modelo de datos relacional con tablas `inventario` y `apartados`, llaves foráneas, índices por teléfono y folio, y restricciones de integridad.
- **Criterios de Aceptación**:
  - [x] Script `database/schema.sql` ejecutable en PostgreSQL 16.
  - [x] Restricción de verificación `CHECK (stock_apartado <= stock_fisico)`.
  - [x] Vista `v_disponibilidad_mostrador` con semáforo Óptimo / Bajo / Agotado.

### Issue #5: [DB] Implementación de Bloqueo a Nivel de Fila (SELECT FOR UPDATE ACID)
- **Módulo**: Base de Datos
- **Prioridad**: P0 (Crítica)
- **Estimación**: 26.0 horas PERT
- **Objetivo**: Obj 3.2.3 (Cero inconsistencias y sobreventas)
- **Descripción**:
  Desarrollar la función PL/pgSQL `procesar_apartado_atomico` que adquiere bloqueo exclusivo sobre el SKU para validar existencias antes de confirmar la reserva.
- **Criterios de Aceptación**:
  - [x] Bloqueo de fila mediante `SELECT ... FOR UPDATE`.
  - [x] Reversión automática (Rollback) cuando `disponible <= 0`.
  - [x] Generación de folios únicos consecutivos `#AP-XXXX`.

### Issue #6: [INT] Sincronización Bidireccional con Google Sheets API (Fórmula =MAX(0, F-G))
- **Módulo**: Integración
- **Prioridad**: P1 (Alta)
- **Estimación**: 16.0 horas PERT
- **Objetivo**: Obj 3.2.2 (Disminución de carga operativa)
- **Descripción**:
  Conectar los eventos del mostrador y del bot a la hoja de Google Sheets de la dueña del negocio para mantener una copia espejo accesible en la nube.
- **Criterios de Aceptación**:
  - [x] Columnas exactas: SKU, Marca, Producto, Tono, Precio, Físico (F), Apartados (G), Disp. Bot (H).
  - [x] Fórmula reactiva evaluada al instante: `=MAX(0, F - G)`.
  - [x] Resaltado visual en verde en cada actualización entrante.

---

## 🔹 ÉPICA 3: MIDDLEWARE N8N Y CHATBOT WHATSAPP (FASE 3 EDT)

### Issue #7: [N8N] Configuración de Webhook Receptor para Meta Cloud API con Cifrado HMAC
- **Módulo**: n8n Middleware
- **Prioridad**: P0 (Crítica)
- **Estimación**: 18.0 horas PERT
- **Objetivo**: Obj 3.2.1 (Tiempos de respuesta < 2s)
- **Descripción**:
  Configurar el nodo Webhook en n8n para recibir el payload JSON de Meta (`messages.upsert`), validar tokens de verificación y responder en < 1.4s SLA.
- **Criterios de Aceptación**:
  - [x] Nodo 1 funcional recibiendo eventos de WhatsApp.
  - [x] Archivo `n8n-workflows/workflow_meta_whatsapp_pwa.json` exportado y versionado.

### Issue #8: [BOT] Enrutador de Intenciones (Router Switch) para Consultas, Catálogo y Apartados
- **Módulo**: WhatsApp Bot
- **Prioridad**: P0 (Crítica)
- **Objetivo**: Obj 3.2.5 (Claridad y coherencia conversacional)
- **Estimación**: 22.0 horas PERT
- **Descripción**:
  Crear el flujo conversacional que clasifica solicitudes de clientas: consulta de tonos específicos, solicitud de catálogo completo o confirmación de apartado.
- **Criterios de Aceptación**:
  - [x] Reconocimiento de SKUs del catálogo (Maybelline 120, 220, 310, Bissú 04, 09, Yuya).
  - [x] Botones interactivos nativos de WhatsApp (`quick-reply`).
  - [x] Mensajes claros con swatch de tono y precio oficial.

### Issue #9: [BOT] Manejo Automatizado de Falta de Stock (Stock Out) y Sugerencias Alternativas
- **Módulo**: WhatsApp Bot
- **Prioridad**: P1 (Alta)
- **Estimación**: 16.0 horas PERT
- **Objetivo**: Obj 3.2.5 (Experiencia de atención comprensible)
- **Descripción**:
  Cuando el cliente intente apartar un producto con 0 unidades disponibles, el bot debe rechazar la solicitud transparentemente y sugerir tonos y productos alternativos del catálogo.
- **Criterios de Aceptación**:
  - [x] Alerta roja `🚫 NO SE PUDO APARTAR: SIN EXISTENCIAS`.
  - [x] Desglose de piezas físicas vs apartados activos.
  - [x] Botones directos para consultar productos alternativos con stock real.

### Issue #10: [BOT] Despliegue de Catálogo Interactivo Completo (Multi-producto del Datasheet)
- **Módulo**: WhatsApp Bot
- **Prioridad**: P1 (Alta)
- **Estimación**: 18.0 horas PERT
- **Objetivo**: Obj 3.2.5 (Experiencia orientada al usuario)
- **Descripción**:
  Al solicitar el catálogo, mostrar todas las referencias del datasheet con sus existencias en vivo y botones de apartado individualizado.
- **Criterios de Aceptación**:
  - [x] Despliegue de los 6 productos oficiales del datasheet.
  - [x] Indicador de piezas disponibles en tiempo real para cada uno.
  - [x] Enlace de descarga de PDF ligero (< 2.5 MB).

---

## 🔹 ÉPICA 4: TERMINAL DE VENTAS PWA DE MOSTRADOR (FASE 3 EDT)

### Issue #11: [PWA] Registro de Salidas Físicas de Mostrador en 2 Toques (Botón Rojo Gigante)
- **Módulo**: Terminal PWA
- **Prioridad**: P0 (Crítica)
- **Estimación**: 20.0 horas PERT
- **Objetivo**: Obj 3.2.2 (Disminución de carga operativa)
- **Descripción**:
  Construir la vista móvil de mostrador para que la cajera registre la venta física de una base en 2 toques, con stepper de cantidad y lector simulado de código de barras.
- **Criterios de Aceptación**:
  - [x] Descuento inmediato de stock físico.
  - [x] Historial de últimas salidas del turno con hora y cantidad.
  - [x] Bloqueo si la cantidad solicitada excede la disponibilidad.

### Issue #12: [PWA] Bandeja de Gestión de Apartados en Vivo con Temporizador de 24 Horas
- **Módulo**: Terminal PWA
- **Prioridad**: P0 (Crítica)
- **Estimación**: 22.0 horas PERT
- **Objetivo**: Obj 3.2.2 (Seguimiento de prospectos y apartados)
- **Descripción**:
  Bandeja de tarjetas de apartados entrantes con filtros (*Todos*, *Por Expirar*, *Recientes*), temporizador y botones *Cobrar y Entregar* o *Cancelar*.
- **Criterios de Aceptación**:
  - [x] Inyección reactiva al recibir un apartado de WhatsApp.
  - [x] Alerta auditiva POS Chime (Web Audio API) y banner flotante.
  - [x] Contadores numéricos dinámicos sincronizados.

---

## 🔹 ÉPICA 5: PRUEBAS DE CONCURRENCIA, DESPLIEGUE Y QA (FASE 4 EDT)

### Issue #13: [QA] Pruebas de Estrés y Validación de Cero Sobreventas (Zero Oversell)
- **Módulo**: DevOps/QA
- **Prioridad**: P0 (Crítica)
- **Estimación**: 19.5 horas PERT
- **Objetivo**: Obj 3.2.3 y Obj 3.2.4
- **Descripción**:
  Ejecutar pruebas intentando apartar 4 veces consecutivas el producto MAY-F120 para verificar que la 4ª petición sea bloqueada por falta de existencias.
- **Criterios de Aceptación**:
  - [x] Verificación de Rollback en n8n (`REJECTED_ZERO_STOCK`).
  - [x] Comprobación de que la terminal PWA no admita más apartados que el stock físico.

### Issue #14: [DEPLOY] Configuración de GitHub Pages y Despliegue Cloud en Vivo
- **Módulo**: DevOps/QA
- **Prioridad**: P1 (Alta)
- **Estimación**: 8.6 horas PERT
- **Objetivo**: Obj 3.2.4 (Solución desplegable en la nube)
- **Descripción**:
  Configurar GitHub Actions workflow para alojar el piloto completo interactivo en GitHub Pages para demostración en vivo ante docentes y jurados.
- **Criterios de Aceptación**:
  - [x] Archivo `index.html` autónomo en la raíz del repositorio.
  - [x] Enlace público accesible desde cualquier navegador web y dispositivo móvil.
