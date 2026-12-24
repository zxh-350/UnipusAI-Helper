<p align="center">
  <img src="website/public/favicon.svg" alt="UnipusAI-Helper" width="88" height="88" />
</p>

<h1 align="center">UnipusAI-Helper</h1>

<p align="center">
  U 校园 AI 版自动化学习助手（增强 Fork 版）：适配「学习时长 + 正确率 ≥ 50%」双条件过关规则，支持已提交题重做、限流冷却自动续跑与免 Key 本地免费 TTS。
</p>

<p align="center">
  <a href="https://github.com/zxh-350/UnipusAI-Helper/tree/userscript-dist"><img alt="Userscript" src="https://img.shields.io/badge/userscript-v1.0.1--fork.1-007AFF"></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/license-AGPLv3-blue.svg"></a>
  <a href="https://github.com/YSJohnson/UnipusAI-Helper/pull/198"><img alt="Upstream PR" src="https://img.shields.io/badge/upstream%20PR-%23198-28A745"></a>
  <a href="https://github.com/zxh-350/UnipusAI-Helper/raw/userscript-dist/unipus-ai-helper.user.js"><img alt="Install" src="https://img.shields.io/badge/%E4%B8%80%E9%94%AE%E5%AE%89%E8%A3%85-Fork%E5%A2%9E%E5%BC%BA%E7%89%88-007AFF"></a>
</p>

<p align="center">
  <a href="https://github.com/zxh-350/UnipusAI-Helper/raw/userscript-dist/unipus-ai-helper.user.js"><b>一键安装脚本（本 Fork 版）</b></a> ·
  <a href="https://cdn.jsdelivr.net/gh/zxh-350/UnipusAI-Helper@userscript-dist/unipus-ai-helper.user.js"><b>jsDelivr 镜像安装</b></a> ·
  <a href="#本-fork-修正与增强内容">修正内容</a> ·
  <a href="#快速开始">快速开始</a> ·
  <a href="#使用指南">使用指南</a> ·
  <a href="#支持题型">支持题型</a> ·
  <a href="#常见问题">常见问题</a> ·
  <a href="CHANGELOG.md">更新日志</a>
</p>

<br />

| 任务页 | 日志页 | 设置页 | 学习时长 |
| :---: | :---: | :---: | :---: |
| <img src="docs/images/js1.png" alt="任务页" width="210" /> | <img src="docs/images/js2.png" alt="日志页" width="210" /> | <img src="docs/images/js3.png" alt="设置页" width="210" /> | <img src="docs/images/js4.png" alt="学习时长" width="210" /> |

<p align="center">
  <sub>安装前可直接访问 <a href="https://ysjohnson.github.io/UnipusAI-Helper/">在线交互体验</a> 预览完整工作台。</sub>
</p>

---

## 本 Fork 修正与增强内容

> [!IMPORTANT]
> 本仓库基于 [YSJohnson/UnipusAI-Helper](https://github.com/YSJohnson/UnipusAI-Helper)（AGPLv3）派生，针对**「学习时长 + 正确率 ≥ 50%」双条件计分课程**、**无样音口语题 TTS 缺失**及**提交限流中断**问题进行了以下修正与增强（全部 785 项油猴端单元测试已通过）：

| 修正的问题 | 本 Fork 改动内容 | 使用方式 |
| --- | --- | --- |
| **无样音口语 / 录音题因 `TTS 已关闭` 失败**（如 `Passage 2-1`） | 脚本**默认自动开启本地免费 TTS**（`http://127.0.0.1:18765/tts`），配套免 Key 本地服务（[local_tts_server.py](local_tts_server.py) / [启动本地TTS服务.bat](启动本地TTS服务.bat) / [设置TTS开机自启.bat](设置TTS开机自启.bat)，Edge-TTS 优先 + Windows SAPI5 离线兜底） | 双击一次 `设置TTS开机自启.bat`（后台静默自启无黑框），或按需双击 `启动本地TTS服务.bat`；脚本内无需额外配置即可自动合成语音 |
| **之前未满时长已交卷的题目被判 `already_done` 直接跳过** | 新增 **「重做已提交题」**（`force_redo_submitted`，默认关闭）：支持 v2 / v3 已提交与解析视图自动点击「重新作答」重新交卷，批量选择混合状态时保留已完成勾选 | 需补交未计分板块时在设置页开启「重做已提交题」，补完后再关闭即可 |
| **「学习时长 + 挂满后提交」多轮提前交卷 / 50% 过关线未适配** | 多轮轮播计划改为仅在各题**最后一轮**挂满后再触发提交；恢复批量挂满提交的低分重做；将 v3 正确率拒绝提示正则泛化为 `未达到 XX%`；为 50%–60% 目标正确率补充 50% 错题下限保护；遇到「本单元学习时间」提示弹窗时输出日志告警 | 切换到「学习时长」模式并勾选「挂满后提交」，按平台要求填足时长后运行 |
| **触发平台提交限流（`600001` / `600002`）停跑需手动点击继续** | 新增 **「限流自动续跑」**（`rate_limit_auto_resume`，**默认开启**）与 **「限流冷却 (分钟)」**（`rate_limit_wait_minutes`，范围 1–60，默认 `3` 分钟），冷却期间顶部横幅显示实时倒计时，支持随时点「停止处理」取消 | 安装即默认生效（3 分钟后自动续跑），也可在设置页调整冷却分钟数或关闭 |

**本 Fork 本地构建最新脚本：**

```bash
cd userscript && npm ci && npm run build
# 构建产物输出至仓库根目录 dist/unipus-ai-helper.user.js，拖入油猴 / 脚本猫覆盖安装即可
```

---

## 核心能力

- **双代播放器适配**：覆盖旧版 `course-v2` 与新版 `course-v3`（跨域 iframe），自动感知 SPA 路由切换。
- **官方答案优先 + AI 兜底**：客观题直取官方答案并按天缓存；主观题与未命中题交由 OpenAI 兼容模型作答，内置多家服务商预设与模型拉取。
- **纯浏览器虚拟麦克风 + 免 Key 本地 TTS**：跟读、配音与角色扮演直接注入教材原声；无样音开放口语既可配在线 TTS，也可一键接入本仓库内置的**本地免费 TTS 服务（Edge-TTS 优先 + Windows SAPI5 离线兜底）**，无需虚拟声卡与付费语音 Key。
- **双条件过关与无人值守续跑**：支持目录扫描、批量断点续跑、目标正确率控分（含 `50%` / `60%` 错题下限保护）、**重做已提交题**、**限流冷却自动续跑（默认 3 分钟，含实时倒计时）**，以及**「学习时长 + 挂满后提交」**（多轮仅末轮提交 + 批量低分重做）。
- **原生悬浮工作台**：Shadow DOM 样式隔离，支持浅 / 深色主题、位置记忆，以及一键导出脱敏日志与页面结构快照。

---

## 快速开始

### 1. 安装脚本管理器并开启权限

安装 [Tampermonkey（篡改猴）](https://www.tampermonkey.net/)或 [ScriptCat（脚本猫）](https://docs.scriptcat.org/)。

Edge / Chrome 首次使用需打开 `edge://extensions/`（或 `chrome://extensions/`）→ 篡改猴 **「详细信息」** → 开启 **「允许用户脚本」**（旧版浏览器开启右上角「开发人员模式」）：

| ① 打开篡改猴「详细信息」 | ② 开启「允许用户脚本」 |
| :---: | :---: |
| ![点击篡改猴详细信息](docs/images/tampermonkey1.png) | ![勾选允许用户脚本](docs/images/tampermonkey2.png) |

### 2. 安装脚本

点击下方链接，在弹出的脚本管理器页面确认安装本 Fork 增强版（`v1.0.1-fork.1`，已内置上述全部修复与默认设置，后续自动从本仓库同步更新）：

- **[一键安装 `unipus-ai-helper.user.js`（本 Fork 最新版）](https://github.com/zxh-350/UnipusAI-Helper/raw/userscript-dist/unipus-ai-helper.user.js)**
- **[jsDelivr 国内镜像安装](https://cdn.jsdelivr.net/gh/zxh-350/UnipusAI-Helper@userscript-dist/unipus-ai-helper.user.js)**

<details>
<summary>从源码本地构建与测试</summary>

```bash
git clone https://github.com/zxh-350/UnipusAI-Helper.git
cd UnipusAI-Helper/userscript && npm ci && npm run check
# 构建产物输出至仓库根目录 dist/unipus-ai-helper.user.js，直接拖进浏览器覆盖安装即可
```

开发架构、配置项与调试说明见 [userscript/README.md](userscript/README.md)。上游原版见 [YSJohnson/UnipusAI-Helper](https://github.com/YSJohnson/UnipusAI-Helper)（相关改动已提交 [PR #198](https://github.com/YSJohnson/UnipusAI-Helper/pull/198)）。

</details>

### 3. 首次授权并唤出工作台

1. 登录 [U 校园](https://ucloud.unipus.cn/home) 或进入任意课程目录页，页面右下角出现悬浮工作台即安装生效。
2. 首次请求官方答案或大模型接口时，篡改猴会弹出跨源资源访问提示，请点击 **「总是允许全部域名」**（请勿点拒绝或放任超时）。

<p align="center">
  <img src="docs/images/tampermonkey3.png" alt="油猴跨源资源访问提示：点击总是允许全部域名" width="660" />
</p>

> [!NOTE]
> 请勿手动开启 `@noframes`，否则新版 `course-v3`（`ipub.unipus.cn`）跨域答题页面无法注入。

---

## 使用指南

### 1. 配置大模型接口与本地免费 TTS（按需）

大模型用于做主观题 / 开启 AI 兜底的题目，建议填写：

- **主观题 / AI 兜底**：切到工作台 **「设置」** 页 → 在 **「选择提供商」** 中选用预设（或保持自定义 OpenAI 兼容接口）→ 填写 **接口地址**、**API Key** 与 **模型名称**（也可点击 **「拉取模型清单」** 直接选择）→ 点击 **「测试接口」** 确认连通 → 点击 **「保存配置」**。
- **免 Key 本地免费 TTS（脚本已默认开启，解决无样音口语 / 录音题报错）**：
  1. 推荐双击一次仓库根目录的 [`设置TTS开机自启.bat`](设置TTS开机自启.bat)（会在 Windows 启动项写入静默后台脚本并立即启动，无黑框窗口；随时可用 [`取消TTS开机自启.bat`](取消TTS开机自启.bat) 撤销），也可按需临时双击 [`启动本地TTS服务.bat`](启动本地TTS服务.bat)。
  2. 脚本默认已开启 **「本地免费 TTS（Edge / Windows SAPI5，免 Key）」**（`http://127.0.0.1:18765/tts`）；如果你此前安装过旧版且保留了旧配置，可在设置页点击 **「恢复默认」** 或在 **「语音识别与合成 (STT / TTS)」→「TTS 预设」** 选中「本地免费 TTS」并保存。
- **按需扩展**：带图题可在「更多模型参数」中开启 **「题目截图答题」** 并搭配多模态模型；听力转写或云端语音合成亦可在 **「语音识别与合成 (STT / TTS)」** 中选用腾讯云 ASR / 硅基流动 / OpenAI / Groq 预设。

### 2. 进入课程目录页并扫描任务

1. 在浏览器中进入 **「我的课程」** → 选择目标课程，打开展示单元列表的 **「教程目录」** 页面：

<p align="center">
  <img src="docs/images/5.png" alt="U 校园教程目录页面" width="660" />
</p>

2. 在工作台 **「任务」** 页点击 **「扫描全部」** 读取整本教材任务；若只需处理当前所在单元，点击 **「扫描本单元」**。
3. 扫描完成后可逐项勾选，或使用快捷按钮（如 **「未完成必修」**）、状态筛选、关键词搜索与 **「排除不计分」** 快速选定目标任务。

### 3. 批量处理

1. 选好任务后点击 **「批量处理勾选」**，工作台会自动切换到 **「日志」** 页，依次打开任务页、作答、提交并返回目录继续下一项。
2. 每完成一项会自动取消勾选并更新状态与得分；过程中可随时点击 **「停止处理」**，剩余勾选会自动保留，再次点击 **「批量处理勾选」** 即可**断点续跑**。如需补交之前在时长不足时已提交过的题目，可在设置中开启 **「重做已提交题」**，开启后混合勾选不再剔除已完成项并会自动点「重新作答」重交。
3. 若提交过快触发平台提交限流（`600001` / `600002`），脚本已**默认开启「限流自动续跑」**（冷却 `3` 分钟，支持 `1–60` 分钟自定义）：会自动停止当前提交并保留未完成勾选，顶部横幅显示实时倒计时，冷却结束后自动继续处理；期间随时可点击 **「停止处理」** 取消倒计时（也可在设置页关闭自动续跑）。

### 4. 单页快捷处理与自动提交

1. 如只需处理某一个页面，手动在浏览器中打开目标题目，点击工作台 **「处理当前页」**：

<p align="center">
  <img src="docs/images/7.png" alt="单页题目作答示例" width="660" />
</p>

2. 默认开启 **「自动提交」**，作答完成后会在短暂延迟后自动交卷并进入答题小结；若页面按钮结构特殊未命中，日志会提示手动提交：

<p align="center">
  <img src="docs/images/3.png" alt="自动提交后的答题小结" width="660" />
</p>

### 5. 学习时长模式（推荐用于「时长 + 正确率」双条件课程）

1. 在工作台 **「任务」** 页顶部将工作模式从 **「自动作答」** 切换为 **「学习时长」**。
2. 选择预设时长或输入自定义分钟数：在目录页扫描勾选题目后点击 **「开始学习时长」** 可自动分段轮播挂机；已打开具体题目页时也可直接点击 **「仅挂当前页」**（单板块按精确分钟数停留，无随机抽样与拆段波动）。
3. 勾选 **「挂满后提交」** 可在每题停留时长挂满后自动作答并提交：
   - 当总时长较长被护栏拆成多轮轮播时，前面轮次只挂时长，**仅在各题最后一轮挂满后触发提交**，避免未满要求时长提前交卷；
   - 批量挂满提交若当次得分未达标会自动带解析重做；
   - 如需补交之前已秒交但未计入有效成绩的板块，在设置页同时开启 **「重做已提交题」** 即可在挂满后自动点击「重新作答」重新交卷。
4. 运行中支持自动静音播放、**「跳过本题」** 动态重分摊剩余时长、随时停止、限流冷却自动续跑与刷新/断点原地续提交。

<details>
<summary>展开查看常用设置项与扩展菜单说明</summary>

#### 常用设置项（工作台「设置」页）

| 设置项 | 默认值 | 说明 |
| --- | --- | --- |
| **官方答案接口** | 开启 | 客观题优先直取官方答案并按天缓存；关闭后切换为纯 AI 作答 |
| **自动提交** | 开启 | 作答完成后自动点击提交；关闭后仅填写不交卷，方便人工核对 |
| **排除不计分** | 关闭 | 扫描与批量勾选时自动跳过不计分任务 |
| **词汇题录音** | 开启 | 开启时逐词跟读录音；关闭时直接翻页不录音 |
| **重做已提交题** | 关闭 | 开启后支持 v2 / v3 已提交与解析视图自动点击「重新作答」重交，批量混合勾选不剔除已完成项 |
| **限流自动续跑** | **开启** | 触发 `600001` / `600002` 提交限流后自动等待冷却并续跑，顶部横幅显示实时倒计时 |
| **限流冷却 (分钟)** | `3` | 限流自动续跑等待时长（`1–60` 分钟） |
| **跳过录音模式** | 关闭 | 可选 `仅跟读`（跳过跟读/配音/角色扮演，保留自由口语）或 `全部录音` |
| **目标正确率** | `100` | 可填单值（如 `85`）或区间（如 `80-90`），按题组配额控分并内置 `50%` / `60%` 错题下限保护 |
| **重做阈值与视频倍速** | `80` / `70` / `2` | 折叠项：普通题与录音题低于达标分自动重做，视频播放倍速支持 `0.25–4` |
| **语音识别与合成 (STT / TTS)** | **TTS 默认开启** | 折叠项：默认启用 **本地免费 TTS（`http://127.0.0.1:18765/tts`）**，另内置腾讯云 ASR、硅基流动、OpenAI、Groq 等云端预设 |
| **调试与配置导入导出** | — | 折叠项：支持调试日志、JSON 配置导入/导出、恢复默认；「设置」页顶部支持切换深色模式 |

#### 脚本管理器扩展菜单

点击浏览器工具栏中的篡改猴 / 脚本猫图标，可直接使用 6 条快捷命令：**显示 / 隐藏工作台**、**折叠 / 展开工作台**、**重置工作台位置**、**快速处理当前页**、**清除官方答案缓存**、**导出当前页面结构快照**。

</details>

---

## 支持题型

项目已基本完成对 U 校园所有主流教材的适配，覆盖新旧双代播放器中的绝大多数题型：

| 类别 | 已适配题型 |
| --- | --- |
| 选择与判断 | 单选、多选、判断、判断改错、听力选择、视频选择、词汇测试、单元测试（含跨域 iTest 试卷） |
| 填空与词汇 | 普通填空、听力填空 / 听写、选词填空、下拉填空（含图片 / 图文下拉）、首字母填空、中文括注填空、词汇闪卡 |
| 匹配与排序 | 人物 / 信息匹配、段落匹配、拖拽排序、React Flow 连线匹配 |
| 阅读与主观题 | 阅读问答、My Voice 文本回答、翻译、写作、视频 Summary、讨论区发帖、量表 / 滑块 / 星级自评、自评清单 |
| 音视频与口语 | 音视频播放、视频弹窗题、词汇 / 句子 / 段落跟读、视频配音、对话挖空口语、角色扮演、开放 / 限时自主口语、带图口语 |

> **不适配范围**：AI 实时口语对话、多文件 / 附件上传类任务会自动识别并跳过。

---

## 常见问题

- **没有出现工作台，或误点了跨源「拒绝」？**
  确认已开启「允许用户脚本」并刷新页面；隐藏后可从扩展菜单点击「显示 / 隐藏工作台」恢复。误点跨源拒绝可在篡改猴管理面板 → 本脚本 →「设置」的域名白名单中重新允许。
- **不想配大模型 API，或想纯 AI 作答？**
  官方答案接口默认开启并覆盖多数客观题，留空 API 即可使用（遇到主观题自动跳过）；想纯 AI 作答在设置中关闭「官方答案接口」即可。
- **听力转写与无样音口语（如 `Passage 2-1`）怎么处理？**
  自带原声的跟读、配音与角色扮演无需配置；无样音自由 / 限时口语已默认启用本地免费 TTS，只需双击一次 `设置TTS开机自启.bat`（或临时运行 `启动本地TTS服务.bat`）即可免 Key 自动合成语音；听力转写需在设置中配置在线 STT 接口。
- **为什么正确率已达标，平台仍显示未过关或不计成绩？**
  部分课程要求**同时满足「板块学习时间」与「正确率 ≥ 50%」**才计有效成绩。未交过的板块请用「学习时长」模式勾选 **「挂满后提交」**（填比要求多 2 分钟的时长）；之前已秒交过的板块请在设置开启 **「重做已提交题」** 再挂满重交，补完后关闭该开关。
- **如何控分、跳过录音，以及遇到提交限流怎么办？**
  在设置中调整 `target_accuracy`（如 `85` 或 `80-90`）与 `skip_record_mode`（`follow_aloud` / `all`）。触发平台限流（`600001` / `600002`）时脚本已默认开启 **「限流自动续跑」**（3 分钟倒计时冷却后自动继续），无需守在电脑前手动点击。
- **遇到未适配题型或作答异常如何反馈？**
  带图题请先确认开启 `screenshot` 并使用多模态模型。反馈时请在题目页打开工作台「日志」→ 点击 **「导出结构」** 与 **「导出」**（已自动脱敏），附在 [Issue](https://github.com/YSJohnson/UnipusAI-Helper/issues) 中。

---

## 最新更新

### 本 Fork 增强（已向上游提交 [PR #198](https://github.com/YSJohnson/UnipusAI-Helper/pull/198)）

- `[feat]` 新增免 Key 本地免费 TTS 服务（`local_tts_server.py` / `启动本地TTS服务.bat`，Edge-TTS + Windows SAPI5 兜底）及设置页「本地免费 TTS」一键预设
- `[feat]` 新增「重做已提交题」（`force_redo_submitted`）开关，支持 v2 / v3 已提交与解析视图自动点击「重新作答」重交
- `[feat]` 新增「限流自动续跑」（`rate_limit_auto_resume`）与「限流冷却 (分钟)」（默认 3 分钟）设置，触发 `600001` / `600002` 后显示倒计时并自动续跑
- `[fix]` 修复「学习时长 + 挂满后提交」多轮轮播首轮提前提交问题并恢复批量低分重做；泛化 v3 `未达到 XX%` 拒绝正则、补充 50% 错题下限保护与「本单元学习时间」弹窗日志告警

### 上游基线 · v1.0.0-rc.1

很高兴向大家宣布，**UnipusAI-Helper userscript版今天正式发布 `v1.0.0-rc.1`**！经过十余个早期版本的持续迭代与社区反馈，userscript版已正式成为项目唯一主线，原 Python 桌面版同步转入维护模式。欢迎升级体验并反馈细节问题，一起把 `v1.0.0` 正式版打磨完善。

完整历史见 [CHANGELOG.md](CHANGELOG.md)
- `[feat]` 适配 `course-v2` 限时自主口语题，支持识别录音时限与自动启停录音
- `[fix]` 修复开放口语题复读题干并反复重录的问题，按指令区分跟读与自主回答并复核低分录音（[#180](https://github.com/YSJohnson/UnipusAI-Helper/issues/180)）
- `[fix]` 适配角色扮演题的录音图标点击与整页自动提交
- `[fix]` 识别平台提交限流回执（`600001` / `600002`），触发时停止批量任务并保留剩余勾选（[#181](https://github.com/YSJohnson/UnipusAI-Helper/issues/181)）

---

## Python 桌面版（维护模式）

Python 桌面版（`v3.9.23`）已转入维护模式，不再同步新特性，仅保留给需要 **本地离线 Whisper 转写** 或 **本地 Edge-TTS / Windows SAPI5** 的用户。

<details>
<summary>展开查看 Python 桌面版安装、配置与使用说明</summary>

<br />

<p align="center">
  <img src="docs/images/1.png" alt="Python 桌面工作台" width="760" />
</p>

### 环境要求

- Windows 10 / 11 或 macOS，Python 3.9+（推荐 3.10–3.13），Edge 或 Chrome，FFmpeg（Windows 可自动下载，macOS 用 `brew install ffmpeg`）。

### 安装与启动

```powershell
# Windows
git clone https://github.com/YSJohnson/UnipusAI-Helper.git
cd UnipusAI-Helper
py -m venv .venv
.venv\Scripts\python.exe -m pip install -r requirements.txt
.venv\Scripts\python.exe UnipusAI_Helper.py
```

```bash
# macOS
git clone https://github.com/YSJohnson/UnipusAI-Helper.git
cd UnipusAI-Helper
bash scripts/UnipusAI-Helper.command
```

更新使用 `git pull` 并重装依赖（`config.json` 已忽略不会被覆盖）；跳过启动环境检查可加 `--skip-check`。

### 配置文件（`config.json`）

首次启动自动弹出配置界面，完整模板见 [config.example.json](config.example.json)：

| 字段 | 默认值 | 说明 |
| --- | --- | --- |
| `username` / `password` | `""` | U 校园登录账号与密码 |
| `api_key` / `base_url` / `model` | `""` | OpenAI 兼容接口参数（仅做官方答案覆盖的客观题可留空） |
| `target_accuracy` / `skip_record_mode` | `100` / `"off"` | 客观题目标正确率与录音跳过策略 |
| `score_threshold` / `record_score_threshold` | `80` / `70` | 自动重做达标分 |
| `tts_engine` / `tts_voice` / `tts_proxy` | `"auto"` / `""` / `""` | 本地 TTS 引擎（`auto` / `edge` / `sapi` / `off`）、音色与代理 |
| `browser` / `screenshot` / `answer_api_enabled` | `"edge"` / `false` / `true` | 浏览器后端、多模态识图、官方答案接口开关 |

### 界面与常见问题

![工作台就绪](docs/images/2.png)
![课程目录](docs/images/5.png)
![单页作答](docs/images/7.png)
![答题小结](docs/images/3.png)

- **`edge-tts` 无声或 403**：升级至 `edge-tts >= 7.3.1`，必要时配置 `tts_proxy` 或改用 `tts_engine: "sapi"`。
- **首次听力转写较慢**：会自动下载本地 Whisper `base` 模型（约 140 MB）并缓存。

</details>

---

## 致谢

- 感谢 [UnipusAI](https://github.com/Zzj-klwgxdz/UnipusAI)，桌面版早期借鉴了其解析框架思路与登录状态处理机制。
- 感谢 [MyUserScripts](https://github.com/SSmJaE/MyUserScripts) 与 [UnipusHelperPro](https://github.com/Duster-Cule/UnipusHelperPro)，官方答案接口的解密与认证方案参考了其公开思路。
- 感谢 [TG 小树屋](https://t.me/xiaoshuwu/9057) 的推荐，以及所有提交 PR、反馈问题与参与测试的社区贡献者。

<a href="https://github.com/YSJohnson/UnipusAI-Helper/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=YSJohnson/UnipusAI-Helper" alt="Contributors" />
</a>

---

## 🌟 Star History

如果这个项目对你有帮助，欢迎点个 Star 支持一下！这对我非常重要！

[![Star History Chart](https://api.star-history.com/svg?repos=YSJohnson/UnipusAI-Helper&type=Date)](https://www.star-history.com/#YSJohnson/UnipusAI-Helper&Date)

![访问量](https://api.visitorbadge.io/api/visitors?path=YSJohnson%2FUnipusAI-Helper&label=%E8%AE%BF%E9%97%AE%E9%87%8F&countColor=%23007AFF&style=flat)

---

## License

本项目采用 [AGPLv3](LICENSE) 协议开源；修改版、衍生作品及作为网络服务（SaaS）运行时均须以相同协议开源完整源码。

> [!WARNING]
> 本项目仅用于自动化、Web 交互、语音识别与大模型接口接入的学习研究，请遵守学校、平台规则与相关法律法规。
