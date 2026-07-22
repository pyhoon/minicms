# MiniSite Deployment Guide

## Local Development

1. Install B4J and MiniHTML3 library
2. Open `MiniSite.b4j` in B4J IDE
3. Run project
4. Visit `http://localhost:51042`

## Production Deployment

### Windows Server
1. Build executable: Tools > Build Standalone Application
2. Copy `data/`, `static/`, and executable to server
3. Run `MiniSite.exe`
4. Configure firewall for port 51042

### Linux Server
1. Compile jar in B4J
2. Package jar using B4JPackager11
3. Run using nohup command

## Reverse Proxy (Nginx)

```nginx
server {
    listen 80;
    server_name yourdomain.com;

    location / {
        proxy_pass http://localhost:51042;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

## Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| MINISITE_PORT | Server port | 51042 |
| MINISITE_DB | Database path | data/minicms.db |
| MINISITE_CACHE | Enable caching | true |
