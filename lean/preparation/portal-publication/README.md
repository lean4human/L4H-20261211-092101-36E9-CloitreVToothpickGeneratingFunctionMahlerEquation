# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does Cloitre’s V-toothpick generating function satisfy a dyadic Mahler equation?

## Original statement

    Let $a(n)$ be the total number of pieces after $n$ rounds of the V-toothpick growth described below, with $a(0)=0$. Define the ordinary generating series
    $$
    A(z)=\sum_{n\ge 0} a(n)z^n.
    $$
    Do there exist an integer $m\ge 1$ and polynomials $p_0(z),p_1(z),\ldots,p_m(z)\in\mathbb{Q}[z]$, with $p_0(z)\ne 0$ and $p_i(z)\ne 0$ for at least one $1\le i\le m$, such that
    $$
    \sum_{i=0}^{m}p_i(z)A\!\left(z^{2^i}\right)=0
    \qquad\text{in }\mathbb{Q}[[z]]?
    $$

## Source or original work

    Benoît Cloitre, On the V-toothpick sequence, Section Nine, page thirty, the question about a linear equation for the generating function in the paragraph on recurrences and computational complexity.

## Definitions and assumptions

    Use the whole honeycomb lattice with vertices of two types, $A(x,y)$ and $B(x,y)$, for $x,y\in\mathbb{Z}$. The neighbors of $A(x,y)$ are $B(x,y)$, $B(x-1,y)$ and $B(x,y-1)$.
    
    At time zero, only the seed $A(0,0)$ is born. Each newly born vertex makes its proposals simultaneously at the next time, then never proposes again. The seed proposes to $B(0,0)$ and $B(-1,0)$. Every other newborn proposes to all three of its neighbors. An intact vertex receiving exactly one proposal is born, and an intact vertex receiving two or more proposals is permanently blocked. Vertices that have already been born or blocked ignore subsequent proposals.
    
    For $n\ge 1$, the number of pieces added in round $n$ is the number of vertices born at time $n-1$. Thus $a(n)$ counts the births at times $0,\ldots,n-1$. The series identity asks for equality of every coefficient over characteristic zero. Rational polynomial coefficients are equivalent to integer polynomial coefficients by clearing denominators.
