# Product-Automorphism Rigidity and the No-Collapse of Product Encodings

## 0. The black-box input

Work over a field `k`. A complete `k`-variety `X` is **geometrically indecomposable**
if `X_{k̄}` is not isomorphic to a product of two positive-dimensional varieties.

> **Input (Rig)** [arXiv:2612.00704]. There is a criterion `(C)` on a tuple
> `(X_1, …, X_r)` of geometrically indecomposable complete `k`-varieties such that, if
> `(C)` holds:
>
> 1. every automorphism of `X = ∏_i X_i` over `k̄` is of the form
>    `(x_i)_i ↦ (φ_i(x_{σ(i)}))_i` for a permutation `σ` of the indices permuting
>    *isomorphic* factors and isomorphisms `φ_i`;
> 2. every isomorphism `∏_i X_i → ∏_j Y_j` to another product of geometrically
>    indecomposable complete varieties is, up to a permutation of indices, a product of
>    isomorphisms `X_i → Y_{τ(i)}`;
> 3. the full automorphism **group scheme** of `X` is the corresponding
>    wreath-type object.
>
> Moreover, for `r = 2` with `X_1 ≇ X_2` geometrically, `(C)` holds whenever one factor
> is rationally connected. *(Used as a black box; not audited here.)*

Grouping isomorphic factors, write `X = ∏_{i=1}^{s} X_i^{m_i}` with the `X_i` pairwise
geometrically non-isomorphic and geometrically indecomposable.

## 1. Cancellation / unique factorisation (Result A)

**Result A.** Assume `(C)` for all products involved. If
`∏_{i=1}^{s} X_i^{m_i} ≅ ∏_{j=1}^{t} Y_j^{n_j}` over `k̄`, with all `X_i, Y_j`
geometrically indecomposable complete and the `X_i` (resp. `Y_j`) pairwise
non-isomorphic, then `s = t` and there is a bijection `β` with `Y_{β(i)} ≅ X_i` and
`n_{β(i)} = m_i`. In particular the multiset `{(X_i, m_i)}` is an isomorphism invariant
of the product.

*Proof.* By (Rig.2) the isomorphism is, up to permutation `τ`, a product of
isomorphisms `X_a → Y_{τ(a)}` of the individual (ungrouped) factors; so `τ` matches
each `X`-factor with an isomorphic `Y`-factor and is a bijection of the ungrouped index
sets. Collecting isomorphic factors, `τ` descends to a bijection `β` of the grouped
classes with `Y_{β(i)} ≅ X_i`, and the fibres of `τ` over a class have equal size,
giving `n_{β(i)} = m_i`. Uniqueness of the grouped decomposition (the `X_i` are pairwise
non-isomorphic) gives `s = t`. ∎

**Consequence for `K_0(Var)` constructions.** Our nilpotent-class constructions produce
classes `x = [A_I] − [A]` with `x^2 = 0` from products of abelian-type factors; the
danger in any such construction is an *unexpected* isomorphism `∏ X_i ≅ ∏ Y_j` collapsing
two classes that were meant to be distinct. Result A says that inside the criterion
class **no such hidden collapse exists**: a product isomorphism forces a factor-by-factor
matching, so distinct factor multisets give non-isomorphic varieties and the intended
distinctness of the classes is structural, not accidental. (This bears on
isomorphism-level distinctness, not on the scissor relations themselves — see the scope
note, Result D.)

## 2. Minimal symmetry: no coordinate collapse (Result B)

**Result B.** Assume `(C)`. Then as group schemes
`Aut(∏_{i=1}^{s} X_i^{m_i}) ≅ ∏_{i=1}^{s} (Aut(X_i) ≀ S_{m_i})
  = ∏_{i=1}^{s} (Aut(X_i)^{m_i} ⋊ S_{m_i})`.
Consequently, every automorphism of the product acts on the set of product coordinates
by permuting only mutually isomorphic coordinates, and acts within a coordinate by a
factor automorphism; there is **no** automorphism identifying or collapsing distinct
coordinate directions.

*Proof.* The description of `Aut` is (Rig.1)+(Rig.3): an automorphism is a permutation
`σ` of factors preserving isomorphism class (hence `σ ∈ ∏_i S_{m_i}`, permuting within
each isomorphic block) together with a tuple of factor isomorphisms
`φ_i ∈ Aut(X_i)` (within a block, since `σ` stays in the block). This is exactly the
wreath-product `∏_i (Aut(X_i)^{m_i} ⋊ S_{m_i})`, and (Rig.3) upgrades the set-theoretic
statement to the group-scheme level. The "no collapse" clause is the observation that
the image of `Aut(X)` in the symmetric group on the `(m_1+…+m_s)` coordinates lies in
`∏_i S_{m_i}` (block-diagonal permutations), which has no element merging two coordinates
of different blocks and, being a permutation action, never identifies two distinct
coordinates. ∎

**Consequence for the three-product / `H_n` algebraic encodings.** An `H_n`-type
encoding presents a solvability predicate on the points of a product
`X = ∏_{i=1}^{n} X_i` of such factors, and its "complexity" relies on the `n`
coordinates being genuinely independent (so that `n` controls the number of coupled
diophantine conditions). A hypothetical exotic automorphism mixing or collapsing
coordinates would yield a definable symmetry reducing the effective number of coordinates
and could make the predicate easier. Result B rules this out: the automorphism group is
minimal (only the forced wreath symmetries), so the `n` coordinates are independent and
the encoding does not collapse under its own symmetry group. This is a cleanliness /
no-shortcut certificate for the algebraic `H_n` line.

## 3. Rationally connected factors remove the conditionality on `(C)` (Result C)

**Result C.** If `X = X_1 × X_2` with `X_1 ≇_{k̄} X_2` geometrically indecomposable
complete and one of them rationally connected, then `(C)` holds, so Results A and B
apply with the rigidity theorem (Rig) as the *only* conditional input. More generally,
in a product `∏_i X_i` any pairwise comparison between a rationally connected factor and
a geometrically non-isomorphic factor satisfies the criterion automatically.

*Proof.* Immediate from the final clause of (Rig): for two geometrically non-isomorphic
factors, rational connectedness of one implies `(C)`. ∎

Many algebraic encodings in the programme use a rationally connected factor — a
projective space, a quadric, a rational fibre, or a rationally connected base of a
Manin-box family. For those, the criterion check is discharged and only (Rig) itself
remains conditional.

## 4. Scope (Result D)

**Result D (honest scope).** Results A–C concern products of *complete algebraic
varieties* over a field. They apply to:

* the product-variety classes in the `K_0(Var_k)`-not-reduced constructions (abelian
  and twisted-CM factors are complete; indecomposability must be checked per factor —
  see Open Questions);
* Manin-box product families presented as products of complete varieties.

They do **not** apply to the "three-product systems `H_n`" of the degree-set / section
line whose targets are *aspherical closed manifolds* (a topological, not algebraic,
product): those are outside the hypothesis of (Rig), and their rigidity, when needed, is
the Mostow/Borel-type topological rigidity used in that line, a different mechanism. We
state this to prevent conflating the algebraic no-collapse certificate here with the
topological degree-set targets. ∎

## 5. Summary

Inside the criterion class of arXiv:2612.00704, product encodings enjoy unique
factorisation into geometrically indecomposable factors (Result A) and minimal
wreath-product symmetry with no coordinate collapse (Result B); rationally connected
factors discharge the criterion automatically (Result C). These certify that the
*algebraic* `K_0(Var)` and Manin-box product encodings are clean — distinct by factor
multiset, independent in their coordinates — while the topological three-product targets
are explicitly out of scope (Result D).
