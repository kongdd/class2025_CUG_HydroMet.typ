#import "@local/modern-cug-report:0.1.3": *
#show: doc => template(doc, footer: "CUG水文气象学2025", header: "")

#set par(leading: 1.24em, spacing: 1.14em)

#let Blue(it) = {
  text(fill: blue)[*#it*]
}

#let FA = $"FA"$
#let BF = $"BF"$

#let wm = $"WM"$
#let WM = $"WM"$
#let WMM = $"WMM"$

#let SM = $"SM"$
#let mm = $max$
#let EX = $"EX"$
#let AU = $"AU"$
#let FR = $"FR"$
#let PE = $"PE"$
#let RS = $"RS"$
#let RI = $"RI"$
#let RG = $"RG"$

#let Alpha = $bold(alpha)$
#let delta(x) = $Delta #x$

// != 1 *混合产流*

// $ Alpha_f = 1 - (1 - f / f_MM )^BF, f_MM =overline(f)(1 + BF) $

// $
//   FA = cases(
//     overline(f) delta(t) & P >= overline(f) (BF + 1) delta(t),
//     integral_0^P (1 - Alpha_f) d f = overline(f) delta(t) [1 - (1 - P/f_MM)^(BF + 1)] quad & P < overline(f) (BF + 1) delta(t)
//   )
// $

// $
//   Alpha = 1 - (1 - (FA + a) / WMM )^B
// $

// - `FA`: 下渗量

// = L1
// = L1
// = L1
// = L1
// = L1
// = L1
= 7 *新安江模型主要原理*

== 7.1 蓄水容量曲线—产流过程

#include "Figures/Figure1_蓄水曲线.typ"

#box-blue[
  #set par(leading: 0.6em, spacing: 0.5em)
  涨水过程中，所有格点的土壤含水层、蓄水量均匀上涨。对于某一点$P(alpha, W)$，饱和部分的比例$alpha$，
  未饱和部分比例为$1 - alpha$。
]


#let WMM = $"WM"_max$

$ Alpha = 1 - (1 - wm / WMM)^b $

$
  W_max = integral_0^WMM (1 - Alpha) thin d"WM"
  = -WMM/(b+1) (1 - wm/WMM)^(b+1) |_0^WMM
  = WMM / (1 + b)
$ <eq_WM>

其中，$wm$为流域所有网格中最大土壤含水量；$Alpha$为包气带蓄水容量$≤wm$的比例。
$Alpha_0$为蓄满的比例，$a$为最大土壤含水量。
// #box-blue[
//   右侧为未饱和的部分。
//   左侧是已经饱和的部分。
// ]

$ Alpha_0 = 1 - (1 - a / WMM)^b $

$
  W = integral_0^a (1 - Alpha ) thin d"WM" = WM [1 - (1 - a / WMM)^(b + 1)]
$ <eq_w>

$ WM (1 - a / WMM)^(b + 1) = WM - W $

写成$a$的形式：
$
  (1 - a / WMM)^(b + 1) = 1 - W / WM ==> 1 - a/WMM = (1 - W / WM)^(1/(b+1)) ==> \
  a = WMM [1 - (1 - W / WM)^(1/(b+1))]
$

*积分过程*：

$
  R = integral_a^(a + "PE") Alpha thin d"WM'"
  = integral_a^(a + "PE") [1 - (1 - wm / WMM)^b] thin d"WM'" \
  = "PE" - integral_a^(a + "PE") (1 - wm / WMM)^b thin d"WM'" \
  = "PE" + WMM/(b+1) (1 - wm/WMM)^(b+1) |_a^(a+"PE") \
  = "PE" + WMM/(b + 1) [(1 - (a + "PE")/WMM)^(b+1) - (1 - a/WMM)^(b+1)] \
  = "PE" + WM [(1 - (a + "PE")/WMM)^(b+1) - (1 - a/WMM)^(b+1)] \
  = "PE" + WM (1 - (a + "PE")/WMM)^(b+1) + W - WM
$

// #pagebreak()
== 7.2 自由水曲线—三水源划分

#box-red[
  新安江模型将土壤层的蓄水分为两种：
  - *张力水*（或称“土壤含水量”），土壤中被毛管力吸附的水分，低于田间持水量，不直接产流
  - *自由水*，超过田间持水量的重力水，可自由下渗或形成径流，可产流（地表/地下），#[仅存在于已蓄满（产流）区域]
]

// !=== 2.2.1 核心概念引入：张力水 vs 自由水
#h(2em)
蓄水容量超出的部分产生径流$R$，$R$进入自由水库$S$。模型引入*自由水蓄水库*（Free Water Storage, $S$）来分配$S$。

1. *溢出* $->$ 地表径流$"RS"$ ($S > S_"M"$ 时)，速度快。
2. *侧流* $->$ 壤中流$"RI"$ ($K_"I" times S$)，速度中等。
3. *下渗* $->$ 地下径流$"RG"$ ($K_"G" times S$)，速度最慢。

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    inset: 8pt,
    align: horizon,
    table.header([*对比项*], [*张力水 $W$*], [*自由水 $S$*]),
    [*别名*], [束缚水、毛管水], [重力水],
    [*作用力*], [毛管力、吸附力], [重力],
    [*运动特性*], [不能自由流动], [可自由移动],
    [*消耗方式*], [蒸发、蒸腾], [下渗、侧流、地表径流],
    [*对应参数*], [田间持水量 FC], [饱和含水量 $theta_s$ - FC],
    [*水文功能*], [蓄存（产流前提）], [输送（径流来源）],
    [*概化方式*], [蓄水容量曲线], [自由水曲线],
  ),
  caption: [张力水与自由水物理意义对比],
) <tbl:tension_vs_free>

#figure(
  caption: [
    自由水曲线变量说明。
  ],
  table(
    columns: 5,
    // (2.0cm, 1.9cm, 1.55cm),
    rows: (0.8cm, 0.8cm),
    align: (horizon),
    [变量], [说明], [单位], [], [],
    [$Alpha$], [容量不超过给定值的全流域面积比例], [$Alpha in [0, 1]$], [], [],
    [$SM$], [点自由水蓄水容量], [mm], [], [],
    [$SM_max$], [全流域最大点自由水容量], [mm], [], [],
    [$S$], [产流区平均自由水蓄量], [mm], [], [],
    [$S_max$], [全流域平均自由水容量], [mm], [], [],
    [$FR$], [产流面积占全流域面积的比例], [$FR in [0, 1]$], [], [],
    [$R$], [蓄水容量产流量], [mm], [], [],
  ),
) <table_>

// #pagebreak()
=== 7.2.1 径流分割

#include "Figures/Figure1_自由水曲线.typ"

#box-blue()[
  #[*基本原则：*]

  1. *张力水未蓄满之前，不会有自由水*。因此，蓄满出流量$R$，无法分配到全流域，只能在产流区域分配。

  2. *产流区容量分布取决于哪些格点产流。* 已知全流域容量曲线，不等于已知产流区容量曲线。
]

// #box-red(width: 68%)[
//   #Blue[*基本原则：*]
//   1. *张力水未蓄满之前，不会有自由水*。

//   2. *不能假设产流区域与全流域的自由水蓄水曲线一致。*
// ]
#let int = $integral$

==== 7.2.1.1 教材公式及其适用条件

令 $s$ 为点自由水容量，$M=SM_max$，$e=EX>0$。已知全流域容量曲线及其平均容量：
$
  Alpha(s) = 1 - (1-s/M)^e, quad 0 <= s <= M; quad
  S_max = M/(e+1).
$

若产流区与全流域的容量分布相同，则填充至深度 $a$ 时，产流区内尚能蓄水的面积比例为 $1-Alpha(a)$。令 $v=min(a, M)$，教材的产流区平均蓄量及其反函数为
$
  S_"书"(a) & = int_0^v [1-Alpha(s)] thin d s
              = S_max [1-(1-v/M)^(e+1)], \
        AU' & = M [1-(1-S_1'/S_max)^(1/(e+1))], quad 0 <= S_1' <= S_max.
$ <eq_AU>

其中 $S_1'$ 是面积换算后的产流区平均蓄量，$AU'$ 是与之对应的填充深度，两者不同。教材式沿用的是整条容量曲线；仅有形状参数 $e$ 相同，并不足以沿用尺度参数 $M$。

==== 7.2.1.2 由全流域曲线推导产流区蓄量

*空间假设。* 令 $F=FR$，$0<F<=1$。仅凭全流域曲线和 $F$ 不能确定哪些格点产流。以下假定产流区恰由自由水容量最小的 $F$ 部分组成；若该排序不成立，须另给产流区的容量分布。

产流区最大点容量 $q_F$ 满足 $Alpha(q_F)=F$。对 $0<=s<=q_F$，容量不超过 $s$ 的格点占全流域的 $Alpha(s)$，占产流区的 $Alpha(s)/F$。故
$
  q_F = M [1-(1-F)^(1/e)], quad
  Alpha_F(s) = cases(Alpha(s)/F & 0<=s<q_F, 1 & s>=q_F).
$

*蓄量与蓄满分支。* 填充至深度 $a>=0$ 时，令 $u=min(a, q_F)$。对产流区内尚能蓄水的面积比例积分，得产流区平均蓄量
$
  S_F(a) & = int_0^u [1-Alpha(s)/F] thin d s \
         & = 1/F {S_max [1-(1-u/M)^(e+1)] - (1-F)u}.
$ <eq_SM>

当 $a>=q_F$ 时，$S_F(a)=S_F(q_F)$，其后新增自由水全部形成地表径流。当 $F=1$ 时，式 @eq_SM 退化为教材式。若 $F<1$ 且 $0<a<q_F$，则 $1-Alpha(a)/F < 1-Alpha(a)$；在相同填充深度下，教材式高估蓄量，因而低估地表径流。

#box-blue()[
  *数值校验。* 取 $e=1$、$M=100$ mm、$F=0.5$，产流区点容量均匀分布于 0 至 50 mm。填充 20 mm 时，产流区平均蓄量为 $20-20^2/(2 times 50)=16$ mm，教材式给出 18 mm。此时局部指数仍为 1；差别来自容量范围，而非指数改变。
]

*时段更新。* 以下 $S$、$RS$、$RI$、$RG$ 均按产流区面积计，乘以当期产流面积比例即为全流域等效水深。

1. *初始无蓄水。* 若全流域产流深为 $R_0$，产流面积比例为 $FR_1>0$，则填充深度 $AU=R_0/FR_1$，产流区蓄量 $S_1=S_(FR_1)(AU)$，地表径流深 $RS_1=AU-S_1$。

2. *换算前期蓄量。* 设 $S_1$ 为上一时段末产流区平均留存蓄量。当面积比例由 $FR_1$ 变为 $F$ 时，若前期水量全部转入新产流区，则
  $
    S_1' = FR_1 S_1/F, quad S_F(AU')=S_1'.
  $
  当 $0<=S_1'<=S_F(q_F)$ 时，可在 $[0,q_F]$ 内用二分法求 $AU'$。若 $S_1'>S_F(q_F)$，新产流区容纳不了全部前期水量，须另行分配超容量部分，不能直接反求 $AU'$。

3. *分配新增自由水。* 令 $PE=R/F$。无论本时段是否跨过蓄满阈值，均有
  $
      Delta S & = S_F(AU'+PE)-S_1', quad RS=PE-Delta S, \
    RS_"流域" & = F RS, quad R=RS_"流域"+F Delta S.
  $

4. *计算壤中流和地下径流。* 令 $S_"出流前" = S_1'+Delta S$ 为出流前蓄量，则
  $
    RI=K_I S_"出流前", quad RG=K_G S_"出流前", quad S_"末"=(1-K_I-K_G)S_"出流前".
  $

// #pagebreak()

=== 7.2.2 书上错在哪里？

#box-red()[
  不能假设：产流区域与全流域的自由水蓄水曲线一致。*这是一个极端错误的假设。*
]

我们通过数值模拟实验，揭示了新安江模型在理论基础上的一个*深层缺陷*（见图@fig:structural_error）。

- *理论不自洽性*：模型在推导径流分割公式时假设 $EX$ 恒定，这与实际物理分布（子区域参数漂移）相矛盾。

  #box-blue()[
    - 当产流面积 $FR$ 发生变化时，自由水容量分布的形状发生了形变。虽然归一化后仍近似抛物线（$R^2 approx 1.0$），但其形状参数 $EX$ 并不稳定。

    - 参数 $EX$ 表现出显著的*状态依赖性*。随着产流面积 $FR$ 减小（流域变干），$EX$ 会发生系统性漂移，逐渐趋向于 1.0（均匀分布）。
  ]

// *论文选题切入点（Problem Statement）*：

- *结构性误差*：这意味着模型存在*状态依赖性结构误差*（State-dependent Structural Error）。固定的 $EX$ 参数无法同时适配湿润期（$FR -> 1$）和干旱过渡期（$FR$ 较小）。这解释了为什么新安江模型在枯水期或产流初期往往模拟效果下降。

#figure(
  image("images/Figure_Error_Quantification.png", width: 100%),
  caption: [自由水分布假设引入的结构性误差量化。
    左图：当$FR=0.1$时（干旱初期），模型高估了活跃区域的平均蓄水容量（误差高达1150%）。
    右图：这种参数误差导致产流量的显著低估（本例中累积低估约37mm）。],
) <fig:structural_error>

- *定量分析结论*：
  1. *参数误差*：在干旱或产流初期（$FR approx 0.1$），模型假设的自由水容量可能比实际活跃区域的容量高出 *10倍以上*。
  2. *过程误差*：过大的容量导致产流响应迟滞，在典型场次降雨中可造成数十毫米的径流总量低估。



== 7.3 分布式汇流方法

=== 7.3.1 曼宁公式

#mitex(
  `$$
V = \frac{R_h^{2/3}}{n}S^{1/2}, R_h = A/P
$$`,
)

#mitex(
  `$$
Q = V A = \frac{A^{5/3}}{n P^{2/3}} S^{1/2}
$$`,
) <eq_manning_q>

=== 7.3.2 运动波方程

==== 7.3.2.1 圣维南方程推导

该方程由法国科学家圣维南在1871年提出。

- $I$：入流$m^3\/s$，$Q(x, t)$
- $O$: 出流$m^3\/s$，$Q(x + delta(x), t)$
- $A(x, t)$: 河道过水断面平均面积$m^2$
- $W_1$: $t_1$时刻河道的水储量$m^3$，$A(x, t) delta(x)$
- $W_2$: $t_2$时刻河道的水储量$m^3$，$A(x, t + delta(t)) delta(x)$
- $W_"part"$: 区间径流对应的水量，$m^3$

#beamer-block[
  对于一个微小距离$delta(x)$，$W = A times Delta X$；对于一个固定点$x$，两个时刻$t + delta(t)$，蓄水量变化为$[A(x, t + delta(t)) - A(x, t)] delta(x)$。
]

根据连续性原理

$
  (I - O) delta(t) + q = W_2 - W_1 \
  [Q(x, t) - Q(x + delta(x), t)] delta(t) + W_"part" = [A(x, t + delta(t)) - A(x, t)] delta(x) \
  [ Q(x + delta(x), t) - Q(x, t)] / delta(x) + [A(x, t + delta(t)) - A(x, t)] / delta(t) = W_"part" / (delta(x) delta(t))
$

令$q = W_"part" / (delta(x) delta(t))$，可得
$
  pdv(Q, x) + pdv(A, t) = q
$

对于河道汇流，q是区间径流对应的流量Q除以汇流长度$delta(x)$；

对于坡面，q是下渗速率$m^3\/s$除以坡面长度$delta(x)$。


==== 7.3.2.2 数值求解

以河道汇流为例，展示求解过程。这里需要结合曼宁公式与圣维南方程。

将式#[@eq_manning_q]，进行变形，A写到公式左侧，A可以写成$alpha Q^beta$的形式：

$
  A^(5/3) = Q (n P^(2/3)) / sqrt(S) \
  A = ((n P^(2/3)) / sqrt(S) )^(3/5) Q^(3/5) = alpha Q^beta
$ <eq_A>

其中，$beta$ = 0.6，$alpha = ((n P^(2/3)) / sqrt(S) )^(3/5)$。

将式#[@eq_A]，带入圣维南方程可得：

$
  pdv(A, t) = alpha beta Q^(beta - 1) pdv(Q, t)
$

$
  pdv(Q, x) + alpha beta Q^(beta - 1) pdv(Q, t) = q
$

上式在求解过程中，x为两个相邻河道断面的距离，t的求解的时间步长，Q是需要求解的变量。已知上断面的入流量，求解下断面的出流量。后续可采用数学偏微分的方法进行求解，详见Chow 1971 章节9。

== 7.4 集总式汇流方法

=== 7.4.1 线性水库

$ dv(S, t) = I - Q = (I_1 + I_2) / 2 - (Q_1 + Q_2) / 2 $

$
  Q = S / K, Delta S = S_2 - S_1 = K(Q_2 - Q_1)
$

因此，

$
  K(Q_2 - Q_1) / (Delta t) = (I_1 + I_2) / 2 - (Q_1 + Q_2) / 2 \
  2K(Q_2 - Q_1) = Delta t [(I_1 + I_2) - (Q_1 + Q_2) ] \
  (2K + delta(t)) Q_2 = (2K - delta(t)) Q_1 + delta(t) (I_1 + I_2) \
  Q_2 = (2K - delta(t))/ (2K + delta(t)) Q_1 + delta(t) / (2K + delta(t)) (I_1 + I_2) \
$

$
  Q_2 = C_s Q_1 + (1 - C_S) (I_1 + I_2) / 2, C_s = (2K - delta(t))/ (2K + delta(t))
$


=== 7.4.2 单位线

2参数gamma分布，作为单位线：

#let uh = $bold("uh")$
$
  bold(uh)(tau) = 1 / (Gamma(a) theta^a) tau^(a - 1) e^(- tau/theta)
$

$a$是形状参数，默认为2.5；$theta$是时间参数，1h。

众数：$(a - 1) theta$，方差：$a theta^2$

$
  q(t) = integral_0^{tau_max} uh(tau) thin R(t - tau) thin d tau
$

#let q = $gamma$
#let tmax = "tmax"

*uh从1开始*
$
  Q_1 & = r_1 uh_1 \
  Q_2 & = r_2 uh_1 + r_1 uh_2 \
  Q_3 & = r_3 uh_1 + r_2 uh_2 + r_1 uh_3 \
  Q_4 & = r_4 uh_1 + r_3 uh_2 +r_2 uh_3 + r_1 uh_4 \
  Q_t & = r_t uh_1 + r_{t-1} uh_2 + ... + r_{t - tmax + 1} uh_{tmax}
$

*uh从0开始*
$
  Q_1 & = r_1 uh_0 \
  Q_2 & = r_2 uh_0 + r_1 uh_1 \
  Q_3 & = r_3 uh_0 + r_2 uh_1 + r_1 uh_2 \
  Q_4 & = r_4 uh_0 + r_3 uh_2 +r_2 uh_2 + r_1 uh_3 \
  Q_t & = r_t uh_0 + r_{t-1} uh_1 + ... + r_{t - tmax + 1} uh_{tmax-1} + r_{t - tmax} uh_{tmax}
$
