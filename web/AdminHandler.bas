B4J=true
Group=Handler
ModulesStructureVersion=1
Type=Class
Version=10.5
@EndOfDesignText@
'MiniCMS - Admin API Endpoints
'CRUD operations for pages, components, templates, and media
Sub Class_Globals
	
End Sub

Public Sub Initialize
	
End Sub

Sub Handle (req As ServletRequest, resp As ServletResponse)
    resp.ContentType = "application/json"
    resp.SetHeader("Access-Control-Allow-Origin", "*")

    Dim method As String = req.Method
    Dim path As String = req.RequestURI

    Try
        Select True
            Case path.StartsWith("/api/pages")
                HandlePages(method, req, resp)
            Case path.StartsWith("/api/components")
                HandleComponents(method, req, resp)
            Case path.StartsWith("/api/templates")
                HandleTemplates(method, req, resp)
            Case path.StartsWith("/api/media")
                HandleMedia(method, req, resp)
            Case Else
                resp.SendError(404, "Unknown endpoint")
        End Select
    Catch
        resp.SendError(500, "Server error: " & LastException.Message)
    End Try
End Sub

'=== PAGES API ===

Private Sub HandlePages(method As String, req As ServletRequest, resp As ServletResponse)
    Select method
        Case "GET"
            If req.GetParameter("id") <> "" Then
                'Get single page
                Dim page As Map = Main.DB.GetPageById(req.GetParameter("id"))
                If page <> Null Then
                    resp.Write(MapToJson(page))
                Else
                    resp.SendError(404, "Page not found")
                End If
            Else
                'List all pages
                Dim pages As List = Main.DB.GetAllPages
                resp.Write(ListToJson(pages))
            End If

        Case "POST"
            'Create page
            Dim data As Map = WebApiUtils.RequestData(req)
            Dim id As Int = Main.DB.CreatePage( _
                data.Get("title"), _
                data.Get("slug"), _
                data.Get("layout_json"))
            resp.Write($"{"id": ${id}, "status": "created"}"$)

        Case "PUT"
            'Update page
            Dim data As Map = WebApiUtils.RequestData(req)
            Main.DB.UpdatePage( _
                data.Get("id"), _
                data.Get("title"), _
                data.Get("slug"), _
                data.Get("layout_json"), _
                data.GetDefault("css", ""))
            Main.Cache.InvalidatePage(data.Get("slug"))
            resp.Write($"{"status": "updated"}"$)

        Case "DELETE"
            Dim id As Int = req.GetParameter("id")
            Main.DB.DeletePage(id)
            Main.Cache.InvalidateAllPages
            resp.Write($"{"status": "deleted"}"$)

        Case Else
            resp.SendError(405, "Method not allowed")
    End Select
End Sub

'=== COMPONENTS API ===

Private Sub HandleComponents(method As String, req As ServletRequest, resp As ServletResponse)
    Select method
        Case "GET"
            Dim comps As List = Main.DB.GetAllComponents
            resp.Write(ListToJson(comps))
        Case Else
            resp.SendError(405, "Method not allowed")
    End Select
End Sub

'=== TEMPLATES API ===

Private Sub HandleTemplates(method As String, req As ServletRequest, resp As ServletResponse)
    Select method
        Case "GET"
            If req.GetParameter("id") <> "" Then
                Dim tmpl As Map = Main.DB.GetTemplateById(req.GetParameter("id"))
                resp.Write(MapToJson(tmpl))
            Else
                resp.Write($"[]"$) 'TODO: GetAllTemplates
            End If
        Case Else
            resp.SendError(405, "Method not allowed")
    End Select
End Sub

'=== MEDIA API ===

Private Sub HandleMedia(method As String, req As ServletRequest, resp As ServletResponse)
    resp.SendError(501, "Media upload not yet implemented")
End Sub

'=== JSON HELPERS ===

Private Sub MapToJson(m As Map) As String
    Dim jg As JSONGenerator
    jg.Initialize(m)
    Return jg.ToString
End Sub

Private Sub ListToJson(l As List) As String
    Dim jg As JSONGenerator
    jg.Initialize(l)
    Return jg.ToString
End Sub

'Private Sub JsonToMap(json As String) As Map
'    Dim jp As JSONParser
'    jp.Initialize(json)
'    Return jp.NextObject
'End Sub
