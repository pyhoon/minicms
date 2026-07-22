# MiniCMS

A CMS & Website Builder powered by B4X and MiniHTML3.

## Features
- Visual page builder with component-based architecture
- JSON-driven page definitions
- Bootstrap 5 + HTMX integration
- Page caching for fast serving
- Cross-platform (B4J server, B4A/B4i admin apps)

## 📐 Recommended Architecture
```
┌─────────────────────────────────────────────────────────────┐
│                    CMS Website Builder                      │
├─────────────────────────────────────────────────────────────┤
│  Layer 1: Data (SQLite/JSON files)                          │
│    ├── Pages (id, title, slug, layout_json, css, published) │
│    ├── Components (id, name, type, config_json)             │
│    ├── Templates (id, name, structure_json)                 │
│    └── Media (id, filename, path, metadata)                 │
├─────────────────────────────────────────────────────────────┤
│  Layer 2: Engine (B4J Server - jServer/jetty)               │
│    ├── PageBuilder Class    → MiniHTML3 JSON → HTML         │
│    ├── ComponentFactory     → Reusable UI blocks            │
│    ├── TemplateEngine       → Layout + Content merge        │
│    └── CacheManager         → MC (MiniHtml Cache module)    │
├─────────────────────────────────────────────────────────────┤
│  Layer 3: Admin UI (B4J Desktop or Web)                     │
│    ├── Visual Designer      → Drag-drop component builder   │
│    ├── Page Editor          → JSON tree editor              │
│    ├── Template Manager     → Save/load layout templates    │
│    └── Media Manager        → Upload/manage assets          │
├─────────────────────────────────────────────────────────────┤
│  Layer 4: Public Site (jServer HTTP handlers)               │
│    ├── /{slug}              → Serve rendered pages          │
│    ├── /api/pages           → CRUD API for pages            │
│    ├── /api/components      → CRUD API for components       │
│    └── /static/*            → CSS, images, uploads          │
└─────────────────────────────────────────────────────────────┘
```

## Project Structure
```
MiniCMS/
├── src/                    # Source code
│   ├── Main.bas            # Entry point
│   ├── App.bas              # Application context & config
│   ├── Server.bas           # jServer HTTP handlers
│   ├── Database.bas         # SQLite wrapper
│   ├── PageBuilder.bas      # Core HTML generation engine
│   ├── ComponentFactory.bas # Reusable UI components
│   ├── PageResolver.bas     # JSON to MiniHtml converter
│   ├── CacheManager.bas     # Page caching (MC module)
│   ├── AdminHandler.bas     # Admin API endpoints
│   ├── PublicHandler.bas    # Public site endpoints
│   └── helpers/
│       ├── MH.bas           # MiniHTML Helper (auto-generated)
│       ├── Helper.bas       # Bootstrap/HTMX helpers
│       └── Cache.bas        # MiniHtml cache module
├── data/
│   ├── minicms.db           # SQLite database
│   ├── pages/               # Page JSON backups
│   ├── templates/           # Layout templates
│   └── uploads/             # User uploaded media
├── static/
│   ├── css/                 # Custom stylesheets
│   ├── js/                  # Custom scripts
│   └── img/                 # Static images
├── admin/                   # B4J Admin Desktop App
│   ├── MiniSiteAdmin.b4j
│   ├── AdminMain.b4j
│   └── Files/
│       └── BuilderLayout.bjl
├── mobile/                  # B4A/B4i Admin Apps
│   ├── MiniSiteAdmin.b4a
│   └── MiniSiteAdmin.b4i
└── docs/                    # Documentation
    ├── API.md
    ├── COMPONENTS.md
    └── DEPLOY.md
```

## Quick Start

1. Install MiniHTML3 library in B4X
2. Copy `helpers/MH.bas`, `Helper.bas`, and `Cache.bas` from MiniHTML3
3. Open `MiniCMS.b4j` in B4J IDE
4. Run `Main.bas` to start the server
5. Access admin at `http://localhost:51042/admin`

## License
MIT
