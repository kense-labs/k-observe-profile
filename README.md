# k-observe-profile

K0838 · 运行剖面采集 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有界采样剖面采集器，按函数帧 ID 聚合样本计数，满槽时统计丢弃样本并定位最热点帧，绝不越界分配。

## 架构与安装

根门面 [`observe_profile.k`](observe_profile.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import observe_profile;`：

```sh
k add kense-labs/k-observe-profile --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](observe_profile.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：槽位容量 1..3、采样帧 ID 与热点聚合共 36 组采样验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
