# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the cosine-integral identity in Chorge–Dixit–Kumar Corollary 5.3 extend to the right half-plane?

## Original statement

    Does equation (5.8) hold for every integer $k\ge 0$ and every $w\in\mathbb{C}$ with $\operatorname{Re}w>0$? The proposed identity is
    
    $$
    \lim_{z\to 0}\frac{d^k}{dz^k}S(P_{w,z})
    =
    (-2)^k S(Q_{k,w})+
    \frac{(-2)^{k-2}}{iw}\bigl(\log^k(-iw)-\log^k(iw)\bigr).
    $$

## Source or original work

    Shashank Chorge, Atul Dixit and Gaurav Kumar, An inversion formula for the Lambert series of log^k(n), a mean-value theorem, and the Mittag-Leffler function E_{2,b}(z), arXiv:2612.05967v1 (3 December 2026). §10(1), p. 34, final sentence. See Corollary 5.3, equation (5.8), p. 18.

## Definitions and assumptions

    For a complex-valued function $f$ of a real variable, define the cosine series by evaluating each improper integral before summing. The power and logarithmic kernels are given below.
    
    $$
    \begin{aligned}
    S(f)&=\sum_{m=1}^{\infty}\left(\lim_{T\to+\infty}\int_0^T f(t)\cos(2\pi mt)\,dt\right),\\
    P_{w,z}(t)&=\frac{1}{(t-iw)^{2z+1}}+\frac{1}{(t+iw)^{2z+1}},\\
    Q_{k,w}(t)&=\frac{\log^k(t-iw)}{t-iw}+\frac{\log^k(t+iw)}{t+iw}.
    \end{aligned}
    $$
    
    Use the principal logarithm and principal complex powers. The exponent $k-2$ on $-2$ is an integer, and $\log^k u$ means $(\log u)^k$. The derivative is with respect to the complex variable $z$ and is taken before the punctured limit at zero.
