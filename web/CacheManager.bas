B4J=true
Group=Helper
ModulesStructureVersion=1
Type=Class
Version=10.5
@EndOfDesignText@
'MiniCMS - Page & Component Caching
'Wraps MiniHTML3's Cache module with MiniCMS-specific logic
Sub Class_Globals
    Private ctx As Map
End Sub

Public Sub Initialize(context As Map)
    ctx = context
End Sub

Public Sub ExistInCache(key As String) As Boolean
    Return MC.ExistInCache(ctx, key)
End Sub

Public Sub ReadFromCache(key As String) As MiniHtml
    Return MC.ReadFromCache(ctx, key)
End Sub

Public Sub WriteToCache(key As String, value As MiniHtml)
    MC.WriteToCache(ctx, key, value)
End Sub

Public Sub ClearCache(key As String)
    If ctx.ContainsKey(key) Then ctx.Remove(key)
End Sub

Public Sub ClearAllCache
    ctx.Clear
End Sub

'Invalidate cache when page is updated
Public Sub InvalidatePage(slug As String)
    ClearCache("page_" & slug)
End Sub

Public Sub InvalidateAllPages
    'Remove all page_* keys
    Dim keys As List
    keys.Initialize
    For Each k As String In ctx.Keys
        If k.StartsWith("page_") Then keys.Add(k)
    Next
    For Each k As String In keys
        ctx.Remove(k)
    Next
End Sub
