# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chu et al., §5 item 2 on the Schreier multiset recurrence for (s,p,q) = (2,1,3)

## Original statement

    For each positive integer $n$, let $A^{(2)}_{1,3,n}$ be the family of submultisets $F$ of two copies of each integer $1,\ldots,n-1$ and one copy of $n$ such that $n\in F$ and $|F|\le 3\min F$. Put $a_n=|A^{(2)}_{1,3,n}|$. Show that $(a_1,a_2,a_3,a_4,a_5)=(1,3,6,13,31)$ and that for every integer $n\ge 6$,
    
    $$a_n=3a_{n-1}-3a_{n-2}+4a_{n-3}-2a_{n-4}+a_{n-5}.$$

## Source or original work

    Hùng Việt Chu, Yubo Geng, Julian King, Steven J. Miller, Garrett Tresch, and Zachary Louis Vasseur, “Linear Recurrences from Counting Schreier-Type Multisets,” Integers 26 (2026), #A53, §5 “Further Investigations,” printed p. 19, family definition and item 2. DOI 10.5281/zenodo.19949535. arXiv:2509.05158v1 (5 September 2025) gives the same item. Both versions list sample counts and conjecture the recurrence. TrureTuring later proved the recurrence.

## Definitions and assumptions

    The parameters are fixed at $(s,p,q)=(2,1,3)$. The size $|F|$ counts multiplicity, and equal submultisets count once in $a_n$. The condition $n\in F$ makes $\min F$ well-defined. The source starts the sequence at $1$, so $n=6$ is the first index at which all five lags are within its domain. The recurrence is an identity over the integers.
