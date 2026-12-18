# 发布验证

在重要审计数据上运行之前，务必验证你使用的是 SimAIHub 官方发布。

## 1. 验证来源

只使用这些分发位置：

- GitHub 组织：`SimAiHub`
- Docker 镜像命名空间：`ghcr.io/simaihub/robotouchstone`
- 从 SimAIHub 官方网站或客户沟通渠道进入的链接

不要使用未知账户重新上传的安装包或镜像。

## 2. 固定版本

可复现的审计应使用版本标签而非 `latest`——下面的命令以 `0.2.1` 为例，替换为实际发布版本。在采购或验收证据中记录版本号。

## 3. 校验发布文件 checksum

当 GitHub Release 包含 `SHA256SUMS.txt` 时，与制品一起下载并运行：

```bash
sha256sum --check SHA256SUMS.txt
```

或使用本仓库中的辅助脚本：

```bash
scripts/verify_checksums.sh SHA256SUMS.txt
```

只安装 checksum 匹配的制品。

## 4. 记录 Docker 镜像 digest

拉取镜像后检查：

```bash
docker image inspect ghcr.io/simaihub/robotouchstone:0.2.1 \
  --format '{{json .RepoDigests}}'
```

严格验收流程中，把 digest 记录在审计证据包中。digest 是比浮动标签更强的证据。

## 5. 查看发布说明

升级前检查：

- 支持的输入格式与平台；
- 审计语义变更；
- 依赖与安全修复；
- 许可层级或打包方式变更；
- 既有会话的迁移说明。

除非双方同意，否则不要在采购验收过程中途升级。
