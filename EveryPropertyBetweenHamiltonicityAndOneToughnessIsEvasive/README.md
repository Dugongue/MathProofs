# Every graph property between Hamiltonicity and 1-toughness is evasive

Status: written proof, audited once; not peer-reviewed.

## Summary

A property of $n$-vertex graphs is *evasive* if every algorithm that decides it by asking questions "is $uv$ an edge?" must, on some input graph, ask about all $\binom n2$ pairs. The evasiveness conjecture (Aanderaa–Karp–Rosenberg) says that every nontrivial monotone graph property is evasive; it is open in general, and known for instance when $n$ is a prime power (Kahn, Saks and Sturtevant).

We prove that every monotone graph property $\mathcal P$ with
$$\text{Hamiltonian}\ \subseteq\ \mathcal P\ \subseteq\ \text{1-tough}$$
is evasive, for every $n\ge3$. In particular 1-toughness is evasive at every order, and so is Hamiltonicity.

The method is the topological fixed-point count of Kahn, Saks and Sturtevant combined with Oliver's theorem. After answering one query "absent", a group acts on two blocks of vertices of sizes $N$ and $m$ by translations. Every graph invariant under this action turns out to be either Hamiltonian or not 1-tough. Hence all properties in the interval have the same signed count of invariant graphs, and this count is the product of the Möbius numbers of the two translation groups, which is nonzero when the odd part of $Nm$ is squarefree. An elementary sieve shows that $n-2$ can always be split this way when $n$ is not covered by the classical regular action.

## Results

| Result | Statement (one line) | Where proved |
|---|---|---|
| Theorem A (new) | For $n\ge3$, every monotone graph property between Hamiltonicity and 1-toughness is evasive | [Main proof](Proof.md), Section 5 |
| Theorem 4.1 (new) | For the two-block translation action, every invariant graph is Hamiltonian or not 1-tough, and the signed count of 1-tough invariant graphs is $\mu(0,D)\mu(0,F)$ | [Main proof](Proof.md), Section 4 |
| Lemma 4.2 | For Good $n$ and the regular action of $(\mathbb Z_\ell)^a\times\mathbb Z_r$, the same dichotomy holds and the signed count is $\mu(0,D)\ne0$ | [Main proof](Proof.md), Section 4 |
| Proposition 1 (new in this form) | For $s\ge50$ there is $2\le N\le(s-2)/2$ such that no odd prime square divides $N(s-N)$ | [Splittings with a Good product](GoodSplittings.md) |
| Corollary 2 | Every non-Good $n\ge36$ has $n-2=N+m$, $N\ge2$, $m\ge N+2$, odd part of $Nm$ squarefree | [Splittings with a Good product](GoodSplittings.md) |
| Lemmas 2.1, 2.2, 3.1–3.3 (known) | Fixed-point test, one-query reduction, Möbius numbers of subgroup lattices, signed generation, Hamiltonian abelian Cayley graphs | [Main proof](Proof.md), Sections 2–3 |

## What is new and what is known

* Known and only recalled: the fixed-point test (Kahn–Saks–Sturtevant together with Oliver's theorem; with the trivial group it is the Rivest–Vuillemin criterion), the Möbius function of the lattice of subgroups of $(\mathbb Z_\ell)^a\times\mathbb Z_r$ (P. Hall), and Hamiltonicity of connected Cayley graphs of abelian groups (compare Chen–Quimpo). Short proofs are included to keep the argument self-contained. The device of answering the first query negatively and letting the group fix its two endpoints is standard in this area.
* New, as far as we know: Theorem A for 1-toughness and for the whole interval of properties; the dichotomy of Theorem 4.1; and the explicit splitting lemma (Proposition 1). The splitting lemma is a relative of Estermann's theorem on sums of two squarefree numbers, proved here with explicit constants and by hand for every $s\ge50$.
* For Hamiltonicity, evasiveness at every order is also stated in the unrefereed preprint *Detecting a Cycle of Prescribed Length Requires Every Adjacency Query* (Hexagon 2612.05903), which treats cycles of every prescribed length by a longer fixed-point argument. Nothing from it is used here. We do not know whether the Hamiltonicity case appears in earlier literature.
* We have not found evasiveness of 1-toughness stated anywhere before.

## Open questions

* Is every monotone graph property between Hamiltonicity and 2-connectivity evasive? The dichotomy of Theorem 4.1 fails there (Remark 2 in Section 6), so a different action would be needed.
* $t$-toughness for $t<1$, and the property of having a 2-factor: Theorem A does not apply directly. For $t<1$ the set $\{x,y\}$ only forces $c+c'\le2/t$ components, and "has a 2-factor" is not contained in 1-toughness.
* The evasiveness conjecture itself remains open.

## References

* V. Chvátal, *Tough graphs and hamiltonian circuits*, Discrete Math. 5 (1973), 215–228.
* C. C. Chen and N. F. Quimpo, *On strongly hamiltonian abelian group graphs*, in: Combinatorial Mathematics VIII, Lecture Notes in Math. 884, Springer, 1981, 23–34.
* T. Estermann, *On the representations of a number as the sum of two numbers not divisible by $k$-th powers*, J. London Math. Soc. 6 (1931), 37–40.
* P. Hall, *The Eulerian functions of a group*, Quart. J. Math. Oxford 7 (1936), 134–151.
* J. Kahn, M. Saks, D. Sturtevant, *A topological approach to evasiveness*, Combinatorica 4 (1984), 297–306.
* R. Oliver, *Fixed-point sets of group actions on finite acyclic complexes*, Comment. Math. Helv. 50 (1975), 155–177.
* R. L. Rivest, J. Vuillemin, *On recognizing graph properties from adjacency matrices*, Theoret. Comput. Sci. 3 (1976), 371–384.
* R. P. Stanley, *Enumerative Combinatorics*, Vol. 1, 2nd ed., Cambridge University Press, 2012.
* *Detecting a Cycle of Prescribed Length Requires Every Adjacency Query*, Hexagon 2612.05903 (unrefereed preprint).
