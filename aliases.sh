# Linux Admin Toolkit aliases

# System update
alias update='sudo apt update && sudo apt upgrade -y'
alias distupdate='sudo apt update && sudo apt dist-upgrade -y'
alias fixapt='sudo apt --fix-broken install'
alias cleanapt='sudo apt autoremove -y && sudo apt autoclean -y'

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias home='cd ~'
alias www='cd /var/www'
alias logsdir='cd /var/log'
alias etc='cd /etc'

# Listing
alias ll='ls -lah --color=auto'
alias la='ls -A --color=auto'
alias l='ls -CF --color=auto'

# System info
alias ram='free -h'
alias cpu='lscpu'
alias disk='df -h'
alias usage='du -sh * 2>/dev/null'
alias health='uptime && free -h && df -h && systemctl --failed'
alias topcpu='ps aux --sort=-%cpu | head -15'
alias topmem='ps aux --sort=-%mem | head -15'

# Network
alias ports='ss -tulpn'
alias listening='ss -tunlp'
alias localip='ip -br a'
alias publicip='curl -s ifconfig.me && echo'
alias routes='ip route'
alias pingg='ping -c 4 google.com'

# Services
alias restart='sudo systemctl restart'
alias start='sudo systemctl start'
alias stop='sudo systemctl stop'
alias status='sudo systemctl status'
alias reload='sudo systemctl reload'
alias failed='systemctl --failed'

# Logs
alias journal='journalctl -xe'
alias authlog='sudo tail -f /var/log/auth.log'
alias syslog='sudo tail -f /var/log/syslog'

# Security
alias ufwstatus='sudo ufw status verbose'
alias f2bstatus='sudo fail2ban-client status'
alias sshfail='sudo grep "Failed password" /var/log/auth.log | tail -50'
alias usersnow='w'
alias logins='last -a | head -30'

# Docker
alias dps='docker ps'
alias dpa='docker ps -a'
alias di='docker images'
alias dlog='docker logs -f'
alias dexec='docker exec -it'
alias dstats='docker stats'
alias dprune='docker system prune -a -f'

# PostgreSQL
alias pgstatus='sudo systemctl status postgresql'
alias pgrestart='sudo systemctl restart postgresql'
alias psqlroot='sudo -u postgres psql'

# Git
alias gs='git status'
alias ga='git add .'
alias gc='git commit -m'
alias gp='git push'
alias gl='git pull'
alias glog='git log --oneline --graph --all --decorate'

# Laravel
alias art='php artisan'
alias clear='php artisan optimize:clear'
alias optimize='php artisan optimize'
alias migrate='php artisan migrate'

mkcd() {
    mkdir -p "$1" && cd "$1"
}

extract() {
    if [ ! -f "$1" ]; then echo "File not found: $1"; return 1; fi
    case "$1" in
        *.tar.bz2) tar xjf "$1" ;;
        *.tar.gz) tar xzf "$1" ;;
        *.bz2) bunzip2 "$1" ;;
        *.rar) unrar x "$1" ;;
        *.gz) gunzip "$1" ;;
        *.tar) tar xf "$1" ;;
        *.tbz2) tar xjf "$1" ;;
        *.tgz) tar xzf "$1" ;;
        *.zip) unzip "$1" ;;
        *.7z) 7z x "$1" ;;
        *) echo "Unknown archive format" ;;
    esac
}
