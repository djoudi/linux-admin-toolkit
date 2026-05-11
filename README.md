# Linux Admin Toolkit

Professional daily administration toolkit for Ubuntu Server 24.04.

This repository provides a practical collection of Bash scripts, aliases, security checks, monitoring helpers, backup utilities, Docker tools, PostgreSQL tools, and troubleshooting commands for Linux server administrators.

## Target Environment

- Ubuntu Server 24.04 LTS
- Public or private servers
- Web application servers
- Docker hosts
- PostgreSQL servers
- HAProxy / Nginx / Apache environments
- Institutional and production-like infrastructures

## Main Features

- System update and cleanup helpers
- Daily server health checks
- Disk, RAM, CPU, load, and network visibility
- UFW and Fail2Ban status checks
- SSH failed-login inspection
- Docker monitoring and cleanup
- PostgreSQL backup and restore helpers
- Log viewing shortcuts
- Interactive CLI menu
- Professional Bash aliases
- Basic hardening configuration samples

## Repository Structure

```text
linux-admin-toolkit/
├── install.sh
├── toolkit-menu.sh
├── aliases.sh
├── update.sh
├── monitor.sh
├── security.sh
├── backup.sh
├── docker-tools.sh
├── postgres-tools.sh
├── network-tools.sh
├── cleanup.sh
├── logs.sh
│
├── scripts/
│   ├── server-health.sh
│   ├── disk-alert.sh
│   ├── ram-alert.sh
│   ├── backup-postgres.sh
│   ├── docker-cleanup.sh
│   └── ssl-check.sh
│
├── configs/
│   ├── sysctl-hardening.conf
│   ├── sshd-hardening.conf
│   └── fail2ban/jail.local
│
├── monitoring/
│   ├── netdata-install.sh
│   └── prometheus-node-exporter-install.sh
│
├── examples/
│   └── cron-examples.txt
│
└── docs/
    ├── DAILY_ADMIN_CHECKLIST.md
    └── SECURITY_CHECKLIST.md
```

## Quick Installation

```bash
chmod +x install.sh
./install.sh
```

Then reload aliases:

```bash
source ~/.bashrc
```

## Run Toolkit Menu

```bash
./toolkit-menu.sh
```

Or install globally:

```bash
sudo ln -s $(pwd)/toolkit-menu.sh /usr/local/bin/lat
lat
```

## Recommended Usage

Use this toolkit as a base for your own Linux administration repository. Before using it in production, review every script and adapt paths, service names, ports, domains, and backup destinations.

## Important Safety Notes

- Do not run unknown scripts as root without review.
- Always test backup and restore procedures.
- Do not disable password-based SSH login before confirming SSH key access.
- Keep firewall rules minimal and documented.
- Store secrets outside the repository.

## License

MIT License.
