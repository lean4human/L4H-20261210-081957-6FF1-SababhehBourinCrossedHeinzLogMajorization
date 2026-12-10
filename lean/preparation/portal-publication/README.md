# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Crossed-Heinz weak log-majorization (Sababheh–Bourin, Question 2.5)

## Original statement

    Fix an integer $n\ge 2$ and define the crossed-Heinz sum by
    
    $$C_t(A,B)=A^t B^{1-t}+B^t A^{1-t}.$$
    
    Let $s_1(X)\ge\cdots\ge s_n(X)\ge 0$ be the singular values of $X$, counted with multiplicity. Question 2.5 asks for the set $J_n$ of parameters $t\in(0,1)$ for which $s(C_t(A,B))\prec_{w\log}s(A+B)$ for every pair of complex positive semidefinite $n\times n$ matrices $A,B$. This weak log-majorization means that every integer $k$ in the indicated range satisfies
    
    $$\prod_{j=1}^{k}s_j(C_t(A,B))\le \prod_{j=1}^{k}s_j(A+B)\qquad (1\le k\le n).$$
    
    Prove that $J_2=(0,1)$ and $J_n=\{1/2\}$ for every $n\ge 3$.

## Source or original work

    Mohammad Sababheh and Jean-Christophe Bourin, Crossed-Heinz Inequalities, arXiv:2610.04567v2 (12 November 2026). DOI 10.48550/arXiv.2610.04567. §2, Question 2.5, p. 3. The crossed-Heinz sum and the positive semidefinite cone are defined in §1, p. 1. The singular values and the weak log-majorization relation are defined in §2, pp. 2–3.

## Definitions and assumptions

    Here $n\ge 2$ is an integer, $t$ is real with $0<t<1$, and $A,B$ range over all complex Hermitian positive semidefinite $n\times n$ matrices. Matrix powers are real spectral powers, with $0^r=0$ for $r>0$.
