'MiniSite - Application Context & Configuration
'Shared state and configuration across modules

Sub Process_Globals
    Public ctx As Map
    Public Config As Map
    Public DB As DatabaseClass
    Public Builder As PageBuilderClass
    Public Components As ComponentFactoryClass
    Public Resolver As PageResolverClass
    Public Cache As CacheManagerClass
End Sub

Public Sub Initialize
    ctx.Initialize
    Config.Initialize

    'Default configuration
    Config.Put("server_port", 51042)
    Config.Put("db_path", File.Combine(File.DirApp, "data/minisite.db"))
    Config.Put("static_path", File.Combine(File.DirApp, "static"))
    Config.Put("upload_path", File.Combine(File.DirApp, "data/uploads"))
    Config.Put("cache_enabled", True)
    Config.Put("default_template", "default")
    Config.Put("site_title", "MiniSite")
    Config.Put("bootstrap_cdn", "https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css")
    Config.Put("htmx_cdn", "https://unpkg.com/htmx.org@1.9.10")

    'Initialize subsystems
    DB.Initialize(Config.Get("db_path"))
    Builder.Initialize(DB)
    Components.Initialize
    Resolver.Initialize
    Cache.Initialize(ctx)

    'Store in context
    ctx.Put("config", Config)
    ctx.Put("db", DB)
    ctx.Put("builder", Builder)
    ctx.Put("components", Components)
    ctx.Put("resolver", Resolver)
    ctx.Put("cache", Cache)
End Sub

Public Sub StartServer
    Dim srv As ServerClass
    srv.Initialize(Me)
    srv.Start(Config.Get("server_port"))
    ctx.Put("server", srv)
End Sub
