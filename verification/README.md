# 有限域契约验证

- 实现提交 `b74b3b91f0d1072473d0ccf4be5864251326ee99`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为UTC Unix 秒与 ISO 周年、周次和星期互转，逆转换得到当日零点秒。范围为公历 1–9999 年，错误不覆盖输出。未处理地区周规则、时区和闰秒。
- [独立判据及枚举](model.k) 生成 585 个观察值，期望为真的有 203 个，为假的有 382 个。
- 输入边界为以 Python datetime 离线生成 2014–2026 年首周一和全年周数常量，交叉检查五个边界周次和星期 0–8，验证零点与日末。端到端另测 400 年逐日往返、负秒、闰日、跨周年和范围端点。
- 契约文件 SHA-256 为 `674640410fa23c911f085aefcb41c23a889d538ddafefc758bf5ce6c58358e70`。

## 结果

```text
states: 1169 generated, 585 distinct, 0 left on queue, depth 2
actions (times enabled): Done=584 Evaluate=584
VERDICT: PASS
states: 1171 generated, 586 distinct, 0 left on queue, depth 2
actions (times enabled): Done=585 Evaluate=585
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `w.week > 53` 改为 `w.week >= 53` 后，第 73 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
