# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Marín’s Conjecture 8.1 on single-orbit Newton polytopes of twisted Schur polynomials

## Original statement

    For every pair of integers $t,r\ge 1$, put $N=t+2r$ and $\zeta=\exp(2\pi i/t)$. Take any strictly decreasing integer vector $\beta=(\beta_1,\ldots,\beta_N)$ with $\beta_N=0$, and put $\delta=(N-1,\ldots,0)$. For independent Laurent variables $z_1,\ldots,z_r$, set
    $$
    x=(1,\zeta,\ldots,\zeta^{t-1},z_1,z_1^{-1},\ldots,z_r,z_r^{-1}),\qquad
    \Phi_{t,r}(\beta)=
    \frac{\det(x_i^{\beta_j})_{i,j=1}^N}{\det(x_i^{\delta_j})_{i,j=1}^N}.
    $$
    The denominator is nonzero in the Laurent polynomial ring over $\mathbb{C}$, and the quotient belongs to that ring. It is the Schur polynomial $s_{\beta-\delta}$ evaluated at $x$.
    
    For nonzero $\Phi_{t,r}(\beta)$, let $\operatorname{Newt}(\Phi_{t,r}(\beta))$ be the convex hull in $\mathbb{R}^r$ of the integer exponent vectors of its Laurent monomials with nonzero coefficient. Let $W(C_r)$ act by all coordinate permutations and independent coordinate sign changes. The conjecture asserts that whenever $\Phi_{t,r}(\beta)\ne 0$, there exists $\mu\in\mathbb{Z}^r$ with $\mu_1\ge\cdots\ge\mu_r\ge 0$ such that
    $$
    \operatorname{Newt}(\Phi_{t,r}(\beta))=\operatorname{conv}\bigl(W(C_r)\mu\bigr).
    $$
    This is the paper’s Newton-polytope formulation of the unique maximal weight in the folded coefficient support for Weyl majorization, where $\nu\preceq\nu'$ means $\nu\in\operatorname{conv}(W(C_r)\nu')$.

## Source or original work

    Carles Marín, Schur polynomials twisted by roots of unity and reciprocal pairs: torsion filters, fusion quotients, and total unimodularity at odd order, arXiv:2608.18302v2 (20 August 2026), DOI 10.48550/arXiv.2608.18302. §1.1, pp. 1–2, equation (1) defines the specialization. §8, p. 49, Conjecture 8.1, “a single orbit polytope.”

## Definitions and assumptions

    $t,r\ge 1$, the $z_k$ are independent Laurent variables, and $\beta_1>\cdots>\beta_N=0$ with each $\beta_j\in\mathbb{Z}$. The conjecture applies to both parities of $t$.
