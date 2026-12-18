# Docker 安装

Docker 是 Linux 客户的推荐安装方式，因为它把 Python 运行时、科学计算依赖、视频解码库与 `ffmpeg` 打包在一起。

## 支持平台

初始 Docker 镜像为以下平台构建：

- Linux x86_64（`linux/amd64`）

除非你所用版本的发布说明明确列出其他平台，否则不要假定或依赖它们。

## 拉取固定版本

使用 GitHub Releases 中发布的精确版本：

```bash
docker pull ghcr.io/simaihub/robotouchstone:0.2.1   # 替换为你实际使用的发布版本
```

生产验收工作中避免使用 `latest` 之类的浮动标签。如有要求，在审计证据中记录镜像 digest。

## 目录布局

典型的宿主机布局：

```text
/path/to/datasets/       输入数据集，只读挂载
/path/to/rt-output/      审计会话、报告、派生数据
activation/              从 SimAIHub 收到的激活包（付费层）
```

不要把审计输出目录放在输入数据集内部——这会污染后续扫描。

## CLI 审计示例

非交互审计可以完全禁用网络：

```bash
mkdir -p rt-output

docker run --rm --network none \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.2.1 \
  run /data/<dataset> --mode M1 --out /out/session
```

把 `/path/to/datasets` 和 `<dataset>` 换成实际路径。报告会写到 `rt-output/session/` 下。

两个要紧的细节：

- **永远先 `mkdir -p rt-output`。** 容器以非 root 用户运行。如果 docker 在挂载时自动创建缺失的宿主机目录，该目录属 root，容器写不进去；自己先创建可完全避免这种失败。
- **两个挂载是宿主机↔容器的成对映射。** `-v A:B` 让宿主机路径 `A` 在容器内以 `B` 出现。输入只读（`:ro`）；`/out` 是唯一可写的数据位置，所以审计写到 `/out/session` 的一切，就是宿主机上 `rt-output/session` 里的同一份文件。

## Linux 上的本地网页界面

网页界面刻意绑定回环地址（`127.0.0.1`）并使用每次会话随机的令牌。由于这个安全选择，`-p 8765:8765` 这类常规 Docker 端口转发不是推荐的访问方式。

在 Linux 上使用 host 网络：

```bash
docker run --rm --network host \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.2.1 \
  ui --data-root /data --session-root /out/ui --port 8765 --no-browser
```

终端会打印一个带随机令牌的 localhost URL。在同一台机器的浏览器里打开这个完整 URL。

除非使用单独文档的企业部署方式，否则绝不要把界面重新配置或代理到局域网地址暴露。

## 持久许可目录

容器以非特权用户 `touchstone` 运行。许可证与用户级状态存放在：

```text
/home/touchstone/.robotouchstone
```

使用 Docker 卷让许可证在容器删除后保留：

```bash
docker volume create robotouchstone-home
```

然后在审计与许可命令中加上这个挂载：

```bash
-v robotouchstone-home:/home/touchstone/.robotouchstone
```

## 文件属主

容器用户是 UID 1000。写到 bind 挂载输出目录的文件在宿主机上可能显示为 UID 1000 所有。在许多 Linux 桌面系统上这就是第一个普通用户，但并不总是。

如果你的宿主机用户 UID 不同，可以：

- 使用 Docker 命名卷，需要时把报告拷出来；或
- 按你本地的策略调整 bind 挂载的属主/权限。

不要为了规避文件属主问题而以 root 运行容器。

## 离线（气隙）安装

对于没有互联网的客户机器：

1. 通过约定的交付渠道获取批准的离线镜像包；
2. 在可信机器上校验其 checksum 或 digest；
3. 用客户认可的介质转移；
4. 用 `docker load` 载入；
5. 在本地导入 `license.json`。

审计本身不需要网络访问。
