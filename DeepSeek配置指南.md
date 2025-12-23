# DeepSeek 配置指南

## 🎯 为什么选择 DeepSeek？

### 优势对比

| 特性 | DeepSeek | Claude | GPT-4 |
|------|----------|--------|-------|
| **价格** | ¥1/百万tokens (输入) | $3/百万tokens | $10/百万tokens |
| **速度** | 超快 ⚡ | 快 | 中等 |
| **中文能力** | 优秀 🇨🇳 | 优秀 | 良好 |
| **推理能力** | DeepSeek-R1 极强 🧠 | 强 | 强 |
| **API稳定性** | 国内直连稳定 | 需要代理 | 需要代理 |
| **免费额度** | 有免费试用 | 新用户$5 | 需要付费 |

### DeepSeek 模型选择

#### 1. **deepseek-chat (DeepSeek-V3)** - 推荐日常使用
- 💰 **极致性价比**：输入 ¥1/百万tokens，输出 ¥2/百万tokens
- ⚡ **速度超快**：响应速度是GPT-4的2-3倍
- 🎯 **通用对话**：适合日常问答、文本生成、代码辅助
- 🌟 **推荐场景**：聊天、工作助手、内容创作

#### 2. **deepseek-reasoner (DeepSeek-R1)** - 复杂推理
- 🧠 **超强推理**：可媲美 OpenAI o1，适合数学、逻辑推理
- 💰 **价格稍高**：输入 ¥4/百万tokens，输出 ¥16/百万tokens
- 🤔 **深度思考**：会显示完整的思考过程
- 🌟 **推荐场景**：复杂问题、数学题、逻辑推理、编程难题

---

## 🔑 获取 DeepSeek API Key

### 步骤一：注册账号

1. 访问 [DeepSeek 开放平台](https://platform.deepseek.com/)
2. 点击右上角 **注册/登录**
3. 支持以下方式：
   - 手机号注册（国内可用）
   - 邮箱注册
   - GitHub 登录

### 步骤二：实名认证（可选）

- 新用户有免费额度可直接使用
- 充值需要实名认证
- 支持支付宝、微信支付

### 步骤三：创建 API Key

1. 登录后进入 [API Keys 页面](https://platform.deepseek.com/api_keys)
2. 点击 **创建 API Key**
3. 设置 Key 名称（如：微信机器人）
4. 复制生成的 API Key（格式：sk-xxx...）
5. **妥善保管**，离开页面后无法再次查看

### 步骤四：充值（可选）

1. 进入 [充值页面](https://platform.deepseek.com/top_up)
2. 最低充值 ¥10
3. 支持支付宝、微信支付
4. 到账即时，无需等待

💡 **新用户福利**：注册即赠送免费额度，够测试使用！

---

## ⚙️ 配置机器人

### 修改 config.json

编辑 `C:\Users\LKD\Documents\wechat-bot\chatgpt-on-wechat\config.json`：

```json
{
  "channel_type": "wx",
  "model": "deepseek-chat",
  "bot_type": "chatGPT",
  "open_ai_api_base": "https://api.deepseek.com",
  "open_ai_api_key": "sk-你的DeepSeek密钥",
  "proxy": "",
  "conversation_max_tokens": 4000,
  "temperature": 0.7
}
```

### 配置项说明

| 配置项 | 值 | 说明 |
|--------|-----|------|
| `model` | `deepseek-chat` 或 `deepseek-reasoner` | 选择模型 |
| `bot_type` | `chatGPT` | 使用OpenAI兼容接口 |
| `open_ai_api_base` | `https://api.deepseek.com` | DeepSeek API地址 |
| `open_ai_api_key` | `sk-xxx...` | 你的API密钥 |
| `proxy` | `""` | 国内直连无需代理 |

---

## 🔄 模型切换

### 切换到 DeepSeek-Chat (V3) - 日常使用

```json
{
  "model": "deepseek-chat",
  "conversation_max_tokens": 4000
}
```

**适用场景**：
- ✅ 日常聊天
- ✅ 工作咨询
- ✅ 代码辅助
- ✅ 内容创作
- ✅ 翻译总结

### 切换到 DeepSeek-Reasoner (R1) - 深度思考

```json
{
  "model": "deepseek-reasoner",
  "conversation_max_tokens": 8000
}
```

**适用场景**：
- ✅ 数学题求解
- ✅ 逻辑推理
- ✅ 复杂编程问题
- ✅ 算法设计
- ✅ 科研辅助

### 对比示例

**DeepSeek-Chat** 回答：
```
用户：1+1等于几？
机器人：1+1等于2。
```

**DeepSeek-Reasoner** 回答：
```
用户：1+1等于几？
机器人：[思考过程]
让我分析这个问题...
1. 这是一个基础的加法运算
2. 根据算术定义，1+1=2
3. 验证：两个单位相加等于两个单位

[最终答案]
1+1等于2。
```

---

## 💰 成本估算

### DeepSeek-Chat (V3) 费用

**输入**：¥1/百万tokens（约75万汉字）
**输出**：¥2/百万tokens（约75万汉字）

**实际使用成本**：
- 📱 **日常聊天**：每天100条消息 ≈ ¥0.01/天 ≈ ¥0.3/月
- 💼 **工作助手**：每天500条消息 ≈ ¥0.05/天 ≈ ¥1.5/月
- 👥 **多群使用**：每天2000条消息 ≈ ¥0.2/天 ≈ ¥6/月

**对比 Claude**：
- Claude 3.5 Sonnet：$3/百万tokens（约 ¥21）
- **DeepSeek 便宜 20 倍！**

### DeepSeek-Reasoner (R1) 费用

**输入**：¥4/百万tokens
**输出**：¥16/百万tokens

**推荐使用策略**：
- 日常对话用 `deepseek-chat`
- 遇到难题切换到 `deepseek-reasoner`

---

## 🚀 启动机器人

### 1. 填入 API Key

编辑 `config.json`，将 `YOUR_DEEPSEEK_API_KEY_HERE` 替换为你的密钥：

```json
{
  "open_ai_api_key": "sk-xxxxxxxxxxxxxxxxxxxxxxxxx"
}
```

### 2. 启动

双击 `start.bat` 或命令行：

```bash
cd C:\Users\LKD\Documents\wechat-bot\chatgpt-on-wechat
python app.py
```

### 3. 扫码登录

用微信扫描二维码，开始使用！

---

## 🔧 高级配置

### 调整温度参数

**保守回答**（temperature: 0.3）：
```json
{
  "temperature": 0.3
}
```
适合：客服、技术支持、事实查询

**均衡模式**（temperature: 0.7）- 推荐：
```json
{
  "temperature": 0.7
}
```
适合：日常对话、工作助手

**创意模式**（temperature: 1.0）：
```json
{
  "temperature": 1.0
}
```
适合：创意写作、头脑风暴

### 调整上下文长度

**短上下文**（省钱）：
```json
{
  "conversation_max_tokens": 2000
}
```

**标准上下文**（推荐）：
```json
{
  "conversation_max_tokens": 4000
}
```

**长上下文**（复杂对话）：
```json
{
  "conversation_max_tokens": 8000
}
```

### 限制调用频率（省钱）

```json
{
  "rate_limit_chatgpt": 20,
  "request_timeout": 60
}
```

---

## ❓ 常见问题

### Q: DeepSeek 需要代理吗？
**A**: 不需要！DeepSeek 是国内服务，可以直连，无需科学上网。

### Q: API Key 在哪里查看余额？
**A**:
1. 登录 [DeepSeek 平台](https://platform.deepseek.com/)
2. 查看右上角余额
3. 或进入 [消费明细](https://platform.deepseek.com/usage) 查看详细使用情况

### Q: 免费额度用完了怎么办？
**A**:
- 最低充值 ¥10 即可
- 支持支付宝、微信支付
- ¥10 够用很久了（日常使用可用3-6个月）

### Q: DeepSeek-Chat 和 DeepSeek-Reasoner 怎么选？
**A**:
- **95%的场景用 DeepSeek-Chat**（速度快、便宜）
- **遇到难题用 DeepSeek-Reasoner**（推理强、显示思考过程）

### Q: DeepSeek 中文能力怎么样？
**A**: 非常好！DeepSeek 是国产模型，专门优化了中文：
- ✅ 理解中文语境
- ✅ 中文俗语、成语
- ✅ 中国文化背景
- ✅ 简体/繁体中文

### Q: 如何切回 Claude？
**A**: 编辑 `config.json`：

```json
{
  "model": "claude-3-5-sonnet-20241022",
  "claude_api_key": "sk-ant-你的Claude密钥"
}
```

删除或注释掉这两行：
```json
  "bot_type": "chatGPT",
  "open_ai_api_base": "https://api.deepseek.com",
```

### Q: API 调用失败怎么办？
**A**: 检查：
1. API Key 是否正确
2. 账户是否有余额
3. 网络连接是否正常
4. 查看终端错误日志

### Q: DeepSeek 支持哪些功能？
**A**:
- ✅ 文本对话
- ✅ 代码生成
- ✅ 翻译总结
- ✅ 数学推理
- ❌ 图片生成（不支持）
- ❌ 语音识别（需要其他服务）

---

## 📊 使用技巧

### 1. 节省成本

- 使用 DeepSeek-Chat 而非 Reasoner
- 减少 `conversation_max_tokens`
- 及时清除记忆：`#清除记忆`

### 2. 提升效果

- 问题描述清晰具体
- 遇到难题切换 Reasoner
- 适当调整 temperature

### 3. 监控使用

定期查看 [消费明细](https://platform.deepseek.com/usage)：
- 每日调用次数
- Token 消耗量
- 费用统计

---

## 🔗 相关链接

- [DeepSeek 官网](https://www.deepseek.com/)
- [DeepSeek 开放平台](https://platform.deepseek.com/)
- [API 文档](https://platform.deepseek.com/api-docs/)
- [定价说明](https://platform.deepseek.com/pricing)
- [使用示例](https://platform.deepseek.com/docs/quickstart)

---

## 🎉 开始使用

1. ✅ 注册 DeepSeek 账号
2. ✅ 创建 API Key
3. ✅ 填入 `config.json`
4. ✅ 启动 `start.bat`
5. ✅ 扫码登录微信
6. ✅ 开始对话！

**DeepSeek 配置完成，享受超高性价比的AI对话吧！** 🚀
