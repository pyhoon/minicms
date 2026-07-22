B4J=true
Group=Helper
ModulesStructureVersion=1
Type=Class
Version=10.5
@EndOfDesignText@
'MiniCMS - Reusable UI Components
'Pre-built page blocks using MiniHTML3 helpers
Sub Class_Globals

End Sub

Public Sub Initialize

End Sub

'=== NAVIGATION COMPONENTS ===

Public Sub Navbar(brand As String, items As List) As MiniHtml
    Dim nav As MiniHtml = MH.Nav
    nav.cls("navbar navbar-expand-lg navbar-light bg-light")

    Dim Container1 As MiniHtml = MH.Container.up(nav)

    Dim brandLink As MiniHtml = MH.Anchor.up(Container1)
    brandLink.cls("navbar-brand")
    brandLink.attr("href", "/")
    brandLink.text(brand)

    Dim toggle As MiniHtml = MH.Button.up(Container1)
    toggle.cls("navbar-toggler")
    toggle.attr("type", "button")
    toggle.attr("data-bs-toggle", "collapse")
    toggle.attr("data-bs-target", "#navbarNav")

    Dim collapse As MiniHtml = MH.Div.up(Container1)
    collapse.cls("collapse navbar-collapse")
    collapse.attr("id", "navbarNav")

    Dim ul As MiniHtml = MH.Ul.up(collapse)
    ul.cls("navbar-nav ms-auto")

    For Each item As Map In items
        Dim li As MiniHtml = MH.Li.up(ul)
        li.cls("nav-item")

        Dim a As MiniHtml = MH.Anchor.up(li)
        a.cls("nav-link")
        a.attr("href", item.Get("href"))
        a.text(item.Get("text"))
    Next

    Return nav
End Sub

'=== HERO COMPONENTS ===

Public Sub HeroSection(title As String, subtitle As String, buttonText As String, buttonUrl As String) As MiniHtml
    Dim section As MiniHtml = MH.Div
    section.cls("bg-primary text-white py-5 mb-5")

    Dim Container1 As MiniHtml = MH.Container.up(section)

    Dim row As MiniHtml = MH.Row.up(Container1)
    Dim col As MiniHtml = MH.Col(12).up(row)
    col.cls("text-center py-4")

    MH.H1.up(col).text(title).cls("display-4 fw-bold mb-3")
    MH.P.up(col).text(subtitle).cls("lead mb-4")

    If buttonText <> "" And buttonUrl <> "" Then
        Dim btn As MiniHtml = MH.Anchor.up(col)
        btn.cls("btn btn-light btn-lg")
        btn.attr("href", buttonUrl)
        btn.text(buttonText)
    End If

    Return section
End Sub

'=== CONTENT COMPONENTS ===

Public Sub ContentSection(heading As String, bodyText As String, imageUrl As String) As MiniHtml
    Dim section As MiniHtml = MH.Div
    section.cls("py-5 mb-5")

    Dim Container1 As MiniHtml = MH.Container.up(section)
    Dim row As MiniHtml = MH.Row.up(Container1)
    row.cls("align-items-center")

    'Text column
    Dim colText As MiniHtml = MH.Col(6).up(row)
    MH.H2.up(colText).text(heading).cls("mb-3")
    MH.P.up(colText).text(bodyText).cls("lead")

    'Image column
    If imageUrl <> "" Then
        Dim colImg As MiniHtml = MH.Col(6).up(row)
        Dim img As MiniHtml = MH.Img.up(colImg)
        img.cls("img-fluid rounded shadow")
        img.attr("src", imageUrl)
        img.attr("alt", heading)
    End If

    Return section
End Sub

Public Sub TextBlock(heading As String, paragraphs As List) As MiniHtml
    Dim section As MiniHtml = MH.Div
    section.cls("py-4")

    Dim Container1 As MiniHtml = MH.Container.up(section)

    If heading <> "" Then
        MH.H2.up(Container1).text(heading).cls("mb-4")
    End If

    For Each para As String In paragraphs
        MH.P.up(Container1).text(para).cls("lead")
    Next

    Return section
End Sub

'=== CARD COMPONENTS ===

Public Sub CardGrid(cards As List) As MiniHtml
    Dim section As MiniHtml = MH.Div
    section.cls("py-5 mb-5")

    Dim Container1 As MiniHtml = MH.Container.up(section)
    Dim row As MiniHtml = MH.Row.up(Container1)

    For Each cardMap As Map In cards
        Dim col As MiniHtml = MH.Col(4).up(row)
        col.cls("mb-4")

        Dim card As MiniHtml = MH.Card.up(col)

        If cardMap.ContainsKey("image") Then
            Dim img As MiniHtml = MH.Img.up(card)
            img.cls("card-img-top")
            img.attr("src", cardMap.Get("image"))
            img.attr("alt", cardMap.GetDefault("title", ""))
        End If

        Dim body As MiniHtml = MH.CardBody.up(card)
        MH.CardTitle.up(body).text(cardMap.GetDefault("title", ""))
        MH.CardText.up(body).text(cardMap.GetDefault("description", ""))

        If cardMap.ContainsKey("link") Then
            Dim btn As MiniHtml = MH.Anchor.up(body)
            btn.cls("btn btn-primary")
            btn.attr("href", cardMap.Get("link"))
            btn.text("Learn More")
        End If
    Next

    Return section
End Sub

'=== FORM COMPONENTS ===

Public Sub ContactForm(actionUrl As String) As MiniHtml
    Dim section As MiniHtml = MH.Div
    section.cls("py-5 mb-5")

    Dim Container1 As MiniHtml = MH.Container.up(section)

    Dim row As MiniHtml = MH.Row.up(Container1)
    Dim col As MiniHtml = MH.Col(8).up(row)
    col.cls("mx-auto")

    MH.H2.up(col).text("Contact Us").cls("mb-4 text-center")

    Dim form As MiniHtml = MH.Form.up(col)
    form.attr("action", actionUrl)
    form.attr("method", "POST")

    'Name
    Dim fg1 As MiniHtml = MH.FormGroup.up(form)
    fg1.cls("mb-3")
    MH.TextLabel("Name", "form-label", "name").up(fg1)
    MH.InputText("name", "name", "", "Your name").up(fg1)

    'Email
    Dim fg2 As MiniHtml = MH.FormGroup.up(form)
    fg2.cls("mb-3")
    MH.TextLabel("Email", "form-label", "email").up(fg2)
    MH.InputEmail("email", "email", "", "your@email.com").up(fg2)

    'Message
    Dim fg3 As MiniHtml = MH.FormGroup.up(form)
    fg3.cls("mb-3")
    MH.TextLabel("Message", "form-label", "message").up(fg3)
    MH.TextareaInput("message", "message", "", 5, "Your message...").up(fg3)

    'Submit
    MH.ButtonSubmit("Send Message", "btn btn-primary w-100").up(form)

    Return section
End Sub

'=== FOOTER COMPONENT ===

Public Sub Footer(text As String) As MiniHtml
    Dim Footer1 As MiniHtml = MH.Footer
    Footer1.cls("bg-dark text-white py-4 mt-auto")

    Dim Container1 As MiniHtml = MH.Container.up(Footer1)

    Dim row As MiniHtml = MH.Row.up(Container1)
    Dim col As MiniHtml = MH.Col(12).up(row)
    col.cls("text-center")

    MH.P.up(col).text(text).cls("mb-0")

    Return Footer1
End Sub

'=== UTILITY ===

Public Sub Container(content As MiniHtml) As MiniHtml
    Dim Container1 As MiniHtml = MH.Container
    Container1.add(content)
    Return Container1
End Sub

Public Sub Alert(message As String, status As String) As MiniHtml
    Dim Alert1 As MiniHtml = MH.Div
    Alert1.cls("alert alert-" & status & " alert-dismissible fade show")
    Alert1.attr("role", "alert")
    Alert1.text(message)

    Dim btn As MiniHtml = MH.Button.up(Alert1)
    btn.cls("btn-close")
    btn.attr("data-bs-dismiss", "alert")
    btn.attr("aria-label", "Close")

    Return Alert1
End Sub
