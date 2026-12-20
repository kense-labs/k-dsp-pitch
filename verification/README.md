# 有限域契约验证

- 实现提交 `d5c58644f9efa8a661176da02d7f820ed0b6dee9`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 过零率基频(Pitch)估计器，统计信号正负过零次数换算估算基频 Hz，校验采样率与窗口长度合法性。
- [独立判据及枚举](model.k) 生成 4 个观察值，期望为真的有 1 个，为假的有 3 个。
- 输入边界为采样率、静音/单音周期信号与窗口长度共 24 组基频估计验证。
- 契约文件 SHA-256 为 `d8f1b167365307624329daceb258f4e4b0552f5b372c2a3cb426018543e5d6ea`。

## 结果

```text
states: 7 generated, 4 distinct, 0 left on queue, depth 2
actions (times enabled): Done=3 Evaluate=3
VERDICT: PASS
states: 9 generated, 5 distinct, 0 left on queue, depth 2
actions (times enabled): Done=4 Evaluate=4
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if (samples[i - 1] < 0 && samples[i] >= 0) || (samples[i - 1] >= 0 && samples[i] < 0) {` 改为 `        if samples[i - 1] < 0 && samples[i] >= 0 {` 后，第 3 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
