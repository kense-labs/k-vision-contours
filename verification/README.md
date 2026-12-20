# 有限域契约验证

- 实现提交 `788292b45e3cfe2e600def2d5317260a63a14f79`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为二值掩码轮廓像素追踪器，识别 4-邻域边界前景点并计算面积、轮廓周长像素数与紧凑包围盒。
- [独立判据及枚举](model.k) 生成 6 个观察值，期望为真的有 4 个，为假的有 2 个。
- 输入边界为图像尺寸、全空掩码与实心块共 24 组状态，保证边界像素数 <= 总前景面积。
- 契约文件 SHA-256 为 `530f72a5dbe36c29e08d63e12ac08f1c9ea0093aec92ed8fafe4f9ad0123ac8a`。

## 结果

```text
states: 11 generated, 6 distinct, 0 left on queue, depth 2
actions (times enabled): Done=5 Evaluate=5
VERDICT: PASS
states: 13 generated, 7 distinct, 0 left on queue, depth 2
actions (times enabled): Done=6 Evaluate=6
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if w < 1 || h < 1 || w * h > 64 || mask.len != w * h {` 改为 `    if w < 1 || h < 1 || w * h >= 64 || mask.len != w * h {` 后，第 4 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
