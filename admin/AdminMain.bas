B4J=true
Group=Forms
ModulesStructureVersion=1
Type=Class
Version=10.5
@EndOfDesignText@
'MiniSite Admin - Desktop Visual Builder
'B4J JavaFX application for managing pages and components
Sub Class_Globals
    Private fx As JFX
    Private frm As Form
    Private tvPages As TreeView
	Private tvComponents As TreeView
    Private txtJson As TextArea
    Private wbPreview As WebView
    Private btnSave As Button
    Private btnPreview As Button
    Private btnPublish As Button
    Private currentPageId As Int = -1
End Sub

Public Sub Initialize (form1 As Form)
    frm = form1
End Sub

Public Sub Show
    frm.Title = "MiniSite Admin - CMS Visual Builder"
    frm.RootPane.LoadLayout("BuilderLayout")
    frm.Show

    LoadPages
	
	' Populate component palette
    LoadComponentPalette
    
    ' Setup drag-drop
    SetupDragDrop
End Sub

Private Sub LoadPages
    'TODO: Fetch from API
    Dim root As TreeItem = tvPages.Root
    root.Text = "Pages"

    'Sample pages
    Dim home As TreeItem
    home.Initialize("home", "Home (home)")
    root.Children.Add(home)

    Dim about As TreeItem
    about.Initialize("about", "About (about)")
    root.Children.Add(about)
End Sub

Private Sub LoadComponentPalette
    ' Add component types to TreeView
    Dim root As TreeItem = tvComponents.Root
    
    Dim layout As TreeItem
    layout.Initialize("Layout", "Layout")
    layout.Children.Add(CreateTreeItem("Container"))
    layout.Children.Add(CreateTreeItem("Row"))
    layout.Children.Add(CreateTreeItem("Column"))
    root.Children.Add(layout)
    
    Dim content As TreeItem
    content.Initialize("Content", "Content")
    content.Children.Add(CreateTreeItem("Hero"))
    content.Children.Add(CreateTreeItem("Text Block"))
    content.Children.Add(CreateTreeItem("Image"))
    content.Children.Add(CreateTreeItem("Card Grid"))
    root.Children.Add(content)
    
    Dim forms As TreeItem
    forms.Initialize("Forms", "Forms")
    forms.Children.Add(CreateTreeItem("Contact Form"))
    forms.Children.Add(CreateTreeItem("Login Form"))
    root.Children.Add(forms)
End Sub

Private Sub btnPreview_Click
    ' Generate preview from current JSON
    Dim json As String = txtJson.Text
    Dim resolver As PageResolver
    resolver.Initialize
    Dim page As MiniHtml = resolver.ResolvePage(json)
    
    ' Render to WebView or save to temp file
    Dim html As String = page.build
    ' ... show in WebView
	wbPreview.LoadHtml(html)
End Sub

Private Sub btnSave_Click
    'Save page JSON to server
    Dim json As String = txtJson.Text
    'POST to /api/pages
End Sub

Private Sub btnPublish_Click
    'Toggle published status
    'PUT to /api/pages with published=true
End Sub

Private Sub tvPages_SelectedItemChanged(SelectedItem As Object)
    'Load page JSON into editor
    'txtJson.Text = FetchPageJson(...)
End Sub

Private Sub CreateTreeItem (EventName As String) As TreeItem
    Dim b As TreeItem
    b.Initialize(EventName, EventName)
	Return b
End Sub

Private Sub SetupDragDrop
	
End Sub