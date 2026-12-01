<p align="center"><img src="assets/icon.png" width="120" alt="天选姬桌宠"></p>

# 天选姬桌宠（TX Pet）

一只坐在桌面上的桌宠：你在别的软件里敲键盘、动鼠标，她会跟着在自己面前的键盘和鼠标上做同样的动作。本仓库提供 Windows 免安装压缩包。

> **本项目的来历**
>
> 本项目是基于开源桌宠 **[Clack-Clack](https://github.com/Chingyim/Clack-Clack)**（作者 **Chingyim**）的改造版，感谢原作者的出色工作。

## 下载

到 [Releases](../../releases) 页面下载 `tianxuanji-pet-0.2.37-portable.zip`（即《天选姬桌宠 0.2.37 便携版》），解压后双击 `clack-clack.exe` 即可，无需安装。

> 附件名用英文是因为 GitHub 会自动剔除 Release 附件名里的非 ASCII 字符，中文名会被吞掉。

压缩包内只有这几样：

| 文件 | 说明 |
| --- | --- |
| `clack-clack.exe` | 主程序，人物素材与界面资源全部内嵌 |
| `WebView2Loader.dll` | 运行库加载器，必需 |
| `install.ps1` | 一键安装：复制到 `%LOCALAPPDATA%\TianxuanjiPet`、建桌面快捷方式、自动启动 |
| `创建桌面快捷方式.ps1` | 只想建快捷方式、不想挪文件时用 |
| `tianxuanji.ico` | 桌面图标（快捷方式引用它；删掉会退回程序自带图标） |
| `tianxuanji.png` | 同款图标大图，仅作预览 |
| `使用说明.md` | 首次运行提示与操作说明 |

## 安装

**方式一：一键安装（推荐）**

解压后在该文件夹里打开 PowerShell，执行：

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

默认装到 `%LOCALAPPDATA%\TianxuanjiPet`，并在桌面建好带图标的「天选姬桌宠」快捷方式，装完自动启动。
可选参数：`-Dest <路径>` 换安装目录、`-AutoStart` 开机自启、`-NoLaunch` 装完不启动、`-NoShortcut` 不建快捷方式。

**方式二：免安装**

直接双击 `clack-clack.exe` 就能跑，整个文件夹放哪都行。

**让 AI 助手代装**

可以直接把这段话发给支持操作电脑的 AI：下载本仓库 Releases 里的 `tianxuanji-pet-0.2.37-portable.zip`，解压后运行其中的 `install.ps1`，告诉我安装路径和启动方式。首次启动如果弹出「已保护你的电脑」，需要你本人点「更多信息 → 仍要运行」。

## 首次运行

- Windows 可能提示“已保护你的电脑”，点「更多信息」→「仍要运行」（未购买代码签名）。
- 若窗口空白或一闪即退，是系统缺少 **WebView2 运行时**。Win11 与多数 Win10 自带；缺失时到微软官网安装 “Microsoft Edge WebView2 Runtime (Evergreen)” 后重试。

## 操作

- **右键点到人物本身**（贴合人物轮廓的命中区域，空白处不拦截鼠标）弹出菜单：个性化设置 / 退出桌宠。
- 可以把她拖到屏幕任意位置，包括紧贴屏幕最上沿。
- 平时她右手是张开手掌放在身侧；你一开始敲键盘，右手会切到键盘上按键的姿势，停手后自动收回。
- 设置面板三页：
  - **形象**：呼吸起伏、呼吸幅度、眨眼、眨眼间隔、按键涟漪、按键气泡、桌宠透明度、语言、桌宠大小、减少动态效果
  - **输入跟随**：全局键鼠监听状态、暂停同步、键盘布局、按键气泡、按键显示、键盘/鼠标音效
  - **隐私**：隐私模式、开机自启

## 与原版 Clack-Clack 的差异

| 项目 | 原版 | 本改造版 |
| --- | --- | --- |
| 形象 | 黑猫 / 暹罗猫 / 黄粽子 | 天选姬（眼白+睫毛固定层、绿色瞳孔独立层，瞳孔跟随光标；闭眼时瞳孔不位移） |
| 呼吸 | 整只猫轻微摆动 | 整体上下浮动 + 轻微压缩，头部与上半身起伏明显 |
| 按键反馈 | 键名气泡 | 青色按键涟漪 + 青色按键气泡 |
| 右键菜单 | 原版菜单（含换猫、隐藏、穿透等） | 仅「个性化设置 / 退出桌宠」 |
| 设置面板 | 左侧竖栏 + 四页签 | 顶部横向页签 + 天选姬专属动态设置组 |
| 猫咪相关内容 | 品种切换、换班动画、对峙配音 | 全部移除 |
| 更新检查 / 外链 | Gitee、GitHub 下载入口 | 已移除 |

## 目录结构

```
.
├── README.md
├── CHANGELOG.md
├── NOTICE.md                 # 第三方声明
├── assets/
│   ├── icon.png              # README 顶部图标
│   └── tianxuanji.ico        # Windows 图标（16–256 多尺寸）
├── release/
│   ├── 天选姬桌宠-0.2.37-便携版.zip
│   └── 使用说明.md
├── docs/
│   ├── build-notes.md        # 改造与打包方式说明
│   └── screenshots/
└── scripts/
    └── 发布到GitHub.ps1      # 创建仓库并推送
```

## 数据与卸载

- 配置：`%APPDATA%\dev.mossling.companion\settings.json`；呼吸/眨眼等开关保存在程序本地存储。
- 卸载：退出桌宠后直接删除文件夹，不写注册表、不装服务。

## 许可与免责

- 原项目 **Clack-Clack** 由 **Chingyim** 开发，本项目在其 0.2.37 版本基础上修改。
- 经核查，上游仓库当前**未声明开源许可证**（GitHub 与 Gitee 均无 LICENSE 文件）。因此本项目不主张对原项目代码的任何授权，**仅作学习与内部试用分发**；如需公开、商业或大规模分发，请先联系原作者取得许可。
- “天选姬”人物形象素材由使用方提供，形象授权由使用方自行确认。
- 本项目按“现状”提供，不对使用后果作任何担保。

## 致谢

- [Clack-Clack](https://github.com/Chingyim/Clack-Clack) — Chingyim
- Tauri / WebView2 — 桌面外壳与渲染
