# Quick Start Guide

## 🚀 5 分鐘快速安裝

### Step 1: 運行安裝腳本

```bash
cd /home/han/claude-plugins/essential-mcp-bundle
./install.sh
```

### Step 2: 配置環境變數（可選）

如果您的 Zen MCP Server 不在預設位置：

```bash
# 添加到 ~/.bashrc 或 ~/.zshrc
echo 'export ZEN_MCP_SERVER_PATH="/your/path/to/server.py"' >> ~/.bashrc
source ~/.bashrc
```

### Step 3: 啟動必要服務

**Figma Dev Mode:**
1. 開啟 Figma Desktop app
2. 打開任意設計檔案
3. 按 `Shift + D` 啟用 Dev Mode

**Chrome DevTools:**
- 無需額外配置，首次使用時自動下載

### Step 4: 重啟 Claude Code

完全關閉並重新啟動 Claude Code 以載入 plugin。

### Step 5: 驗證安裝

在 Claude Code 中測試：

```bash
# 測試 Zen MCP
zen chat(測試連接)

# 測試 Figma (需先在 Figma 中開啟檔案並複製 node ID)
mcp__figma-dev-mode-mcp-server__get_metadata

# 測試 Chrome DevTools
mcp__chrome-devtools__list_pages
```

---

## 📦 轉移到新工作區

### 方法 1: 複製整個目錄

```bash
# 在新機器上
scp -r user@old-machine:/home/han/claude-plugins/essential-mcp-bundle ~/claude-plugins/
cd ~/claude-plugins/essential-mcp-bundle
./install.sh
```

### 方法 2: Git 版本控制（推薦）

```bash
# 在原機器建立 Git repo
cd /home/han/claude-plugins/essential-mcp-bundle
git init
git add .
git commit -m "Initial commit: Essential MCP Bundle"
git remote add origin https://github.com/your-username/essential-mcp-bundle.git
git push -u origin main

# 在新機器上
git clone https://github.com/your-username/essential-mcp-bundle.git ~/claude-plugins/essential-mcp-bundle
cd ~/claude-plugins/essential-mcp-bundle
./install.sh
```

### 方法 3: 壓縮打包

```bash
# 打包
cd /home/han/claude-plugins
tar -czf essential-mcp-bundle.tar.gz essential-mcp-bundle/

# 在新機器上解壓
mkdir -p ~/claude-plugins
tar -xzf essential-mcp-bundle.tar.gz -C ~/claude-plugins/
cd ~/claude-plugins/essential-mcp-bundle
./install.sh
```

---

## ⚡ 常用命令速查

### Zen MCP 專家角色

```bash
zen debug(/sc:troubleshoot 描述問題)
zen codereview(/sc:analyze 檢查檔案)
zen planner(/sc:design 規劃任務)
zen refactor(/sc:improve 優化代碼)
zen analyze(/sc:analyze 分析架構)
```

### Figma 工作流程

```typescript
// 1. 獲取設計元數據
get_metadata(nodeId: "123:456")

// 2. 獲取程式碼建議
get_code(nodeId: "123:456")

// 3. 獲取設計變數
get_variable_defs(nodeId: "123:456")

// 4. 截圖比對
get_screenshot(nodeId: "123:456")
```

### Chrome DevTools 除錯

```typescript
// 頁面導航與快照
navigate_page(url: "...")
take_snapshot()
take_screenshot()

// 監控與分析
list_console_messages()
list_network_requests()
```

---

## 🆘 需要幫助？

查看完整文檔：`README.md`

常見問題排除：`README.md#故障排除`
