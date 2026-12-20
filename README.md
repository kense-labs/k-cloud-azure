# k-cloud-azure

K0989 · 云身份适配 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Azure 云身份凭据链选择器，按严格优先级（workload_identity > managed_identity > client_secret）选择有效身份源并校验租户非空。

## 架构与安装

根门面 [`cloud_azure.k`](cloud_azure.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cloud_azure;`：

```sh
k add kense-labs/k-cloud-azure --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](cloud_azure.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：3 类身份源可用位掩码 × 租户存在性共 16 组身份源裁决。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
