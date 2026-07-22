# MiniSite API Documentation

## Pages

### List Pages
```
GET /api/pages
```

### Get Page
```
GET /api/pages?id={id}
```

### Create Page
```
POST /api/pages
Content-Type: application/json

{
  "title": "My Page",
  "slug": "my-page",
  "layout_json": "{...}"
}
```

### Update Page
```
PUT /api/pages
Content-Type: application/json

{
  "id": 1,
  "title": "Updated Title",
  "slug": "my-page",
  "layout_json": "{...}",
  "css": ""
}
```

### Delete Page
```
DELETE /api/pages?id={id}
```

## Components

### List Components
```
GET /api/components
```

## Templates

### Get Template
```
GET /api/templates?id={id}
```
