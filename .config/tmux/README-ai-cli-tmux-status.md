# AI CLI tmux 标签状态联动

本文档记录当前 tmux 配置中与 AI CLI 状态联动相关的改动。当前方案追求精简：不再为 Codex/Claude Code 增加额外 wrapper，只使用各 CLI 官方 hook/plugin 触发统一 tmux 脚本来改名。

## 方案目标

- 在 tmux window 标签中显示当前 pane 内运行的 AI CLI 类型和状态。
- 状态变化尽量由 CLI 自身 hook/plugin 驱动，而不是轮询进程名。
- 改名目标必须落到触发事件的 pane 所在 window，避免切换焦点后改错窗口。
- 保持实现轻量：Codex 和 Claude Code 不再使用 wrapper 兜底；opencode 仅保留必要 wrapper/plugin（插件运行环境可能缺少 tmux 环境变量）。
- 避免使用会改变底部状态栏行高的 emoji，权限提示使用 ASCII 符号。
- 不承诺 CLI 子进程退出时立即恢复标签；只做 tmux 侧的懒清理和 pane 关闭清理。

## 文件范围

### tmux 配置目录

- `tmux.conf`
  - 保留基础 tmux 配置。
  - 当前 AI CLI window 标签主要由 `scripts/ai-cli-status-hook.sh` 直接处理。
  - 仍保留 Claude/opencode pane 聚焦边框颜色逻辑。
- `scripts/ai-cli-status-hook.sh`
  - 统一状态入口脚本。
  - 被 Codex hooks、Claude Code hooks、opencode plugin 调用。
  - 根据事件把 tmux window 名改成对应状态。
- `scripts/ai-cli-restore-if-stale.sh`
  - tmux 侧懒清理脚本。
  - 当 window 名仍是 AI 标签但该 window 内已经没有 AI CLI 进程时，恢复 tmux 自动命名。
  - 由 pane/window 聚焦变化和 pane 退出 hook 触发；不能保证 CLI 退出瞬间立即执行。
- `README-ai-cli-tmux-status.md`
  - 当前文档。

### Codex 配置

- `~/.codex/config.toml`
  - `[features] codex_hooks = true` 开启 Codex hooks。
  - 不配置 wrapper。
  - 不使用顶层 `hooks = "./hooks.json"`；Codex 0.124 当前不接受该字符串形式。
- `~/.codex/hooks.json`
  - 配置 Codex hook 事件到统一脚本。
  - 当前为无 `matcher` 的精简格式。
- `~/.local/bin/codex`
  - 当前是 symlink，指向真实 Codex CLI：`/home/lh/.nvm/versions/node/v22.19.0/bin/codex`。

### Claude Code 配置

- `~/.claude/settings.json`
  - 在 `hooks` 中配置 Claude Code 多类事件到统一脚本。
  - hook 命令统一调用 `/home/lh/.config/tmux/scripts/ai-cli-status-hook.sh claude`。
- `~/.local/bin/claude`
  - 当前是 symlink，指向真实 Claude Code：`/home/lh/.local/share/claude/versions/2.1.116`。

### opencode 配置

- `~/.config/opencode/plugins/tmux-status.js`
  - opencode 本地插件，把 opencode 事件转换成统一脚本可识别的事件。
  - 已关闭调试日志，不再写 `/tmp/opencode-tmux-status.log`。
- `~/.config/opencode/opencode.json`
  - 当前只保留 schema。
  - 插件依赖 opencode 本地 plugins 目录自动加载。
- `~/.local/bin/opencode`
  - 当前仍保留轻量 wrapper。
  - 作用是注入 `OPENCODE_TMUX` / `OPENCODE_TMUX_PANE`，并写入 `/tmp/opencode-tmux-env-$UID.json` 给插件兜底读取 tmux 环境。


## tmux 侧懒清理

清理脚本：`scripts/ai-cli-restore-if-stale.sh`

触发位置：`tmux.conf` 中的以下 hook：

- `pane-focus-in`：切入 pane 时顺手检查当前 window 标签是否过期。
- `window-pane-changed`：window 内当前 pane 变化时检查。
- `pane-exited`：pane 正常退出时检查该 window。
- `pane-died`：pane 进程死亡时检查该 window。

清理逻辑：

1. 只处理形如 `[codex:dir]`、`◈ [codex:dir]`、`!! [claude:dir]`、`⬡ [opencode:dir]` 这类 AI 标签。
2. 扫描同一 window 下所有 pane 的 tty 进程。
3. 如果仍存在 `codex`、`claude`、`opencode` 相关进程，则不修改标签。
4. 如果已经没有 AI CLI 进程，则恢复 `allow-rename` 和 `automatic-rename`，并按 `automatic-rename-format` 重命名。

边界：

- 这不是 wrapper 级即时兜底。
- `Ctrl+C` 退出 CLI 但仍停留在同一个 shell/pane 时，不会自动触发 `pane-exited`。
- 标签会在下一次 pane/window 聚焦变化或 pane 关闭时被清理。

## 统一脚本逻辑

主脚本：`scripts/ai-cli-status-hook.sh`

调用形式：

```bash
printf '{"hook_event_name":"SessionStart"}\n' | /home/lh/.config/tmux/scripts/ai-cli-status-hook.sh codex
printf '{"hook_event_name":"UserPromptSubmit"}\n' | /home/lh/.config/tmux/scripts/ai-cli-status-hook.sh claude
printf '{"hook_event_name":"Stop"}\n' | /home/lh/.config/tmux/scripts/ai-cli-status-hook.sh opencode
```

脚本关键行为：

- 第一个参数表示 CLI 类型：`codex`、`claude`、`opencode`，也预留了 `gemini`。
- 从 stdin 读取 JSON（使用 `cat` 阻塞读取，依赖调用方关闭 stdin 来结束；Codex/Claude 的 hook timeout 可兜底，opencode 插件侧无 timeout）。
- 事件字段兼容两种格式：`hook_event_name` 和 `hookEventName`。
- 工具字段兼容两种格式：`tool_name` 和 `toolName`。
- 优先使用 `TMUX_PANE` 定位真实 pane。
- 如果 `TMUX_PANE` 缺失，则尝试用当前 tty 反查 pane。
- 通过 pane 找到 `window_id`，再对该 window 执行 `rename-window`。

## 标签格式

标签中的目录名来自触发 pane 的 `pane_current_path` 最后一级，并截断到最多 10 个字符。

| 状态 | Codex | Claude Code | opencode |
| --- | --- | --- | --- |
| 空闲/启动 | `[codex:dir]` | `[claude:dir]` | `[opencode:dir]` |
| 思考/生成/工具中 | `◈ [codex:dir]` | `✻ [claude:dir]` | `⬡ [opencode:dir]` |
| 权限/等待确认 | `!! [codex:dir]` | `!! [claude:dir]` | 不使用 |
| 错误 | `✗ [cli:dir]` 预留 | `✗ [cli:dir]` 预留 | `✗ [cli:dir]` 预留 |

说明：

- 权限态没有使用 `⚠️`，因为该 emoji 可能导致 tmux 底部状态栏行高变化。
- opencode 当前不实现权限态，因为实际使用中更接近 plan/build 模式，没有 Codex/Claude 那样细粒度权限请求。

## 状态转换

### 通用事件

- `SessionStart` → 空闲/启动标签：`[cli:dir]`
- `SessionEnd` → 恢复 tmux 自动命名
- `TeammateIdle` → 回到 `[cli:dir]`

### 忙碌状态

以下事件会切换为 busy 标签：

- `UserPromptSubmit`
- `PostToolUse`
- Claude Code 的 `SubagentStart`
- Claude Code 的 `TaskCreated`
- Claude Code 的 `ElicitationResult`
- 指定工具的 `PreToolUse`

当前 `PreToolUse` 工具过滤：

- Claude Code：`Bash`、`Edit`、`Write`、`MultiEdit`、`Agent`、`Task`
- Codex：`Bash`、`Write`、`Edit`
- opencode：`bash`、`write`、`edit`、`multi_edit`、`file`、`patch`

### 权限/等待状态

以下事件会切换为 attention 标签：

- `PermissionRequest`
- `Elicitation`
- `PermissionDenied`

当前实际主要用于 Codex 和 Claude Code。

### 空闲/结束状态

- `Stop` → 回到 `[cli:dir]`
- Claude Code 的 `SubagentStop` → 回到 `[claude:dir]`
- Claude Code 的 `TaskCompleted` → 回到 `[claude:dir]`
- `StopFailure` → 恢复 tmux 自动命名

## 各 CLI hook 配置

### Codex

Codex 使用官方 hooks 能力：

- `~/.codex/config.toml` 中开启：

```toml
[features]
codex_hooks = true
```

- `~/.codex/hooks.json` 中配置事件调用统一脚本：

```json
{
  "hooks": {
    "SessionStart": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "/home/lh/.config/tmux/scripts/ai-cli-status-hook.sh codex",
            "timeout": 3
          }
        ]
      }
    ]
  }
}
```

当前已配置的 Codex 事件：

- `SessionStart`
- `UserPromptSubmit`
- `PreToolUse`
- `PostToolUse`
- `PermissionRequest`
- `Stop`

注意：

- 当前没有 Codex wrapper。
- 因此 Ctrl+C 或异常退出不再有 wrapper 级即时兜底，只能依赖 CLI 自身事件或 tmux 侧懒清理。
- 如果 Codex 本身没有发出 `SessionStart`，启动瞬间不会强制改名。
- Codex 当前未配置 `SessionEnd` 和 `StopFailure` hook，正常退出依赖 `Stop` 事件回到 idle 标签；异常退出时可能残留，之后由 tmux 懒清理脚本在聚焦切换或 pane 关闭时尽力恢复。

### Claude Code

Claude Code 使用 `~/.claude/settings.json` 的 `hooks` 配置。

当前已配置的 Claude Code 事件：

- `SessionStart`
- `SessionEnd`
- `UserPromptSubmit`
- `PreToolUse`
- `PostToolUse`
- `PermissionRequest`
- `PermissionDenied`
- `Elicitation`
- `ElicitationResult`
- `Stop`
- `StopFailure`
- `SubagentStart`
- `SubagentStop`
- `TaskCreated`
- `TaskCompleted`
- `TeammateIdle`

注意：

- 当前没有 Claude Code wrapper。
- Claude Code 的 `SessionStart` 已观察到能触发启动标签。
- `SessionEnd` 若正常发出，会恢复 tmux 自动命名。

### opencode

opencode 使用本地插件：`~/.config/opencode/plugins/tmux-status.js`。

运行时依赖：插件内部使用 `Bun.spawn` 调用 hook 脚本，因此 opencode 必须运行在 Bun 环境下。如果 opencode 未来切换运行时，此处会静默失败。

插件监听的事件包括：

- `session.created` → idle
- `session.idle` → idle
- `session.error` → StopFailure
- `session.status` → idle 或 busy
- `message.updated` → busy
- `message.part.updated` → busy
- `message.part.delta` → busy
- `chat.message` → busy
- `tool.execute.before` → PreToolUse 或 busy
- `tool.execute.after` → PostToolUse 或 busy
- `permission.replied` → busy

防抖机制：`setBusy()` 有 750ms idle 保护窗口，避免 idle→busy 快速抖动。但 `setIdle()` 没有对称防抖，模型快速交替输出时可能出现 busy→idle→busy 闪烁。

opencode 的 tmux 环境来源：

1. 优先读取进程环境中的 `TMUX` / `TMUX_PANE`。
2. 其次读取 wrapper 注入的 `OPENCODE_TMUX` / `OPENCODE_TMUX_PANE`。
3. 最后读取 `/tmp/opencode-tmux-env-$UID.json` 作为兜底。

注意：

- opencode wrapper 仍保留，因为插件运行环境可能拿不到 tmux 环境变量。
- wrapper 启动时发送 `Stop` 事件（语义上等同于 idle，效果与 `SessionStart` 相同，但事件名不对称）。
- 当前 debug 日志已关闭。
- `/tmp/opencode-tmux-env-$UID.json` 是按用户维度保存；如果多个 opencode 实例并发，可能被最新实例覆盖。

## 当前已精简/移除的内容

- 已移除 Codex wrapper。
- 已移除 Claude Code wrapper。
- 已关闭 opencode 插件 debug 日志。
- 不再依赖外部缓存文件记录 Codex/Claude 状态。
- 不再做 Ctrl+C wrapper 级即时恢复兜底。
- 新增 tmux 侧懒清理：聚焦切换、pane 切换、pane 退出时清理已无 AI CLI 进程的残留标签。

## 已知限制

- Codex 启动标签完全依赖官方 `SessionStart` hook；如果 Codex 没有在打开 TUI 时立即发出该事件，启动标签不会立刻变化。
- Codex/Claude 异常退出时（`kill -9`、OOM killed），CLI 不会发出 `SessionEnd` 或 `StopFailure`，tmux 标签可能短暂残留。当前通过 `scripts/ai-cli-restore-if-stale.sh` 在聚焦切换、pane 切换、pane 退出时做懒清理，但不保证退出瞬间立即恢复。
- 同一 window 内多个 pane 分别运行同一或不同 CLI 时，hook 会竞争 rename 同一个 window，标签会反映最后一个触发事件的 CLI 状态。
- opencode 的环境兜底文件按 UID 保存，多实例并发时可能互相覆盖。
- opencode 插件依赖 `Bun.spawn`，如果 opencode 运行时不是 Bun 则静默失败。
- tmux socket 权限受限的环境中，hook 脚本无法改名；在真实 tmux pane 中通常可用。
- 统一脚本使用 `cat` 读取 stdin，如果调用方未正确关闭 stdin 会阻塞。Codex/Claude hook 有 3 秒 timeout 兜底，opencode 插件侧无 timeout。

## 测试方式

在 tmux pane 中测试统一脚本：

```bash
printf '{"hook_event_name":"SessionStart"}\n' | /home/lh/.config/tmux/scripts/ai-cli-status-hook.sh codex
printf '{"hook_event_name":"UserPromptSubmit"}\n' | /home/lh/.config/tmux/scripts/ai-cli-status-hook.sh codex
printf '{"hook_event_name":"PermissionRequest"}\n' | /home/lh/.config/tmux/scripts/ai-cli-status-hook.sh codex
printf '{"hook_event_name":"Stop"}\n' | /home/lh/.config/tmux/scripts/ai-cli-status-hook.sh codex
```

测试真实 CLI：

```bash
hash -r
codex
claude
opencode
```

检查入口是否仍是精简状态：

```bash
ls -l ~/.local/bin/codex ~/.local/bin/claude ~/.local/bin/opencode
```

期望：

- `~/.local/bin/codex` 是 symlink。
- `~/.local/bin/claude` 是 symlink。
- `~/.local/bin/opencode` 仍是 wrapper。
