# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cohen–Lenstra heuristics for real quadratic class groups

## Original statement

    For every odd prime $p$ and every finite abelian $p$-group $G$, is the following limit formula true?
    
    $$\lim_{X\to\infty}\frac{\#\{D\in\mathcal{D}_X : C_D[p^\infty]\cong G\}}{\#\mathcal{D}_X}=\frac{\prod_{k=2}^\infty (1-p^{-k})}{|G|\,|\operatorname{Aut}(G)|}.$$
    
    Here $|G|$ denotes the order of $G$ and $|\operatorname{Aut}(G)|$ denotes the order of its automorphism group.

## Source or original work

    Cohen and Lenstra (1984). Section 2, p. 34, notation for the Euler factors. Example 5.9(i), p. 46. Fundamental Assumption 8.1(2), pp. 54–55, specialized to real quadratic fields. Section 9.II, (C7)–(C11), pp. 57–58. Cohen (1993). Section 5.10.2, Conjecture 5.10.2(1)–(3), pp. 297–298 of the third, corrected printing. Item (2) describes the full odd part.

## Definitions and assumptions

    For a positive integer $X$, let $\mathcal{D}_X$ be the set of fundamental discriminants $D$ of real quadratic fields with $0<D\le X$. Each discriminant represents one field $K_D=\mathbb{Q}(\sqrt D)$. Write $C_D=\operatorname{Cl}(\mathcal O_{K_D})$ for the ordinary ideal class group of its ring of integers and $C_D[p^\infty]$ for its $p$-primary subgroup (equivalently, its Sylow $p$-subgroup). The trivial group is included among the choices of $G$. The unit group has rank one, giving the factor $|G|$ in the denominator and shifting the product to start at $2$.
