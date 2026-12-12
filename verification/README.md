# 有限域契约验证

- 实现提交 `cd2d8b46e91b1cef7dceb56c773660ff41efa9a5`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为使用连接独占的 TCP 套接字发起 HTTP/1.1 GET。限定声明长度和累计读取，失败时丢弃响应并关闭连接。限 Content-Length 响应，未提供 TLS。
- [独立判据及枚举](model.k) 生成 81 个观察值，期望为真的有 45 个，为假的有 36 个。
- 输入边界为正文长度 0..8 与上限 0..8 的交叉积，比较长度检查和失败前输出。
- 契约文件 SHA-256 为 `6032e1e08327d85dfeb8499e266a2ca99bc36e0f2a92cc1a1fa79f523c73b364`。

## 结果

```text
states: 161 generated, 81 distinct, 0 left on queue, depth 2
actions (times enabled): Done=80 Evaluate=80
VERDICT: PASS
states: 163 generated, 82 distinct, 0 left on queue, depth 2
actions (times enabled): Done=81 Evaluate=81
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if body.len > limit { return false; } out.append(body); return true;` 改为 `    if body.len >= limit { return false; } out.append(body); return true;` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
