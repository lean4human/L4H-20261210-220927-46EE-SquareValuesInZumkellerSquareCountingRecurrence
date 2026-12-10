# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Square values in Zumkeller’s square-counting recurrence

## Original statement

    Prove that for every positive integer $m$, its square occurs in the sequence exactly when $m$ is not divisible by $3$.
    
    $$\bigl(\exists n\in\mathbb{Z}_{>0},\ a(n)=m^2\bigr)\quad\Longleftrightarrow\quad 3\nmid m.$$

## Source or original work

    The On-Line Encyclopedia of Integer Sequences, A097602, entry credited to Reinhard Zumkeller (August 30, 2004). The recurrence is in the sequence name and the conjecture is the first item under COMMENTS.

## Definitions and assumptions

    Let $a$ be the sequence of positive integers indexed from $1$ and defined by
    
    $$a(1)=1,\qquad a(n+1)=a(n)+\#\{k\in\{1,\ldots,n\}\mid a(k)\text{ is a perfect square}\}\qquad(n\ge 1).$$
    
    The count includes the term at index $n$. Both $m$ and $n$ are positive integers.
