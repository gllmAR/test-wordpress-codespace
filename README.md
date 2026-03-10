# WordPress on GitHub Codespaces

Clean demo repository to run WordPress in a GitHub Codespace with:

- WordPress (Apache + PHP)
- MySQL
- phpMyAdmin (cPanel-like DB admin UI)
- Docker Compose

## What You Get

- WordPress site on port `8080`
- Admin DB panel on port `8081`
- Placeholder health endpoint for quick verification
- One-command helper scripts in the `scripts/` folder

## Quick Start

1. Open this repository in a new GitHub Codespace.
2. Wait for devcontainer setup to complete.
3. Start the stack:

```bash
./scripts/start.sh
```

4. Open services:

- WordPress: `http://localhost:8080`
- Placeholder check: `http://localhost:8080/health-placeholder.html`
- phpMyAdmin: `http://localhost:8081`

5. If `localhost` does not open in your browser, use the Codespaces forwarded URL from the `Ports` panel:

- WordPress pattern: `https://<codespace-name>-8080.<port-forwarding-domain>`
- phpMyAdmin pattern: `https://<codespace-name>-8081.<port-forwarding-domain>`

## First-Time WordPress Setup

When WordPress asks for DB details, use:

- Database Name: `wordpress`
- Username: `wordpress`
- Password: `wordpress`
- Database Host: `db`
- Table Prefix: `wp_`

## phpMyAdmin Login

- Server: `db`
- Username: `wordpress`
- Password: `wordpress`

## Verify It Works

Run the automated proof script:

```bash
./scripts/prove.sh
```

Success means the endpoint below responds with marker text:

`WORDPRESS_PLACEHOLDER_OK`

Endpoint:

`http://localhost:8080/health-placeholder.html`

## Common Commands

Start services:

```bash
./scripts/start.sh
```

Stop services:

```bash
./scripts/stop.sh
```

Follow logs:

```bash
./scripts/logs.sh
```

Reset everything (containers + volumes + fresh start):

```bash
./scripts/reset.sh
```

## Troubleshooting

### Service unreachable

- Check running containers:

```bash
docker compose ps
```

- Use forwarded URLs from Codespaces `Ports` panel instead of localhost.
- Ensure ports `8080` and `8081` are visible in the `Ports` panel.
- If needed outside current browser session, set port visibility to `Public`.

### Database unhealthy or startup issues

```bash
docker compose logs db --tail=200
```

Then fully reset:

```bash
docker compose down -v
docker compose up -d
```

## Project Files

```text
.
├── .devcontainer/
│   └── devcontainer.json
├── docker-compose.yml
├── placeholder.html
└── scripts/
    ├── logs.sh
    ├── prove.sh
    ├── reset.sh
    ├── start.sh
    └── stop.sh
```