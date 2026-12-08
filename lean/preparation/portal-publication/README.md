# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Meddaugh–Stephens Question 5.2 (Neighborhood Shadowing Hierarchy for Subshifts)

## Original statement

    For which positive integers $N$ does there exist a finite-alphabet two-sided subshift with neighborhood $(N+1)$-shadowing that fails to have neighborhood $N$-shadowing?
    
    The proposed classification is that every positive integer $N$ occurs. The subshift may depend on $N$.

## Source or original work

    Jonathan Meddaugh and Elyssa Stephens, Shadowing with small diameter sets of bounded cardinality, arXiv:2509.04312v1 (4 September 2025), DOI 10.48550/arXiv.2509.04312. Section 5, Question 5.2. See Definition 2.1 and Section 2 for the subshift convention.

## Definitions and assumptions

    A subshift is a nonempty closed shift-invariant subset $X$ of $\mathcal A^{\mathbb Z}$ for a finite discrete alphabet $\mathcal A$, with the left shift $(\sigma x)_j=x_{j+1}$ and a metric compatible with the product topology. Following Definition 2.1, $X$ has neighborhood $k$-shadowing if for every $\varepsilon>0$ there exists $\delta>0$ such that each sequence $(x_i)_{i\ge 0}$ in $X$ satisfying $d(\sigma x_i,x_{i+1})<\delta$ for all $i\ge0$ has a fixed nonempty finite set $A\subset X$ with $|A|\le k$ and $\operatorname{diam}(A)<\varepsilon$, and for every $i\ge0$ some $a\in A$ satisfies $d(\sigma^i a,x_i)<\varepsilon$. The element $a$ may depend on $i$.
