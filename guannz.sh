#!/bin/bash

echo "🛑 正在停止哪吒探针 nezha-agent 服务..."
systemctl stop nezha-agent 2>/dev/null

echo "🚫 禁用开机启动..."
systemctl disable nezha-agent 2>/dev/null

echo "🧹 删除 systemd 服务文件..."
rm -f /etc/systemd/system/nezha-agent.service

echo "🧽 删除安装目录..."
rm -rf /opt/nezha
rm -rf /etc/nezha-agent  # 兼容旧版本

echo "🗂️ 重新加载 systemd 配置..."
systemctl daemon-reexec
systemctl daemon-reload

echo "✅ 哪吒探针已彻底卸载完成。"
