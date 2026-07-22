# MiniSite Component Reference

## Built-in Components

### navbar
Navigation bar with brand and links.

```json
{
  "comp": "navbar",
  "config": {
    "brand": "MiniSite",
    "items": [
      {"text": "Home", "href": "/"},
      {"text": "About", "href": "/about"}
    ]
  }
}
```

### hero
Hero section with title, subtitle, and CTA button.

```json
{
  "comp": "hero",
  "config": {
    "title": "Welcome",
    "subtitle": "Build amazing sites",
    "buttonText": "Get Started",
    "buttonUrl": "/signup"
  }
}
```

### content
Two-column content section with text and image.

```json
{
  "comp": "content",
  "config": {
    "heading": "About Us",
    "body": "We build great things...",
    "image": "/static/img/about.jpg"
  }
}
```

### text
Simple text block with optional heading.

```json
{
  "comp": "text",
  "config": {
    "heading": "Section Title",
    "paragraphs": ["Paragraph 1", "Paragraph 2"]
  }
}
```

### cards
Grid of cards with images, titles, and descriptions.

```json
{
  "comp": "cards",
  "config": {
    "cards": [
      {
        "title": "Card 1",
        "description": "Description...",
        "image": "/static/img/card1.jpg",
        "link": "/page1"
      }
    ]
  }
}
```

### contact
Contact form.

```json
{
  "comp": "contact",
  "config": {
    "action": "/api/contact"
  }
}
```

### footer
Page footer.

```json
{
  "comp": "footer",
  "config": {
    "text": "© 2026 MiniSite"
  }
}
```

## Custom Components

You can also use raw MiniHTML3 JSON format:

```json
{
  "div": {
    "class": "my-custom-class",
    "text": "Hello World"
  }
}
```
