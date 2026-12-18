# 快速上手

本快速上手使用 Docker 分发。（更偏好 pip？见仓库 README 的 pip 安装一节——wheel 安装时带 `[all]` extra 获得完整免费功能集。）运行命令前请替换版本与数据集占位符。

下文中所有 `/path/to/datasets` 和 `<dataset>` 都要换成真实路径。`0.3.0` 是发布版本号——替换为你实际使用的版本。

## 0. 输入数据格式

RoboTouchstone 审计以下格式的机器人示教数据集：

| 格式 | 形态 |
|---|---|
| **LeRobot v3.x / v2.x** | 一个目录，含 `meta/info.json`（格式版本、episode 数、特征定义）、`data/`（parquet 数值数据），通常还有 `videos/`（mp4 流） |
| **HDF5** | 单个 `.hdf5`/`.h5` 文件，或逐 episode `*.hdf5` 文件的目录。识别 `episodes/` 或 `data/`（robomimic 风格）下的 episode 分组 |

其他格式——ROS bag / MCAP、RLDS、纯视频文件夹——会如实报告「无法评估」而不会被错误审计；更多输入格式的支持在规划中。如果你的数据是其他格式，请先转换为 LeRobot（[LeRobot 工具链](https://github.com/huggingface/lerobot)是社区标准），或就你的输入格式联系 support。

### 手头没有自己的数据？

下载小型公开示例数据集 [`lerobot/pusht`](https://huggingface.co/datasets/lerobot/pusht)（8MB、206 episodes、LeRobot v3、MIT 许可——经典平面推送任务），一分钟内端到端跑通审计：

```bash
pip install huggingface_hub   # 宿主机上装一次即可——任何较新的 Python 环境都行

huggingface-cli download lerobot/pusht --repo-type dataset --local-dir ./datasets/pusht
```

然后在下面的命令里用 `./datasets` 替换 `/path/to/datasets`、用 `pusht` 替换 `<dataset>`。这份干净数据的裁决应是**可训练**——重点在浏览报告：跨用途适配快览表与逐 episode 质量导出展示了审计的测量维度。

## 1. 运行首次审计

```bash
mkdir -p rt-output

docker run --rm --network none \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.3.0 \
  run /data/<dataset> --mode M1 --out /out/session
```

该命令执行本地审计流水线并写出会话目录。原始数据集以只读挂载。M1 不需要账户或许可证——免费版永久可用。

## 2. 查看报告

打开输出目录下写出的 HTML 报告，通常是：

```text
rt-output/session/report.html
```

JSON 报告与机器可读裁决写在同一会话目录。免费版的报告会明确告诉你它展示了什么、没展示什么——见[免费与付费功能](free-and-paid.md)。

报告默认以中文写成。如需同时生成英文译文（`report.en.html`，原文件不变）：

```bash
docker run --rm --network none \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.3.0 \
  report --session /out/session --lang en
```

## 3. 生成声明模板

声明记录数据提供方对数据集的陈述。RoboTouchstone 可以将声明与实测对照（声明验证是付费功能）：

```bash
docker run --rm --network none \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.3.0 \
  declare --mode M1 --out /out/declaration.yaml
```

按提供方的声明编辑生成的 YAML，然后带声明审计：

```bash
docker run --rm --network none \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.3.0 \
  run /data/<dataset> --mode M1 \
    --declaration /out/declaration.yaml \
    --out /out/session-with-declaration
```

免费版中审计仍完整运行，但声明验证不执行，且报告会明确说明——绝不静默跳过。

## 4. 在 Linux 上使用浏览器界面

```bash
docker run --rm --network host \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.3.0 \
  ui --data-root /data --session-root /out/ui --port 8765 --no-browser
```

打开终端打印的完整 localhost URL——其中带有该次界面会话的随机令牌。

## 5. 激活付费功能

购买后你会收到一个激活包。将其一次性导入持久卷——完整说明见 [licensing.md](licensing.md)：

```bash
docker volume create robotouchstone-home

docker run --rm --network none \
  -v "$PWD/activation:/activation:ro" \
  -v robotouchstone-home:/home/touchstone/.robotouchstone \
  ghcr.io/simaihub/robotouchstone:0.3.0 \
  activate /activation/robotouchstone-activation-<customer>.zip
```

之后所有命令都加上 `-v robotouchstone-home:/home/touchstone/.robotouchstone`，即可看到已激活状态。

## 6. 清理会话

```bash
docker run --rm --network none \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.3.0 \
  purge --session /out/session --yes
```

只删除选定的审计会话目录，绝不触碰原始数据集。
