# Zabbix Docker Deployment

## 1. Enter project directory

```bash
cd /opt/zabbix
```

## 2. Validate Compose

```bash
podman-compose config
```

## 3. Build images

```bash
podman-compose build
```

## 4. Start Zabbix

```bash
podman-compose up -d
```

## 5. Check containers

```bash
podman ps -a
```

## 6. Check logs

```bash
podman-compose logs -f
```

Or individually:

```bash
podman logs zabbix-postgres
podman logs zabbix-server
podman logs zabbix-web
```

## 7. Test Zabbix Web

```bash
curl -I http://127.0.0.1:8080
```

Open in browser:

```text
http://SERVER_IP:8080
```

Default login:

```text
Username: Admin
Password: zabbix
```

## 8. Stop

```bash
podman-compose down
```

## 9. Start again

```bash
podman-compose up -d
```

## 10. Update Git repository

```bash
git add -A
git commit -m "Update Zabbix deployment"
git push
```

