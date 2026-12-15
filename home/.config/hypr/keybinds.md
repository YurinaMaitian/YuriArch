# Hyprland 快捷键 & 模式

> 打开本页：`Super + Shift + /`

## 全局 Vim 模式（keyd）

| 操作 | 作用 |
|---|---|
| 轻点 `Tab` | 插入模式 ⇄ 普通模式 |
| 按住 `Tab` | 相当于 `Super` |
| `CapsLock` 灯亮 | 普通模式或 Tab-Super 层激活 |
| `Super + Shift + F12` | 全局 Vim 开关（关掉后轻点 Tab 就是普通 Tab） |
| `Super + Ctrl + F12` | 暂停 / 恢复整个 keyd（键盘直通，SSH 用） |

### 普通模式

| 键 | 作用 |
|---|---|
| `h` / `j` / `k` / `l` | 左 / 下 / 上 / 右 |
| `gg` | 跳到顶部（Ctrl+Home） |
| `Shift+g` | 跳到底部（Ctrl+End） |
| `i` / `Esc` | 回到插入模式 |
| `w` / `b` | 下一个 / 上一个词 |
| `x` | 删除 |
| `0` | 行首 |

### 插入模式

- 正常输入字母、数字、中文
- `Shift+Tab`：输入真正的 Tab（会覆盖 backtab）
- 再轻点 `Tab` 回到普通模式

> 全局层对终端里的 vim/neovim 也生效；在终端 vim 里建议保持插入模式，或用 `Tab` 切回插入后按 `i`。
>
> 普通模式下 vim 层会占用 `h/j/k/l/g/G/i/Esc/w/b/x/0`；这些键的 Super 组合请用 `Tab + ...`，或先按 `Tab` 回插入模式再用物理 Super。
>
> **全局 Vim 默认开启。** 如果只是偶尔要用（比如平时想让 Tab 正常补全/缩进），按 `Super + Shift + F12` 关掉：轻点 `Tab` 会直接打出 Tab，按住 `Tab` 仍然是 Super，键盘其他部分不变。状态会记住，下次登录自动恢复；`Super + Ctrl + F12` 才是把整个 keyd 停掉。

## 工作区

| 操作 | 作用 |
|---|---|
| `Super + 1..9` | 直接切到工作区 |
| `Super + \`` | 回到上一个工作区 |
| `Super + 滚轮上/下` | 上/下切换 |
| 鼠标在屏幕上/下边缘停留 0.2s | 上/下切换 |
| `Super + Shift + 1..9` | 把窗口移到工作区（插入模式） |
| `Tab + Space + 1..9` | 把窗口移到工作区（Space=Shift） |

> `Tab+Space` 现在是 Shift，所以不再触发 fuzzel；fuzzel 用 `Super+D` / `Super+Space`，或用物理 `Super+Space`。

> bar 在左边，所以鼠标边缘切换用上/下边，避免和 bar 自动隐藏打架。

> Tab 本身就是 Super 键，所以 `Super+Tab` 在物理上按不出来（按住 Tab 时无法再按一次 Tab）。原来的“切换工作区”已改为 `Super+1..9`，回上一个工作区用 `Super+\``。要看所有工作区的总览用 `Super+R`。

## 窗口

| 快捷键 | 作用 |
|---|---|
| `Super + Q` | 打开 kitty |
| `Super + R` | 工作区总览（Niri 风格，带窗口缩略图） |
| `Super + D` / `Super + Space` | 打开 fuzzel |
| `Super + E` | 打开文件管理器 |
| `Super + C` | 关闭窗口 |
| `Super + M` | 退出 Hyprland |
| `Super + V` | 切换浮动 |
| `Super + Shift + V` | 切换窗口布局：滚动 → 平铺(dwindle) → 主从(master) |
| `Super + F` | 全屏 |
| `Super + P` | 当前列占满剩下的可见空间 |
| `Super + Shift + O` | 拆分 / 合并当前列 |
| `Super + h/j/k/l` | 平铺布局内聚焦 左/下/上/右 |
| `Super + Shift + h/j/k/l` | 平铺布局内移动窗口 左/下/上/右 |
| `Super + 方向键` | 聚焦窗口 |
| `Super + Shift + 方向键` | 移动窗口 |
| `Super + S` | 打开 scratchpad |
| `Super + Shift + S` | 把窗口移到 scratchpad（可当“最小化”） |
| `Super + V` | QQ 浮窗/平铺切换（QQ 默认浮窗） |
| `Super + Esc` | 锁屏 |
| 拖动浮动窗口边框 | 调整窗口大小（QQ 也支持） |

> 按住 Tab（相当于 Super）时：`Tab + h/j/k/l` 切换平铺焦点，`Tab + Space + h/j/k/l` 移动窗口（Space 就是 Shift）。用物理 Super 键时同理，`Super + h/j/k/l` 聚焦、`Super + Shift + h/j/k/l` 移动。

> QQ 是 Electron Wayland 窗口，Hyprland 又没有 Windows 式最小化：它自己的标题栏按钮不完全可靠。现在 QQ 默认浮窗，可以直接拖边框 resize；最大化用 `Super+F`，最小化用 `Super+Shift+S` 丢到 scratchpad，或点托盘图标。

## 窗口布局（默认 dwindle，可切 scrolling）

默认平铺是 Hyprland 经典的 `dwindle`（二叉分割）。`Super + Shift + V` 在 dwindle → 主从(master) → 滚动(scrolling) → dwindle 之间循环，切换后会弹通知；重启后回到 `hyprland.lua` 里的默认值（现在是 dwindle）。

`Super + P` 和 `Super + Shift + O` 会跟着布局变：dwindle/master 下是伪平铺和切换分割方向，scrolling 下是“占满剩余空间”和“拆分/合并列”。

## 滚动布局（scrolling，可选，类 Niri）

切到 scrolling 后，窗口按“列”横向排开，焦点移动时整排滚动，单窗口时占满屏幕。

| 快捷键 | 作用 |
|---|---|
| `Super + .` / `Super + ,` | 向右 / 向左滚动一列 |
| `Super + Shift + .` / `,` | 向右 / 向左滚动 200px |
| `Super + =` / `-` | 当前列宽 +5% / -5% |
| `Super + ]` / `[` | 下一个 / 上一个预设列宽（1/3、1/2、2/3、全屏） |
| `Super + Z` | 当前列铺满屏幕 |
| `Super + Shift + Z` | 当前列重新居中 |
| `Super + P` | 当前列占满剩下的可见空间（dwindle 下是伪平铺） |
| `Super + Alt + h` / `l` | 当前列和左 / 右列交换 |
| `Super + Shift + O` | 当前窗口拆成独立列 / 并进右邻列（dwindle 下是切换分割方向） |
| `Super + Ctrl + .` / `,` | 当前窗口拆成独立列 / 把右邻列第一个窗口拉进来 |
| `Super + Ctrl + F` | 所有列平分屏幕 |
| `Super + Shift + F` | 可见列平分屏幕 |

> `Super + Shift + h/j/k/l` 在滚动布局里仍然移动窗口：左右是移进相邻列（叠成一列），上下是在列内换位置。`Super + h/j/k/l` 聚焦时整排会跟着滚动，`follow_focus = 1` 时当前列会居中/适配。
>
> 这是 Hyprland 0.57 自带的 `scrolling` 布局，不需要插件、不用编译。配置在 `hyprland.lua` 的 `scrolling` 段；把 `direction` 改成 `"down"` 就是纵向滚动的磁带。

> 注意：bar 占住哪条边，那条边的“鼠标推到边缘”就被 bar 抢走，所以滚动布局下 `Super + .` / `,` 和焦点移动比鼠标边缘更可靠。

## 工作区总览（hyprexpose）

| 键 | 作用 |
|---|---|
| `Super + R` | 打开 / 关闭总览 |
| `h` / `j` / `k` / `l` 或方向键 | 选择工作区 |
| `Enter` | 切到选中的工作区 |
| `m` | 把当前窗口移到选中的工作区 |
| `Esc` | 关闭总览 |
| 鼠标悬停 / 左键 / 右键 | 选择 / 切换 / 移动窗口 |

> 总览是独立守护进程 `hyprexpose`，登录时自动启动，`Super+R` 通过 `SIGUSR1` 开关；配色在 `~/.config/hyprexpose/config.toml`（浅色卡片 + Noctalia 主色选中框）。

## 截图 / 工具

| 快捷键 | 作用 |
|---|---|
| `Alt + A` | 点窗口或拖选区域截图 |
| `Alt + Shift + A` | 当前活动窗口 |
| `Alt + Ctrl + A` | 拖选后用 satty 标注 |
| `Super + Shift + Print` | 当前显示器 |
| `Print` | 备用区域截图 |
| `Super + Shift + P` | 取色器 |
| `Ctrl + 1` | boomer 放大镜开关 |
| `Super + Shift + T` | 触摸板开关 |

## 壁纸 / 锁屏

| 快捷键 | 作用 |
|---|---|
| `Super + W` | 视频壁纸选择器（mpvpaper） |
| `Super + Shift + B` | Wallhaven 静态壁纸 |
| `Super + Esc` | 锁屏（毛玻璃） |

> 新下载的 WE 视频壁纸已经链接到 `~/Videos`，在 `Super + W` 里选。
> 换壁纸后如需刷新 Hyprland 边框色：`noctalia msg templates-apply && hyprctl reload`。

## Shell

- 新开 kitty 默认使用 **zsh**（登录 shell 已切换；旧 shell 不受影响）
- 提示符：Starship，颜色来自 Noctalia 浅色 Material You
- 配置文件：`~/.zshrc`；登录启动：`~/.zprofile`
- 终端毛玻璃：kitty `background_opacity 0.72` + Hyprland blur
- 调透明度：`Ctrl+Alt+=` 更不透明，`Ctrl+Alt+-` 更透明

## 其他

- `Super + Shift + /`：打开本页
- `Super + Shift + E`：退出 Hyprland
- 音量 / 亮度：`XF86` 媒体键
