#!/bin/bash
set -e

cd ~/zero-to-tech

echo "拉取代码"
git pull

echo "安装前端依赖，构建页面"
npm ci
npm run build

echo "更新后端依赖，重启服务"
backend/.venv/bin/pip install -r backend/requirements.txt
sudo systemctl restart zero-backend

echo "发布完成"

