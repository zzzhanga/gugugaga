# 咕咕嘎嘎

咕咕嘎嘎是一个 Codex 桌面宠物：一只戴着企鹅帽、蓝色发夹和纸夹挂件的小小编程伙伴。

![contact sheet](assets/contact-sheet.png)

## Preview

Idle:

![idle preview](previews/idle.gif)

## 安装

把仓库根目录里的 `pet.json` 和 `spritesheet.webp` 放到本机 Codex 宠物目录：

Windows PowerShell:

```powershell
.\scripts\install.ps1
```

macOS / Linux:

```bash
./scripts/install.sh
```

也可以手动复制：

```text
~/.codex/pets/gugu-gaga/
  pet.json
  spritesheet.webp
```

安装后重启或刷新 Codex 桌面端的宠物显示。

## 当前能力

咕咕嘎嘎使用 Codex 宠物标准 atlas：

- `idle`: 更丰富的待机循环，包含呼吸、眨眼、歪头、发梢晃动、纸夹挂件摆动和轻微重心变化。
- `running-right`: 向右拖拽移动。
- `running-left`: 向左拖拽移动。
- `waving`: 打招呼。
- `jumping`: 轻微跳跃。
- `failed`: 失败或被阻塞时的小委屈状态。
- `waiting`: 等待确认、帮助或输入。
- `running`: 正在处理任务，不是奔跑，而是专注工作状态。
- `review`: 检查输出或准备交付。

规格：

- Atlas: `1536x1872`
- Cell: `192x208`
- Format: lossless WebP with RGBA transparency
- Validation: no atlas errors, no warnings, transparent RGB residue `0`

## 文件结构

```text
.
├── pet.json
├── spritesheet.webp
├── assets/
│   ├── contact-sheet.png
│   ├── identity-reference.png
│   └── idle-refresh-strip-preview.png
├── previews/
│   └── *.gif
├── scripts/
│   ├── install.ps1
│   └── install.sh
└── docs/
    └── PLAYBOOK.md
```

## 后续玩法

更多可扩展的能力和玩法建议在 [docs/PLAYBOOK.md](docs/PLAYBOOK.md)。

## Asset Notes

咕咕嘎嘎是基于用户提供的企鹅视觉参考重新生成并整理的原创 Codex 宠物资产。仓库只包含最终宠物包、预览和安装脚本，不包含原始参考图。

`pet.json` 里的中文显示名使用 Unicode escape 存储，方便跨系统和不同终端编码稳定读取。

## License

Released under the MIT License. See [LICENSE](LICENSE).
