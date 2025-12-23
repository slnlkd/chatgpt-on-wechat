@echo off
chcp 65001
echo ========================================
echo 微信AI机器人启动中...
echo ========================================
echo.
echo 当前模式: 微信公众号
echo.
echo 请确保已配置：
echo 1. DeepSeek API Key
echo 2. 公众号参数（Token, AppID, AppSecret）
echo.
echo 配置文件: config.json
echo 详细文档: 微信公众号配置指南.md
echo.
echo ========================================
echo.
python app.py
pause
