# k-column-ipc

K0725 · 列批次交换 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

列式 IPC 批次二进制解码器，校验魔数(0xA4)、列数、行数、类型码(1=INT/2=BOOL)与精确字节长度，拒绝截断或未知类型。

## 架构与安装

根门面 [`column_ipc.k`](column_ipc.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import column_ipc;`：

```sh
k add kense-labs/k-column-ipc --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](column_ipc.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：魔数 0..1、类型码 1..3、行数 0..3 与截断状态 0..1 共 36 组 IPC 解码。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
