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

## 研究索引

| 方向 | 推导与证书 | 尚缺的关键步骤 |
|---|---|---|
| 直接研究孪生素数 | [立方单位根相位](notes/cubic-review.md) · [调角法](notes/angular.md) · [变分布水平](notes/angular-transfer.md) | 证明指定相位在平移素数上的单侧上界 |
| 反向分析 | [有限孪生的推论](notes/reverse.md) · [奇偶性判据](notes/parity.md) · [替代权模型](notes/parity-model.md) | 控制保留大素因子的带符号相关 |
| 解析数论 | [Liouville 与换筛](notes/lean-sieve.md) · [转移推导审查](notes/transfer-review.md) · [文献和 Type II 窗口](notes/frontier.md) · [上段窗口](notes/upper_windows.md) | 补齐完整素数指标所需的分布估计 |
| 间隙与元组 | [最少远距离配对](notes/tuples.md) · [共享辅助权](notes/shared-edges.md) · [匹配限制](notes/matching.md) | 将代价的下降转化为越过筛法阈值的净收益 |
| 37 个位移 | [分层估计](notes/weights.md) · [整数卷积](notes/weights-exact.md) · [有条件推导](notes/eh.md) | 本文采用的全模数 EH 输入未经证明 |

所有自编 Lean 模块由 [ProofWork.lean](ProofWork.lean) 导入。有限恒等式、若干充分条件、装箱引理和分层不等式在内核中检查。书面解析推导、外部定理及数值证书的验证范围见各篇文稿。特别地，**168 是有条件的间隙上界**。文稿中 176 是外部预印本的主张。

复算程序位于 [experiments](experiments/)，输出及冻结系数位于 [certificates](certificates/)。均以本目录为运行目录。使用 Python 3.12，整数多项式卷积使用 python-flint 0.9.0。浮点寻优和整数证书重放分别给出，重放不需要重新寻优。
