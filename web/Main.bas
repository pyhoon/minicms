'MiniSite - Main Entry Point
'Powered by B4X & MiniHTML3

Sub Process_Globals
    Private fx As JFX
    Private MainForm As Form
    Private Server As ServerClass
End Sub

Sub AppStart (Form1 As Form, Args() As String)
    MainForm = Form1
    MainForm.Title = "MiniSite Server"
    MainForm.RootPane.LoadLayout("MainLayout")
    MainForm.Show

    'Initialize and start the HTTP server
    Server.Initialize
    Server.Start(51042)

    Log("MiniSite server started at http://localhost:51042")
    Log("Admin panel: http://localhost:51042/admin")

    StartMessageLoop
End Sub

Sub MainForm_CloseRequest (EventData As Event)
    Server.Stop
    Log("MiniSite server stopped.")
End Sub
