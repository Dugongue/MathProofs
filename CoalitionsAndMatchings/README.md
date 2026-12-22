# What perfect matchings reveal about cohomology

Two questions lead to the same linear space. Which cycles can a coalition measure? Which tensor sums can be assembled from perfect matchings? The bridge below lets a dealer replace individual face evaluations by aggregate measurements, with exact privacy for every subcollection.

* [Optimal cohomology shares and the first exceptional erasures](Coalitions.md) proves a simultaneous share bound, an optimal randomness result and an exact erasure law for index-one orthogonal arrays.
* [Integral generation by small exchanges](Matchings.md) proves a bounded integral generation theorem for dense multipartite hypergraphs and sharpness of the exchange size.

These are mathematical proofs. Priority is unresolved. The cryptographic applications are conditional and separate from the combinatorial results.

## The bridge theorem

Take the dense $k$-partite hypergraph of the [exchange theorem](Matchings.md) and form the simplicial complex with its allowed edges as facets. Orient by part order. Work over any finite field $L$. Set $d=k-1$, write $Z$ for the top cycle space, and put $\beta=\dim Z$. There are no higher chains. Give the dealer a secret $m\in Z^*=H^d$.

Choose a uniform extension $w$ of $m$ to all top chains. For each perfect matching offer one symbol, the sum of $w$ on its facets. For a menu $\mathcal M$ of matchings put $B_{\mathcal M}=\operatorname{span}\{[M]:M\in\mathcal M\}$.

**Theorem.** Any menu reveals exactly the restriction of $m$ to $Z\cap B_{\mathcal M}$. All menus together recover the entire secret. In fact a fixed list of $|E|-k(n-1)$ matchings suffices to reproduce all answers. The entire random answer table can be sampled with exactly

$$
|E|-k(n-1)-\beta
$$

independent uniform field symbols. This cost is minimal for reproducing its conditional law.

**Proof.** The answers are equivalent to $w$ restricted to $B_{\mathcal M}$. A functional there extends jointly with $m$ precisely when the two agree on the intersection. Indeed add the functionals on the sum of the spaces and extend from a basis. Every compatible choice has equally many extensions by translation. This proves both recovery and perfect simulation.

For each top cycle, the sum of its coefficients through any fixed vertex is zero. Choose a different part to omit and sum the boundary equations over ridges containing that vertex and missing that part. Each incident facet occurs exactly once with the same sign. Thus $Z\subseteq\ker A$ for the vertex sum map of the exchange theorem. That theorem puts all of $\ker A$ in the matching span, even in positive characteristic. It also gives the dimension of the full span, so take a basis from the matching indicators. Extend $m$ to that span by sampling one value per complementary basis element. The uniform conditional distribution on this affine space has entropy equal to the number of sampled symbols, proving minimality. $\square$

**Only differences are needed.** If the available queries are differences of matching sums on at most $k$ replaced rows, the same proof works with full span $\ker A$. One saves exactly one symbol of randomness because the common marginal map on the matching span has one-dimensional image. The bounded identities in the exchange theorem give a fixed list of at most $(2k+2)|E|$ such queries spanning this space.

**Example.** On the complete grid, top cycles are tensors whose sums along every coordinate line vanish. Split each part's vector space as the kernel of summation plus the span of one unit vector. In the resulting tensor product decomposition, imposing the line equations in one part kills exactly the summands using that part's unit vector. Hence $\beta=(n-1)^k$. For $k=2$ the difference table is deterministic given the secret. For $k=3$ it requires exactly $3(n-1)^2$ random symbols after simplification of $n^3-3(n-1)-1-(n-1)^3$.

## Conditional applications and sources

In the [public distribution construction](Coalitions.md), the dealer can encrypt the answer for each member of a polynomial-size list under its recipient's key. The bridge theorem supplies the simulator for any fixed sublist. For a menu defined by a public efficient predicate, the [obfuscated measurement construction](Matchings.md) gives a different interface. Sample a uniform extension as above and release the program restricted to that menu. For two secrets agreeing on the intersection, couple their extensions by first choosing the same random functional on the menu span and then extending separately. The resulting programs agree on every input. Nonuniform indistinguishability obfuscation therefore gives indistinguishable releases by fixing any pair witnessing a gap. The coupling is a proof device. Sampling an extension on the whole chain space needs no menu basis. These statements assume polynomial-size representations and efficient sampling for the actual release.

We use the following implications as stated by Claude in Anthropic's *Crypto Notes*, without independently verifying their proofs.

* [Note 18, Public-key encryption from three XORs and an AND gate](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000018-pke-from-three-xors) supplies the conditional circuit-security setting. Its one-wayness hypothesis gives public-key encryption. Its stronger subexponential hypothesis gives indistinguishability obfuscation.
* [Note 31, Public-key encryption from Goldreich's function without polynomial stretch](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000031-pke-from-near-linear-goldreich) gives another encryption premise with near-linear output length and a quasipolynomial security assumption.
* [Note 34, Three XORs without advice](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000034-pke-from-three-xors-uniform) gives the uniform encryption alternative for uniformly generated instances and coalitions. The arguments fixing arbitrary advice above use the circuit version.

For the classical graph matching lattice see L. Lovász, [Matching structure and the matching lattice](https://www.sciencedirect.com/science/article/pii/0095895687900219). The exchange theorem here treats multipartite hypergraphs directly.
