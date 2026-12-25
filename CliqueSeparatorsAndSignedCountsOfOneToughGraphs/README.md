# Clique separators and signed counts of 1-tough graphs

Status: written proof, audited once; not peer-reviewed.

## Summary

Count the graphs on $n$ labelled vertices that have some property, each with sign $+1$ or $-1$ according to the parity of its number of edges. For 2-connected graphs the answer is $-(n-2)!$; this is known, and equivalent to a theorem of Babson, Björner, Linusson, Shareshian and Welker on the complex of not 2-connected graphs. Every 1-tough graph is 2-connected, and the question here is whether the much smaller class of 1-tough graphs gives the same signed count, that is, whether the 2-connected graphs that are not 1-tough cancel out exactly.

We prove a cancellation lemma: the signed count of the 2-connected spanning subgraphs of any graph with a clique separator is $0$. Using it, the signed count of 2-connected non-1-tough graphs becomes a weighted sum over "atoms": 2-connected graphs without clique separators in which every non-edge is cut apart by a set violating 1-toughness. We show by hand that atoms have at least nine vertices. Hence the 1-tough graphs on $n$ vertices have signed count $-(n-2)!$ for $3\le n\le 8$, and the cancellation even holds separately for each value of the scattering number and of the toughness. A final section treats a related signed count $I(m)$ of 1-tough graphs with a prescribed vertex of degree two.

## Results

| Result | Statement (one line) | Where proved |
|---|---|---|
| Theorem 2.1 (known) | Signed counts: connected graphs $(-1)^{n-1}(n-1)!$, 2-connected graphs $-(n-2)!$ (the latter cited) | [Proof](Proof.md), Section 2 |
| Theorem 3.2 (new) | Clique-separator lemma: adding all subsets of edges inside a separating set $K$ cancels the 2-connected graphs | [Proof](Proof.md), Section 3 |
| Corollary 3.3 (new) | $B(H)=0$ whenever $H$ has a clique separator, in particular for non-complete chordal $H$ | [Proof](Proof.md), Section 3 |
| Corollary 3.4 (new) | 2-connected graphs containing a prescribed edge have signed count $-(n-2)!$; those avoiding it have $0$ | [Proof](Proof.md), Section 3 |
| Theorems 4.3, 4.4 (new) | The signed count of 2-connected non-1-tough graphs (also for each scattering number and each toughness value $<1$) is $\sum c_H B(H)$ over atoms $H$ | [Proof](Proof.md), Section 4 |
| Theorem 5.2 (new) | Every atom has at least $9$ vertices | [Proof](Proof.md), Section 5 |
| Corollary 5.3 (new) | For $3\le n\le8$: 1-tough graphs have signed count $-(n-2)!$; 2-connected graphs of each scattering number $d\ge1$, and of each toughness $t<1$, have signed count $0$ | [Proof](Proof.md), Section 5 |
| Proposition 6.1 (new) | $I(m)$ equals minus the signed count of 1-tough graphs containing $xy$ as a "free" edge | [Proof](Proof.md), Section 6 |
| Corollary 6.2 (new) | The 2-connected analogue of $I(m)$ equals $m!$ | [Proof](Proof.md), Section 6 |
| Proposition 6.3, Theorem 6.4 (new) | $I(1)=I(2)=1$, and $I(p)\equiv-1\pmod p$ for every prime $p$ | [Proof](Proof.md), Section 6 |

## What is new and what is known

* Known: the values for connected and 2-connected graphs (Theorem 2.1). The 2-connected value is equivalent to the Euler characteristic of the complex of not 2-connected graphs computed by Babson, Björner, Linusson, Shareshian and Welker; a short elementary proof is given as Theorem A of the package *The signed count of Hamiltonian graphs and Wilson's theorem*, which we cite rather than repeat.
* New, as far as we know: the clique-separator lemma and its corollaries, the reduction to atoms, the bound on the order of atoms, and the resulting cancellation statements for 1-tough graphs, for each scattering number and for each toughness value on at most $8$ vertices. The clique-separator lemma is elementary and generalises the trivial vanishing of $B(H)$ for graphs that are not 2-connected; we did not find it in the literature.
* The numbers $I(m)$ and Proposition 6.1, Corollary 6.2 and Theorem 6.4 are new as far as we know.
* By the Rivest–Vuillemin criterion, Corollary 5.3 implies that 1-toughness is evasive for $3\le n\le8$; evasiveness at every order is proved by a different method in the package *Every graph property between Hamiltonicity and 1-toughness is evasive*.

## Related results

* *The signed count of Hamiltonian graphs and Wilson's theorem* proves the 2-connected value cited in Theorem 2.1, and shows that the signed count of Hamiltonian graphs is $\equiv-(n-2)!$ modulo every odd prime in $(n/2,n]$ and equals $-(n-2)!$ for $n\le5$. Since Hamiltonian $\subseteq$ 1-tough $\subseteq$ 2-connected, these results bracket Corollary 5.3 from the other side.
* *Every graph property between Hamiltonicity and 1-toughness is evasive* proves evasiveness of 1-toughness for every $n\ge3$, which is stronger than the evasiveness consequence of Corollary 5.3.

## Open questions

* Is $\chi(\mathcal T_n)=-(n-2)!$ for every $n\ge3$, that is, do the 2-connected graphs that are not 1-tough always cancel? By Theorem 4.3 it would suffice that $c_H=0$ for every atom $H$.
* What is the smallest order of an atom? It is at least $9$ by Theorem 5.2.
* Is $I(m)=(m-1)!$ for every $m\ge1$? This holds for $m=1,2$, and holds modulo $p$ when $m=p$ is prime (Theorem 6.4 and Wilson's theorem).
* Determine the signed count of Hamiltonian graphs, which lies below the 1-tough graphs in the chain Hamiltonian $\subseteq$ 1-tough $\subseteq$ 2-connected (partial results: *The signed count of Hamiltonian graphs and Wilson's theorem*).

## References

* E. Babson, A. Björner, S. Linusson, J. Shareshian, V. Welker, *Complexes of not $i$-connected graphs*, Topology 38 (1999), 271–299.
* V. Chvátal, *Tough graphs and hamiltonian circuits*, Discrete Math. 5 (1973), 215–228.
* G. A. Dirac, *On rigid circuit graphs*, Abh. Math. Sem. Univ. Hamburg 25 (1961), 71–76.
* R. L. Rivest, J. Vuillemin, *On recognizing graph properties from adjacency matrices*, Theoret. Comput. Sci. 3 (1976), 371–384.
* R. P. Stanley, *Enumerative Combinatorics*, Vol. 2, Cambridge University Press, 1999.
