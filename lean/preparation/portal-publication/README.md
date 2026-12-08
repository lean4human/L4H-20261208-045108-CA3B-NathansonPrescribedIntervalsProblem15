# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nathanson’s Problem 15 on prescribed intervals in iterated sumsets

## Original statement

    Does there always exist a finite set $A\subseteq\mathbb Z$ such that the following hold for every $x\in\mathbb Z$?
    $$
    [x,x+n]\subseteq hA\quad\Longleftrightarrow\quad x=c_i\text{ for some }i\in\{1,\dots,q\},
    $$
    $$
    [x,x+1]\subseteq hA\quad\Longleftrightarrow\quad
    [x,x+1]\subseteq[c_i,c_i+n]\subseteq hA\text{ for some }i\in\{1,\dots,q\}.
    $$
    Give an estimate for $|A|$ in terms of $h,q,n,N_q$. The Lean target asks for an affirmative answer with the upper bound $|A|\le 2q(n+1)$.

## Source or original work

    Melvyn B. Nathanson, Problems in additive number theory, VII: The structure of additive h-bases for n, arXiv:2605.26425v3 (2026). §5, pp. 14–15, Problem 15, both equivalences and the generator-count estimate.

## Definitions and assumptions

    Let $h,q,n,N_q$ be integers with $h,q\ge 2$, $n\ge 1$ and $N_q\ge n+2$. Let $c_1<\cdots<c_q$ be prescribed integers with $c_{i+1}-c_i\ge N_q$ for $1\le i<q$. Each interval is a closed integer interval. The notation $hA$ denotes the set of sums of exactly $h$ elements of $A$, with repetitions allowed.
