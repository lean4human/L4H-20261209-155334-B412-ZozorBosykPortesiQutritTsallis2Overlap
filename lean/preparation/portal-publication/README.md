# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zozor–Bosyk–Portesi’s qutrit conjecture extending Corollary Two for generalized entropy pairs

## Original statement

    For every pair of admissible generalized entropies $H_A,H_B$ and every overlap $c$ with $1/\sqrt{2}<c\le 1$, do there exist two nondegenerate projective measurements on $\mathbb C^3$ with overlap exactly $c$ and a common density matrix $\rho$ whose outcome distributions $p,q$ satisfy $H_A(p)+H_B(q)=B_{A,B}(c)$? Here $B_{A,B}(c)$ is the lower bound of Equation Twenty-Two for the chosen entropy pair.

## Source or original work

    S. Zozor, G. M. Bosyk and M. Portesi, General entropy-like uncertainty relations in finite dimensions, arXiv:1311.5602v3 (7 October 2014), J. Phys. A: Math. Theor. 47 (2014), 495302, doi:10.1088/1751-8113/47/49/495302. Section Three, page twelve, first paragraph after the proof notice for Corollary Two. The authors ask whether the corollary holds in three dimensions for every admissible pair of generalized entropies. The final paragraph of Appendix B on page twenty-six restates the question. Section Two, subsection One, Equation Four supplies the order-two Tsallis entropy used in the Trureturing counterexample.

## Definitions and assumptions

    Write the density matrix $\rho$ in the first measurement basis $(a_i)_{i=1}^3$. It is positive semidefinite and satisfies $\operatorname{Tr}(\rho)=1$, so the state may be pure or mixed. For the second basis $(b_j)_{j=1}^3$, use the unitary change-of-coordinates matrix $T$ with row $j$, column $i$ entry $T_{ji}=\langle b_j\mid a_i\rangle$. Then $c=\max_{i,j}|T_{ji}|$, $p_i=\rho_{ii}$ and $q_j=(T\rho T^\dagger)_{jj}$, with the diagonal entries read as real numbers.
    
    For each $X\in\{A,B\}$, choose functions $\phi_X:[0,1]\to\mathbb R$ and $h_X:\mathbb R\to\mathbb R$. Both are continuous, $\phi_X(0)=0$ and $h_X(\phi_X(1))=0$. Either $\phi_X$ is strictly concave and $h_X$ strictly increasing, or $\phi_X$ is strictly convex and $h_X$ strictly decreasing. On a three-outcome probability vector $r$, set $H_X(r)=h_X\bigl(\sum_{i=1}^3 \phi_X(r_i)\bigr)$.
    
    With $\gamma=\arccos c$ and $m(\theta)=\lfloor 1/\cos^2\theta\rfloor$, Equations Nineteen and Twenty-Two give the two angle functions and their joint bound:
    $$
    \begin{aligned}
    D_X(\theta) &= h_X\!\left(m(\theta)\phi_X(\cos^2\theta)+\phi_X\bigl(1-m(\theta)\cos^2\theta\bigr)\right),\\
    B_{A,B}(c) &= \min_{0\le\theta\le\gamma}\left(D_A(\theta)+D_B(\gamma-\theta)\right).
    \end{aligned}
    $$
    
    For the counterexample, both entropies are order-two Tsallis entropies, with $\phi_X(t)=t^2$ and $h_X(t)=1-t$. Then $H_X(r)=1-\sum_{i=1}^3 r_i^2$ and
    $$
    D_X(\theta)=1-m(\theta)\cos^4\theta-\bigl(1-m(\theta)\cos^2\theta\bigr)^2 .
    $$
    The fixed Trureturing result rules out attainment for this pair at $c=3/4$.

## Source attribution

Authors: S. Zozor, G. M. Bosyk, M. Portesi

Location: arXiv version three. Section Three, pages eleven and twelve, Equations Twenty-Two and Twenty-Three and the paragraph after the proof notice for Corollary Two. Appendix B, final paragraph on page twenty-six, restates the three-dimensional extension for the admissible entropy pairs defined in Section Two, subsection One.

Zozor, Bosyk and Portesi establish sharpness for two levels and for four or more levels when the overlap exceeds the reciprocal of the square root of two. Trureturing refutes the three-level extension using two order-two Tsallis entropies at overlap three quarters.

Previous manuscript commit: `bf94a7eaad6f8dcc43997736322258ec0be4c36c`

## 中文题名

Zozor、Bosyk 与 Portesi 关于广义熵对在三维中满足推论二的猜想

## 中文题面

对任意一对允许的广义熵 $H_A,H_B$ 及任意满足 $1/\sqrt{2}<c\le 1$ 的重叠 $c$，是否存在 $\mathbb C^3$ 上两种重叠恰为 $c$ 的非简并投影测量，以及供两种测量共用的密度矩阵 $\rho$，使其结果分布 $p,q$ 满足 $H_A(p)+H_B(q)=B_{A,B}(c)$？其中 $B_{A,B}(c)$ 是式二十二对所选熵对给出的下界。

## 中文假设

在第一组测量基 $(a_i)_{i=1}^3$ 下表示密度矩阵 $\rho$。它是半正定矩阵且满足 $\operatorname{Tr}(\rho)=1$，所以量子态可以是纯态或混合态。设第二组测量基为 $(b_j)_{j=1}^3$，换基酉矩阵 $T$ 的第 $j$ 行第 $i$ 列为 $T_{ji}=\langle b_j\mid a_i\rangle$。于是 $c=\max_{i,j}|T_{ji}|$、$p_i=\rho_{ii}$、$q_j=(T\rho T^\dagger)_{jj}$，其中两组对角元都取实数值。

对每个 $X\in\{A,B\}$，选取函数 $\phi_X:[0,1]\to\mathbb R$ 与 $h_X:\mathbb R\to\mathbb R$。两者均连续，且 $\phi_X(0)=0$、$h_X(\phi_X(1))=0$。或者 $\phi_X$ 严格凹且 $h_X$ 严格递增，或者 $\phi_X$ 严格凸且 $h_X$ 严格递减。对三结果概率向量 $r$，令 $H_X(r)=h_X\bigl(\sum_{i=1}^3 \phi_X(r_i)\bigr)$。

令 $\gamma=\arccos c$、$m(\theta)=\lfloor 1/\cos^2\theta\rfloor$。式十九和式二十二分别给出各自的角度函数和熵和下界。
$$
\begin{aligned}
D_X(\theta) &= h_X\!\left(m(\theta)\phi_X(\cos^2\theta)+\phi_X\bigl(1-m(\theta)\cos^2\theta\bigr)\right),\\
B_{A,B}(c) &= \min_{0\le\theta\le\gamma}\left(D_A(\theta)+D_B(\gamma-\theta)\right).
\end{aligned}
$$

反例的两侧都采用二阶 Tsallis 熵，其中 $\phi_X(t)=t^2$、$h_X(t)=1-t$。于是 $H_X(r)=1-\sum_{i=1}^3 r_i^2$，并且
$$
D_X(\theta)=1-m(\theta)\cos^4\theta-\bigl(1-m(\theta)\cos^2\theta\bigr)^2 .
$$
Trureturing 的固定声明给出这对熵在 $c=3/4$ 时无法取等的否证。

## 中文来源说明

S. Zozor、G. M. Bosyk 与 M. Portesi，《General entropy-like uncertainty relations in finite dimensions》，arXiv:1311.5602v3（2014 年 10 月 7 日），J. Phys. A: Math. Theor. 47（2014），495302，DOI 10.1088/1751-8113/47/49/495302。第三节第十二页，推论二的证明提示后的首段。作者询问推论能否对任意允许的广义熵对推广到三维。附录 B 第二十六页末段重申此问。第二节第一小节式四给出 Trureturing 反例中采用的二阶 Tsallis 熵。

## Mathematical value

The conjecture asks whether a bound based solely on the overlap is sharp for every admissible entropy pair in dimension three. A counterexample for one admissible pair resolves that universal question.

## 中文价值说明

该猜想询问只依赖重叠的下界，是否对三维中的任意允许熵对都能取等。一对允许熵的反例即可否证这个全称猜想。
