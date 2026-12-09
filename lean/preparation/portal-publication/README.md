# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Anzis et al. Conjecture 5.8 on quasipolynomial numerators of Schur vanishing probabilities

## Original statement

    For every partition $\lambda=(\lambda_1,\ldots,\lambda_r)$, do there exist positive integers $k,N$ and polynomials $f_0,\ldots,f_{N-1}\in\mathbb Z[X]$, all depending only on $\lambda$, such that for every prime power $q$,
    
    $$
    \Pr_{\mathbb F_q}(s_\lambda\mapsto 0)=\frac{f_{q\bmod N}(q)}{q^k}\,?
    $$
    
    The numerator is the value at $q$ of the quasipolynomial on $\mathbb Z$ defined by $f(n)=f_i(n)$ for $n\equiv i\pmod N$, with $0\le i<N$.

## Source or original work

    Ben Anzis, Shuli Chen, Yibo Gao, Jesse Kim, Zhaoqi Li, and Rebecca Patrias, Jacobi–Trudi Determinants over Finite Fields, arXiv:1611.00216v1 (1 November 2016), DOI 10.48550/arXiv.1611.00216. §5.3, Conjecture 5.8, printed and PDF p. 14. The definition of quasi-polynomial is at the foot of p. 13.

## Definitions and assumptions

    The partition is nonempty, with $\lambda_1\ge\cdots\ge\lambda_r>0$. Write $m=\lambda_1+r-1$. In the Jacobi–Trudi expression $s_\lambda=\det(h_{\lambda_i-i+j})_{1\le i,j\le r}$, the $h_t$ for $t>0$ are the complete homogeneous generators of the ring of symmetric functions over $\mathbb Z$. Specialize $h_1,\ldots,h_m$ independently and uniformly to $a_1,\ldots,a_m\in\mathbb F_q$, with $a_0=1$ and $a_t=0$ for $t<0$. Thus
    
    $$
    \Pr_{\mathbb F_q}(s_\lambda\mapsto 0)=q^{-m}\,\#\bigl\{a\in\mathbb F_q^m:\det(a_{\lambda_i-i+j})_{1\le i,j\le r}=0\bigr\}.
    $$
    
    This is the probability under a uniformly random specialization of the algebra generators relevant to $s_\lambda$.
