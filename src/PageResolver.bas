B4J=true
Group=Default Group
ModulesStructureVersion=1
Type=Class
Version=10.5
@EndOfDesignText@
'MiniCMS - JSON to MiniHtml Converter
'Resolves component definitions into rendered HTML trees
Sub Class_Globals

End Sub

Public Sub Initialize

End Sub

'Convert a page JSON string into a MiniHtml tree
Public Sub ResolvePage(pageJson As String) As MiniHtml
    'Dim parser As JSONParser
    'parser.Initialize(pageJson)
    'Dim root As Map = parser.NextObject
    Dim root As Map = pageJson.As(JSON).ToMap
	For Each key As String In root.Keys
		root = root.Get(key)
		Exit
	Next

    Dim page As MiniHtml
    page.Initialize("div")
    page.cls("page-wrapper")

    'Process children array
    If root.ContainsKey("children") Then
        Dim children As List = root.Get("children")
        For Each child As Map In children
            Dim comp As MiniHtml = ResolveComponent(child)
            If comp.IsInitialized Then page.add(comp)
        Next
    End If

    Return page
End Sub

'Resolve a single component definition
Public Sub ResolveComponent(config As Map) As MiniHtml
    If config.ContainsKey("comp") = False Then
        'Direct MiniHtml JSON format
        Dim m As MiniHtml
        m.Initialize("")
        Try
            Return m.FromMap(config)
        Catch
            Log("Failed to parse direct MiniHtml JSON: " & LastException.Message)
            Return Null
        End Try
    End If

    Dim compType As String = config.Get("comp")
    Dim compConfig As Map = config.Get("config")

    Select compType
        Case "navbar"
            Return BuildNavbar(compConfig)
        Case "hero"
            Return BuildHero(compConfig)
        Case "content"
            Return BuildContent(compConfig)
        Case "text"
            Return BuildTextBlock(compConfig)
        Case "cards"
            Return BuildCardGrid(compConfig)
        Case "contact"
            Return BuildContactForm(compConfig)
        Case "footer"
            Return BuildFooter(compConfig)
        Case "custom"
            'User-defined component
            Return BuildCustom(compConfig)
        Case Else
            Log("Unknown component type: " & compType)
            Return Null
    End Select
End Sub

'=== COMPONENT BUILDERS ===

Private Sub BuildNavbar(config As Map) As MiniHtml
    Dim brand As String = config.GetDefault("brand", "MiniCMS")
    Dim items As List
    items.Initialize

    If config.ContainsKey("items") Then
        items = config.Get("items")
    End If

    Dim cf As ComponentFactory
    cf.Initialize
    Return cf.Navbar(brand, items)
End Sub

Private Sub BuildHero(config As Map) As MiniHtml
    Dim title As String = config.GetDefault("title", "")
    Dim subtitle As String = config.GetDefault("subtitle", "")
    Dim buttonText As String = config.GetDefault("buttonText", "")
    Dim buttonUrl As String = config.GetDefault("buttonUrl", "")

    Dim cf As ComponentFactory
    cf.Initialize
    Return cf.HeroSection(title, subtitle, buttonText, buttonUrl)
End Sub

Private Sub BuildContent(config As Map) As MiniHtml
    Dim heading As String = config.GetDefault("heading", "")
    Dim body As String = config.GetDefault("body", "")
    Dim image As String = config.GetDefault("image", "")

    Dim cf As ComponentFactory
    cf.Initialize
    Return cf.ContentSection(heading, body, image)
End Sub

Private Sub BuildTextBlock(config As Map) As MiniHtml
    Dim heading As String = config.GetDefault("heading", "")
    Dim paragraphs As List
    paragraphs.Initialize

    If config.ContainsKey("paragraphs") Then
        paragraphs = config.Get("paragraphs")
    Else If config.ContainsKey("text") Then
        paragraphs.Add(config.Get("text"))
    End If

    Dim cf As ComponentFactory
    cf.Initialize
    Return cf.TextBlock(heading, paragraphs)
End Sub

Private Sub BuildCardGrid(config As Map) As MiniHtml
    Dim cards As List
    cards.Initialize

    If config.ContainsKey("cards") Then
        cards = config.Get("cards")
    End If

    Dim cf As ComponentFactory
    cf.Initialize
    Return cf.CardGrid(cards)
End Sub

Private Sub BuildContactForm(config As Map) As MiniHtml
    Dim action As String = config.GetDefault("action", "/api/contact")

    Dim cf As ComponentFactory
    cf.Initialize
    Return cf.ContactForm(action)
End Sub

Private Sub BuildFooter(config As Map) As MiniHtml
    Dim text As String = config.GetDefault("text", "© 2026 MiniCMS")

    Dim cf As ComponentFactory
    cf.Initialize
    Return cf.Footer(text)
End Sub

Private Sub BuildCustom(config As Map) As MiniHtml
    'For user-defined components stored in DB
    If config.ContainsKey("html") Then
        Dim m As MiniHtml
        m.Initialize("")
        Return m.Parse(config.Get("html"))
    End If
    Return Null
End Sub
