# Linux Server Security Checklist

## SSH

- Disable root login.
- Prefer SSH keys over passwords.
- Use a non-default SSH port when suitable.
- Restrict allowed users.

## Firewall

- Enable UFW.
- Allow only required ports.
- Review rules regularly.

## Updates

- Keep packages updated.
- Enable unattended security updates where appropriate.

## Intrusion Prevention

- Install Fail2Ban or CrowdSec.
- Monitor authentication logs.

## Auditing

- Run Lynis periodically.
- Review open ports.
- Review systemd failed services.

## Backup Security

- Encrypt sensitive backups.
- Store backups outside the server.
- Test restoration.
