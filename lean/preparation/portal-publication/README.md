# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Korsky’s central trinomial lower bound for avoiding three-term progressions in subset sums

## Original statement

    For a finite set $A$ of positive integers, define its set of subset sums by
    
    $$H(A)=\left\{\sum_{a\in B}a\mid B\subseteq A\right\}.$$
    
    The empty subset contributes $0$. Let $g_3(n)$ be the least positive integer $N$ for which there is an $n$-element set $A\subseteq\{1,\ldots,N\}$ such that $H(A)$ contains no nonconstant three-term arithmetic progression, meaning no three values $x<y<z$ with $x+z=2y$.
    
    For every integer $j\ge 0$, define the central trinomial coefficient by
    
    $$T_j=[X^j](1+X+X^2)^j,$$
    
    where $[X^j]$ denotes extraction of the coefficient of $X^j$.
    
    Then
    
    $$g_3(n)\ge \frac{T_n-1}{2}+\sum_{j=0}^{n-1}T_j.$$

## Source or original work

    Samuel Korsky, Arithmetic Progression-Free Subset-Sum Sets, arXiv:2606.24139v1 (June 23, 2026). Printed p. 2, Theorem 1.1, inequality (1.3) and definition (1.2).

## Definitions and assumptions

    Let $n\in\mathbb{N}$ with $n\ge 1$.
