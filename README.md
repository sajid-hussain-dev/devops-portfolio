# DevOps Beginner Projects

| Folder | What it does | Run |
|---|---|---|
| 01-web-server | Nginx + firewall on Ubuntu | `sudo ./01-web-server/setup.sh` |
| 02-backup-script | Backup with rotation and disk warning | `./02-backup-script/backup.sh <src> <dest>` |
| 03-docker-app | Flask + Redis visit counter | `cd 03-docker-app && docker compose up --build` |
| .github/workflows | Test, build and push image to GHCR | runs on push to main |

Daily backup at 2 AM (`crontab -e`):
`0 2 * * * /full/path/backup.sh /home/me/data /home/me/backups`

```mermaid
flowchart LR
  Push --> Actions --> Test --> Build --> GHCR
  User --> Flask --> Redis
```
