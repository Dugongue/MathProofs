# Even long local encounter statistics can miss the answer

**Theorem.** There is a polynomial-time reduction to single-launch three-body prediction whose compiled binary instruction words, at each common size parameter $n$, have a common length $m$, the same prefixes and suffixes of length $K$, and identical counts of **every contiguous factor** of each length through $K$. One can take
$$
 \log K/\log m\longrightarrow 1.
$$
The source problem is PSPACE-complete and both answers occur at each sufficiently large size. Hence even this joint statistic cannot determine the answer on the constructed family. The statistic is taken on the logical shear word of [Doron-Arad and Mossel, Appendix A.2](https://arxiv.org/pdf/2612.22767#page=19). No equality of the continuous trajectories, encounter spacings, masses or physical coordinates is asserted.

## Fixed skeleton

Take quantified 3-CNF with $n$ pairs of alternately universal and existential variables, one bit each, ending existentially. Use an explicit incidence vector over all ordered signed triples of literals on these variables. A bit selects its clause. This is PSPACE-complete. Polynomial-size gate certificates can be appended existentially to a prenex quantified formula, and dummy variables inserted to fit the alternating pairs. The full list of possible triples has cubic size. Empty selection is true and selecting contradictory repeated unit clauses is false.

Use a fixed matrix shape with one disjunctive guard per clause, so an inactive clause is automatically true. The only input-dependent slots are constant guard bits. The assignment-variable occurrences and the entire prefix are identical at size $n$. A fixed grammar can use guard disjunctions directly. Equivalently in the full support layout of [Launch](Launch.md) use the active or the all-true table and apply the following construction to every varying coefficient bit.

## Equal counts through a growing window

Use $C(X,Y)$ for the word of conjunction, $N$ for negation. In the source's notation, with $L$ a single generator,
$$
 A(X)=L^{-1}X^{-8}L^3 X^3,\quad
 B(Y)=L^{-2}Y^{-3}L^6Y,\quad
 C(X,Y)=A(X)L^{-2}B(Y)L^{-2}A(X)^{-1}L^4B(Y)^{-1}.
$$
These are literal words before (34), with no cancellation. Every occurrence of a subexpression stands for a copy of its word in one of two orientations. Conjunction copies its first input 22 times and its second eight times, half in each orientation. Negation inserts a fixed symbol and reverses orientation.

Let $T_0$ be true and $T_{j+1}=C(T_j,1)$, writing formula notation for its induced word. This is a tautology of formula size $O(j+1)$ whose pre-substitution word length $t_j$ satisfies $t_0=1$, $t_{j+1}=22t_j+40$. Set $D=(n+1)^6$, $T=T_D$, and
$$
 Z(b)=C(C(b,T),T).
$$
The two $Z$ words for bits zero and one have the same length. They share a prefix and suffix of at least $t_D$ symbols. Indeed the suffix ends with $B(T)^{-1}$, independent of the bit. The first occurrence of the inner expression in the outer word is reversed, so the inner fixed suffix supplies the long prefix as well. The same statement holds for the inverse words. After the 64-symbol replacement (34) these common lengths are at least $K=64t_D$, separately in each orientation.

Represent a bit by the formula
$$
 G(a,b)=C\big(N(C(1,Z(a))),\ C(Z(b),1)\big).
$$
It computes $\neg a\wedge b$. Use $(0,1)$ for true and $(1,0)$ for false. The left slot contributes $22\cdot8$ copies of $Z(a)$ and the right slot $8\cdot22$ copies of $Z(b)$, each evenly split between orientations. Swapping the two bit values leaves the multiset of oriented $Z$ blocks unchanged. The same is true inside the inverse of the whole gadget. Positions, lengths and surrounding fixed letters do not depend on those values.

At any length at most $K$, factors contained inside a variable block agree in aggregate by that multiset equality. A factor crossing a boundary sees only fixed end pieces of any variable block it meets. All remaining factors are unchanged. This reasoning remains valid inside all enclosing copies and inverses in the quantified formula. A prefix or suffix of length $K$ likewise sees only fixed end pieces. Reversing the final binary word, as in the encounter order, preserves the equalities.

## Size and interpretation

Padding every guard costs polynomial formula size. Before expanding the $Z$ blocks, the outer skeleton has depth $O(n^3)$ and each connective or quantifier expands by at most a constant number of copies and fixed letters. Each $Z$ block has length $O(t_D)$. Thus
$$
 K\le m\le K\,2^{O(n^3)},\qquad \log K=\Theta(n^6).
$$
This proves the ratio assertion. The forward compiler works on the polynomial-size formula, without writing the expanded word. The window can therefore exceed $m^{1-\epsilon}$ for any fixed $\epsilon>0$ eventually. This is a logarithmic comparison. It does not say that $K/m$ tends to one.

This proof uses only the forward reduction. It rules out a classifier based solely on those counts and end pieces, regardless of processing power. A procedure that uses positions of factors, global ordering or additional launch measurements has more information. In particular the result is compatible with polynomial-time recovery of the compiled instructions.
