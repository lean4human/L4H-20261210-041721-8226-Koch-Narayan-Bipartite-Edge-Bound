# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Koch–Narayan Conjecture 1 on the edge bound for uniquely dominatable bipartite graphs

## Original statement

    Let $G=(V,E)$ be a finite simple bipartite graph without isolated vertices, with order $n=|V|$ and domination number $\gamma=\gamma(G)$. Suppose that $G$ has a unique minimum dominating set, $\gamma\ge 2$, and $n\ge 3\gamma$. Define the proposed bound by
    
    $$
    \begin{aligned}
    a&=\left\lceil\frac{\gamma}{2}\right\rceil,\qquad b=\left\lfloor\frac{\gamma}{2}\right\rfloor,\\
    \Phi(n,\gamma)&=\max\{0,n-3\gamma-2a-b+1\},\\
    m(n,\gamma)&=2\gamma+2ab+\min\{n-3\gamma,2a-b+1\}(2a+1)\\
    &\quad+\sum_{i=1}^{\Phi(n,\gamma)}\left(2a+1+\left\lceil\frac{i}{2}\right\rceil\right).
    \end{aligned}
    $$
    
    Prove or disprove that every such graph satisfies $|E|\le m(n,\gamma)$. The sum is zero when $\Phi(n,\gamma)=0$.

## Source or original work

    Garrison Koch and Darren Narayan, Maximal bipartite graphs with a unique minimum dominating set, arXiv:2511.01719v1, 3 November 2025. Conjecture 1, printed p. 2.

## Definitions and assumptions

    A dominating set is a subset $D\subseteq V$ such that every vertex outside $D$ is adjacent to a vertex in $D$. The domination number $\gamma(G)$ is the minimum cardinality of such a set. Uniqueness means that exactly one dominating set has cardinality $\gamma(G)$. Bipartiteness permits disconnected graphs, and every vertex must have a neighbor. The ceiling and floor in the formula are taken after division by two.
