# k-search-facets

K0713 · 分面计数 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

分面(Facet)聚合计数器，按文档所属类别编号(0..7)统计各分面文档数、活跃分面数与最大分面桶。

## 架构与安装

根门面 [`search_facets.k`](search_facets.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import search_facets;`：

```sh
k add kense-labs/k-search-facets --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](search_facets.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：文档数 0..4 与类别分布组合共 36 组分面计数。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
