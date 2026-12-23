# KLineChart Preview（本地运行版）

KLineChart 功能预览，按 CSDN 教程《KLinechartsPro使用》安装并跑通。

## 本地运行

1. 安装 Node.js（本项目在 Node 24 下验证通过）。
2. 首次运行安装依赖：
   ```powershell
   npm install
   ```
3. 在项目根目录创建 `.env.local`（该文件已被 Git 忽略，不要提交到仓库）：
   ```env
   VITE_POLYGON_IO_API_KEY=你的Polygon_API_Key
   ```
   API Key 在 https://polygon.io/dashboard 申请；Polygon 已更名为 Massive，旧 Key 仍可使用。
4. 启动：
   ```powershell
   npm run dev
   ```
   或直接双击 `start.cmd`（会自动打开浏览器）。
5. 浏览器访问：http://127.0.0.1:5173/

## 版本说明

- `klinecharts` 固定为 **9.8.6**。实测 `9.8.12` 与 `@klinecharts/pro@0.1.1` 搭配时页面无数据（只有坐标轴），固定到 9.8.6 后正常。
- `@klinecharts/pro` 固定为 **0.1.1**。
- 源码默认中文界面；仅当地址以 `#en-US` 结尾时显示英文。

## 数据与部署注意

- 默认行情来自 Polygon.io，需要 API Key。
- **不要直接把带真实 Key 的构建产物发布到公开的 GitHub Pages**：Vite 会把 `VITE_POLYGON_IO_API_KEY` 打进前端 JS，任何访问者都能看到。公开部署建议改用免费行情源或加一层服务端代理。
- 本项目仅作 KLineChart 功能演示，不是完整交易终端。

## Links

- [KLineChart](https://github.com/klinecharts/KLineChart)
- [KLineChart Pro](https://github.com/klinecharts/pro)
- [Preview 源码](https://github.com/klinecharts/preview)
