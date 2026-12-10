# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov’s OEIS A329369 Conjecture 6 on the row sum with unrestricted offsets

## Original statement

    Let $a(n)$ denote OEIS A329369 and $T(n,i)$ the coefficient of $x^i$ in the row polynomial $R_n(x)$ of OEIS A373183. Let $v_2(s)$ be the exponent of $2$ in the positive integer $s$, and let $\operatorname{wt}(n)$ count the ones in the binary expansion of $n$.
    
    Is the following identity valid for every $n,m,q\in\mathbb{N}_0$?
    $$
    a(2^m n+q)=
    \sum_{i=1+v_2(n+1)}^{\operatorname{wt}(n)+1}
    T(n,i)\,a\bigl(2^m(2^{i-1}-1)+q\bigr).
    $$

## Source or original work

    Mikhail Kurkov, OEIS A329369, FORMULA, Conjecture 6 (5 June 2024). The coefficients come from OEIS A373183.

## Definitions and assumptions

    The row polynomials are defined by $R_0(x)=x$, $R_{2r+1}(x)=xR_r(x)$ for $r\ge 0$, and $R_{2r}(x)=x\bigl(R_r(x+1)-R_r(x)\bigr)$ for $r>0$. The sequence can be read as $a(n)=R_n(1)$. This evaluation has the A329369 initial value $a(0)=1$ and recurrences $a(2r+1)=a(r)$ for $r\ge0$ and $a(2r)=a(r)+a(r-2^{v_2(r)})+a(2r-2^{v_2(r)})$ for $r>0$. The sum includes both endpoints. The printed range allows every $q\ge0$.
