# 客户端封装（手机 + 桌面）

本目录把同一套 `http://localhost:8088` 网页客户端封装为：

- 手机端：Capacitor
- 桌面端：Electron

## 1) 手机端（Capacitor）

目录：`clients/mobile-capacitor`

```bash
cd clients/mobile-capacitor
npm install
npm run android:add
npm run android:open
```

### 手机端地址说明

- Android 模拟器默认访问：`http://10.0.2.2:8088`
- 真机调试请把 `MOBILE_WEB_URL` 改成你电脑局域网地址，例如：

```bash
MOBILE_WEB_URL=http://192.168.1.10:8088 npm run android:open
```

## 2) 桌面端（Electron）

目录：`clients/desktop-electron`

```bash
cd clients/desktop-electron
npm install
npm run start:dev
```

默认加载：`http://localhost:8088`
