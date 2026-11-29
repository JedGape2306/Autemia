# 🚀 Autemia Tech Solutions · Sistema Modular de Automatización y Chatbots
### Proyecto de Integración Tecnológica para Punto de Venta y Atención Omnicanal
**Caso de Estudio**: Cosméticos Valles / Divas Accesorios (Calle Miguel Hidalgo #216, Zona Centro, Cd. Valles, S.L.P.)  
**Institución**: Instituto Tecnológico de Ciudad Valles (TecNM)

[![Demo en Vivo en GitHub Pages](https://img.shields.io/badge/Demo_en_Vivo-GitHub_Pages-brightgreen?style=for-the-badge&logo=github)](https://jedgape2306.github.io/Autemia/)
[![PostgreSQL 16 ACID](https://img.shields.io/badge/PostgreSQL_16-ACID_Locking-336791?style=for-the-badge&logo=postgresql)](database/schema.sql)
[![n8n Middleware](https://img.shields.io/badge/n8n-Orquestador_Cloud-EA4B71?style=for-the-badge&logo=n8n)](n8n-workflows/)
[![Meta Cloud API](https://img.shields.io/badge/Meta_Cloud_API-WhatsApp_Business-25D366?style=for-the-badge&logo=whatsapp)](pilot/)

---

## 📌 1. Alineación con los Objetivos del Proyecto

### 3.1. Objetivo General
Diseñar e implementar en **Autemia** una solución modular de automatización y chatbots que permita optimizar la atención al cliente mediante flujos conversacionales, integración de APIs, almacenamiento de información y despliegue en infraestructura cloud.

### 3.2. Objetivos Específicos
* **3.2.1. Reducir tiempos de respuesta**: Respuesta automática en $< 2$ segundos ($1.4	ext{ s}$ SLA medido) para consultas recurrentes de tonos, stock y catálogo, eliminando la intervención manual inicial.
* **3.2.2. Disminuir carga operativa**: Registro de salidas de mostrador en $2$ toques mediante botón de alta velocidad y automatización en la captura de folios de apartado (`#AP-XXXX`).
* **3.2.3. Centralizar e integrar datos**: Conexión bidireccional en tiempo real entre Meta Cloud API, orquestador n8n, motor relacional PostgreSQL 16 y réplica espejo en Google Sheets (`=MAX(0, F - G)`), evitando dispersión de información.
* **3.2.4. Escalabilidad y despliegue cloud**: Arquitectura desacoplada en microservicios contenerizables con validación de concurrencia ACID (*Zero Overselling*) y despliegue en la nube.
* **3.2.5. Claridad y coherencia conversacional**: Menús estructurados con swatches de color real, confirmaciones oficiales de retiro con vigencia de 24 horas y manejo transparente de stock agotado.

---

## 🏗️ 2. Arquitectura Tecnológica del Ecosistema

```mermaid
flowchart LR
    subgraph Cliente["📲 Clienta (WhatsApp)"]
        WA["Meta Cloud API<br/>WhatsApp Business"]
    end

    subgraph Middleware["⚙️ Orquestador n8n"]
        N1["1. Webhook Meta"] --> N2["2. Switch Router"]
        N2 -->|Reserva| N3["3. PostgreSQL 16<br/>SELECT FOR UPDATE"]
        N2 -->|Catálogo| N4["4. Emisor WhatsApp"]
        N3 --> N4
        N4 --> N5["5. Dispatcher Eventos"]
    end

    subgraph Mostrador["🏪 Mostrador Tienda Física"]
        PWA["Terminal Móvil PWA<br/>(Paola Morales)"]
        GSheets["Google Sheets API<br/>=MAX(0, F - G)"]
    end

    WA -->|Mensaje JSON| N1
    N4 -->|Respuesta < 2s| WA
    N5 -->|SSE / En Vivo| PWA
    N5 -->|Sincronización| GSheets
```

---

## 📂 3. Estructura del Repositorio

```text
autemia-ecosistema/
├── .github/
│   ├── workflows/
│   │   └── deploy.yml               # Despliegue continuo a GitHub Pages
│   └── ISSUE_TEMPLATE/              # Plantillas para Bugs y Features
│       ├── bug_report.md
│       └── feature_request.md
│
├── database/                        # Scripts SQL de PostgreSQL 16 (ACID)
│   ├── schema.sql                   # DDL, tablas, índices, vistas y función transaccional
│   └── seed.sql                     # Datos semilla del catálogo oficial
│
├── docs/                            # Documentación formal aprobada del proyecto
│   ├── EDT_Estructura_Desglose_Trabajo_Autemia.pdf
│   ├── Documento_Costos_Proyecto_Autemia.pdf
│   ├── Documento_Analisis_Riesgos_Autemia.pdf
│   ├── Registro_de_Riesgos_y_Oportunidades_Autemia.xlsx
│   ├── Contrato_Proyecto_Autemia_Divas_Accesorios.pdf
│   └── Estudio_Factibilidad_Tecnica_Operativa_Autemia.pdf
│
├── n8n-workflows/                   # Flujos de integración exportables
│   └── workflow_meta_whatsapp_pwa.json
│
├── index.html                       # Piloto interactivo de alta fidelidad (GitHub Pages)
├── GITHUB_PROJECT_ISSUES.md         # Paquete de 14 Issues listos para GitHub Projects
├── .gitignore                       # Filtros de exclusión de archivos
└── README.md                        # Este documento
```

---

## 💄 4. Datasheet Oficial de Productos en Existencia

| SKU | Marca | Producto | Tono | Precio | Stock Físico | Apartados | Disp. Bot | Ubicación |
| :--- | :--- | :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| `MAY-F120` | Maybelline | Base Fit Me Matte | 120 Classic Ivory | \$219.00 | 4 | 1 | **3** | Vitrina 1 |
| `MAY-F220` | Maybelline | Base Fit Me Matte | 220 Natural Beige | \$219.00 | 1 | 0 | **1** | Vitrina 1 |
| `MAY-F310` | Maybelline | Base Fit Me Matte | 310 Sun Beige | \$219.00 | 0 | 0 | **0 (Agotado)** | Vitrina 1 |
| `BIS-L04` | Bissú | Labial Matte Tinta | 04 Rojo Pasión | \$85.00 | 8 | 2 | **6** | Anaquel 2B |
| `BIS-L09` | Bissú | Labial Matte Tinta | 09 Nude Canela | \$85.00 | 2 | 1 | **1** | Anaquel 2B |
| `YUY-PC1` | Yuya | Polvo Compacto Duo | 01 Tono Medio | \$195.00 | 5 | 0 | **5** | Anaquel 3A |

---

## 💻 5. Instrucciones de Ejecución y Demo

### Opción A: Probar en línea con GitHub Pages (Recomendada)
1. Ingresa a la URL pública generada por GitHub Pages en la sección superior.
2. La aplicación es totalmente autónoma e interactiva: no requiere backend local para pruebas funcionales.

### Opción B: Ejecución Local en tu computadora
1. Clona el repositorio:
   ```bash
   git clone https://github.com/JedGape2306/Autemia.git
   cd autemia-ecosistema
   ```
2. Abre el archivo `index.html` en Google Chrome, Microsoft Edge o cualquier navegador moderno:
   ```bash
   # En Windows:
   start index.html
   ```

---

## 🧪 6. Casos de Prueba Demostrativos

1. **Consulta y Apartado de Producto**:
   - En la columna de **WhatsApp**, presiona `1. Consultar Stock Base Fit Me 120`.
   - Haz clic en `🛍️ Apartar 1 pieza por 24 horas`.
   - Observa la respuesta inmediata con folio `#AP-496`, la animación de los 5 nodos de n8n, el sonido POS y la inserción de la tarjeta en la pestaña de apartados de la Terminal de Mostrador.
2. **Catálogo Interactivo Completo**:
   - Pulsa `2. Ver Catálogo PDF (<2.5 MB)`.
   - Selecciona cualquier otro cosmético del datasheet (*Labial Bissú* o *Polvo Yuya*) para apartarlo.
3. **Prueba de Resiliencia ACID (Zero Overselling)**:
   - Realiza 3 apartados sucesivos del tono 120 hasta agotar las piezas disponibles.
   - Intenta apartar por 4ª vez: el bot bloqueará la transacción, mostrará la tarjeta roja de **SIN EXISTENCIAS** y ofrecerá el *Tono 220* como alternativa.

---

## 👥 7. Datos del Proyecto y Equipo

* **Proyecto**: Autemia Tech Solutions
* **Institución**: Instituto Tecnológico de Ciudad Valles (TecNM)
* **Materia**: Gestión de Proyectos de Software / Desarrollo de Soluciones en la Nube
* **Ubicación del Negocio**: Calle Miguel Hidalgo #216, Zona Centro, Cd. Valles, S.L.P.
