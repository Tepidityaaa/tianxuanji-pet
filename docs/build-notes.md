# 改造与打包说明

本项目不是重新编译原项目，而是**在原版安装产物上替换前端资源**。这样做的好处是不需要 Rust 工具链，也能保留原程序完整的全局键鼠监听实现。

## 原理

1. 原版 `clack-clack.exe` 是 Tauri 应用，前端资源（`index.js`、`index.css`、`index.html`、`settings-*.js`、i18n 等）以 **Brotli 压缩数据** 内嵌在 PE 文件的资源区，通过一组“胖指针”（指针 + 长度）引用。
2. 我们在 PE 末尾新增一个数据节 `.txui`，按 16 字节对齐顺序排布所有定制资源，然后改写原有胖指针，让程序读取新节里的数据。
3. 主渲染层被整体重写（`patch_renderer.py`），界面主题、菜单、设置面板由另外 6 个资源（CSS、i18n、settings 面板、settings 主逻辑、两个 HTML）分别替换。

## 处理流程

```
patch_renderer.py      # 生成定制的 index.js（重写 Canvas2D 渲染 + 注入菜单/设置面板）
build_ui_theme.py      # 生成定制 CSS / i18n / settings 资源
compress_custom.js     # Brotli 压缩上述 7 个资源
pack_pe.py             # 写入 .txui 节并改写胖指针，输出新 exe
```

产物只有 `clack-clack.exe` 一个文件发生变化；运行期还需要原目录里的 `WebView2Loader.dll`。

## 关键坐标（画布逻辑尺寸 564×480）

| 项目 | 值 |
| --- | --- |
| 人物绘制 | `(112, breath, 340, 324 - breath)` |
| 呼吸 | `sin(t*1.207)*7 + sin(t*0.62)*1.6`，底边固定 324 |
| 眨眼 | 周期 4.2 秒，闭眼区间为周期末尾 0.16 秒 |
| 睁眼目标框 | `[478,549,1101,797]` |
| 闭眼目标框 | `[458,637,1088,726]` |
| 右眼偏移 | 睁眼 1%，闭眼 2%（以身体宽度为基准） |
| 人物命中区 | `x 108–458, y 16–440` |

## 兼容性说明

- 仅在 Windows 10/11 x64 + WebView2 上验证。
- 程序未签名，首次运行会被 SmartScreen 拦截。
- 配置文件与原版共用 `%APPDATA%\dev.mossling.companion\settings.json`，与原版同装一台机器时会互相覆盖设置。
