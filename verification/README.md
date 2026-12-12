# 有限域契约验证

- 实现提交 `600a9d8816574cb18ea05074f372437abfdf22dd`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为在已建立的 NATS 会话发送 PUB，按字节数限定载荷。成功表示写入完成，不表示代理持久化。未实现订阅重连。
- [独立判据及枚举](model.k) 生成 128 个观察值，期望为真的有 36 个，为假的有 92 个。
- 输入边界为载荷 0 至 15 字节及 8 种预算。
- 契约文件 SHA-256 为 `68bdfcf4ead4ccd49d907232a2799179b23cb206448dc6ba98e9e9644f86d9cf`。

## 结果

```text
states: 255 generated, 128 distinct, 0 left on queue, depth 2
actions (times enabled): Done=127 Evaluate=127
VERDICT: PASS
states: 257 generated, 129 distinct, 0 left on queue, depth 2
actions (times enabled): Done=128 Evaluate=128
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if subject.len == 0 || data.len > limit || starts_with(subject, ".") || ends_with(subject, ".") || find(subject, "..") >= 0 { return false; }` 改为 `    if subject.len == 0 || data.len >= limit || starts_with(subject, ".") || ends_with(subject, ".") || find(subject, "..") >= 0 { return false; }` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
