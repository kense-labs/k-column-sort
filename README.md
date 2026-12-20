# k-column-sort

K0733 · 稳定多列排序 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

稳定多列排序内核，基于主键与次键执行稳定插入排序(严格保持相等行原始相对顺序)，支持升/降序。

## 架构与安装

根门面 [`column_sort.k`](column_sort.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import column_sort;`：

```sh
k add kense-labs/k-column-sort --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](column_sort.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：升/降序标志与 3 行键值排列(含完全相等行稳定保序检验)共 32 组排序。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
