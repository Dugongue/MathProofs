# Graffiti.pc Conjecture 84: induced trees versus radius and minimum degree

Status: written proof, audited once; not peer-reviewed.

## Summary

Conjecture 84 of Graffiti.pc (in DeLaViña's list *Written on the Wall II*) asserts that every connected graph satisfies $\operatorname{tree}(G)\ge 2\operatorname{rad}(G)/\delta(G)$, where $\operatorname{tree}(G)$ is the order of a largest induced tree and $\delta(G)$ the minimum degree. We prove it for all graphs with $\delta\ge 2$, for all graphs of radius at most $3$, and for all graphs with $\operatorname{diam}\ge 2\operatorname{rad}-1$. The remaining case is $\delta=1$, radius $r\ge 4$ and $r+1\le\operatorname{diam}\le 2r-2$. For that case we prove a cycle-attachment lemma, show that a leaf together with an isometric $2r$-cycle already gives an induced tree on $2r$ vertices, and describe minimal counterexamples. Using Fajtlowicz's theorem on ciliates, we show that a counterexample contains induced $2r$-cycles, none of them isometric, and that every vertex lies within distance $r-2$ of a centre. The conjecture remains open.

Proofs: [Induced trees versus radius and minimum degree](Proof.md).

## Results

| Result | Statement | Where | Status |
|---|---|---|---|
| Proposition 2 | the conjecture holds when $\delta\ge 2$ | Proof, §2 | elementary |
| Proposition 3 | for $\delta=1$: holds when $r\le 2$ or $\operatorname{diam}\ge 2r-1$ | Proof, §2 | elementary |
| Theorem 4 | $\operatorname{rad}=3$, $\operatorname{diam}\ge 4$ imply $\operatorname{tree}\ge 6$; the conjecture holds for radius $\le 3$ | Proof, §2 | new |
| Proposition 5 | an induced $L$-cycle and a vertex at distance $k$ whose attaching vertex has $m$ cycle neighbours give $\operatorname{tree}\ge L-\max(1,\lceil m/2\rceil)+k$ | Proof, §2 | new |
| Corollary 6 | a leaf and an isometric cycle of length $L\ge 6$ give $\operatorname{tree}\ge L$ | Proof, §2 | new |
| Corollary 7 | attachments to an induced $C_{2r}$ when $\operatorname{tree}\le 2r-1$ | Proof, §2 | new |
| Proposition 9 | minimal counterexamples: radius-critical rooted at the leaf; radius drops by exactly one at non-cut vertices | Proof, §2 | new (uses Chung's theorem) |
| Lemma 10 | induced trees in ciliates | Proof, §3 | elementary |
| Lemma 12 | a vertex at distance $\ge r-1$ from every centre forces $\operatorname{tree}\ge 2r$ (any $\delta$) | Proof, §4 | new (uses Fajtlowicz's theorem) |
| Corollaries 11, 13 | a counterexample contains induced $C_{2r}$'s, none isometric, and every vertex is within $r-2$ of a centre | Proof, §4 | new (uses Fajtlowicz's theorem) |

## What is new and what is known

* By the theorem of Erdős, Saks and Sós (proof due to F. Chung), every connected graph has an induced path on $2\operatorname{rad}(G)-1$ vertices; so for $\delta=1$ the conjecture asks for one vertex more. The case $\delta\ge 2$ is immediate from the diameter.
* Theorem 4 and the structural results for the case $\delta=1$ are, to our knowledge, new.
* §4 relies on Fajtlowicz's theorem that every connected graph of radius $r$ contains an induced $r$-ciliate (*A characterization of radius-critical graphs*). We use it in exactly that form; the results of §2 and §3 do not depend on it.
* The *Written on the Wall II* list records the conjecture as open, with a submitted proof pending review.

## Open questions

* The case $\delta=1$, $r\ge 4$, $r+1\le\operatorname{diam}\le 2r-2$.
* Does every graph of radius $r\ge 4$ with a leaf and $\operatorname{tree}\le 2r-1$ contain an isometric $C_{2r}$? By Corollary 6 a positive answer shows that no such graph exists, which proves the conjecture.
* Characterize the graphs that are radius-critical with respect to a fixed leaf (Proposition 9); a rooted analogue of Fajtlowicz's theorem would settle the conjecture.

## References

* E. DeLaViña, *Written on the Wall II* (conjectures of Graffiti.pc), Conjecture 84.
* P. Erdős, M. Saks, V. T. Sós, Maximum induced trees in graphs, *J. Combin. Theory Ser. B* 41 (1986), 61–79.
* S. Fajtlowicz, A characterization of radius-critical graphs, *J. Graph Theory* 12 (1988), 529–532.
