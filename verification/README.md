# 有限域契约验证

- 实现提交 `e4f130f7b8d3632e8bd78424451d863aa339bf43`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为稳定多列排序内核，基于主键与次键执行稳定插入排序(严格保持相等行原始相对顺序)，支持升/降序。
- [独立判据及枚举](model.k) 生成 36 个观察值，期望为真的有 18 个，为假的有 18 个。
- 输入边界为升/降序标志与 3 行键值排列(含完全相等行稳定保序检验)共 32 组排序。
- 契约文件 SHA-256 为 `09563a53010cd3dce3aabf577e7d65e74500b2d1090f9196dafd18a0b16cc95b`。

## 结果

```text
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
states: 73 generated, 37 distinct, 0 left on queue, depth 2
actions (times enabled): Done=36 Evaluate=36
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        while j > 0 && column_sort_core::comes_before(k1[ord[j]], k2[ord[j]], k1[ord[j - 1]], k2[ord[j - 1]], asc) {` 改为 `        while j > 0 && !column_sort_core::comes_before(k1[ord[j - 1]], k2[ord[j - 1]], k1[ord[j]], k2[ord[j]], asc) {` 后，第 1 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
