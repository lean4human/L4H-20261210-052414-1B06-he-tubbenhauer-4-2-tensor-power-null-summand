# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    He–Tubbenhauer Conjecture 4.2 on null summands in tensor powers

## Original statement

    Let $k$ be an algebraically closed field of arbitrary characteristic, let $S$ be a nonempty finite semigroup without a two-sided identity, and let $V$ be a finite-dimensional $k$-linear representation of $S$. Assume every element of $S$ acts on $V$ by a noninvertible linear map. Give each $V^{\otimes n}$ the diagonal action, and let $Z$ be the one-dimensional representation on which every element of $S$ acts by zero.
    
    Show that $Z$ is a direct summand of $V^{\otimes m}$ as an $S$-representation for some integer $m\ge 1$. For each integer $n\ge 0$, let $b(n)$ count the indecomposable summands in a direct-sum decomposition of $V^{\otimes n}$, with multiplicity. Show that such counts exist for all $n$ and that every sequence of such counts satisfies
    $$\lim_{n\to\infty}\frac{b(n)}{(\dim_k V)^n}=1.$$

## Source or original work

    David He and Daniel Tubbenhauer, Tensor powers of representations of (diagram) monoids, arXiv:2508.04054v1 (6 August 2025), DOI 10.48550/arXiv.2508.04054. §4, Conjecture 4.2, printed p. 17 (PDF p. 17).

## Definitions and assumptions

    The action is a multiplicative map $\rho\colon S\to\operatorname{End}_k(V)$, and the action on $V^{\otimes n}$ sends $s$ to $\rho(s)^{\otimes n}$. The nonemptiness of $S$ and the noninvertibility assumption imply $\dim_k V>0$. A copy of $Z$ splits off when its invariant line has an $S$-invariant complement.
