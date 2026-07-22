B4J=true
Group=Handler
ModulesStructureVersion=1
Type=Class
Version=10.5
@EndOfDesignText@
'Handler class
Sub Class_Globals
	Public App As EndsMeet
End Sub

Public Sub Initialize
	App = Main.App
End Sub

Sub Handle (req As ServletRequest, resp As ServletResponse)
    resp.ContentType = "text/html"
    resp.SetHeader("Cache-Control", "public, max-age=300")

    'Dim slug As String = req.GetParameter("slug")
    'If slug = "" Then slug = "admin"

    'Build and serve the page
    Dim page As MiniHtml = Main.Builder.BuildAdminPage
	
	Dim doc As MiniHtml
	doc.Initialize("doctype")
	doc.Append(page.build)

	App.WriteHtml(resp, doc.ToString)
End Sub