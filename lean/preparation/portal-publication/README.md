# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lee–Hhan–Cho–Kwon's chromatic index tail conjecture for random uniform hypergraphs

## Original statement

    Fix real numbers $c>0$ and $\beta>1+c$. For sufficiently large natural numbers $t$, set
    
    $$
    \begin{aligned}
    \epsilon_t&=2^{-t^{1+c}},\\
    k_t&=\left\lceil 3\log_2(t^2/\epsilon_t)\right\rceil,\\
    m_t&=\left\lceil\log_2 t\right\rceil,\\
    \alpha_t&=\left\lceil\beta t\log_2(1/\epsilon_t)\right\rceil.
    \end{aligned}
    $$
    
    On $k_t$ vertices, sample $\alpha_t$ edges independently and uniformly from the $m_t$-element subsets. Let $H_t$ be the resulting hypergraph, retaining each sampled occurrence as an edge even when its vertex set repeats. Its chromatic index $\chi^{\prime}(H_t)$ is the least number of colors needed to assign different colors to any two distinct edge occurrences with a common vertex.
    
    Do there exist a real constant $C$ and a natural threshold $T$ such that every natural $t\ge T$ satisfies
    
    $$
    \Pr\bigl[\chi'(H_t)>C t\log_2 t\bigr]<\epsilon_t.
    $$

## Source or original work

    Wonjun Lee, Minki Hhan, Gil Young Cho, and Hyukjoon Kwon, Shallow quantum circuit for generating extremely low-entangled approximate state designs, arXiv:2507.17871v3 (24 December 2025). DOI 10.48550/arXiv.2507.17871. Supplemental Material §4, “Parallel execution of MCX gates”, printed p. 18 (PDF p. 26), final sentence after Eq. (87). Supplemental Material §4, “Parallel execution of MCX gates”, printed p. 17 (PDF p. 25), opening and the independent sampling model in Eqs. (78)–(79).

## Definitions and assumptions

    The logarithms are base $2$ and the ceilings for $k_t$, $m_t$ and $\alpha_t$ are taken into the natural numbers. The exact choice $\log_2(1/\epsilon_t)=t^{1+c}$ specifies a family in the scaling regime from the paper. The constants $C$ and $T$ may depend on $c$ and $\beta$.
