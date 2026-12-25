#!/usr/bin/env bash
# Anhua Tech OneKey Toolbox - original server ops script
# https://anhua28.top | MIT License
set -u
G='\033[32m'; Y='\033[33m'; N='\033[0m'
menu(){ clear; echo -e "${G}安华科技 Anhua Tech 一键工具箱${N}"; echo "1) 系统信息  2) 磁盘/内存  3) Docker安装  4) Nginx安装"; echo "5) SSL证书(acme.sh)  6) BBR状态  7) 备份目录  8) 安全巡检  0) 退出"; read -rp "请选择: " c; case $c in
1) hostnamectl 2>/dev/null||uname -a; uptime;;
2) df -h; free -h;;
3) curl -fsSL https://get.docker.com | sh && systemctl enable --now docker && docker --version;;
4) (apt-get update && apt-get install -y nginx) 2>/dev/null || yum install -y nginx; systemctl enable --now nginx;;
5) read -rp "域名: " d; curl https://get.acme.sh | sh; ~/.acme.sh/acme.sh --issue -d "$d" --nginx;;
6) sysctl net.ipv4.tcp_congestion_control; lsmod|grep bbr||true;;
7) read -rp "目录: " d; tar -czf "/tmp/backup-$(date +%F-%H%M).tar.gz" "$d" && ls -lh /tmp/backup-*.tar.gz|tail -1;;
8) ss -tlnp; lastb 2>/dev/null|head -20; ps aux --sort=-%mem|head;;
0) exit 0;; *) echo "无效";; esac; read -rp "回车返回" _; menu; }
menu
