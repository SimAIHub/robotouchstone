# 许可与激活

RoboTouchstone 使用离线签名许可证。许可证证明 SimAIHub 签发的层级、席位、被授权方与到期日期。产品内含公开验证密钥；不含厂商私有签名密钥。

## 重要属性

- 审计执行不联系许可服务器。
- 激活不要求审计机器在线。
- 许可证到期后既有报告与导出数据保持可读——任何内容都不会被加密或上锁。
- 激活包与许可文件是客户专属的，应像凭证一样保护。
- 客户永远不会收到、也永远不需要厂商私有签名密钥。

## 激活包

购买后（或试用批准、续期后）你会收到**一个文件**：

```text
robotouchstone-activation-<customer>.zip
├── license.json                     你的层级、席位、到期日——Ed25519 签名
├── robotouchstone-full-<ver>.rtpack 完整功能包——签名、逐文件哈希
└── INSTALL.txt
```

功能包是付费审计功能的技术载体：它不在公开下载中。许可证决定层级（Pro/Team/Enterprise）、席位与到期日。两者都在写入你机器之前完成验证；验证失败不留任何痕迹。

## 激活

### 直接（pip）安装

```bash
touchstone activate robotouchstone-activation-<customer>.zip
```

命令会报告安装了什么：层级、席位、被授权方、到期日、功能包版本。重复导入同一个包是安全的。

### Docker 安装

许可与功能包状态必须持久化在卷中。创建一次：

```bash
docker volume create robotouchstone-home
```

激活包放在本地目录（如 `$PWD/activation`）后：

```bash

docker run --rm --network none \
  -v "$PWD/activation:/activation:ro" \
  -v robotouchstone-home:/home/touchstone/.robotouchstone \
  ghcr.io/simaihub/robotouchstone:0.2.1 \
  activate /activation/robotouchstone-activation-<customer>.zip
```

之后的命令带上同一个 home 卷：

```bash
docker run --rm --network none \
  -v robotouchstone-home:/home/touchstone/.robotouchstone \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.2.1 \
  run /data/<dataset> --mode M2 --out /out/session
```

### 浏览器界面

打开 账户 → 导入激活包，选择 zip 文件。激活在同一进程内生效——无需重启。

## 验证

```bash
touchstone selfcheck
```

显示许可层级、被授权方、到期日、完整功能包是否安装及版本，以及审计离线性的静态保证。

## 到期与续期

许可证有时间限制。临近到期时你会通过客户渠道收到新的激活包；用同样方式导入。审计报告、会话文件、原始数据与派生数据不因续期或到期而被修改。

## 仅许可的边界情形

激活包是标准交付方式。极少数支持情形下 SimAIHub 可能单独签发替换用的 `license.json`（同层级、延长到期、功能包不变）。导入方式：

```bash
touchstone license import license.json
```

如果你在未安装功能包的情况下导入许可证，产品会如实告知付费能力需要完整功能包——绝不半开功能。

## 故障排查

如果产品回退到免费版，检查：

- 激活是否导入了审计命令实际使用的同一个 RoboTouchstone home（或 Docker 卷）；
- 激活包是否完整——不完整或被篡改的 zip 按设计什么都不安装；
- 系统时钟是否正确；
- 许可证是否已过期超出宽限期；
- `touchstone selfcheck` 输出——它会说明确切的降级状态与原因。
