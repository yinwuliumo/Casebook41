# Casebook 41（41号卷宗）· 安装与卸载

**版本** v0.21.5  
**适用版本**《极乐迪斯科：最终剪辑版》Windows Steam 构建 `23980936`  
**前置** BepInEx **6.0.0-be.755 · Unity IL2CPP · Windows x64**，需单独下载。  
[BepInEx 官方下载列表](https://builds.bepinex.dev/projects/bepinex_be) · [官方 IL2CPP 安装说明](https://docs.bepinex.dev/master/articles/user_guide/installation/unity_il2cpp.html)

> **兼容性重要提示**：本 Mod 仅在未安装其他玩家 Mod 的环境中完成验证，**未进行与其他任何 Mod 的兼容性测试，不建议同时安装多个 Mod**。安装前建议自行备份重要存档。

## 安装

1. 完全退出游戏。打开《极乐迪斯科》游戏安装目录，找到直接包含 `disco.exe` 的文件夹（在 Steam 库中右键游戏 → **管理** → **浏览本地文件**）。
2. 第一次安装 BepInEx 时，下载文件名以 `BepInEx-Unity.IL2CPP-win-x64-6.0.0-be.755` 开头的压缩包。将包内文件解压到 `disco.exe` 所在目录，使 `winhttp.dll`、`doorstop_config.ini` 和 `BepInEx` 与它并列。启动游戏一次，等到主菜单出现后退出。已经装好该版本 BepInEx 时跳过此步。
3. 解压本 Mod 安装包，将其中的 `BepInEx/plugins/Casebook41` 文件夹复制到游戏目录里的 `BepInEx/plugins/` 下。升级时用新版文件覆盖原有 `Casebook41` 文件夹里的同名文件。

```text
游戏目录/
  disco.exe
  winhttp.dll
  doorstop_config.ini
  BepInEx/plugins/Casebook41/
    Casebook41.dll
    Uninstall-Casebook41.cmd
```

## 打开卷宗

主菜单或「选项」左下角的「RCM 卷宗档位」可选择 **洞悉 / 神觉 / 全知**。默认是神觉。进游戏后可点击左上角的「现场卷宗」，或者按 **F7**。**F8** 直达同一卷宗的「状态」页。点右上角的 × 关闭。

卷宗内的页签、筛选与动作都可点击。「状态」页可看日期、时刻和金是否同行，并可一键切换界面语言（自动 / English / 中文）、场景思绪光球样式（默认「混沌放射」，可切回「经典旋涡」）以及神觉和全知档的实验性对话前留档（默认关闭）。神觉和全知在「随身」页看工具、装备及烟酒药物，去「配装」页可演练换装并恢复最近一次配装；普通对话中按 F7 可针对可见红/白检定「现场换装」（仅调整 9 个衣物槽，不碰手持物）。全知档还有「图鉴」和「成就」页（支持分类筛选全 45 项成就），点开可查看触发线索，内容可能剧透。旧 Alt 组合键默认关闭，可在「状态」页开启。

看建筑、室内、梦境和隐藏入口时，选全知，打开「现场卷宗 → 图鉴 → 隐秘卷宗」。点击具体条目才显示线索，富翁集装箱条目还显示当前存档的入口状态。

如果 F7、F8 没反应，先在褴褛飞旋大厅等可自由行动的场景试一下，再打开 `BepInEx/LogOutput.log`，搜索 `Casebook 41 loaded`。找不到时，检查上面的目录结构和 BepInEx 文件名。日志中显示已加载但按键没反应时，可检查 `BepInEx/config/casebook41.disco.mod.cfg` 里的 `[Keys]` 设置。

### 更新、档位与留档

- 更新前退出游戏并另存重要存档。覆盖同名插件目录，确认没有重复的 DLL。曾使用早期测试插件的玩家，请先移除测试插件。已有同 ID 的配置会沿用，包括留档开关。
- 洞悉、神觉、全知分别开放 3、7、9 个页签。场景特效在打开卷宗后隐藏。全知包含剧透，打开普通图鉴才会记录当前区域，本次会话的记录会在读档后清除。45 项成就均有提示，部分条目提供本地判断。未连接 Steam 时可继续查看线索。
- 普通对话中按 F7 选择可操作的检定，查看配装预览。优先以少量换装达到所选目标。符合条件时点击「现场换装」，原版显示的成功率会刷新。需要时在自由行动时恢复最近一套衣物。
- 实验留档默认关闭。神觉或全知下按 F8，在 6 秒内点击两次开关。首次点击会显示确认倒计时，切页会取消。默认约每 15 秒尝试调用原版保存，间隔可在配置中设为 10–60 秒。
- 普通对话中按 F5，或在 F7 的「选项」页点击「留档」，将最近可用的同场景对话前档位移出轮换。请记下完整 C41- 名称，从原版「读取游戏」按名选择。状态页会暂时显示最近保留的短名。F9 仍读取原版快速存档。
- 本轮至多轮换两份临时档。保留档、此前会话与中断的存档可能额外占用空间。写入可能引起短暂停顿或改变列表顺序。若出现暂停提示，请先手动保存并检查日志。缩略图仅供辨认，请保留独立的手动档。联机成就弹窗、云同步与数小时连续运行尚未验证。

## 仅在需要卸载时执行

1. 完全退出游戏。
2. 在游戏目录里打开 `BepInEx/plugins/Casebook41`，双击 **`Uninstall-Casebook41.cmd`**。
3. 看到 `Casebook 41 uninstalled` 即可。工具只移除 `Casebook41.dll`，保留 BepInEx、插件设置和存档。以后重新复制原包里的文件即可恢复。

也可以在游戏退出后手动删除这个目录里的 `Casebook41.dll`，效果相同。

## 版权与使用说明

本 Mod 永久免费，保留所有权利（详见同目录 [`LICENSE.txt`](LICENSE.txt)），**严禁未经授权的二次转载与任何形式的收费倒卖**。如您是付费获得的，请立即退款并举报。第三方 MIT 致谢见 [`licenses/NonVisualCalculus-MIT.txt`](licenses/NonVisualCalculus-MIT.txt)。

<sub>如果这份卷宗帮你少走了弯路，欢迎自愿请我喝一杯咖啡（完全随缘，无任何功能限制）：海外 [Ko-fi](https://ko-fi.com/yinwuliumo) · 国内微信赞赏码见安装包内 `docs/wechat-reward.jpg`。</sub>

---

# Casebook 41 · Install and Uninstall

**Version** v0.21.5  
**Game** Disco Elysium: The Final Cut, Windows Steam build `23980936`  
**Required loader** BepInEx **6.0.0-be.755 · Unity IL2CPP · Windows x64**, downloaded separately.  
[Official BepInEx builds](https://builds.bepinex.dev/projects/bepinex_be) · [Official IL2CPP installation guide](https://docs.bepinex.dev/master/articles/user_guide/installation/unity_il2cpp.html)

> **Compatibility Notice**: This mod was verified without any other gameplay or UI mods. **Compatibility with other mods has NOT been tested; installing multiple mods together is not recommended.** Backing up your saves before installing any mod is always good practice.

## Install

1. Quit the game completely. Open your *Disco Elysium* game folder and locate the directory that directly contains `disco.exe` (in Steam: right-click the game → **Manage** → **Browse local files**).
2. For a first-time BepInEx install, download the archive whose name begins with `BepInEx-Unity.IL2CPP-win-x64-6.0.0-be.755`. Extract its contents into the folder containing `disco.exe` so that `winhttp.dll`, `doorstop_config.ini`, and the `BepInEx` folder sit beside the executable. Launch the game once, wait for the main menu, and quit. Skip this step if that BepInEx build is already installed.
3. Extract the Casebook 41 package and copy its `BepInEx/plugins/Casebook41` folder into the game's `BepInEx/plugins/` folder. To update, replace matching files in the existing `Casebook41` folder.

```text
Game folder/
  disco.exe
  winhttp.dll
  doorstop_config.ini
  BepInEx/plugins/Casebook41/
    Casebook41.dll
    Uninstall-Casebook41.cmd
```

## Open the casebook

Auto follows the game language. In free roam, press **F8** to open Status, then use the language button to cycle through (`Auto` / `English` / `中文`). In the main menu or Options, use **RCM Preset** in the lower-left corner to choose **Insight**, **Awareness**, or **Omniscience**. Awareness is the default. In an explorable scene, click **Field file** in the upper-left corner or press **F7**. **F8** opens the Status tab in the same dossier. Click `×` to close it.

Use the mouse to switch tabs, filters, and actions. **Status** shows the in-game day, time, Kim's companion status, Thought-Orb VFX style toggle (Chaotic Radial by default, Classic Swirl optional), and the experimental pre-dialogue checkpoint toggle in Awareness and Omniscience (off by default). Awareness and Omniscience offer **Items** for tools and substances and **Outfit** for outfit changes and undo (plus **Equip now** during dialogue for visible checks; only the 9 clothing slots are changed and held items are never touched). Omniscience also offers **Archive** for the categorized field compendium and **Awards** for all 45 achievement hints with optional spoilers. Legacy Alt combinations are disabled by default and can be enabled on the Status tab.

In Omniscience, open **Field file → Archive → Secrets** to browse buildings, interiors, dreams, and hidden entrances. Select an entry to reveal its trigger. The billionaire's shipping container also shows its current status.

If neither key works, try in an explorable area such as the Whirling-in-Rags lobby. Then open `BepInEx/LogOutput.log` and search for `Casebook 41 loaded`. If the message is missing, check the folder layout and BepInEx archive name above. If the mod loaded, check the `[Keys]` section in `BepInEx/config/casebook41.disco.mod.cfg`.

### Updating and using checkpoints

- Exit the game and back up important saves. Replace the same plugin folder. Remove older test plugins and check for duplicate DLLs. Settings from the same plugin ID persist, including the save toggle.
- Insight, Awareness and Omniscience offer 3, 7 and 9 tabs. World effects hide while the casebook is open. Omniscience contains spoilers. Opening the regular Archive records the area for this session. Loading a save clears it. All 45 entries have hints. Only some have local checks. Hints work offline.
- In ordinary dialogue, press F7, select an available check and preview the outfit. The planner favours fewer swaps to meet the target. Choose Equip now when available to refresh native odds. You can restore your last outfit in free roam.
- Experimental saves default to off. In Awareness or Omniscience, press F8 in free roam and select the toggle twice within six seconds. Switching tabs cancels confirmation. When allowed, the game attempts a save about every 15 seconds by default. The configurable range is 10–60 seconds.
- In ordinary dialogue, press F5 or use Keep under F7 → Choices. Note the full C41- name and select it from the original Load menu. The Status page temporarily shows the last kept name. F9 still loads QuickSave.
- Up to two temporary saves rotate in the current session. Kept saves, interrupted writes and earlier sessions may leave extra files. Saves can briefly pause play or change the list order. If rotation pauses, make a manual save and check the log. Thumbnails help identify files. Keep a separate manual save. Steam pop-ups, cloud sync and extended play remain untested.

## Uninstall only

1. Quit the game completely.
2. Open `BepInEx/plugins/Casebook41` in your game folder and double-click **`Uninstall-Casebook41.cmd`**.
3. Wait for `Casebook 41 uninstalled`. The tool removes only `Casebook41.dll` and keeps BepInEx, mod settings, and saves. To reinstall, copy the files from the package again.

You can also remove `Casebook41.dll` from this folder manually after quitting the game.

## License & Optional Support

Casebook 41 is free for personal use (All Rights Reserved; see [`LICENSE.txt`](LICENSE.txt)). **Unauthorized reuploads and any form of paid redistribution are strictly prohibited.** Third-party MIT attribution: [`licenses/NonVisualCalculus-MIT.txt`](licenses/NonVisualCalculus-MIT.txt).

<sub>If this casebook made your time in Martinaise smoother, feel free to optionally buy me a coffee: [Ko-fi](https://ko-fi.com/yinwuliumo) · WeChat QR inside package: `docs/wechat-reward.jpg`.</sub>
