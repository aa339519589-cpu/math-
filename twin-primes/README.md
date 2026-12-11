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
| 直接研究孪生素数 | [三次单位根相位](notes/cubic-review.md) · [调角法](notes/angular.md) · [变分布水平](notes/angular-transfer.md) | 证明指定相位在平移素数上的单侧上界 |
| 反向分析 | [有限孪生的推论](notes/reverse.md) · [奇偶性判据](notes/parity.md) · [替代权模型](notes/parity-model.md) · [不含间距 2 的集合模型](notes/exclusion.md) | 控制保留大素因子的带符号相关 |
| 解析数论 | [Liouville 与换筛](notes/lean-sieve.md) · [转移推导审查](notes/transfer-review.md) · [文献和 Type II 窗口](notes/frontier.md) · [上段窗口](notes/upper_windows.md) | 补齐完整素数指标所需的分布估计 |
| 间隙与元组 | [最少远距离配对](notes/tuples.md) · [共享辅助权](notes/shared-edges.md) · [匹配限制](notes/matching.md) | 将代价的下降转化为越过筛法阈值的净收益 |
| 37 个位移 | [分层估计](notes/weights.md) · [整数卷积](notes/weights-exact.md) · [有条件推导](notes/eh.md) | 所用的分布输入均未证明 |

所有自编 Lean 模块由 [ProofWork.lean](ProofWork.lean) 导入。有限恒等式、若干充分条件、装箱引理和分层不等式在内核中检查。书面解析推导、外部定理及数值证书的验证范围见各篇文稿。特别地，**168 是有条件的间隙上界**。文稿中 176 是外部预印本的主张。

复算程序位于 [experiments](experiments/)，输出及冻结系数位于 [certificates](certificates/)。均以本目录为运行目录。使用 Python 3.12，整数多项式卷积使用 python-flint 0.9.0。浮点寻优和整数证书重放分别给出，重放不需要重新寻优。

## 2026-12-11 的可复查结论

- **原猜想仍未解决。** [调角法的 Lean 证明](ProofWork/Angular.lean) 验证了计数恒等式及由两项同时成立的估计推出孪生素数无穷多的逻辑。文稿中取 $d=134/25$、$c=271/500$。[解析推导](notes/angular-transfer.md) 给出有限孪生假设下的必要偏差下界，尚缺与之冲突的上界。解析部分没有形式化。
- **间隙 168 的条件推导。** [细分层](notes/eh.md#finer-layers-lower-the-required-exponent-to-053167) 只用一个固定的 EH 指数 0.53167。也给出 [指定模数和剩余类的充分假设](notes/restricted.md)，以及两种只涉及光滑模数的 MPZ 条件。均未无条件证出。[整数结果](certificates/fine.txt) 为 1.000011214410 的下界。[独立模运算](certificates/fine-mod.txt) 在一个素数模数下与全部 131072 个消去质量和普通质量一致。
- 工程构建日志中 [18 项公理检查](certificates/lean-axioms.txt) 只列出 propext、Classical.choice、Quot.sound。该清单反映本工程的有限命题和带前提的推论，不证明其前提。

在本目录可执行以下重放命令。整数计算使用 python-flint 0.9.0，独立模运算另需 g++。三条权函数重放命令各自重新计算整数卷积。

~~~sh
lake build ProofWork
python3 experiments/angular_transfer.py
python3 experiments/fine.py
python3 experiments/weights_mod.py 131072
python3 experiments/smooth.py
python3 experiments/tuples_check.py
~~~
