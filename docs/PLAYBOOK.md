# 咕咕嘎嘎玩法路线图

这份文档记录咕咕嘎嘎后续可以扩展的能力。当前仓库先保持为一个轻量、可安装、可分发的 Codex 宠物包。

## 已实现

- 标准 9 行 Codex 宠物状态。
- 更丰富的 6 帧待机循环：呼吸、眨眼、歪头、发梢晃动、纸夹挂件摆动、轻微重心变化。
- 左右拖拽、打招呼、跳跃、失败、等待、处理中和 review 状态。
- QA 产物：contact sheet 和每行 GIF 预览。
- Windows 和 macOS/Linux 安装脚本。

## 可以继续加的玩法

### 1. 稀有待机动作

Codex 标准 idle 行只有 6 帧，不能无限加帧，但可以做多个版本的 `spritesheet.webp`：

- `classic`: 当前安静待机。
- `sleepy`: 困困眨眼、低头打盹。
- `curious`: 轻歪头、纸夹轻晃。
- `happy`: 眼睛更亮、身体小幅摇摆。

后续可以用文件名或 release tag 分发不同性格版本。

### 2. 状态语义更精细

现有 9 个状态已经覆盖 Codex 宠物契约，可以继续强化语义：

- `waiting`: 让它更像是在等用户确认，而不是普通待机。
- `running`: 做成更专注的思考/处理动作，避免像奔跑。
- `failed`: 维持可爱，不做过强的失败反馈。
- `review`: 体现“检查结果”的认真感。

### 3. 发布包

可以做 GitHub Release：

- `gugu-gaga.zip`
- `pet.json`
- `spritesheet.webp`
- `contact-sheet.png`
- `CHANGELOG.md`

这样其他设备只需要下载 release 文件，不必 clone 整个仓库。

### 4. 安装体验

可以继续补：

- `scripts/install.ps1 -PetDir <path>` 自定义安装目录。
- `scripts/install.sh --pet-dir <path>` 自定义安装目录。
- 校验安装后的 `pet.json` 和 `spritesheet.webp` 是否存在。
- 输出当前 Codex 宠物目录中的已安装宠物列表。

### 5. 质量检查

建议以后每次更新都保留这些检查：

- Atlas 必须是 `1536x1872`。
- 每个 cell 必须是 `192x208`。
- 未用 cell 必须全透明。
- 透明像素不应有 RGB 残留。
- contact sheet 里 9 行状态语义不能漂移。
- idle 第一帧要适合作为 reduced-motion 静态宠物。

### 6. 形象扩展

可以在不破坏识别度的前提下做主题版本：

- 深色主题版。
- 冬季围巾版。
- 节日小配饰版。
- 更圆润的 plush 版。
- 更清爽的 flat sticker 版。

注意：主题配饰最好做成独立分支或 release，不要让主版本身份漂移。

## 维护原则

- 主版本保持轻量和稳定。
- 不把参考图放进仓库，只发布最终原创宠物资产。
- 每次视觉更新都重新导出 contact sheet。
- 大改造先做 preview，再替换 `spritesheet.webp`。
