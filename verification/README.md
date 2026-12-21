# 有限域契约验证

- 实现提交 `32024486ee17c33fff4536985c1adc1f9ddebd25`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为分面(Facet)聚合计数器，按文档所属类别编号(0..7)统计各分面文档数、活跃分面数与最大分面桶。
- [独立判据及枚举](model.k) 生成 18 个观察值，期望为真的有 9 个，为假的有 9 个。
- 输入边界为文档数 0..4 与类别分布组合共 36 组分面计数。
- 契约文件 SHA-256 为 `08b045f5b7f27e690e36fd291a5bb0406f0ad3750c04930dcf8285ddbb9ab437`。

## 结果

```text
states: 35 generated, 18 distinct, 0 left on queue, depth 2
actions (times enabled): Done=17 Evaluate=17
VERDICT: PASS
states: 37 generated, 19 distinct, 0 left on queue, depth 2
actions (times enabled): Done=18 Evaluate=18
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if counts[b] > top_cnt {` 改为 `        if counts[b] >= top_cnt {` 后，第 2 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
