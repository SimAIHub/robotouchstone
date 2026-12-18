# SimAIHub RoboTouchstone 使用说明

面向用途的机器人数据验收审计与可训练性验证。

RoboTouchstone 回答一个问题：**这份机器人演示数据，适不适合你说的那个训练/验收用途？** 它独立扫描数据（不依赖供应方说法）、把实测值与声明对照、报告矛盾与证据，全程不改动原始数据集。

**本地优先**：审计引擎在你的机器上运行，不上传数据集、报告、遥测或崩溃数据。注册、购买、许可证交付是独立的可选网络步骤；审计执行本身完全在本地。

[English documentation](../../README.md)

## 关于本仓库

这是 SimAIHub RoboTouchstone 的官方客户分发与文档仓库。仓库有意**不包含**产品源码树。官方分发制品：

- Docker 镜像：`ghcr.io/simaihub/robotouchstone:<版本>`
- GitHub Releases 中的版本化文件：wheel、校验和、发布说明

请勿使用其他 GitHub 账号发布的 RoboTouchstone 镜像或安装包。

## 免费版与付费版

公开下载的就是**免费版**。它本身就有真实价值：永久有效、无需账户、无需联网。

| | 免费版 | Pro / Team / Enterprise |
|---|---|---|
| M1 模仿学习审计：扫描、检测、裁决 | ✓ | ✓ |
| M2–M4、M6–M8（VLA、世界模型、离线强化学习、采购验收、评测回放、混合审计） | — | ✓ |
| 声明-实测对照（DV） | — | ✓ |
| 修复规划与修复应用 | — | ✓ |
| 报告明细 | 部分发现、逐 episode 详查有上限 | 完整 |
| 席位 | — | Pro 1 席 · Team 8 席 · Enterprise 合同 |
| 离线激活 | — | ✓，一个激活包 |

免费版的裁决永远基于真实测量——不会因为付费与否而拔高或压低。付费版增加的是深度（完整发现明细）、广度（更多模式）、声明对照和修复能力。

免费版运行付费模式时，产品会明确告知并退出，不会静默跳过任何检查。每个邮箱可申请一次 14 天全功能试用，见下文。

## 快速上手（三步）

**1. 运行 M1 审计**——一行准备、一条命令（首次运行 docker 会自动拉取镜像）。把 `/path/to/datasets` 和 `<dataset>` 换成真实路径。支持的输入格式：**LeRobot v3/v2 数据集目录**（含 `meta/info.json`、`data/`、`videos/`）与 **HDF5**（单文件或逐 episode 文件，识别 `episodes/`、`data/` 即 robomimic 风格的分组）；ROS bag/MCAP、RLDS 等格式本期不支持，会如实报「无法评估」而不会错误审计。

手头没有数据？可以先用公开示例数据集 [`lerobot/pusht`](https://huggingface.co/datasets/lerobot/pusht)（8MB、206 episodes、LeRobot v3、MIT 许可）走通全流程：

```bash
pip install huggingface_hub   # 宿主机上装一次即可
huggingface-cli download lerobot/pusht --repo-type dataset --local-dir ./datasets/pusht
```

然后下面命令里的 `/path/to/datasets` 用 `./datasets`、`<dataset>` 用 `pusht`。这份干净数据的裁决应是「可训练」——重点在浏览报告：跨用途适配快览与逐 episode 质量导出展示了审计的测量维度。

```bash
mkdir -p rt-output   # 输出目录必须你先建：容器以非 root 运行，docker 自动创建的目录属 root 会写不进去

docker run --rm \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.2.0 \
  run /data/<dataset> --mode M1 --out /out/session
```

两个 `-v` 挂载是宿主机↔容器的目录映射：你机器上的 `/path/to/datasets` 在容器内以只读身份出现为 `/data`；`rt-output` 出现为可写的 `/out`。审计写入 `/out/session` 的一切，就是你机器上 `rt-output/session` 里的文件——同一份文件的两个视角。

**2. 打开报告** `rt-output/session/report.html`。同目录下还有机器可读的 `report.json` 与 `verdict.json`。

想现场验证离线性，给同一条命令加上 `--network none` 即可。生产审计请固定精确版本标签（如上）而不是浮动标签，并按 [../release-verification.md](../release-verification.md) 校验镜像。

这就是一个完整的免费工作流：无账户、无网络、无许可证。

**界面语言**：CLI 跟随系统区域——`zh*` 区域为中文，其余默认英文。Docker 容器里区域通常未设置，中文用户请加 `-e ROBOTOUCHSTONE_LANG=zh`（强制英文用 `ROBOTOUCHSTONE_LANG=en`）。报告与浏览器界面有各自的语言切换。

## 解锁付费功能

购买后你会收到**一个文件**：激活包 `robotouchstone-activation-<客户>.zip`，内含许可证与完整功能包。导入一次即可：

```bash
touchstone activate robotouchstone-activation-<customer>.zip
```

Docker 用户使用持久卷保存激活状态，完整命令见 [licensing.md（英文）](../licensing.md)。审计机器不需要联网——激活包可以通过合规的离线介质拷贝导入。

随时核验当前授权状态：

```bash
touchstone selfcheck
```

显示许可证档位、席位、到期日、完整功能包状态、离线性静态保证与依赖情况。

## 14 天全功能试用

许可证通过邮件签发。用你希望授权的邮箱发邮件到 **support@simaihub.com** 申请试用，会收到激活包（`robotouchstone-activation-*.zip`），导入一次即可：

```bash
touchstone activate robotouchstone-activation-*.zip
# 或在浏览器界面：账户 → 导入激活包
```

许可证与完整功能包安装到本机，之后全部功能离线运行，任何环节都不需要连接账户服务。试用到期自动回到免费版；既有会话、报告、派生数据不受影响。

## 本地浏览器界面

界面只绑定回环地址。Linux 上用 host 网络而不是端口映射：

```bash
docker run --rm --network host \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.2.0 \
  ui --data-root /data --session-root /out/ui --port 8765 --no-browser
```

终端会打印带随机令牌的 localhost 地址，在浏览器打开该地址即可。不要把界面暴露到局域网地址。

## 不用 Docker、用 pip？

从 [Releases](https://github.com/SimAiHub/robotouchstone/releases) 下载 `simaihub_robotouchstone-<版本>-py3-none-any.whl` 和 `SHA256SUMS.txt`，校验哈希后用完整免费功能集安装（本地界面、视频数据集、UMI/zarr 输入——`[all]` extra 不含 torch）：

```bash
sha256sum --check --ignore-missing SHA256SUMS.txt
pip install './simaihub_robotouchstone-0.2.0-py3-none-any.whl[all]'
touchstone selfcheck
```

已验证平台为 Linux。之后的审计命令、激活、本地界面与 Docker 流程完全一致。

## 更多文档（英文）

- [快速上手](../quickstart.md)
- [Docker 安装](../install-docker.md)
- [免费与付费能力边界](../free-and-paid.md)
- [许可证与激活](../licensing.md)
- [离线激活](../offline-activation.md)
- [安全模型](../security-model.md)
- [发布校验](../release-verification.md)

## 支持

- 邮箱：support@simaihub.com
- 安全问题报告：见 [SECURITY.md](../../SECURITY.md)

## 许可证

专有软件，见 [LICENSE](../../LICENSE)。下载制品本身不授予超出适用许可证或客户协议之外的任何权利。
