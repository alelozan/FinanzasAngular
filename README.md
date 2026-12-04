# FinanzasPro — Gestión de Finanzas Personales

> Aplicación web para controlar tus ingresos, gastos y cuentas bancarias en un solo lugar. Multi-cuenta, importación de extractos bancarios (CSV), categorización automática, gráficos, presupuestos y metas de ahorro.

<p align="center">
  <img src="https://img.shields.io/badge/Angular-19.2-DD0031?style=for-the-badge&logo=angular&logoColor=white" alt="Angular">
  <img src="https://img.shields.io/badge/TypeScript-5.7-3178C6?style=for-the-badge&logo=typescript&logoColor=white" alt="TypeScript">
  <img src="https://img.shields.io/badge/Supabase-PostgreSQL-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white" alt="Supabase">
  <img src="https://img.shields.io/badge/Chart.js-4.5-FF6384?style=for-the-badge&logo=chartdotjs&logoColor=white" alt="Chart.js">
  <img src="https://img.shields.io/badge/License-MIT-0ea5e9?style=for-the-badge" alt="License">
</p>

---

## 📸 Capturas de pantalla

| Inicio de sesión | Registro |
|:---:|:---:|
| ![Login](docs/screenshots/login.png) | ![Registro](docs/screenshots/register.png) |

| Dashboard principal | Gráficos |
|:---:|:---:|
| ![Dashboard](docs/screenshots/dashboard.png) | ![Gráficos](docs/screenshots/dashboard-charts.png) |

---

## 🚀 Demo en vivo

Puedes probar la aplicación sin instalar nada:

| | |
|---|---|
| **URL** | `https://TU-SITIO.netlify.app` *(sustituir tras el despliegue)* |
| **Usuario demo** | `demo@finanzaspro.app` |
| **Contraseña** | `Demo1234!` |

> 💡 La cuenta demo incluye datos de ejemplo (cuentas, categorías, movimientos, conciliaciones, presupuestos y metas). Si la cuenta no está poblada, ejecuta el script [`supabase/seed_demo.sql`](supabase/seed_demo.sql) en el SQL Editor de Supabase.

También puedes crear tu propia cuenta desde la pantalla de **Registro** en segundos.

---

## ✨ Características

### Cuentas y movimientos
- **Multi-cuenta**: crea y gestiona varias cuentas bancarias (débito, crédito, ahorro) con saldo inicial y color identificativo.
- **Cuentas compartidas**: invita a otros usuarios por email y comparte cuentas (solo lectura para invitados).
- **Registro de movimientos**: alta rápida de ingresos y gastos con fecha, concepto, importe, categoría y descripción.
- **Detección de duplicados**: evita registrar dos veces el mismo movimiento.
- **Edición inline**: cambia la categoría o la descripción directamente desde la tabla.
- **Editor lateral**: panel deslizante para editar o eliminar movimientos.
- **Conciliación**: vincula un ingreso con un gasto para anularlos (p. ej. reembolsos).

### Importación y exportación
- **Importar CSV**: sube extractos bancarios con detección automática de cabecera y formato.
- **Categorización automática**: predice la categoría a partir del concepto (más de 150 palabras clave en 10 categorías).
- **Reglas inteligentes**: crea reglas por cuenta para categorizar automáticamente futuros movimientos.
- **Exportar CSV**: descarga los movimientos filtrados en un archivo CSV.

### Visualización y análisis
- **Resumen mensual**: tarjetas KPI con ingresos, gastos, balance y categoría top del mes.
- **Gráfico de barras**: tendencia de los últimos movimientos.
- **Gráfico de donut**: distribución de gastos por categoría (clic para filtrar).
- **Filtros avanzados**: por concepto, descripción, categorías (incluir/excluir), tipo, importe y rango de fechas.
- **Filtros rápidos**: últimos 7 días, semana, mes, 3 meses o año.

### Presupuestos y ahorro
- **Apartados de presupuesto**: reparte tu dinero por conceptos con vinculación por categoría.
- **Metas de ahorro**: define un porcentaje de tus ingresos para ahorrar cada mes.

### General
- **Autenticación segura** con Supabase Auth (registro, login, sesión persistente, RLS).
- **Diseño responsive**: adaptable a móvil, tablet y escritorio.
- **Notificaciones toast** para feedback visual.
- **Interfaz moderna** con variables CSS y tipografías DM Sans + Space Grotesk.

---

## 🛠️ Stack tecnológico

| Capa | Tecnología |
|------|------------|
| Framework | [Angular 19](https://angular.dev) (Standalone Components) |
| Lenguaje | TypeScript 5.7 |
| Backend / BBDD | [Supabase](https://supabase.com) (PostgreSQL + Auth + RLS) |
| Gráficos | [Chart.js](https://www.chartjs.org) 4.5 |
| CSV | [PapaParse](https://www.papaparse.com) 5.5 |
| Estilos | CSS puro con variables (`styles.css`) |

---

## 📁 Estructura del proyecto

```
src/
├── app/
│   ├── guards/
│   │   └── auth.guard.ts              # Protección de rutas
│   ├── models/                        # Interfaces de datos
│   │   ├── account.model.ts
│   │   ├── category.model.ts
│   │   ├── movement.model.ts
│   │   ├── apartado.model.ts
│   │   ├── meta-ahorro.model.ts
│   │   ├── conciliacion.model.ts
│   │   └── smart-categorization.model.ts
│   ├── services/                      # Lógica de negocio y acceso a datos
│   │   ├── auth.service.ts
│   │   ├── accounts.service.ts
│   │   ├── categories.service.ts
│   │   ├── movements.service.ts
│   │   ├── category-prediction.service.ts
│   │   ├── smart-categorizations.service.ts
│   │   ├── conciliaciones.service.ts
│   │   ├── apartados.service.ts
│   │   ├── metas-ahorro.service.ts
│   │   └── toast.service.ts
│   ├── components/
│   │   ├── login/                     # Inicio de sesión
│   │   ├── register/                  # Registro
│   │   ├── toast/                     # Notificaciones
│   │   └── dashboard/                 # Panel principal
│   │       ├── account-selector/      # Selector de cuentas
│   │       ├── account-manager/       # CRUD de cuentas
│   │       ├── movement-form/         # Alta rápida de movimientos
│   │       ├── movements-table/       # Tabla de movimientos
│   │       ├── movement-editor/       # Editor lateral
│   │       ├── sidebar-categoria/     # CRUD de categorías
│   │       ├── filter-panel/          # Filtros y búsqueda
│   │       ├── bar-chart/             # Gráfico de barras
│   │       ├── pie-chart/             # Gráfico de donut
│   │       ├── csv-importer/          # Importación CSV
│   │       ├── monthly-summary/       # Resumen mensual (KPI)
│   │       ├── smart-categorizer/     # Reglas de categorización
│   │       ├── budget-view/           # Presupuestos
│   │       └── apartado-manager/      # Apartados y metas
│   ├── app.component.ts
│   ├── app.config.ts
│   └── app.routes.ts
├── environments/
│   ├── environment.ts                 # Configuración de desarrollo
│   └── environment.prod.ts            # Configuración de producción
├── index.html
├── main.ts
└── styles.css                         # Variables y estilos globales
```

---

## 🚀 Empezar a desarrollar

### Requisitos previos

- [Node.js](https://nodejs.org) 18+ y npm
- [Angular CLI](https://angular.dev/tools/cli) 19+
- Una cuenta y proyecto en [Supabase](https://supabase.com)

### 1. Clonar e instalar

```bash
git clone https://github.com/alelozan/FinanzasAngular.git
cd FinanzasAngular
npm install
```

### 2. Configurar Supabase

1. Crea un proyecto en [Supabase](https://supabase.com/dashboard).
2. Copia la **Project URL** y la **Publishable Key** (Settings → API).
3. Actualiza `src/environments/environment.ts`:

```ts
export const environment = {
  production: false,
  supabaseUrl: 'https://TU-PROYECTO.supabase.co',
  supabaseKey: 'TU_PUBLISHABLE_KEY'
};
```

4. Crea las tablas y políticas ejecutando las migraciones en el SQL Editor de Supabase. Los archivos `migration_*.sql` de la raíz contienen cada paso, o puedes crear el esquema con el siguiente bloque:

```sql
-- cuentas
create table cuentas (
  id bigint generated by default as identity primary key,
  nombre text not null,
  tipo text default 'Debito',
  color text default '#0ea5e9',
  saldo_inicial numeric default 0,
  user_id uuid references auth.users(id) on delete cascade,
  created_at timestamptz default now()
);

-- categorias
create table categorias (
  id uuid default gen_random_uuid() primary key,
  nombre text not null,
  tipo text default 'gasto',
  color text default '#0ea5e9',
  user_id uuid references auth.users(id) on delete cascade,
  created_at timestamptz default now()
);

-- movimientos
create table movimientos (
  id uuid default gen_random_uuid() primary key,
  created_at timestamptz default now(),
  fecha date not null,
  concepto text not null,
  importe numeric not null,
  descripcion text,
  categoria_id uuid,
  user_id uuid references auth.users(id) on delete cascade,
  cuenta_id bigint references cuentas(id) on delete cascade
);

-- RLS: cada usuario solo ve sus propios datos
alter table cuentas enable row level security;
alter table categorias enable row level security;
alter table movimientos enable row level security;

create policy "usuarios gestionan sus cuentas" on cuentas
  for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "usuarios gestionan sus categorias" on categorias
  for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "usuarios gestionan sus movimientos" on movimientos
  for all using (user_id = auth.uid()) with check (user_id = auth.uid());
```

> Para activar todas las funcionalidades (cuentas compartidas, conciliaciones, apartados, metas, categorizaciones inteligentes), ejecuta también las migraciones `migration_*.sql` incluidas en el repositorio.

### 3. Arrancar el servidor de desarrollo

```bash
npm start
```

Abre `http://localhost:4200/` y registra una cuenta. Si quieres ver la app con datos de ejemplo, ejecuta [`supabase/seed_demo.sql`](supabase/seed_demo.sql) y entra con `demo@finanzaspro.app` / `Demo1234!`.

---

## 🗄️ Modelo de datos

| Tabla | Descripción |
|-------|-------------|
| `cuentas` | Cuentas bancarias del usuario |
| `categorias` | Categorías de ingresos y gastos |
| `movimientos` | Ingresos y gastos registrados |
| `cuentas_compartidas` | Invitaciones y compartición de cuentas |
| `conciliaciones` | Vínculos ingreso ↔ gasto |
| `apartados` | Apartados de presupuesto |
| `apartado_categoria` | Relación categoría ↔ apartado |
| `metas_ahorro` | Metas de ahorro (porcentaje de ingresos) |
| `categorizaciones_inteligentes` | Reglas de categorización por cuenta |

---

## 📄 Formato CSV soportado

El importador acepta extractos bancarios con cabecera y columnas separadas por punto y coma (`;`):

```
Concepto;Fecha;Importe;Saldo disponible
MERCADONA SUPERMERCADO;02/11/2026;-84,50;1.715,50
GASOLINERA REPSOL;03/11/2026;-60,00;1.655,50
```

- **Fecha**: formato `DD/MM/AAAA`.
- **Importe**: admite separador decimal coma o punto (`-84,50`, `1.800,00`). Positivo = ingreso, negativo = gasto.
- **Categorización automática**: al importar se predice la categoría según el concepto.

Puedes ver un extracto de ejemplo en [`docs/demo/extracto-ejemplo.csv`](docs/demo/extracto-ejemplo.csv).

---

## 🌍 Despliegue

### Netlify

El repositorio incluye `netlify.toml` listo para desplegar:

```bash
npm run build
# El resultado se genera en dist/finanzas-app/browser
```

1. Conecta tu repositorio en [Netlify](https://app.netlify.com).
2. Build command: `npm run build` · Publish directory: `dist/finanzas-app/browser`.
3. Añade un **redirect** SPA (`/* → /index.html`), ya incluido en `netlify.toml`.

También puedes desplegar desde la CLI:

```bash
npm install -g netlify-cli
netlify deploy --prod --dir=dist/finanzas-app/browser
```

> La clave de Supabase incluida es la *publishable key* (pensada para el cliente), por lo que es seguro publicarla. Las reglas de seguridad (RLS) protegen los datos en el servidor.

### GitHub Actions (opcional)

Puedes automatizar el despliegue a Netlify añadiendo un secret `NETLIFY_AUTH_TOKEN` y `NETLIFY_SITE_ID` a tu repositorio.

---

## 🧪 Comandos disponibles

```bash
npm start          # Servidor de desarrollo (ng serve)
npm run build      # Build de producción
npm test           # Tests unitarios (Karma + Jasmine)
ng generate component <nombre>  # Generar un componente
```

---

## 🎨 Sistema de diseño

| Token | Valor | Uso |
|-------|-------|-----|
| `--primary` | `#0ea5e9` (Sky-500) | Acciones y acentos |
| `--success` | `#10b981` (Emerald-500) | Ingresos y confirmaciones |
| `--danger` | `#ef4444` (Red-500) | Gastos y errores |
| `--warning` | `#f59e0b` (Amber-500) | Avisos |
| Background | `#fafbfc` | Fondo general |
| Surface | `#ffffff` | Tarjetas y paneles |
| Border | `#e2e8f0` | Bordes |
| Tipografía | DM Sans + Space Grotesk | Cuerpo + títulos |

---

## 🤝 Contribuir

Las contribuciones son bienvenidas. Abre un *issue* o envía un *pull request* con tus mejoras.

1. Haz un fork del repositorio.
2. Crea una rama (`git checkout -b feature/mi-mejora`).
3. Haz commit de tus cambios.
4. Envía un pull request.

---

## 📄 Licencia

Distribuido bajo la licencia MIT. Consulta el archivo `LICENSE` para más información.
