# Casebook 41 · 41号卷宗

> **A free painterly uGUI casebook and exploration mod for *Disco Elysium: The Final Cut***  
> 专为《极乐迪斯科：最终剪辑版》（Windows x64 · Steam `23980936` · BepInEx `6.0.0-be.755` IL2CPP）打造的原生态油画风现场卷宗与探索辅助 Mod。  
> **永久免费 · 保留所有权利 · 严禁商业倒卖与未经授权的二次分发**（如通过付费渠道获取，即属受骗，请立即退款并举报）。

**[中文说明](#中文说明)** | **[English Guide](#english-guide)** | **[版权与支持 / License & Support](#版权与支持--license--support)**

---

## 中文说明

**v0.21.5**　三档选择与入口新增油画肖像。暖金箭头固定在地面，走过后隐藏，偏离路线或目标移动时重新寻路。对话配装按钮改为「现场换装」。本版还修订了 45 项成就的标题与线索，增加留档确认倒计时、原版存档缩略图和最近保留短名，修复英文页签越界及改键后的页脚提示。

全知档含剧透。打开普通图鉴时，卷宗会记录当前区域，读档后清空本次记录。成就页收录 45 项攻略线索，仅部分条目有本地判定。同屏图为功能合成示意，光效经增强。场景特效在探索时显示，打开卷宗后隐藏。

> **兼容性重要提示**：本 Mod 仅在未安装其他玩家 Mod 的环境中完成验证，**未进行与其他任何 Mod 的兼容性测试，不建议同时安装多个 Mod**（包括其他 UI、配装、检定或存档类 Mod）。

### 核心特性
- **ZA/UM 混媒油画原生卷宗**：全原生 Unity uGUI 重铸，单 DLL 内嵌全部油画素材（无需外置贴图文件夹）。麻布毛边、局部水墨晕染、不规则手撕左侧书签、火漆印章与原生宋体阴影，自然融入原版视觉。
- **表现主义 3D 场景特效**：
  - 4 层动态放射油彩「思绪光球」（支持在状态页一键切回经典旋涡）。
  - 贴底自适应物体大小的视觉演算定位圈 + 光柱。
  - 固定在地面上的暖金色粉笔箭头与 NavMesh 路线追踪。
- **三档介入深度（在主菜单或「选项」左下角切换）**：
  - **洞悉（Insight）**：轻度辅助，仅保留低剧透探索提示。
  - **神觉（Awareness，默认）**：任务进度、五态白检定提示、学习上限感知、智能配装、对话内现场换装、随身装备清点。
  - **全知（Omniscience）**：额外解锁本次会话分区图鉴与 45 项成就线索。
- **对话换装**　神觉或全知档下，在普通对话中按 F7 选择可操作的红白检定。卷宗会优先用较少的换装次数达到所选目标。条件满足时点击「现场换装」，查看原版刷新后的概率。只调整 9 个衣物槽，保留手持物。恢复自由行动后可尝试换回最近的配装。
- **中英双语界面**：按 `F8` 打开状态页，点击语言按钮切换 `自动 / English / 中文`。
- **实验留档默认关闭**　自由行动时，在神觉或全知档的 F8 状态页中，6 秒内点击两次开关。原版允许时约每 15 秒尝试保存，可设为 10–60 秒。对话中按 F5 或点 F7 → 选项 → 留档，保留最近一份可用的同场景对话前存档。记下完整的 C41- 名称，再从原版读取列表按名选择。本轮最多轮换两份临时档。已保留的档、先前会话和中断产生的档位会额外占用空间。请另留独立手动存档。

### 安装
1. **前置**：在《极乐迪斯科》游戏根目录安装 **BepInEx 6.0.0-be.755（Unity IL2CPP win-x64）**，启动游戏一次至主菜单后退出（自动生成 `BepInEx/plugins/` 目录）。
2. **安装**：前往本仓库 **Releases** 下载发布附件 `Casebook41-v0.21.5.zip`（勿下载 GitHub 自动生成的打包文件），将压缩包内的 `BepInEx/plugins/Casebook41` 文件夹解压至游戏根目录的 `BepInEx/plugins/` 下（最终路径为 `.../BepInEx/plugins/Casebook41/Casebook41.dll`）。
3. **快捷键**：`F7` 开关卷宗、`F8` 直达状态页（切中英文 / 切换思绪光球样式 / 实验留档开关）、`F5` 对话中锁定最近一份可用的同场景对话前留档（开启实验留档时）。

### 仅在卸载时执行

完全退出游戏，运行 `BepInEx/plugins/Casebook41/Uninstall-Casebook41.cmd`。脚本只删除插件 DLL，保留设置和存档。

### 当前发布校验（v0.21.5）
- 玩家包 `Casebook41-v0.21.5.zip`（`3,281,241` 字节）SHA-256：  
  `92CEB3E759FA29387B3E20A793FBB44523199231958DD92F86E9511116AF8534`
- 插件本体 `Casebook41.dll`（`3,441,152` 字节）SHA-256：  
  `9B560F8DF101FD2093DE3A72E49F0C2FDDCE48F14127362C44C363A0E40BE794`

[详细安装与卸载说明 / Installation guide](INSTALL-ZH-EN.md) · [版权与使用许可 / License](LICENSE.txt)

### 已知边界与注意事项
- 目标环境为 Windows x64 Steam `23980936` + BepInEx `6.0.0-be.755`（IL2CPP），已在独立游戏副本验证。
- **未进行与其他任何 Mod 的兼容性测试，不建议同时安装多个 Mod**。
- 对话前自动留档为**实验性且默认关闭**功能。对话中只保留已有档位，`F5` 锁定的档位需在原版「读取游戏」列表按名称读取（原版 `F9` 快速读档仅认 `QuickSave`）。
- 未测试 Steam 联网成就弹窗、云同步及数小时连续运行。请另留独立手动存档。

---

## English Guide

> **Compatibility Notice**: This mod was verified without any other gameplay or UI mods. **Compatibility with other mods has NOT been tested; installing multiple mods together is not recommended.**

### Features
- **Expressionist Mixed-Media Casebook**: Native Unity uGUI with all painterly textures embedded in a single DLL — burlap edges, watercolor ink wash, torn tabs, wax seal actions, and native font rendering.
- **Stylized 3D World VFX**: 4-layer animated radial impasto Thought-Orb (toggleable to Classic Swirl), ground-hugging auto-sized Visual Calculus aiming ring, and asymmetric chalk NavMesh route markers.
- **Three presets**　Insight, Awareness (default) and Omniscience have 3, 7 and 9 tabs. Omniscience includes spoilers. Opening the regular Archive records the area for this session. Loading a save resets it. All 45 entries have hints. Local checks are available for selected entries.
- **Outfit planner**　In Awareness or Omniscience, press F7 in ordinary dialogue. Select an available check and choose Equip now if the target can be met. The planner favours fewer swaps and refreshes native odds. It uses nine clothing slots and leaves held items alone. Restore the last outfit in free roam.
- **Bilingual UI (`Auto` / `English` / `中文`)**: Switch in free roam using the language button on the Status tab (`F8`).
- **Opt-In Pre-Dialogue Checkpoints (Experimental, Off by Default)**: In Awareness or Omniscience, open Status during free roam and press the toggle twice within six seconds. Two temporary saves rotate about every 15 seconds when permitted (configurable from 10 to 60 seconds). The mod checks ZIP, UTF-8 and JSON data in the background. Press `F5` during dialogue to pin the latest eligible pre-dialogue checkpoint and load it by name (`C41-...`) from the game's Load menu.

**v0.21.5**　The preset picker and launcher now show painted portraits. Warm gold arrows stay fixed on the ground and disappear as you pass them. The route updates when you leave the path or the target moves. This update also revises achievement hints and names, adds a six-second confirmation countdown and captures native save thumbnails. Status shows the last kept name. Shorter tab labels fit the page, and the footer follows your key bindings. Composite previews use enhanced lighting. World effects hide while the casebook is open.

Up to two temporary files rotate in the current session. Kept files, earlier sessions and interrupted writes can leave additional saves. Keep a separate manual save. Steam pop-ups, cloud sync and multi-hour play remain untested.

### Installation
1. Install **BepInEx 6.0.0-be.755 (Unity IL2CPP win-x64)** into your *Disco Elysium* folder and launch once to generate `BepInEx/plugins/`. Exit the game before copying the plugin.
2. Download `Casebook41-v0.21.5.zip` from **Releases** (not the auto-generated archive) and extract `BepInEx/plugins/Casebook41` into your game's `BepInEx/plugins/` folder.
3. Press `F7` to toggle the casebook, `F8` to open Status in free roam (language, orb style, experimental checkpoints). Choose a preset from the main menu or Options.

### Uninstall only

Quit the game and run `BepInEx/plugins/Casebook41/Uninstall-Casebook41.cmd` only when removing the plugin. This keeps settings and saves.

---

## 版权与支持 / License & Support

- 本 Mod 永久免费、保留所有权利（详见 [LICENSE.txt](LICENSE.txt)），**严禁未经授权的二次分发与任何形式的商业倒卖**。
- 第三方致谢：[NonVisualCalculus](licenses/NonVisualCalculus-MIT.txt)（MIT License，仅适用于其中列明的第三方组件）。

<sub>如果这份卷宗帮你少走了弯路，欢迎自愿请我喝一杯咖啡（完全随缘，无任何功能限制）：<a href="https://ko-fi.com/yinwuliumo">Ko-fi（海外 / PayPal）</a>，或点击下方展开微信赞赏码。<br>
<em>Casebook 41 is free for personal use (All Rights Reserved; no unauthorized reuploads or paid redistribution). If it made your time in Martinaise smoother, feel free to optionally buy me a coffee on <a href="https://ko-fi.com/yinwuliumo">Ko-fi</a>.</em></sub>

<details>
<summary><sub>国内玩家：点击展开微信赞赏码（自愿随缘请喝一杯咖啡）</sub></summary>

<br>

<img src="docs/wechat-reward.jpg" alt="音无六墨 微信赞赏码" width="260">

<sub><em>“Happiness is truly incredible.” —— 感谢你的支持。</em></sub>

</details>
