# Sparse lengths, prescribed maxima and arbitrary ideals

The [classification](README.md) depends on the arithmetic of the lengths available for logical tests. Here the ambient graphs are always linear forests and selected individual cycles. Every class considered is subgraph-closed. Every polynomial-time recognizable subclass has decidable first-order satisfiability by the first-order argument in Theorem 1.

## One occurrence per row

Let $W$ be a c.e. set with a fixed enumerator. Add to all linear forests the single cycle of length
$$
\ell_x=s_x!+r_x!,\qquad r_x=x+2,\qquad
s_x=\max(r_x+1,\text{first stage at which }x\text{ appears})
$$
for each $x\in W$. Write $D_W$ for the result. Missing rows contribute no cycle.

**Theorem 2.** This ambient class is polynomial-time recognizable. For either monadic logic its spectrum has maximum $\deg_T W$. More precisely it consists exactly of the degrees of the sets

$$
V_R=\{x\in W: R(1^{\ell_x})\},
$$

where $R$ ranges over polynomial-time unary predicates. Each $V_R$ is a c.e. split of $W$ in the sense that both it and $W\setminus V_R$ are c.e.

**Proof.** Decode the two factorial indices from the proposed length as in the coding lemma. Simulating through the larger index checks the required first-stage rule in polynomial time. A predicate $R$ can be used to retain exactly the indicated cycles together with the whole forest background. Conversely a fixed polynomial-time subclass supplies such an $R$ by testing the canonical cycle. Its forest part has decidable monadic satisfiability by Theorem 1. Enumerating $W$ and applying the predicate enumerates both pieces of the split.

A sentence asking for a single cycle with length congruent to $r_x!$ modulo $(r_x+1)!$ detects exactly row $x$. This gives the lower reduction even when the forest part varies. For the reverse direction fix the subclass. If there are finitely many cycles, hardcode them. Otherwise compute the eventual threshold and period of a sentence on cycles. For all sufficiently large row indices, with a computable cutoff, the lengths exceed the threshold and are multiples of the period. Infinitely many rows occur, so acceptance of that residue guarantees a model. For the finitely many smaller rows query $V_R$ and, for each yes, wait for the entry in $W$ to recover its unique length. This proves the upper bound. The finite versus infinite distinction is nonuniform in the presentation of the subclass.

Finally $V_R\leq_T W$ by querying $W$ and waiting only on positive answers. Keeping all cycles attains equality. ∎

For infinite computable $W$, this gives a non-wqo ambient class with polynomial membership, decidable monadic satisfiability and trivial spectrum. For intermediate c.e. degrees it gives intermediate maxima. For a universal c.e. set of pairs $(e,y)$ with an efficiently decoded pairing, filtering on the first coordinate realizes every c.e. degree. No converse saying every split is polynomially selectable for a fixed enumeration is needed.

The proof also works inside either progression in Theorem 1 by replacing length $\ell$ by $a+d\ell$ in the cycle or fork family and taking its proper-subgraph background. The fork background is wqo since it contains no cycles or full double-ended forks, so its subideals have decidable satisfiability. Consequently **every ambient class in the large case contains polynomial-time subideals with every prescribed c.e. spectral maximum**.

## Arbitrary degree ideals when the ambient family is unrestricted

**Theorem 3.** Let $I$ be any nonempty collection of c.e. Turing degrees closed downward among c.e. degrees and under finite joins. There is a subgraph-closed ambient class of maximum degree 2 with monadic spectrum exactly $I$, simultaneously for MSO₁ and MSO₂. Only the subclasses in the spectrum are required to be polynomial-time recognizable.

**Proof.** List representatives $W_i$ of all degrees in $I$, repeating if necessary. No uniform enumeration is required. Choose an infinite set of column labels $\{k_i:i\in\mathbb N\}$ containing no infinite c.e. subset. For existence, at step $e$ reserve one fresh number for the set, and if the $e$th c.e. set is infinite exclude one of its elements outside the finitely many reserved and previously excluded numbers. Avoid prior exclusions when reserving. The reserved set works, with no effectiveness claim.

Use a polynomial-time invertible pairing with polynomial-time encoding in binary, for example Cantor pairing. For column $k_i$ and $y\in W_i$ put $x=\langle k_i,y\rangle$, $r=x+2$ and $s=\max(r+1,\text{first entry stage of }y\text{ in }W_i)$. Include the cycle of length $s!+r!$. Include all linear forests.

For any polynomial-time subideal, enumerate its cycles by testing each length and decode the columns. The set of columns touched is c.e. and therefore finite. Fix their labels and enumerators as finite constants. The single-occurrence proof bounds its degree by the join of those finitely many degrees, hence by a member of $I$. Conversely taking just one column and all linear forests is polynomial-time recognizable for that fixed column by bounded simulation, and has exactly the degree of $W_i$ by the residue test and upper bound. ∎

Thus an ambient spectrum need not have a greatest element. For example, take the downward closure among c.e. degrees of a strictly increasing infinite sequence of c.e. degrees, available by the classical Sacks density theorem. The immune-column construction gives no effective description of the ambient class in general. It does not settle which ideals have polynomial-time recognizable ambient presentations.
