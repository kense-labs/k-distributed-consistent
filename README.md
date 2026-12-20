# k-distributed-consistent

K0783 · 一致性散列 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

一致性散列环路由器，将键哈希顺时针映射至首个不小于该哈希的节点令牌，超最大令牌回绕至最小令牌节点。

## 架构与安装

根门面 [`distributed_consistent.k`](distributed_consistent.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import distributed_consistent;`：

```sh
k add kense-labs/k-distributed-consistent --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](distributed_consistent.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：环节点数 0..3 与键哈希 0..10 共 36 组一致性散列定位。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
