# HarmonyBeats

HarmonyBeats 是一个面向 HarmonyOS API 16 的本地音乐播放器示例工程，采用深色主题与 ArkTS 组件化结构，包含本地媒体扫描、AVPlayer 播放控制、AVSession 会话同步、歌单管理、桌面卡片和 InsightIntent 能力声明。

![screenshot](docs/screenshot.png)

## 功能列表

- 本地音频扫描，读取系统媒体库中的音频资源
- 歌曲 / 专辑 / 艺术家 / 歌单四大 Tab 页面
- 全屏播放器：进度条、播放控制、播放模式切换、旋转封面动画
- 底部 MiniPlayer 悬浮控制条
- AVSession 元数据和播放状态同步
- 数据库存储歌曲、歌单、播放历史
- 均衡器预设面板（Normal / Pop / Classical / Rock / Vocal）
- 2x4 桌面卡片占位实现
- InsightIntent 配置占位

## 技术架构图

```text
+------------------------------------------------------+
|                    HarmonyBeats UI                   |
|  MainPage / PlayerPage / Detail Pages / Settings     |
+---------------------------+--------------------------+
                            |
                            v
+------------------------------------------------------+
|      Reusable Components + Tabs + Global AppState    |
|  SongItem / AlbumCard / MiniPlayer / EqualizerPanel  |
+---------------------------+--------------------------+
                            |
          +-----------------+------------------+
          v                                    v
+-----------------------------+   +-----------------------------+
|        Core Services        |   |        Data Layer           |
| PlayerService               |   | DatabaseHelper              |
| MediaScanService            |   | SongDao / PlaylistDao       |
| AVSessionService            |   +-----------------------------+
| EqualizerService            |
+-----------------------------+
          |
          v
+------------------------------------------------------+
|     HarmonyOS Platform Capabilities (API 16)         |
| photoAccessHelper / AVPlayer / AVSession / Form      |
+------------------------------------------------------+
```

## 项目结构

```text
HarmonyBeats/
├── AppScope/
├── docs/
├── entry/
│   └── src/main/
│       ├── ets/
│       ├── module.json5
│       └── resources/
├── build-profile.json5
├── hvigorfile.ts
├── oh-package.json5
└── README.md
```

## 安装说明

1. 使用 DevEco Studio 打开项目根目录。
2. 确认本地已安装 HarmonyOS API 16 SDK 与 hvigor / ohpm 工具链。
3. 根据你的签名环境调整 `build-profile.json5` 中的 signing 配置。
4. 同步依赖后构建并运行到 HarmonyOS 设备或模拟器。
5. 首次进入应用后授予媒体读取权限，再执行本地扫描。

## 鸿蒙特色功能说明

- **AVPlayer**：使用 `media.createAVPlayer()` 创建播放器实例，而不是旧版 AudioPlayer。
- **媒体扫描**：基于 `photoAccessHelper` 访问系统媒体库，读取本地音频资源。
- **桌面卡片**：通过 FormExtensionAbility + `formBindingData` 提供桌面播放器信息。
- **InsightIntent**：在 `insight_intent.json` 中声明智能意图入口，便于后续接入系统智能分发。
- **ArkUI 状态管理**：项目按要求采用 `@ObservedV2` / `@Trace` 组织模型与全局状态。

## 说明

- 当前仓库中的图标与截图为占位资源。
- 均衡器服务当前提供预设选择与状态同步结构，便于后续接入更底层音频效果实现。
- 若不同 HarmonyOS SDK 小版本的类型签名存在差异，请在 DevEco Studio 中根据实际 SDK 提示做轻微调整。
