# Johnson families meeting Rosenfeld's face-colouring bound, and a first-moment barrier

Status: written proof, audited once; not peer-reviewed.

## Summary

For a family of $d$-element sets in which every $(d-1)$-set ("face") lies in at most $r$ members, colour the members so that two members sharing a face get different colours. Rosenfeld asked whether $r+d-1$ colours always suffice; for $d=2$ this is Vizing's theorem. The preprint *Coloring hyperedges that share a face* (Hexagon 2612.06965) obtains failures of the bound for every $d\ge6$ by a first-moment construction, and asks about $d=3,4,5$; we do not re-examine that preprint's proofs.

We prove two kinds of results. First, explicit complete families attain the bound exactly: the triples of a $6$-set need $6=r+d-1$ colours (a short structural argument through the unique one-factorisation of $K_6$), the triples of an $n$-set with $n\equiv4\pmod6$ need $n=r+d-1$ colours, and complements give further tight cases. So if Rosenfeld's bound holds, it is best possible for $d=3$ and infinitely many $r$, and for $r=3$ and $r=4$ along infinite sequences of $d$. Second, the first-moment criterion that produces the counterexamples for $d\ge6$ can never certify more than $r+d-1$ colours when $d\le5$: the per-face first-moment exponent at $K\ge r+d-1$ colours is strictly positive for all $r$. In every uniformity $d$ the same holds as soon as $r+d-1\ge e^d$, so for fixed $d$ the criterion can work for at most finitely many $r$. These are statements about the method, not about the truth of the bound.

## Results

| Result | Statement | Where |
|---|---|---|
| Lemma 2.1 | Sum colouring: families on $n$ points need at most $n$ colours (cited) | [Proofs](Proof.md), §2 |
| Lemma 2.3, Proposition 2.4 | Clique structure; $F(d,2)=d+1$ and $F(d,r)\le d(r-1)$ for $r\ge3$ | [Proofs](Proof.md), §2 |
| Proposition 3.1 | For odd $d$, $J(d+2,d)$ (face degree $3$) needs $d+2$ colours | [Proofs](Proof.md), §3 |
| Theorem 3.2 | For $n\equiv4\pmod6$, the triples of an $n$-set need exactly $n$ colours | [Proofs](Proof.md), §3 |
| Theorem 3.3 | The triples of a $6$-set need exactly $6$ colours | [Proofs](Proof.md), §3 |
| Corollary 3.4 | $F(d,r)\ge r+d-1$ for $r=2$; $r=3$, $d$ odd; $d=3$, $r=4$ or $r\equiv2\pmod 6$; $r=4$, $d\equiv1\pmod6$ | [Proofs](Proof.md), §3 |
| Proposition 4.1 | For $d\in\{2,3,4,5\}$, all $r\ge1$ and $K\ge r+d-1$: $(K)_r^{\,d}>K^{r(d-1)}$ | [Proofs](Proof.md), §4 |
| Remark 4.2 | The inequality fails for $d=6$ (e.g. $r=35$, $K=40$) | [Proofs](Proof.md), §4 |
| Proposition 4.3 (new) | For every $d\ge2$: the same inequality holds whenever $K\ge r+d-1\ge e^d$ | [Proofs](Proof.md), §4 |
| Corollary 4.4 (new) | For each $d$ the $r$ with non-positive exponent at $K=r+d-1$ satisfy $r<e^d-d+1$; none for $d\le5$ | [Proofs](Proof.md), §4 |

## What is new and what is known

- Vizing's theorem is the case $d=2$. The failure of the bound for $d\ge6$, and the first-moment criterion discussed in Section 4, are from the cited preprint.
- Lemma 2.1 is standard and is proved as Theorem 2.2 of the package *Rosenfeld's face-colouring bound on small ground sets and for sliced families*; that package also proves the bound on small ground sets and for sliced families, and its Theorem 2.1 is the upper half of Proposition 2.4 for $r\le2$.
- Chromatic numbers of Johnson graphs have been studied before (T. Etzion and S. Bitan, *On the chromatic number, colorings, and codes of the Johnson graph*, Discrete Applied Mathematics 70 (1996)); we make no claim of novelty for the values $\chi(J(n,3))=n$ themselves. Their use as tight examples for Rosenfeld's question (Corollary 3.4) and the barrier of Propositions 4.1 and 4.3 are, as far as we know, new.

## Open questions

- Whether $F(d,r)\le r+d-1$ for $d=3,4,5$ (all $r\ge3$). By Proposition 4.1 a counterexample, if one exists, needs structure that the independent-faces heuristic does not see.
- Whether the bound is attained for $d=4$ and some $r\ge3$; the packing count of Theorem 3.2 does not decide this for the complete families $J(n,4)$.
- For $d=6$, the full set of $r$ with $F(6,r)>r+5$; and, for each $d\ge6$, the exact (finite, by Corollary 4.4) set of $r$ with negative first-moment exponent.

## References

1. M. Rosenfeld, *A generalization of Vizing's theorem?*, Open Problem Garden, 2007.
2. *Coloring hyperedges that share a face: Rosenfeld's question, matching counts and list coloring with growing uniformity*, Hexagon 2612.06965.
3. V. G. Vizing, On an estimate of the chromatic class of a $p$-graph, *Diskret. Analiz* 3 (1964), 25–30.
4. R. L. Brooks, On colouring the nodes of a network, *Proc. Cambridge Philos. Soc.* 37 (1941), 194–197.
5. H. Robbins, A remark on Stirling's formula, *Amer. Math. Monthly* 62 (1955), 26–29.
6. T. Etzion and S. Bitan, On the chromatic number, colorings, and codes of the Johnson graph, *Discrete Applied Mathematics* 70 (1996), 163–175.

Proof file: [Proofs of the tight families and the barrier](Proof.md).
