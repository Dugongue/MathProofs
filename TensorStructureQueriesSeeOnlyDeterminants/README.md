# Tensor structure queries see a hidden transporter only through its determinants

Status: informal, for review. Written proof, not independently audited. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135), whether special-linear 3-tensor isomorphism TI_SL reduces to ordinary tensor isomorphism TI, remains open.** This package is a barrier theorem for a precisely defined family of reductions, together with an exact statement of what such reductions would need.

Model S (Section 1 of the proof): the reduction knows T and accesses T′ only through isomorphism questions between *structures*: tuples of explicit tensors (any formats, any auxiliary sorts, any marks: vectors, subspaces, flags, frames, decompositions, gadgets) and copies h·T, h·T′ placed on any triples of sorts, possibly dualised and sharing sorts, on either side of the query. Each such question is one TI query. The model contains individualisation and pin searches, marked and simultaneous isomorphism, swap and conjugation patterns with T′ on both sides, every fixed or volume gadget, and adaptive Boolean combinations. It excludes data computed from the coordinates of T′.

| Result | Statement | Status |
| --- | --- | --- |
| Proposition 3 (dichotomy) | For T with central automorphism group and T′ = g₀T, every structure query, restricted to a coset g₀SL^3, is either constant or true with probability ≤ ε = 2·gcd(n, q−1)·q^{−(n−1)} | proved (informal), n ≥ 3, q ≥ 3 |
| Lemma 2 (twisted norm) | For any automorphism κ of SL_n(q) and fixed u, d: Pr_y[κ(y)uy = d] ≤ 2q^{−(n−1)} | proved |
| Theorem A (determinant simulation) | Any adaptive randomised Q-query algorithm in model S has a transcript that, except with probability Qε, is a function of its coins and the determinant triple of g₀ alone | proved (informal) |
| Corollary B | A bounded-error TI_SL algorithm in model S that never issues a *charge query* (one whose answer depends on det g₀) needs Q ≥ q^{n−1}/(12·gcd(n, q−1)); individualisation attains O(n q^{n−1}), so this is tight up to poly(n) | proved (informal) |
| Corollary C | Even with arbitrary charge queries (a TI_SL oracle), search for g₀ in model S needs ≥ q^{n−1}/(5·gcd(n, q−1)) queries: in this model OQ 1.9 does not imply search-to-decision | proved (informal) |
| Theorem A′ (update) | The same simulation for queries containing copies of nonlinear functorial images F(T′) (tensor powers, Kronecker products, Schur functors, contractions), provided every copy of T′ sits on the second side of the query and is matched with a copy of T; ε becomes M/m_n with M the non-central part of the stabilisers of the F(T) | proved (informal) |
| Lemma R | For n ≥ 8 a uniformly random tensor over F_q is strongly rigid (Aut = scalar triples of product 1) with probability ≥ 1 − 64q^{−n²+6n+3} | proved |

Reading. Inside model S, adaptivity and mixing of T and T′ buy nothing: a TI oracle reports on a hidden transporter only through determinant-class tests, apart from rare events. So OQ 1.9 restricted to model S is equivalent to the existence of polynomial-size charge queries (SL-controllers): explicit structures whose isomorphism answer varies with det g₀. Field-uniform controllers are known to need an auxiliary sort of dimension at least C(n, ⌈n/3⌉) (earlier volume-optimum result, single-copy form); fixed-field controllers of polynomial size are not excluded and are the one door this barrier leaves. Any successful polynomial reduction must either use such a controller or extract transporter-compatible data from the coordinates of T′ (as geometric rank frames and character sums do on special classes).

Known versus new. Earlier work in this project proved query lower bounds for marker queries of bounded order, for faithful vector-marker search ((q^n − 1)/(q − 1) queries), for separable and linear-block gadget queries (coset theorem), and a generic group-action bound. New here: one theorem covering arbitrary explicit gadgets on auxiliary sorts, queries that place T′ on both sides with arbitrary couplings (swap, conjugation and twisted-norm patterns, previously open for the decision problem), and adaptivity, in the strong form of a simulation by determinant data; the tight q^{n−1} bound; the separation of TI_SL from search inside the model; and the rigidity count. A web search found no prior generic or query-model lower bound for tensor isomorphism variants of this kind.

Weakest step: the twisted-norm lemma for graph-type automorphisms with a field twist, and the compatible-block argument (Case B2 of Proposition 3) through the abelian group NZ/N.

Open questions: (1) polynomial-size charge queries over a fixed finite field (Frobenius-twisted or field-specific markers); (2) extend Theorem A′ to nonlinear copies of T′ in both directions (backward slots of nonlinear type); (3) T with non-central automorphism group, where involution search lives; (4) a model that allows covariant data computed from T′.

Proofs: [Proof.md](Proof.md).

Credits: X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (Open Question 1.9); J. A. Grochow and Y. Qiao (TI-completeness and search-to-decision for tensors); W. H. Patton and B. N. Cooperstein (minimal permutation degrees of PSL_n(q)); O. Schreier and B. L. van der Waerden (automorphisms of linear groups); L. L. Scott (subdirect products of simple groups).
