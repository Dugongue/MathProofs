# Realizing Boolean algebras by cycle lengths

**Theorem 3.** Every computably presented countable nontrivial Boolean algebra $A$ can be realized as the algebra of ultimately periodic tests restricted to a unary logspace set $U$, modulo finite differences. The translations in both directions are effective. Finiteness of a restricted test is decidable and finite traces can be extracted.

Consequently there is a logspace subgraph ideal of maximum degree 2 with decidable MSO₂ satisfiability whose spectrum on logspace subideals is exactly
$$
\{\mathbf 0\}\cup\{\mathbf d\text{ c.e.}:\mathbf d\text{ computes infinitely many pairwise disjoint nonzero elements of }A\text{ as a sequence}\}.
$$
The spectrum is unchanged if polynomial-time or arbitrary computable subideals are used, or if MSO₁ is substituted. First-order satisfiability is decidable on every computable subideal.

## Construction

Enumerate the algebra as $a_0,a_1,\ldots$ with repetition allowed. Use a fixed machine that prints successive complete tables for $k=1,2,\ldots$. The table for $k$ consists of the bit strings of length $k$ for which the meet of the indicated literals is nonzero, using $a_i$ for bit 1 and its complement for bit 0. The empty table index $k=0$ admits the empty string. Use a sequential encoding that takes at least $k$ steps to finish table $k$. Projection from any later table onto the first $k$ bits gives exactly the earlier table, by distributivity and the identity $a\vee\neg a=1$.

For $n\geq3$ let $k(n)$ be the last table index completed in $n$ machine steps. It is at most $n$ and eventually exceeds any fixed bound. Put
$$
M_n=\prod_{1\leq j\leq n,\ j\text{ odd}}j,\qquad
t=M_n(2^n+c),\qquad 0\leq c<2^n.
$$
In this band include $t$ in $U$ if the low $n$ bits of **$t$**, least significant first, are a listed $k(n)$-vector followed by zeros. The bands are disjoint because $M_n$ is nondecreasing. Every $n$-bit vector occurs once before filtering, since $M_n$ is odd. On input $1^t$, find the candidate band by capped integer arithmetic and divisibility, then simulate $n$ steps storing the output so far. Since $n\leq\log_2 t$, this takes logarithmic space.

## Recovering the quotient

For an ultimately periodic test of threshold $h$ and period $2^r d$ with $d$ odd, take $n$ large enough that $2^n\geq h$, $n\geq d,r$ and table $r$ has finished. This lower bound is computable. Every number in later bands vanishes modulo $d$, so by the Chinese remainder theorem the test there depends only on the first $r$ low bits. Its element of $A$ is the join of the accepted literal meets. A nonzero meet occurs in every later band by projection. A zero join leaves only the earlier bands, which can be enumerated completely. This proves finite extraction.

The translation respects Boolean operations because any two tests can be compared at a common later table. It is onto since bit $i$ is a periodic test realizing $a_i$. Its kernel is exactly the finite traces just identified. Thus it induces the claimed effective isomorphism. ∎

## Graph realization

Take all linear forests and the individual cycles $C_t$ for $t\in U$. A proper subgraph of a cycle is a linear forest. Component and shape tests use logarithmic space by [undirected connectivity](https://doi.org/10.1145/1391289.1391291). MSO₂ sentences on individual cycles have effectively ultimately periodic truth sequences by the unary word interpretation in [the graph argument](Examples.md). Every ultimately periodic test is realizable on cycles by MSO₁ while excluding forests, using a cycle guard, exact finite sizes and modular counting around a cut cycle.

Every subideal of linear forests has decidable MSO₂ satisfiability. Indeed disjoint lists of paths are wqo by Higman's lemma on path lengths, since subsequence embedding with componentwise length bounds implies subgraph containment. A finite relative forbidden basis and the regular coding of path lists give the decision procedure. Hence for any computable subideal the hit degree equals that of its selected cycle lengths under ultimately periodic tests. Conversely add all linear forests to any selection. Apply [Theorem 2](Boolean.md), including the unary space bound. For the full ambient class finite extraction decides nonemptiness on cycles. First-order tests on cycles are eventually constant, so for a fixed selection its finite list or its unboundedness suffices. ∎

## A spectrum with a missing lower degree

Take a noncomputable low c.e. set $P$. Such a set can also be constructed by the finite-injury simple-set argument in [the trace proof](Boolean.md), replacing each record requirement by protection of a convergent computation $\Phi_e^P(e)$ when first observed after reset. Each protection acts finitely often and is eventually correct, giving a computable convergent approximation to the jump and hence lowness.

By [Cervelle, Gaudelier and Patey, Corollary 5.3](https://ludovicpatey.com/media/research/cac-for-trees.pdf), there is an infinite completely branching c.e. binary tree with no $P$-computable infinite antichain. Present the tree in finite stages, beginning at the root and adding siblings together once their parent is present. Split the atom for the parent leaf into two atoms each time. Use all unions of current leaves as the finite Boolean algebra at each stage. Elements from earlier stages translate to later ones by replacing a leaf with its descendants. Equality and all operations are computable at a common stage, with canonical names obtainable by choosing the first equivalent code. This union is infinite.

From any sequence of disjoint nonzero elements one can pick a leaf below each at its named stage. The leaves so obtained must be pairwise incomparable because comparable leaves represent nested nonempty elements. An enumerated infinite antichain also yields a decidable infinite sub-antichain by passing to strictly increasing numerical codes relative to the same oracle. Thus $P$ cannot compute such a sequence. The halting oracle can, by Theorem 2. Applying the realization above gives a single ambient graph ideal whose spectrum contains $\mathbf 0'$ but omits $\deg_T P$. In particular spectra need not be downward closed, even when the ambient problem itself is decidable.

The background on effective Boolean algebras and closed classes is developed in [Cenzer and Remmel, Chapter 8](https://people.clas.ufl.edu/cenzer/files/Closed-Sets-Book-2017.pdf). The antichain avoidance theorem is the cited input. The passage to unary lengths uses the finite tables and the simultaneous odd and dyadic congruences above.
