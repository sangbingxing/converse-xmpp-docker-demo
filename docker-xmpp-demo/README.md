# Docker 本地落地方案（Converse.js + Prosody）

本目录用于把需求直接落地：

1. 图片发送/接收（XMPP HTTP File Upload）
2. 等待机器人回复时动态提示
3. 机器人 Stream 返回消息
4. 聊天室群聊（MUC）

## 启动

```bash
docker compose up -d --build
```

### 手机可访问图片（重要）

若需要在手机 App / 手机浏览器打开上传图片，必须把 `PUBLIC_HOST` 设为你电脑的局域网 IP（不要用 `localhost`）。

你也可以先复制模板：

```bash
cp .env.example .env
```

Windows 示例（PowerShell）：

```powershell
$env:PUBLIC_HOST="192.168.1.50"
$env:PUBLIC_PORT="15280"
docker compose up -d --force-recreate prosody
```

然后上传图片后得到的链接将是：

`http://192.168.1.50:15280/upload/...`

手机和电脑在同一局域网即可访问。

> 首次启动会运行一次性容器 `prosody-init-bot` 注册机器人账号，状态为 `Exited (0)` 属于正常现象。

## 访问

- Web 客户端：`http://localhost:8088`
- XMPP C2S：`localhost:15222`
- XMPP WebSocket：`ws://localhost:15280/xmpp-websocket`
- XMPP BOSH：`http://localhost:15280/http-bind`

## 测试账号

- `alice@chat.localhost / alice123`
- `bob@chat.localhost / bob123`
- `bot@chat.localhost / bot123`

## 验证任务

### 1）图片发送和接收

1. 开两个浏览器窗口（或隐私窗口），分别登录 `alice` 和 `bob`
2. 在 `alice` 给 `bob@chat.localhost` 发消息，打开附件按钮上传图片
3. `bob` 端应能收到图片链接并预览

> 说明：Prosody 日志中关于 `localhost.key` 的 TLS 权限报错不影响本方案（当前使用明文本地联调）。

### 2）等待机器人动态提示

1. `alice` 新建会话：`bot@chat.localhost`
2. 发送任意文字
3. 右下角会出现“机器人正在回复...”动态提示（由 Prosody 机器人模块触发）

### 3）机器人 Stream 返回

1. 给 `bot@chat.localhost` 发消息
2. Bot 会分段发送 `[stream]` 消息，前端自动去前缀显示
3. 最后返回 `[stream_done]` 的完成提示

> 说明：机器人运行在 Prosody Lua 模块 `prosody/modules/mod_stream_bot.lua` 中，无需额外 Python 服务。

### 4）聊天室群聊

1. 页面初始化自动加入 `lobby@conference.chat.localhost`
2. 多账号进入后可直接在群聊里互发消息

## 手机端 App 与桌面客户端

已在 `clients/` 下落地两套封装：

- `clients/mobile-capacitor`：手机端 App（Android/iOS）
- `clients/desktop-electron`：桌面客户端（Windows/macOS/Linux）

请先确保本环境启动：

```bash
docker compose up -d
```

然后查看：

`clients/README.md`
