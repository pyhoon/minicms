B4J=true
Group=Helper
ModulesStructureVersion=1
Type=Class
Version=10.5
@EndOfDesignText@
'MiniCMS - SQLite Database Layer
'Manages pages, components, templates, and media
Sub Class_Globals
    Private sql As SQL
    Private dbPath As String
End Sub

Public Sub Initialize (path As String)
    dbPath = path
    EnsureDataDirectory

    If File.Exists(dbPath, "minicms.db") = False Then
        sql.InitializeSQLite(dbPath, "minicms.db", True)
        CreateTables
    Else
        sql.InitializeSQLite(dbPath, "minicms.db", True)
    End If
End Sub

Private Sub EnsureDataDirectory
    'Dim dir As String = File.GetParent(dbPath)
    If File.Exists(File.DirApp, "data") = False Then
        File.MakeDir(File.DirApp, "data")
    End If
End Sub

Private Sub CreateTables
    'Pages table
    sql.ExecNonQuery($"
CREATE TABLE IF NOT EXISTS pages (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    slug TEXT UNIQUE NOT NULL,
    layout_json TEXT NOT NULL,
    css TEXT DEFAULT '',
    meta_description TEXT DEFAULT '',
    meta_keywords TEXT DEFAULT '',
    template_id INTEGER DEFAULT 1,
    published INTEGER DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
)"$)

    'Components table
    sql.ExecNonQuery($"
CREATE TABLE IF NOT EXISTS components (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    type TEXT NOT NULL,
    config_json TEXT NOT NULL,
    preview_html TEXT DEFAULT '',
    category TEXT DEFAULT 'general',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
)"$)

    'Templates table
    sql.ExecNonQuery($"
CREATE TABLE IF NOT EXISTS templates (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    structure_json TEXT NOT NULL,
    css TEXT DEFAULT '',
    is_default INTEGER DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
)"$)

    'Media table
    sql.ExecNonQuery($"
CREATE TABLE IF NOT EXISTS media (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    filename TEXT NOT NULL,
    original_name TEXT NOT NULL,
    path TEXT NOT NULL,
    mime_type TEXT DEFAULT '',
    size_bytes INTEGER DEFAULT 0,
    uploaded_at DATETIME DEFAULT CURRENT_TIMESTAMP
)"$)

    'Insert default template
    sql.ExecNonQuery2($"
INSERT INTO templates (name, structure_json, is_default) 
VALUES (?, ?, ?)"$, Array As Object("Default", GetDefaultTemplateJson, 1))

    'Insert sample page
    sql.ExecNonQuery2($"
INSERT INTO pages (title, slug, layout_json, published) 
VALUES (?, ?, ?, ?)"$, Array As Object("Welcome", "home", GetSamplePageJson, 1))
End Sub

'Page CRUD
Public Sub GetPageBySlug(slug As String) As Map
    Dim rs As ResultSet = sql.ExecQuery2("SELECT * FROM pages WHERE slug = ? AND published = 1", Array As String(slug))
    If rs.NextRow = False Then Return Null

    Dim page As Map
    page.Initialize
    page.Put("id", rs.GetInt("id"))
    page.Put("title", rs.GetString("title"))
    page.Put("slug", rs.GetString("slug"))
    page.Put("layout_json", rs.GetString("layout_json"))
    page.Put("css", rs.GetString("css"))
    page.Put("meta_description", rs.GetString("meta_description"))
    page.Put("template_id", rs.GetInt("template_id"))
    rs.Close
    Return page
End Sub

Public Sub GetPageById(id As Int) As Map
    Dim rs As ResultSet = sql.ExecQuery2("SELECT * FROM pages WHERE id = ?", Array As String(id))
    If rs.NextRow = False Then Return Null

    Dim page As Map
    page.Initialize
    page.Put("id", rs.GetInt("id"))
    page.Put("title", rs.GetString("title"))
    page.Put("slug", rs.GetString("slug"))
    page.Put("layout_json", rs.GetString("layout_json"))
    page.Put("css", rs.GetString("css"))
    page.Put("published", rs.GetInt("published"))
    rs.Close
    Return page
End Sub

Public Sub GetAllPages As List
    Dim pages As List
    pages.Initialize
    Dim rs As ResultSet = sql.ExecQuery("SELECT id, title, slug, published, updated_at FROM pages ORDER BY updated_at DESC")
    Do While rs.NextRow
        Dim page As Map
        page.Initialize
        page.Put("id", rs.GetInt("id"))
        page.Put("title", rs.GetString("title"))
        page.Put("slug", rs.GetString("slug"))
        page.Put("published", rs.GetInt("published"))
        page.Put("updated_at", rs.GetString("updated_at"))
        pages.Add(page)
    Loop
    rs.Close
    Return pages
End Sub

Public Sub CreatePage(title As String, slug As String, layoutJson As String) As Int
    sql.ExecNonQuery2($"INSERT INTO pages (title, slug, layout_json) VALUES (?, ?, ?)"$, Array As Object(title, slug, layoutJson))
    Return 1 'sql.LastInsertId
End Sub

Public Sub UpdatePage(id As Int, title As String, slug As String, layoutJson As String, css As String) 
    sql.ExecNonQuery2($"
UPDATE pages SET title=?, slug=?, layout_json=?, css=?, updated_at=CURRENT_TIMESTAMP 
WHERE id=?"$, Array As Object(title, slug, layoutJson, css, id))
End Sub

Public Sub DeletePage(id As Int)
    sql.ExecNonQuery2("DELETE FROM pages WHERE id = ?", Array As Object(id))
End Sub

Public Sub SetPagePublished(id As Int, published As Boolean)
    sql.ExecNonQuery2("UPDATE pages SET published = ? WHERE id = ?", Array As Object(IIf(published, 1, 0), id))
End Sub

'Template methods
Public Sub GetTemplateById(id As Int) As Map
    Dim rs As ResultSet = sql.ExecQuery2("SELECT * FROM templates WHERE id = ?", Array As String(id))
    If rs.NextRow = False Then Return Null

    Dim tmpl As Map
    tmpl.Initialize
    tmpl.Put("id", rs.GetInt("id"))
    tmpl.Put("name", rs.GetString("name"))
    tmpl.Put("structure_json", rs.GetString("structure_json"))
    tmpl.Put("css", rs.GetString("css"))
    rs.Close
    Return tmpl
End Sub

Public Sub GetDefaultTemplate As Map
    Dim rs As ResultSet = sql.ExecQuery("SELECT * FROM templates WHERE is_default = 1 LIMIT 1")
    If rs.NextRow = False Then Return Null

    Dim tmpl As Map
    tmpl.Initialize
    tmpl.Put("id", rs.GetInt("id"))
    tmpl.Put("name", rs.GetString("name"))
    tmpl.Put("structure_json", rs.GetString("structure_json"))
    tmpl.Put("css", rs.GetString("css"))
    rs.Close
    Return tmpl
End Sub

'Component methods
Public Sub GetAllComponents As List
    Dim comps As List
    comps.Initialize
    Dim rs As ResultSet = sql.ExecQuery("SELECT * FROM components ORDER BY category, name")
    Do While rs.NextRow
        Dim comp As Map
        comp.Initialize
        comp.Put("id", rs.GetInt("id"))
        comp.Put("name", rs.GetString("name"))
        comp.Put("type", rs.GetString("type"))
        comp.Put("category", rs.GetString("category"))
        comp.Put("config_json", rs.GetString("config_json"))
        comps.Add(comp)
    Loop
    rs.Close
    Return comps
End Sub

Public Sub Close
    If sql.IsInitialized Then sql.Close
End Sub

'JSON helpers
Private Sub GetDefaultTemplateJson As String
    Return $"{"div":{"class":"page-wrapper","children":[]}}"$
End Sub

Private Sub GetSamplePageJson As String
    Return $"{
  "div": {
    "class": "page-wrapper",
    "children": [
      {
        "comp": "navbar",
        "config": {
          "brand": "MiniCMS",
          "items": [
            {"text": "Home", "href": "/"},
            {"text": "About", "href": "/about"}
          ]
        }
      },
      {
        "comp": "hero",
        "config": {
          "title": "Welcome to MiniCMS",
          "subtitle": "Build beautiful websites with B4X",
          "buttonText": "Get Started",
          "buttonUrl": "/admin"
        }
      },
      {
        "comp": "content",
        "config": {
          "heading": "About MiniCMS",
          "body": "MiniCMS is a lightweight CMS built with B4X and MiniHTML3. Create stunning pages with reusable components.",
          "image": "/static/img/logo.png"
        }
      },
      {
        "comp": "footer",
        "config": {
          "text": "© 2026 MiniCMS. Built with B4X."
        }
      }
    ]
  }
}"$
End Sub
