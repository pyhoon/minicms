'MiniSite - HTTP Server & Request Router
'jServer-based REST API and static file serving

Sub Class_Globals
    Private srv As Server
    Private adminHandler As AdminHandlerClass
    Private publicHandler As PublicHandlerClass
    Private app As AppClass
End Sub

Public Sub Initialize(parent As AppClass)
    app = parent
    srv.Initialize("srv")
    adminHandler.Initialize(app)
    publicHandler.Initialize(app)
End Sub

Public Sub Start(port As Int)
    'Configure server
    srv.Port = port

    'Static files handler
    srv.AddHandler("/static/*", "StaticHandler", app.Config.Get("static_path"))

    'Public site handlers
    srv.AddHandler("/", "PublicHandler", app)
    srv.AddHandler("/:slug", "PublicHandler", app)

    'Admin API handlers
    srv.AddHandler("/api/pages", "AdminHandler", app)
    srv.AddHandler("/api/pages/:id", "AdminHandler", app)
    srv.AddHandler("/api/components", "AdminHandler", app)
    srv.AddHandler("/api/templates", "AdminHandler", app)
    srv.AddHandler("/api/media", "AdminHandler", app)

    'Admin panel (served as HTML)
    srv.AddHandler("/admin/*", "AdminPanelHandler", app)

    srv.Start
    Log($"MiniSite server listening on port ${port}"$)
End Sub

Public Sub Stop
    If srv.IsRunning Then srv.Stop
End Sub

'Handle static files
Sub StaticHandler_Handle(req As ServletRequest, resp As ServletResponse)
    Dim path As String = req.RequestURI
    Dim filePath As String = File.Combine(app.Config.Get("static_path"), path.Replace("/static/", ""))

    If File.Exists(filePath, "") Then
        resp.SetContentType(GetContentType(filePath))
        resp.WriteString(File.ReadString(filePath, ""))
    Else
        resp.SendError(404, "Not Found")
    End If
End Sub

Private Sub GetContentType(filePath As String) As String
    If filePath.EndsWith(".css") Then Return "text/css"
    If filePath.EndsWith(".js") Then Return "application/javascript"
    If filePath.EndsWith(".png") Then Return "image/png"
    If filePath.EndsWith(".jpg") Or filePath.EndsWith(".jpeg") Then Return "image/jpeg"
    If filePath.EndsWith(".svg") Then Return "image/svg+xml"
    Return "text/plain"
End Sub
