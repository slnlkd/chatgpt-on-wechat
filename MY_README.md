# 微信AI机器人 - DeepSeek公众号版

基于 [chatgpt-on-wechat](https://github.com/zhayujie/chatgpt-on-wechat) 项目的个人配置版本。

## ✨ 特色配置

- 🤖 **DeepSeek-Chat** - 超高性价比AI模型（¥0.3/月）
- 📱 **微信公众号** - 官方接口，无封号风险
- ⏰ **定时提醒** - 支持一次性和重复提醒
- 📨 **消息转发** - 钉钉、邮件、Webhook
- 📚 **完整文档** - 详细配置教程

## 🚀 快速开始

### 1. 克隆项目

```bash
git clone [你的仓库地址]
cd chatgpt-on-wechat
```

### 2. 安装依赖

```bash
pip install -r requirements.txt
pip install wechatpy
```

### 3. 配置参数

复制配置模板：
```bash
cp config.json.example config.json
```

编辑 `config.json`，填入：
- DeepSeek API Key
- 微信公众号参数（Token、AppID、AppSecret）

### 4. 启动服务

```bash
python app.py
```

## 📚 文档导航

| 文档 | 说明 |
|------|------|
| [微信公众号配置指南.md](微信公众号配置指南.md) | 公众号详细配置教程 ⭐⭐⭐ |
| [公众号快速配置.txt](公众号快速配置.txt) | 快速参考卡片 |
| [DeepSeek配置指南.md](DeepSeek配置指南.md) | DeepSeek模型说明 |
| [完整功能指南.md](完整功能指南.md) | 功能详细教程 |
| [模型配置示例.md](模型配置示例.md) | 多模型切换 |
| [配置状态.md](配置状态.md) | 配置进度跟踪 |

## 💡 核心功能

### AI对话
- 私聊直接对话
- 群聊 @bot 触发
- 上下文记忆
- 清除记忆：`#清除记忆`

### 定时提醒
```
提醒 明天9点 开会
每天8点提醒我 吃早餐
#提醒列表
#删除提醒 1
```

### 消息转发
```
#转发规则
#转发添加 紧急 dingtalk
#测试通知 dingtalk
```

## ⚙️ 配置说明

### DeepSeek配置

```json
{
  "model": "deepseek-chat",
  "open_ai_api_base": "https://api.deepseek.com",
  "open_ai_api_key": "你的DeepSeek密钥"
}
```

**获取密钥**：https://platform.deepseek.com/

### 微信公众号配置

```json
{
  "channel_type": "wechatmp",
  "wechatmp_token": "你设置的Token",
  "wechatmp_app_id": "你的AppID",
  "wechatmp_app_secret": "你的AppSecret"
}
```

**注册公众号**：https://mp.weixin.qq.com/

## 💰 成本估算

| 项目 | 费用 |
|------|------|
| 微信公众号 | 免费 |
| DeepSeek API | ¥0.3/月 |
| 云服务器 | ¥10-30/月 |
| **总计** | **¥10-30/月** |

## 🔌 插件功能

已配置插件：
- **Reminder** - 定时提醒
- **Forwarder** - 消息转发
- **godcmd** - 管理命令

## 📋 部署方式

### 云服务器部署

```bash
# 克隆项目
git clone [你的仓库]
cd chatgpt-on-wechat

# 安装依赖
pip3 install -r requirements.txt
pip3 install wechatpy

# 配置并启动
cp config.json.example config.json
nano config.json  # 填入配置
python3 app.py

# 端口转发
sudo iptables -t nat -A PREROUTING -p tcp --dport 80 -j REDIRECT --to-port 8080
```

### 后台运行

```bash
# 使用 screen
screen -S wechatbot
python3 app.py
# Ctrl+A+D 退出

# 或使用 nohup
nohup python3 app.py > app.log 2>&1 &
```

## ⚠️ 重要提醒

1. **配置文件**：`config.json` 包含敏感信息，已被 `.gitignore` 排除
2. **API密钥**：妥善保管，不要公开
3. **公众号**：个人订阅号有5秒回复限制
4. **成本**：DeepSeek极低成本，放心使用

## 🔗 相关链接

- [原项目 chatgpt-on-wechat](https://github.com/zhayujie/chatgpt-on-wechat)
- [DeepSeek开放平台](https://platform.deepseek.com/)
- [微信公众平台](https://mp.weixin.qq.com/)

## 📄 许可证

基于原项目的 MIT 许可证

## 🆘 获取帮助

- 查看详细文档：`微信公众号配置指南.md`
- 常见问题：各文档FAQ部分
- 原项目Issues：https://github.com/zhayujie/chatgpt-on-wechat/issues

---

**享受AI对话的便利！** 🎉
