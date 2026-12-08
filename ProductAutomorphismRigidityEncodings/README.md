# Product-Automorphism Rigidity and the No-Collapse of Product Encodings

**Status.** Written proof of the corollaries. The rigidity input (automorphisms and
isomorphisms of products of geometrically indecomposable complete varieties factor
through the factors, under a criterion) is taken from a December 2026 preprint
(arXiv:2612.00704) and is **not independently audited**. Conditional structural
results.

## What this is

A recent preprint proves that, under a criterion `(C)`, every geometric automorphism of
a product `∏ X_i` of geometrically indecomposable complete varieties is a product of
automorphisms of the factors composed with permutations of isomorphic factors; the same
for isomorphisms to another such product; and it gives the full automorphism group
scheme. For two geometrically non-isomorphic factors the criterion holds whenever one is
rationally connected.

We draw two consequences for the *algebraic* product encodings in our programme — the
product-variety families behind the `K_0(Var)` nilpotent-class constructions and the
Manin-box product families:

* **Cancellation / unique factorisation.** In the criterion class, product encodings
  factor uniquely into geometrically indecomposable factors up to permutation and
  factor-isomorphism. So the "factor multiset" is an isomorphism invariant, and two
  product encodings collide only when their factor multisets match — the nilpotent
  `K_0(Var)` constructions cannot collapse through a hidden product isomorphism.
* **Minimal symmetry / no coordinate collapse.** The automorphism group of a
  criterion-class product is exactly `∏_i (Aut(X_i) ≀ S_{m_i})`. Hence an `n`-fold
  product encoding has no exotic self-symmetry mixing factors; its `n` product
  coordinates are genuinely independent. This is a cleanliness certificate for the
  three-product / `H_n` *algebraic* encodings.

## Results

| # | Statement | Status |
|---|-----------|--------|
| A | Under `(C)`, a product of geometrically indecomposable complete varieties factors uniquely up to permutation of factors and isomorphisms of factors (Krull–Schmidt for the criterion class); the factor multiset is an isomorphism invariant. | PROVED given the rigidity input |
| B | Under `(C)`, `Aut(∏_i X_i^{m_i}) ≅ ∏_i (Aut(X_i) ≀ S_{m_i})` as group schemes; every definable automorphism of a product solvability instance is induced by factor automorphisms and factor permutations, so no symmetry collapses the product coordinates. | PROVED given the rigidity input |
| C | If two factors are geometrically non-isomorphic and one is rationally connected, `(C)` is automatic; so for encodings whose factors include a rationally connected variety the only conditional input is the rigidity theorem itself. | PROVED given the input |
| D | Scope: these apply to our *algebraic* product encodings (`K_0(Var)` product classes, Manin-box product families), **not** to the aspherical-manifold "three-product" targets of the degree-set/section line, which are topological and outside the hypothesis. | Honest scope statement |

## Open questions

* Does criterion `(C)` hold for the specific abelian-variety and twisted-CM factors
  used in the `K_0(Var_k)`-not-reduced constructions? (Abelian varieties are
  geometrically indecomposable only when simple; products of isogenous simple factors
  are the delicate case for cancellation.)
* Can the group-scheme description be used to compute the automorphism functor of a
  Manin-box product family in families, giving an effective no-collapse test?

## Credits

The automorphism/isomorphism rigidity and the group-scheme description are due to
arXiv:2612.00704 and used as a black box. Krull–Schmidt and wreath-product formalism are
classical. Errors in the application are ours.
