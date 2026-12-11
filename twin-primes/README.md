# 孪生素数研究 | Twin prime research

**研究中，未解。** 目标是证明或否定对每个自然数 N，存在 p>N，使 p 和 p+2 同为素数。另行追求更小的无条件连续素数间隙上界。文稿中的输入假设、数值探索、已验证的有限命题和文献中的主张分别标注。

## 可复核的结果

[Lean 源码](ProofWork/Sieve.lean) 对区间 (X,2X] 中的素数 p 研究 p+2 的最小素因子和带重数的 Richert 权。定理 `TwinSieve.twin_of_moment_gap` 要求在任意晚的区间都能取得一个严格的带符号矩不等式。这个假设还没有得到证明。`rough_identity` 给出筛到立方根以上时的精确恒等式。用仓库固定的 Lean 4 和 Mathlib 版本重放。

```sh
lake exe cache get
lake build ProofWork
```

## 参照与审查

- [Song 和 Yue，arXiv:2612.03693v1](https://arxiv.org/abs/2612.03693v1) 定理 4.1 报告 38 个可容许位移足够，导出 176。这里以 174 为初始竞争目标，引用不代表已独立核验整篇证明。
- [Hughes，arXiv:2612.15815v1](https://arxiv.org/abs/2612.15815v1) 研究平移素数的乘法函数相关。其一致误差不可直接推出孪生素数渐近式。
- 所有结果按其实际证明范围记录。单个有限区间的成功、浮点优化、外部论文的有条件形式化均不构成原猜想的证明。
