# 离线激活

RoboTouchstone 为审计数据不能离开机器的环境而设计。因此激活不要求审计机器在线。

## 标准离线流程

```text
1. 在任何能访问客户渠道的机器上购买或续期。
2. 收到客户专属的激活包（一个 zip 文件）。
3. 用批准的介质或文件传输方式把它转移到审计机器。
4. 用 touchstone activate 在本地导入。
5. 无网络运行审计——直到许可证到期。
```

只有第 1–2 步涉及网络，且发生在你选择的机器上——永远不是审计机器。

## 转移前验证

在可信机器上，对照交付渠道的 checksum 检查包的完整性。不要自己解压重打包：激活包在导入时整体验证，被修改的包什么都不安装。

## 转移指引

使用你安全政策批准的转移方式，例如：

- 公司管理的安全文件传输；
- 加密的可移动介质；
- 内部制品服务器；
- 客户管理的密钥或配置系统。

如果政策禁止，不要把客户专属激活包放在公共对象存储、公开 GitHub 仓库、无访问控制的共享驱动器或未加密邮件中。

## 完全离线的 Docker 使用

CLI 审计可显式禁用容器网络：

```bash
docker run --rm --network none \
  -v robotouchstone-home:/home/touchstone/.robotouchstone \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:<version> \
  run /data/<dataset> --mode M1 --out /out/session
```

这是在产品本地优先设计之外的部署级网络限制。即使不加 `--network none`，审计引擎也不包含任何网络代码路径——浏览器界面只绑定回环地址，账户/试用端点只会被显式的账户命令访问。

## 离线机器上的续期

许可证续期时：

1. 通过客户渠道获取新的激活包；
2. 转移到审计机器；
3. 导入审计实际使用的同一个 RoboTouchstone home（或 Docker 卷）；
4. 用 `touchstone selfcheck` 验证新到期日。

续期不修改既有会话与报告。
