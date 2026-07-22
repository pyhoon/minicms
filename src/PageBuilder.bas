B4J=true
Group=Helper
ModulesStructureVersion=1
Type=Class
Version=10.5
@EndOfDesignText@
'MiniCMS - Core HTML Generation Engine
'Builds complete HTML documents from MiniHtml trees
Sub Class_Globals
    Private DB As Database
    'Private Config As Map
End Sub

Public Sub Initialize
    DB = Main.DB
End Sub

'Build a complete page from database
Public Sub BuildPage (slug As String) As MiniHtml
    Dim cacheKey As String = "page_" & slug

    'Check cache first
    If Main.Config.GetDefault("cache_enabled", False) And Main.Cache.ExistInCache(cacheKey) Then
        Dim cached As MiniHtml = Main.Cache.ReadFromCache(cacheKey)
        Return cached
    End If

    'Fetch page from DB
    Dim page As Map = DB.GetPageBySlug(slug)
    If page = Null Then Return Build404Page

    'Get template
    Dim template As Map = DB.GetTemplateById(page.Get("template_id"))
    If template = Null Then template = DB.GetDefaultTemplate

    'Generate page content from JSON
    Dim resolver As PageResolver = Main.Resolver
    Dim pageContent As MiniHtml = resolver.ResolvePage(page.Get("layout_json"))

    'Wrap in full document
    Dim htmlDoc As MiniHtml = WrapInDocument(page, pageContent, template)
	
    'Parse and cache
    'Dim m As MiniHtml
    'm.Initialize("")
    'Dim fullDoc As MiniHtml = m.Parse(htmlDoc)

    If Main.Config.GetDefault("cache_enabled", False) Then
        'Main.Cache.WriteToCache(cacheKey, fullDoc)
        Main.Cache.WriteToCache(cacheKey, htmlDoc)
    End If
    Return htmlDoc
End Sub

'Wrap page content in full HTML5 document
Private Sub WrapInDocument (page As Map, content As MiniHtml, template As Map) As MiniHtml
    Dim html1 As MiniHtml = MH.Html
    'html1.attr("lang", "en")

    'Head section
    Dim head1 As MiniHtml = MH.Head.up(html1)

    'Meta tags
	MH.Meta.up(head1).attr("http-equiv", "content-type" ).attr("content", "text/html; charset=utf-8")
	MH.Meta.up(head1).attr("name", "viewport").attr("content", "width=device-width, initial-scale=1")
	'MH.Meta.up(head1).attr("name", "description").attr("content", "Created using Pakai framework")
	
    'MH.Meta.up(head1).attr("charset", "utf-8")
    'MH.Meta.up(head1).attr2(CreateMap("name": "viewport", "content": "width=device-width, initial-scale=1"))

    'Page title
    Dim titleText As String = page.Get("title") & " | " & Main.Config.Get("site_title")
    MH.Title.up(head1).text(titleText)

    'Meta description
    If page.ContainsKey("meta_description") And page.Get("meta_description") <> "" Then
        MH.Meta.up(head1).attr2(CreateMap("name": "description", "content": page.Get("meta_description")))
    End If

    'Bootstrap CSS
    'MH.Link.up(head1).attr2(CreateMap("rel": "stylesheet", "href": Main.Config.Get("bootstrap_cdn")))
	head1.cdn2("style", "https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css", _
	"sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB", "anonymous")
	
    'Template CSS
    If template.ContainsKey("css") And template.Get("css") <> "" Then
        Dim style1 As MiniHtml = MH.Style.up(head1)
        style1.text(template.Get("css"))
    End If

    'Page-specific CSS
    If page.ContainsKey("css") And page.Get("css") <> "" Then
        Dim pageStyle As MiniHtml = MH.Style.up(head1)
        pageStyle.text(page.Get("css"))
    End If

    'Body
    Dim body1 As MiniHtml = MH.Body.up(html1)
    'body1.add(content)
	content.up(body1)
	
    'Bootstrap JS
    'MH.Script.up(body1).attr("src", "https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js")
	body1.cdn("script", "https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js")
    'body1.cdn2("script", "https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.min.js", _
	'"sha384-G/EV+4j2dNv+tEPo3++6LCgdCROaejBqfUeNjuKAiuXbjrxilcCdDz6ZAVfHWe1Y", "anonymous")
	
	'HTMX
    'MH.Script.up(body1).attr("src", Main.Config.Get("htmx_cdn"))
	'body1.cdn("script", Main.Config.Get("htmx_cdn"))
	'body1.cdn2("script", "https://cdn.jsdelivr.net/npm/htmx.org@2.0.8/dist/htmx.min.js", _
	'"sha384-/TgkGk7p307TH7EXJDuUlgG3Ce1UVolAOFopFekQkkXihi5u/6OCvVKyz1W+idaz", "anonymous")

    Return html1
End Sub

'Build 404 error page
Public Sub Build404Page As MiniHtml
    Dim html1 As MiniHtml = MH.Html
    Dim head1 As MiniHtml = MH.Head.up(html1)
    MH.Title.up(head1).text("Page Not Found | MiniCMS")
    'MH.Link.up(head1).attr2(CreateMap("rel": "stylesheet", "href": "https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"))
	'head1.cdn("style", "https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css")
	head1.cdn2("style", "https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css", _
	"sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB", "anonymous")
	
    Dim body1 As MiniHtml = MH.Body.up(html1)
    body1.cls("bg-light")

    Dim container As MiniHtml = MH.Container.up(body1)
    container.cls("text-center py-5")

    MH.H1.up(container).text("404").cls("display-1 text-muted")
    MH.P.up(container).text("Page not found.").cls("lead")

    Dim btn As MiniHtml = MH.Anchor.up(container)
    btn.cls("btn btn-primary")
    btn.attr("href", "/")
    btn.text("Go Home")

    Return html1
End Sub

'Build admin panel HTML
Public Sub BuildAdminPage As MiniHtml
    Dim html1 As MiniHtml = MH.Html
    Dim head1 As MiniHtml = MH.Head.up(html1)
    MH.Title.up(head1).text("MiniCMS Admin")
    'MH.Link.up(head1).attr2(CreateMap("rel": "stylesheet", "href": "https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"))
    'MH.Link.up(head1).attr2(CreateMap("rel": "stylesheet", "href": "https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css"))
	head1.cdn2("style", "https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css", _
	"sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB", "anonymous")
	head1.cdn("style", "https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css")

    Dim body1 As MiniHtml = MH.Body.up(html1)

    'Admin navbar
    MH.Navbar("MiniCMS Admin", "lg", "navbar-dark bg-dark").up(body1)

    'Main container
    Dim container As MiniHtml = MH.ContainerFluid.up(body1)
    container.cls("py-4")

    Dim row As MiniHtml = MH.Row.up(container)

    'Sidebar
    Dim sidebar As MiniHtml = MH.Col(3).up(row)
    sidebar.cls("bg-light rounded p-3")

    MH.H5.up(sidebar).text("Menu").cls("mb-3")
    Dim menuList As MiniHtml = MH.Ul.up(sidebar)
    menuList.cls("nav nav-pills flex-column")

    AddMenuItem(menuList, "Pages", "/admin/pages", "bi-file-earmark", True)
    AddMenuItem(menuList, "Components", "/admin/components", "bi-puzzle", False)
    AddMenuItem(menuList, "Templates", "/admin/templates", "bi-layout-text-window", False)
    AddMenuItem(menuList, "Media", "/admin/media", "bi-images", False)
    AddMenuItem(menuList, "Settings", "/admin/settings", "bi-gear", False)

    'Content area
    Dim content As MiniHtml = MH.Col(9).up(row)
    content.cls("ps-4")

    MH.H3.up(content).text("Dashboard")
    MH.P.up(content).text("Welcome to MiniCMS Admin. Select an option from the sidebar.").cls("text-muted")

    'Stats cards
    Dim statsRow As MiniHtml = MH.Row.up(content)
    AddStatCard(statsRow, "Total Pages", "12", "bi-file-earmark", "primary")
    AddStatCard(statsRow, "Published", "8", "bi-check-circle", "success")
    AddStatCard(statsRow, "Components", "24", "bi-puzzle", "info")

    'Scripts
    MH.Script.up(body1).attr("src", "https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js")
    MH.Script.up(body1).attr("src", Main.Config.Get("htmx_cdn"))

    Return html1
End Sub

Private Sub AddMenuItem(parent As MiniHtml, text As String, href As String, icon As String, active As Boolean)
    Dim li As MiniHtml = MH.Li.up(parent)
    li.cls("nav-item")

    Dim a As MiniHtml = MH.Anchor.up(li)
    a.cls("nav-link" & IIf(active, " active", ""))
    a.attr("href", href)
    'a.text(" " & text)

    Dim iconEl As MiniHtml = MH.Icon.up(a)
    iconEl.cls("bi " & icon)
	
	a.text(" " & text)
End Sub

Private Sub AddStatCard(parent As MiniHtml, label As String, value As String, icon As String, color As String)
    Dim col As MiniHtml = MH.Col(4).up(parent)
    Dim card As MiniHtml = MH.Card.up(col)

    Dim body As MiniHtml = MH.CardBody.up(card)
    body.cls("d-flex align-items-center")

    Dim iconDiv As MiniHtml = MH.Div.up(body)
    iconDiv.cls("rounded-circle bg-" & color & " bg-opacity-10 p-3 me-3")
    Dim iconEl As MiniHtml = MH.Icon.up(iconDiv)
    iconEl.cls("bi " & icon & " text-" & color & " fs-4")

    Dim textDiv As MiniHtml = MH.Div.up(body)
    MH.CreateTag("h4").up(textDiv).text(value).cls("mb-0")
    MH.CreateTag("small").up(textDiv).text(label).cls("text-muted")
End Sub
