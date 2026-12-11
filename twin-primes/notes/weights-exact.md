# 37 维分层判据的整数证书

**结论的范围。** 这里精确验证的是一个有限变分不等式。它使用不加光滑性限制的单纯形，算术应用需要相应支撑上的素数分布，特别是超过当前可直接套用的 Bombieri–Vinogradov 范围的混合项。本文没有给出新的无条件素数间隙上界。

在 [分层不等式 (1)](weights.md) 的调和模型中，把坐标看作除数指数，测度取普通 Lebesgue 测度，并令

$$
 k=37,\quad R=\tfrac{284}{1000},\quad X=\tfrac{259}{1000},\quad
 h=R/N,\quad z=0.49999-X .
$$

每个坐标分为 $N$ 个半开区间 $[jh,(j+1)h)$。对固定 $\theta>2X$，令

$$
 x_i=\theta-R+\frac{i}{16}(X-\theta+R),\quad 0\le i\le16.
$$

一个有 $d$ 个坐标、下标和为 $r$ 的格子用**整个格子的上界** $(r+d)h$ 判定支撑。以下没有使用中点替代体积积分。

## 试验函数的整数定义

[固定数据](../certificates/weights_exact_trial.json) 由 1025 组三元整数 $L_a$ 和 16 个代价整数构成。令 $M=10^6$，$\delta_i$ 为第 $i$ 个代价整数除以 $M$。对 $0\le j<N$ 定义

$$
G_j=\left\lfloor\frac{2NM}{2N+178(2j+1)}\right\rfloor,\qquad
Z_j=\left\lfloor\frac{50(2j+1)M}{82N+50(2j+1)}\right\rfloor.
$$

当 $r+k\le N$ 时，取 $1024(2r+k)=2Na+b$，$0\le b<2N$。写
$(u,v,w)=(2N-b)L_a+bL_{a+1}$，并设 $C_r=(M^3u,Mv,w)$。若 $r+k>N$ 则令 $C_r=0$。定义对称阶梯函数

$$
 F(j_1,\ldots,j_k)=\left(\prod_i G_{j_i}\right)
 C_{\sum_i j_i}\cdot
 \left(1,\ \sum_i Z_{j_i}^2,\ \sum_i Z_{j_i}^3\right).
$$

这里的 $G_j$ 与 $Z_j$ 虽由有理函数取整而来，证书从一开始就用这些整数作为格子上的实际取值。浮点 [搜索程序](../experiments/weights_generate.py) 只用于找候选，证书重放不调用它。

## 证明整数卷积公式

固定 $d$ 维下标，令 $B(\mathbf j)=(1,\sum_i Z_{j_i}^2,\sum_i Z_{j_i}^3)$，$A_e(T)=\sum_{j=0}^{N-1}G_j^2 Z_j^e T^j$。以 $0,2,3$ 标记矩阵行列。令 $H_d(r)$ 为下标和为 $r$ 的所有 $B^\top B\prod_i G_{j_i}^2$ 之和。直接按两个因子选同一坐标或不同坐标展开，对 $a,b\in\{2,3\}$ 有

$$
\begin{aligned}
(H_d(r))_{00}&=[T^r]A_0^d,\\
(H_d(r))_{0a}&=[T^r]d A_0^{d-1} A_a,\\
(H_d(r))_{ab}&=[T^r](d A_0^{d-1} A_{a+b}
 + d(d-1)A_0^{d-2}A_aA_b).
\end{aligned}
$$

于是 $I(F)=h^k I$，其中 $I=\sum_r C_r H_k(r) C_r^\top$。消去一个坐标时需乘以 $h$。记 $C_{r,a}$ 为相应分量，被保留的 $k-1$ 个坐标下标和为 $r$，则得到向量

$$
 D_{r,0}=\sum_j G_j(C_{r+j,0}+C_{r+j,2}Z_j^2+C_{r+j,3}Z_j^3),\qquad
 D_{r,a}=\sum_j G_j C_{r+j,a},\quad a\in\{2,3\}.
$$

超出支撑的项为零。反转 $C$ 的下标后与 $G_j Z_j^e$ 卷积，取 $N-1-r$ 次项即得这些和。令
$$
 A(y)=\sum_{r:(r+k-1)h\le y} D_r H_{k-1}(r)D_r^\top.
$$
这个符号与带整数下标的多项式 $A_e(T)$ 不同。$k$ 个坐标的消去平方质量之和在此半径支撑上恰为 $k h^{k+1} A(y)$，其中 $h^{k-1}$ 来自保留的格子体积，$h^2$ 来自消去后平方。

将各项代入分层判据，得到待核验的有理数

$$
 Q=\frac{kh}{I}\left[A(x_0)+\sum_{i=1}^{16}
 (1-\delta_i)(A(x_i)-A(x_{i-1}))
 -(1-z)\sum_{i=1}^{16}
 \frac{(\delta_i^{-1}-1)(A(\theta-x_{i-1})-A(\theta-x_i))}
      {0.49999-\theta+x_{i-1}}\right].
$$

各层按上端点归属。对内层 $j$ 和尚未激活的外层 $l>j$，两根的上端点之和至多 $x_j+\theta-x_{l-1}\le\theta$，足够作配对分类。外层的实际几何下端可能稍小于 $\theta-x_l$，证明只依赖上端点和保留格子互斥。使用严格指数退让时，应让假定的算术覆盖指数大于 $\theta$。

## 复现与缺失的算术部分

[核验程序](../experiments/weights_exact.py) 使用 python-flint 0.9.0 的任意精度整数多项式和 Python 的 Fraction。只计算次数小于 $N$ 的系数，高次项不会影响这些结果。可从工程根目录执行

~~~sh
python experiments/weights_exact.py --n 16384
python experiments/weights_exact.py --n 65536
~~~

固定输入文件 weights_exact_trial.json 的 SHA-256 是
~~~text
1bd54cbbe12d8061a2f42379a6e9c51a399984c05b77315b870872ef48283a7b
~~~

表中数值均为 $\lfloor 10^{12}Q\rfloor$。两列采用同一份输入，分别重建两个不同的阶梯函数，并未假定网格加密的单调性。

| $\theta$ | [16384 格](../certificates/weights_exact.txt) | [65536 格](../certificates/weights_exact_65536.txt) |
|---:|---:|---:|
| 0.53150 | 998085310314 | 999164231509 |
| 0.53200 | 999271785837 | **1000287472896** |
| 0.53225 | 999819765994 | 1000817126846 |
| 0.53250 | 1000364099928 | 1001332485607 |
| 0.53300 | 1001384666210 | 1002300013408 |

因而在 $N=65536$、$\theta=0.532$ 时，分层变分式严格超过 1。若把全部支撑进一步乘以 $\sigma\le1$，再以 $\sigma^{-k/2}$ 归一化，则普通平方积分不变，消去平方均乘以 $\sigma$。保留相同的辅助半径和代价，得到至少 $\sigma Q$。用 $\sigma=0.999717$ 时仍大于 1，所需混合项的总指数至多 $0.531849444$。参见[有条件的素数转移推导](eh.md)。

证书没有要求各坐标的最大素因子很小。若把相关模数限制成稠密可分或光滑族，原来的普通 Lebesgue 质量和消去平方公式不能直接移用。要无条件地使用这一权，必须补全相应素数分布估计，或者严格算出改变支撑和未覆盖模数带来的总损失。

## 另一路复核

[有限域实现](../experiments/weights_mod.cpp) 在素数 $998244353$ 下从 1025 组三元整数重新构造格点函数。它用长度 $2N$ 的循环相关消去一个坐标，用长度 $2^{22}>37(N-1)$ 的数论变换计算全部格子的指数和。在每个频率处，从单坐标的六元组 $(1,u,v,u^2,uv,v^2)$ 的加权和出发，按独立块拼接时 $u,v$ 分别相加的规则，依次拼成 2、4、8、16、32、36、37 维，不使用原程序中的坐标分块公式。逆变换后用径向向量作二次型收缩。

运行 [比较脚本](../experiments/weights_mod.py) 需要 g++、Python 和 python-flint。执行 `python experiments/weights_mod.py` 得到[复核输出](../certificates/weights_mod.txt)。在 $N=65536$ 时，普通质量整数 $I$ 的余数同为 814587385，全部 65536 个未归一化的消去质量按下标逐项同余。单个模数的比较只能检测部分实现错误，严格有理数结论用上面的任意精度整数计算。
