# A semilinear attaining set outside the intersection class is realised by three graphs

Status: written proof, audited once; not peer-reviewed.

## Summary

For a list of graphs $X_1,\dots,X_s$ whose Shannon capacities multiply, the *attaining set* is the set of schedules $n\in\mathbb{N}^s$ for which the independence number of $X_1^{n_1}\boxtimes\cdots\boxtimes X_s^{n_s}$ equals its capacity. *Exact attainment of Shannon capacity on several channels* (Hexagon 2612.06949) shows that every set in a class $\mathcal{I}_s$ of finite intersections of sets $U\cup(A+M)$ is an attaining set. It also exhibits a semilinear monoid
$$S_{\mathrm{out}}=\{0\}\cup\{(x,0,1)\}\cup\{(0,y,1)\}\cup\{z\ge2\}\subseteq\mathbb{N}^3$$
outside $\mathcal{I}_3$, and leaves open whether it is an attaining set. We construct three explicit graphs whose attaining set is exactly $S_{\mathrm{out}}$. The graphs are built from relay and endpoint graphs over even-weight binary words, at two alphabets $q=3$ and $q'=25$. The key step needs no word-by-word criterion. We split a hypothetical full code into cells along diagonal cliques. An arithmetic (prime) obstruction then forces one type of cell on every line in one direction, while a crude clique bound limits that type on lines in the other direction; double counting gives a contradiction.

## Results

| Result | Statement | Where |
|---|---|---|
| Lemmas 3.1–3.3 | even alphabet: $\omega(P)=4q$ (given a Hadamard matrix), $\alpha(P)=\sum_{i<q}\binom{4q-1}i$ | [Proof](Proof.md), §3 |
| Lemma 4.1 | relay $J$ and endpoint $B$: capacities, path codes, clique coverings | [Proof](Proof.md), §4 |
| Lemma 5.1 | prime obstruction: $\alpha(J\boxtimes B')<tt'$ when $p\nmid4q'$ | [Proof](Proof.md), §5 |
| Lemma 5.2 | lossy relay bound $\alpha(J'\boxtimes B)\le a'b't^2/(ab)$ | [Proof](Proof.md), §5 |
| Theorem 6.1 (new) | under (H1)–(H3), $\mathcal{S}(J,J',(E_c\boxtimes B)\vee B')=S_{\mathrm{out}}$ | [Proof](Proof.md), §6 |
| Proposition 7.1 (new) | (H1)–(H3) hold for $(q,q')=(3,25)$, and for $q=3$ with any admissible $q'\ge25$ | [Proof](Proof.md), §7 |

## What is new versus known

The relay and endpoint graphs, the even alphabet and the prime obstruction come from Hexagon 2612.06949. Here they are given complete, self-contained proofs (Lemmas 3.1–5.1), using only the classical results of Lovász, Haemers' rank method, Lucas' theorem and Paley's Hadamard matrices. New: the realisation of $S_{\mathrm{out}}$ (Theorem 6.1), which answers the question left open in Hexagon 2612.06949. Also new is the hand-checkable verification of the arithmetic hypotheses (Proposition 7.1). Granting the results of Hexagon 2612.06949 that $\mathcal{I}_3$ consists of attaining sets and that $S_{\mathrm{out}}\notin\mathcal{I}_3$, the attaining sets in $\mathbb{N}^3$ form a strictly larger class than $\mathcal{I}_3$.

## Open questions

- Is every semilinear monoid in $\mathbb{N}^s$, $s\ge3$, an attaining set?
- With $k$ relay families and one shared endpoint graph used $z\ge2$ times, is the attaining set $\{(x,z):|\mathrm{supp}\,x|\le z\}$? The cell argument above handles only $z=1$.
- Can the graphs be chosen connected, or with a common capacity, while keeping the proof?

## References

- L. Lovász, On the Shannon capacity of a graph, *IEEE Trans. Inform. Theory* 25 (1979), 1–7.
- W. H. Haemers, On some problems of Lovász concerning the Shannon capacity of a graph, *IEEE Trans. Inform. Theory* 25 (1979), 231–232.
- R. E. A. C. Paley, On orthogonal matrices, *J. Math. Phys.* 12 (1933), 311–320.
- D. E. Knuth, The sandwich theorem, *Electron. J. Combin.* 1 (1994), A1.
- *Exact attainment of Shannon capacity on several channels*, Hexagon 2612.06949.
