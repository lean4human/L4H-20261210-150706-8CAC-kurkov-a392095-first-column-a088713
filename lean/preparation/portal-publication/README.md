# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov’s first-column conjecture linking OEIS A392095 and A088713

## Original statement

    OEIS A392095 uses a natural-valued array $T\colon\mathbb N\times\mathbb N\to\mathbb N$ with the following rules for every $n,k\ge 0$.
    
    $$
    T(0,k)=1,\qquad T(n+1,k)=T(n,k+1)+\sum_{j=0}^{k}T(n,j)T(k-j,0).
    $$
    
    The generating series $F\in\mathbb Q[[X]]$ for OEIS A088713 is specified by
    
    $$
    F(0)=1,\qquad F\bigl(XF(X)^{-1}\bigr)=(1-X)^{-1}.
    $$
    
    The inverses are multiplicative inverses of formal power series. The factor $X$ makes the inner series have zero constant coefficient, so the outer $F$ is evaluated by formal substitution.
    
    Kurkov conjectured that the first-column entry $T(n,0)$ equals the term of A088713 at index $n+1$. Prove that there exists a unique total array $T$ satisfying the recurrence and a unique $F$ satisfying the normalized series equation. Prove also that there is a unique sequence $b\colon\mathbb N\to\mathbb N$ whose series $\sum_{m\ge 0} b(m)X^m$, with coefficients viewed in $\mathbb Q$, satisfies that equation and normalization. Show that $b(0)=1$, that $[X^m]F=b(m)$ for every $m\ge 0$, and that
    
    $$
    T(n,0)=b(n+1)\qquad\text{for every } n\ge 0.
    $$

## Source or original work

    Mikhail Kurkov, The On-Line Encyclopedia of Integer Sequences, A392095, AUTHOR line dated 30 December 2025, NAME and FORMULA. The linked source series is Paul D. Hanna’s OEIS A088713, NAME, AUTHOR line dated 12 October 2003.

## Definitions and assumptions

    Row, column, and sequence indices start at $0$. The sum includes both $j=0$ and $j=k$.
