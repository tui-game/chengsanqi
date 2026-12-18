# 终端成三棋 / 九子直棋 (Terminal Chengsanqi)

跨平台（**Windows / macOS / Linux**）零依赖全屏终端 **成三棋 / 九子直棋**（Nine Men's Morris），完整支持布子、走子、三子飞子、成三提子规则，内置强力 Alpha-Beta AI、老板键伪装、**公网 6 位房间码约战**与**局域网自动发现联机**。

## 快速安装

### 一键安装（推荐，无需安装 Python）

- **macOS / Linux**：
  ```bash
  curl -fsSL https://raw.githubusercontent.com/tui-game/chengsanqi/main/install.sh | bash
  ```

- **Windows（PowerShell，推荐使用 Windows Terminal）**：
  ```powershell
  irm https://raw.githubusercontent.com/tui-game/chengsanqi/main/install.ps1 | iex
  ```

### 手动下载

前往 [**Releases 页面**](https://github.com/tui-game/chengsanqi/releases/latest) 下载对应系统的预编译压缩包，解压后直接运行 `csq`（Windows 为 `csq.exe`）：

| 平台 | 文件名 |
| --- | --- |
| Windows (x64) | `csq-windows-x64.zip` |
| macOS (Apple Silicon) | `csq-macos-arm64.tar.gz` |
| macOS (Intel) | `csq-macos-x64.tar.gz` |
| Linux (x64) | `csq-linux-x64.tar.gz` |

---

## 怎么玩

### 1. 公网在线约战（直连 `tui-game.me`，无需公网 IP）

```bash
csq --online --name 张三          # 创建公网棋室（获取 6 位房间码）
csq --online 482913 --name 李四   # 输入房间码加入
csq --online quick --name 王五    # 快速匹配
csq --online list                # 查看当前等待中的公开棋室
```

> 默认连接官方联机服 `wss://tui-game.me/ws/csq`，可通过 `--server` 或环境变量 `CSQ_SERVER` 指定自建大厅，通过 `--token` 或 `TUI_GAME_TOKEN` 计入平台天梯榜。

### 2. 局域网 / 自建服务器对弈

```bash
csq --host --name 张三                # 房主开局域网棋室 (TCP 19902 / UDP 19903)
csq --lan  --name 李四                # 自动扫描加入局域网棋室
csq --join 192.168.1.100 --name 李四  # 指定 IP 加入
csq --hub --port 19902                # 自建多房间 WebSocket 大厅服
```

### 3. 单机人机 / 本地双人

```bash
csq                               # 默认暗黑摸鱼主题 + 执黑对阵进阶 AI
csq --difficulty hard             # 挑战大师级 AI (easy / medium / hard)
csq --side white --theme classic  # 执白后手 + 经典木纹棋盘
csq --pvp                         # 本地双人对战
```

---

## 快捷键

| 按键 | 功能 |
| --- | --- |
| `↑` `↓` `←` `→` / `WASD` | 移动光标 |
| `Space` / `Enter` | 落子 / 选子 / 走子 / 提子 / 开始 |
| `Esc` | 取消选子 |
| `U` | 悔棋（单机模式） |
| `H` | AI 着法提示 |
| `R` | 认输 |
| `V` | 切换配色（暗黑摸鱼 ↔ 经典木纹） |
| `S` | 音效开关 |
| `B` / `Tab` | 老板键（秒切假监控日志，按任意键返回） |
| `Q` | 退出 / 离开房间 |
