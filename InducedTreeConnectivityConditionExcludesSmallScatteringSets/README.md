# Graffiti.pc Conjecture 199: induced trees, connectivity and scattering sets

Status: written proof, audited once; not peer-reviewed.

## Summary

Conjecture 199 of Graffiti.pc (in DeLaViña's list *Written on the Wall II*) states that a connected graph $G$ on $n\ge 2$ vertices with $\operatorname{tree}(G)\le\kappa(G)+2$ has a Hamiltonian path, where $\operatorname{tree}(G)$ is the order of a largest induced tree and $\kappa(G)$ the vertex connectivity. We prove the conjecture when $\kappa\le 1$ (more generally when $\operatorname{tree}\le 3$), and we show that the hypothesis excludes every scattering set (a set $S$ with $c(G-S)\ge|S|+2$) of size at most $2\kappa+3$. A counterexample must have $\kappa\ge 2$, $\alpha\ge\kappa+2$, at least $2\kappa+4$ vertices and diameter at most $\kappa+1$. For split graphs the hypothesis rules out scattering by the clique side and settles the tight case $|X|=|S|+1$ for $|S|\in\{\kappa,\kappa+1,2\kappa-1\}$. A family built from $\mathbb F_2^a$ shows that the hypothesis does not bound $\alpha-\kappa$, so the Chvátal–Erdős theorem alone cannot prove the conjecture. The conjecture remains open.

Proofs: [Induced trees, connectivity and Hamiltonian paths](Proof.md).

## Results

| Result | Statement | Where | Status |
|---|---|---|---|
| Theorem 1 | $\operatorname{tree}(G)\le 3$ implies traceable; the conjecture holds for $\kappa\le 1$ | Proof, §2 | new (short) |
| Lemma 2 | a scattering set with $|S|\le 2\kappa-1$ forces $\operatorname{tree}\ge\kappa+3$ | Proof, §3 | elementary |
| Theorem 3 | under the hypothesis, $c(G-S)\le|S|+1$ for all $|S|\le 2\kappa+3$ | Proof, §3 | new |
| Proposition 4 | local properties of a counterexample ($\kappa\ge2$, $\alpha\ge\kappa+2$, $\operatorname{diam}\le\kappa+1$, …) | Proof, §4 | elementary |
| Lemma 5 | a Hamiltonian path lemma for near-complete bipartite graphs with parts $q+1$, $q$ | Proof, §4 | elementary |
| Theorem 6 | a counterexample has $n\ge 2\kappa+4$ | Proof, §4 | new |
| Proposition 8 | formulas for $\kappa$ and $\operatorname{tree}$ of split graphs | Proof, §5 | elementary |
| Theorem 9 | split graphs: $|X|\le|S|+1$ under the hypothesis; tight case traceable for $|S|\in\{\kappa,\kappa+1,2\kappa-1\}$ | Proof, §5 | new |
| Proposition 10 | graphs with $\operatorname{tree}=\kappa+2$ and $\alpha-\kappa=\kappa$ for $\kappa=2^{a-1}$ | Proof, §6 | new |
| Remark (§7) | $c(G-S)-|S|=d$ does not force $\operatorname{tree}\ge\kappa+d+1$ (a $10$-vertex example with $d=4$) | Proof, §7 | new |

## What is new and what is known

* The conjecture is motivated by the theorem of Chvátal and Erdős ($\alpha\le\kappa+1$ implies traceable), which we use together with Seinsche's theorem on $P_4$-free graphs and the Moon–Moser theorem on Hamiltonian bipartite graphs. The conjecture also appears as an open problem in the paper *Independence, radius and Hamiltonian paths* by E. DeLaViña, R. Pepper and B. Waller.
* All results above are, to our knowledge, new. Theorem 3 improves the elementary Lemma 2 from $|S|\le 2\kappa-1$ to $|S|\le 2\kappa+3$; Theorem 6 improves the elementary bound $n\ge 2\kappa+3$.
* We are not aware of a resolution of the conjecture.

## Open questions

* Exclude scattering sets with $|S|\ge 2\kappa+4$ under the hypothesis. The argument of Theorem 3 breaks down when the total deficiency $D$ reaches $4$, since non-linked pairs at distance $3$ in the linking graph become possible.
* Non-traceable graphs without any scattering set: can they satisfy $\operatorname{tree}\le\kappa+2$?
* Split graphs with $|X|=|S|+1$ and $\kappa+2\le|S|\le 2\kappa-2$, and split graphs with $|X|\le|S|$.

## References

* E. DeLaViña, *Written on the Wall II* (conjectures of Graffiti.pc), Conjecture 199.
* V. Chvátal, P. Erdős, A note on Hamiltonian circuits, *Discrete Math.* 2 (1972), 111–113.
* D. Seinsche, On a property of the class of $n$-colorable graphs, *J. Combin. Theory Ser. B* 16 (1974), 191–193.
* J. Moon, L. Moser, On Hamiltonian bipartite graphs, *Israel J. Math.* 1 (1963), 163–165.
* E. DeLaViña, R. Pepper, B. Waller, *Independence, radius and Hamiltonian paths*.
