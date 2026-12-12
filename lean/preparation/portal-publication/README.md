# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A uniform Hadamard product bound for rank-two matrices

## Original statement

    For every normalized unitarily invariant norm family $(N_n)_{n\ge 1}$, does there exist a real constant $c_1\ge 1$, depending only on the norm family, such that for every integer $n\ge 1$, every $G\in\mathbb{C}^{n\times n}$ with $\operatorname{rank}(G)=2$, and every invertible $W\in\mathbb{C}^{n\times n}$,
    $$
    \min_{P\in\mathcal{P}_n} N_n(P\circ G)
    \;\le\;
    c_1\,\lVert W^{-1}\rVert_2\,N_n(W\circ G)?
    $$
    Here $\mathcal{P}_n$ is the set of permutation matrices of order $n$. This bound for every invertible $W$ is equivalent to the comparison with the infimum over invertible matrices.

## Source or original work

    Lei-Hong Zhang and Ren-Cang Li, On a Conjecture Related to Eigenvalue Perturbations, September 2026 preprint, version one. Page nine, Section Five, the rank-two question for Equation One dot One.

## Definitions and assumptions

    For each $n\ge 1$, $N_n$ is a norm on $\mathbb{C}^{n\times n}$. Unitary invariance means $N_n(UAV)=N_n(A)$ for every $A\in\mathbb{C}^{n\times n}$ and all unitary matrices $U,V$ of order $n$. Normalization means $N_n(A)=\lVert A\rVert_2$ whenever $\operatorname{rank}(A)=1$. The spectral norm $\lVert A\rVert_2$ is the operator norm induced by the Euclidean vector norm. The Hadamard product is entrywise, $(A\circ B)_{ij}=A_{ij}B_{ij}$.
