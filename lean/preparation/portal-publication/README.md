# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Liang–Sagan Question 8.6(b) on log-concavity of ordered pinnacle counts from size zero

## Original statement

    For $n\ge 0$, let $S_n$ be the permutations of $\{1,\ldots,n\}$, with $S_0$ consisting of the empty permutation. For $\pi=\pi_1\cdots\pi_n\in S_n$, a pinnacle is a value $\pi_j$ at an internal position $1<j<n$ satisfying $\pi_{j-1}<\pi_j>\pi_{j+1}$. Read the pinnacle values from left to right to obtain the ordered pinnacle word.
    
    Fix a finite word $\sigma$ of distinct positive integers. Let $\mathrm{Pin}_n(\sigma)$ consist of the permutations in $S_n$ with ordered pinnacle word exactly $\sigma$, and put $a_n=|\mathrm{Pin}_n(\sigma)|$. Is the sequence $(a_n)_{n\ge 0}$ log-concave for every such $\sigma$? That is, does
    $$a_n^2\ge a_{n-1}a_{n+1}$$
    hold for every integer $n\ge 1$?

## Source or original work

    Jinting Liang and Bruce E. Sagan, Log-concavity and log-convexity via distributive lattices, arXiv:2408.02782v2 (2026). Journal reference: Order 43 (2026), Article 21, DOI 10.1007/s11083-026-09735-2. arXiv:2408.02782v2, §8.2, Question 8.6(b), printed p. 35. See the ordered class definition on p. 34 and equation (1) in §1, pp. 1–2.

## Definitions and assumptions

    Use the indexing in equation (1) of §1, so the sequence begins at $a_0$ and the first inequality is centred at $n=1$. Interpret the words of distinct positive integers in Question 8.6(b) as including the empty word. The word $\sigma$ is fixed across all sizes. A label greater than $n$ makes $\mathrm{Pin}_n(\sigma)$ empty.
