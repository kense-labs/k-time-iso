# k-time-iso

K0050 · 周历换算 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

UTC Unix 秒与 ISO 周年、周次和星期互转，逆转换得到当日零点秒。范围为公历 1–9999 年，错误不覆盖输出。未处理地区周规则、时区和闰秒。

## 使用与验证

在消费项目运行 `k add kense-labs/k-time-iso` 和 `k lock`，然后在源码中使用 `import time_iso;`。

[实现](time_iso.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

以 Python datetime 离线生成 2014–2026 年首周一和全年周数常量，交叉检查五个边界周次和星期 0–8，验证零点与日末。端到端另测 400 年逐日往返、负秒、闰日、跨周年和范围端点。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
