# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zozor–Bosyk–Portesi’s qutrit overlap-bound conjecture for Tsallis-2 entropy

## Original statement

    For every real overlap $c$ with $1/\sqrt{2}<c\le 1$, do there exist a pair of nondegenerate projective measurements on $\mathbb C^3$ with overlap exactly $c$ and a density matrix $\rho$ whose outcome distributions $p$ and $q$ satisfy $S_2(p)+S_2(q)=B(c)$? Here $B(c)$ is the lower bound of Eq. (22) for the pair of order-two Tsallis entropies.

## Source or original work

    S. Zozor, G. M. Bosyk and M. Portesi, General entropy-like uncertainty relations in finite dimensions, arXiv:1311.5602v3 (7 October 2014), J. Phys. A: Math. Theor. 47 (2014), 495302, doi:10.1088/1751-8113/47/49/495302. §3, printed and PDF pp. 11–12, Eqs. (22)–(23) and the paragraph on p. 12 beginning “We suspect that this corollary is also valid when N = 3”. Here both entropies are Tsallis of order two, as in §2.1, Eq. (4).

## Definitions and assumptions

    Write the density matrix $\rho$ in the first measurement basis $(a_i)_{i=1}^3$. It is positive semidefinite and satisfies $\operatorname{Tr}(\rho)=1$, so the state may be pure or mixed. For the second basis $(b_j)_{j=1}^3$, use the unitary change-of-coordinates matrix $T$ with row $j$, column $i$ entry $T_{ji}=\langle b_j\mid a_i\rangle$. Then $c=\max_{i,j}|T_{ji}|$, $p_i=\rho_{ii}$ and $q_j=(T\rho T^\dagger)_{jj}$, with the diagonal entries read as real numbers.
    
    Set $S_2(p)=1-\sum_{i=1}^3 p_i^2$, $\gamma=\arccos c$ and $m(\theta)=\lfloor 1/\cos^2\theta\rfloor$. The formulas from Eqs. (19) and (22) specialize to
    $$
    D(\theta)=1-m(\theta)\cos^4\theta-\bigl(1-m(\theta)\cos^2\theta\bigr)^2,
    \qquad B(c)=\min_{0\le\theta\le\gamma}\bigl(D(\theta)+D(\gamma-\theta)\bigr).
    $$
