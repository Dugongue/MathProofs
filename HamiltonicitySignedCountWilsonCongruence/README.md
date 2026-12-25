# The signed count of Hamiltonian graphs and Wilson's theorem

Status: written proof, audited once; not peer-reviewed.

## Summary

For a property $\mathcal P$ of labelled graphs on $[n]$ let $W_n(\mathcal P)=\sum_{G\in\mathcal P}(-1)^{e(G)}$. This single number is at once the reduced Euler characteristic of the complex of graphs not in $\mathcal P$ (when $\mathcal P$ is increasing), a lower bound for the number of inputs on which any decision tree for $\mathcal P$ must query every pair, and, up to sign, the top coefficient of $\Pr(G(n,p)\in\mathcal P)$.

We give a short self-contained proof that the 2-connected graphs have $W_n(\mathrm{2C})=-(n-2)!$ (a known value), and we prove that the Hamiltonian graphs satisfy the congruence
$$W_n(\mathrm{Ham})\equiv-(n-2)!\pmod p$$
for every odd prime $p$ with $n/2<p\le n$. By Wilson's theorem the residue is $-1$ when $n=p$, $+1$ when $n=p+1$, and $0$ otherwise. The proof folds the signed sum along a $p$-cycle of labels and cancels the remaining invariant graphs by toggling a single edge between two "hub" vertices. Consequently the signed count $D_n$ of 2-connected non-Hamiltonian graphs is divisible by every odd prime in $(n/2,n]$.

## Results

| Result | Statement | Where |
|---|---|---|
| Lemmas 1.1–1.3 | $W(f)$ is a reduced Euler characteristic, bounds full-depth inputs of decision trees, and is the top coefficient of $\Pr_p(f)$ | [Proof](Proof.md), §1 |
| Theorem A | $W_n(\mathrm{2C})=-(n-2)!$ for $n\ge3$ (known value; new short proof) | [Proof](Proof.md), §2 |
| Theorem B | $W_n(\mathrm{Ham})\equiv-(n-2)!\pmod p$ for every odd prime $p\in(n/2,n]$ (new) | [Proof](Proof.md), §3 |
| Corollary C | $D_n\equiv0$ modulo every odd prime in $(n/2,n]$; Euler characteristics of the non-Hamiltonian and not 2-connected complexes agree modulo these primes; full-depth inputs exist when $n$ or $n-1$ is an odd prime | [Proof](Proof.md), §4 |
| Proposition D | $D_n=0$, i.e. $W_n(\mathrm{Ham})=-(n-2)!$, for $n\le5$ | [Proof](Proof.md), §4 |

## What is new and what is known

- The value $W_n(\mathrm{2C})=-(n-2)!$ is known: it is the reduced Euler characteristic of the complex of not 2-connected graphs, which Babson, Björner, Linusson, Shareshian and Welker showed to be a wedge of $(n-2)!$ spheres of dimension $2n-5$. The apex-vertex proof given here is elementary; we did not find it in the literature, but it is the kind of argument an expert would expect.
- Lemma 1.2 refines the Rivest–Vuillemin criterion and is folklore.
- Theorem B and Corollary C(1),(2),(4) we did not find in the literature. The topology of the complex of non-Hamiltonian graphs was studied by J. Jonsson (J. Combin. Theory Ser. A 104 (2003) and the monograph *Simplicial Complexes of Graphs*); we could not determine whether the congruence can be read off from his results.
- Corollary C(3) recovers known evasiveness results (for $n=p$ it is a case of the Kahn–Saks–Sturtevant theorem). The stronger result that Hamiltonicity, and every monotone property between Hamiltonicity and 1-toughness, is evasive for every $n\ge3$ is proved in the package *Every graph property between Hamiltonicity and 1-toughness is evasive*. The theorem that "contains a cycle of length $h$" is evasive for all $3\le h\le n$ is claimed in the unrefereed preprint *Detecting a Cycle of Prescribed Length Requires Every Adjacency Query* (Hexagon 2612.05903), by a fixed-point method of the same kind; nothing from it is used here.

## Related results

- *Clique separators and signed counts of 1-tough graphs* cites Theorem A, and proves that the 1-tough graphs, which lie between the Hamiltonian and the 2-connected graphs, also have signed count $-(n-2)!$ for $3\le n\le8$.
- *Every graph property between Hamiltonicity and 1-toughness is evasive* proves evasiveness of Hamiltonicity at every order $n\ge3$, which is stronger than Corollary C(3) as far as evasiveness is concerned.

## Open questions

1. Determine $W_n(\mathrm{Ham})$ exactly. Is $D_n=0$ for all small $n$, and if not, which non-Hamiltonian 2-connected graphs survive the cancellation?
2. Does $D_n\equiv0\pmod p$ hold for every prime $p\le n$, not only for $p>n/2$? The proof of Theorem B uses $r<p$ twice: in (F2) and to keep the number of inserted paths below $p$.
3. Is there an acyclic (discrete Morse) matching on the 2-connected non-Hamiltonian graphs explaining the cancellation?

## References

- E. Babson, A. Björner, S. Linusson, J. Shareshian, V. Welker, *Complexes of not $i$-connected graphs*, Topology 38 (1999), 271–299.
- G. A. Dirac, *Some theorems on abstract graphs*, Proc. London Math. Soc. (3) 2 (1952), 69–81.
- J. Jonsson, *On the topology of simplicial complexes related to 3-connected and Hamiltonian graphs*, J. Combin. Theory Ser. A 104 (2003), 169–199.
- J. Jonsson, *Simplicial Complexes of Graphs*, Lecture Notes in Mathematics 1928, Springer, 2008.
- J. Kahn, M. Saks, D. Sturtevant, *A topological approach to evasiveness*, Combinatorica 4 (1984), 297–306.
- R. L. Rivest, J. Vuillemin, *On recognizing graph properties from adjacency matrices*, Theoret. Comput. Sci. 3 (1976), 371–384.
- *Detecting a Cycle of Prescribed Length Requires Every Adjacency Query*, Hexagon 2612.05903 (unrefereed preprint).
