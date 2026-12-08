# Full Symmetric Monodromy of K3 Rational Sections as a Genericity Certificate

## 0. Setup and the black-box input

Fix genus `g ∈ {5,6}` and let `N = N_g` (`N_5 = 176256`, `N_6 = 1073720`). Over `C`
there is a family of primitive rational hyperplane sections of K3 surfaces of genus `g`;
it is encoded by an irreducible parameter variety `B/C` and a finite étale cover
`π: E → B°` of degree `N` over a dense open `B° ⊆ B` (the locus away from the
discriminant), whose fibre over `b` is the set of the `N` rational curves attached to
`b`. The **geometric monodromy group** `G^geom ≤ S_N` is the image of
`π_1(B°(C), b) → Sym(π^{-1}(b))`.

> **Input (I)** [arXiv:2612.00698]. `G^geom = S_N` (the full symmetric group), for
> `g = 5` and `g = 6`. *(Used as a black box; not audited here.)*

For the arithmetic statements we assume, as is standard for these explicit moduli data,
that the configuration descends to a number field `k`: there is an irreducible
`k`-variety `B_k` with `B_{k} ×_k C ≅ B` and a degree-`N` finite étale `k`-cover
`π_k : E_k → B_k°` base-changing to `π`. Call this hypothesis **(D)** (descent of the
family and cover to a number field). Under (D) the geometric monodromy of `π_k` over
`k̄` is still `G^geom = S_N` by (I) and invariance of `π_1^{et}` under algebraically
closed base change.

## 1. Arithmetic equals geometric (Result 1)

Let `k(B)` be the function field, `L/k(B)` the Galois closure of the degree-`N`
étale algebra of `π_k`, and set
`G^arith = Gal(L / k(B)) ≤ S_N`, `G^geom = Gal(L·k̄ / k̄(B)) ≤ S_N`.

**Result 1.** Under (D) and (I), `G^arith = G^geom = S_N`.

*Proof.* Base change to `k̄` only shrinks the Galois group:
`G^geom ⊴ G^arith ≤ S_N` (geometric monodromy is the subgroup fixing the constants
`k̄ ∩ L`, a normal subgroup with quotient `Gal(k̄ ∩ L / k)`). By (I),
`G^geom = S_N`. A group sandwiched as `S_N ≤ G^arith ≤ S_N` equals `S_N`. ∎

In particular the constant field `k̄ ∩ L = k`: the `S_N`-cover is already "arithmetically
full," no constant-field extension is hidden in it.

## 2. Hilbert irreducibility and the field of definition of one curve (Result 2)

A function field `k(B)` of a positive-dimensional irreducible variety over a number
field `k` is **Hilbertian** (number fields are Hilbertian, and finitely generated
extensions of Hilbertian fields are Hilbertian — Weissauer / Fried–Jarden).

**Result 2.** Under (D) and (I) there is a thin set `T ⊆ B_k(k)` such that for every
`b ∈ B_k°(k) ∖ T`:

1. the specialised étale algebra `E_{k,b}` has Galois group `S_N` over `k`;
2. each of the `N` rational curves attached to `b` has field of definition a degree-`N`
   extension of `k`, and the compositum of their fields of definition is the
   `S_N`-extension `L_b/k`.

*Proof.* (1) is the Hilbert irreducibility theorem applied to the `S_N`-cover
`π_k` over the Hilbertian field `k(B)` (Result 1 gives Galois group `S_N` at the generic
point): the specialisation `b ↦ Gal(L_b/k)` equals `S_N` off a thin set `T`. (2) The `N`
curves are the roots of the degree-`N` resolvent; `S_N` acting on `N` points is
transitive with point-stabiliser `S_{N-1}` of index `N`, so each root generates a
degree-`[S_N : S_{N-1}] = N` field, and the splitting field is the full `S_N`-extension
`L_b`. ∎

## 3. Genericity certificate: no definable splitting (Result 3)

**Result 3.** The `N`-fold enumerative correspondence `π` has, over the generic point,
no non-trivial *definable* structure: no block system, no proper non-empty
Galois-stable subset, no intermediate correspondence.

*Proof.* A definable sub-structure of the cover over `k(B)` corresponds to a
`G^arith`-invariant object on the `N` points: a block system is a non-trivial
`G^arith`-congruence, a proper invariant subset is a proper `G^arith`-stable subset,
an intermediate cover is a subgroup `G^arith ≤ H ≤ S_N` with the fibre `=` cosets.
By Result 1 `G^arith = S_N`, which acts on `N ≥ 3` points **primitively** (even
`2`-transitively), so it has: no non-trivial block system (primitivity); no proper
non-empty invariant subset (transitivity); and no proper overgroup except `S_N` itself.
Hence every such definable object is trivial. ∎

Consequence for the scheme-of-lines / enumerative-recognition line: an algorithm that
tried to recognise the enumerative cover by locating a definable sub-family (a block, a
sub-pencil, a rational sub-correspondence) over the generic parameter cannot succeed,
because no such object exists. Full symmetric monodromy is precisely the statement
"the family is as entangled as an abstract `N`-element set can be." This is the sense in
which (I) is a maximal *genericity / no-collapse* certificate.

## 4. The negative verdict: not an undecidability reduction (Result 4)

**Result 4.** Full symmetric monodromy of the genus-5 or genus-6 family — or of any
single algebraic family — is **not** a source of undecidability (no `Σ^1_1`- or
`Σ^0_1`-hardness follows from it).

*Proof / obstruction.* Undecidability in our programme always arises from an *infinite,
uniformly presented* family carrying an unbounded parameter into which a Turing machine
(or an ill-founded recursive tree) is encoded; the hardness is in the unbounded
recursion, with the "diophantine shift between factors" of the `Σ^1_1` mechanism linking
the parameter to halting. The monodromy input (I) gives, for each fixed `g`, a **single
finite** Galois group `S_{N_g}`. A single finite cover is decidable in every relevant
sense: its Galois group, all its subfields, all its specialisations' Galois groups
(given the data) are computable. There is no parameter in (I) ranging over an infinite
recursively presented index set whose fibre complexity is unbounded; maximality of a
*finite* group is orthogonal to recursion-theoretic hardness. Even the two genera `5,6`
give two data points, not a family; and an infinite sequence `(S_{N_g})_g` of maximal
finite monodromies would still be a sequence of individually decidable covers, with no
diophantine link furnished between the index `g` and a halting predicate. Hence (I)
yields genericity, never undecidability. ∎

We flag this explicitly because "full monodromy" and "maximal complexity" are easy to
misread as a hardness statement; in the decidability hierarchy they are a *genericity*
statement about one finite object.

## 5. Positive ingredient for Manin families (Result 5)

Full symmetric monodromy is nonetheless a usable *ingredient* when one needs to force
irreducibility in a Manin-style family.

**Result 5.** Let `{X_s}_{s ∈ S}` be a Manin-style family over a number field `k`
(studying `k`-points fibrewise), and suppose one can attach to it an auxiliary
degree-`N` cover with geometric monodromy `S_N` (e.g. a pencil-section construction
modelled on the K3 computation). Then there is a thin set `T` of parameters such that
for `s ∈ S(k) ∖ T` the auxiliary fibre datum at `s` is irreducible over `k` of degree
`N` with Galois group `S_N`. In particular the sub-family `S(k) ∖ T` acquires **no**
small-degree rational section through the auxiliary datum, so it does not "collapse" to
a decidable rational-sections problem through that datum.

*Proof.* Immediate from Result 2 applied to the auxiliary cover: off the thin set the
specialised datum has Galois group `S_N`, hence no `k`-rational root (a `k`-rational
root would be an `S_N`-fixed point among `N ≥ 2` transitively permuted points, which
does not exist). ∎

This is the honest positive use: not undecidability, but a Hilbert-irreducibility knob
that keeps a parametrised family generically irreducible — a hypothesis one often needs
when ruling out a cheap decidable section in a Manin encoding.

## 6. Summary

Under descent to a number field, the full-`S_N` geometric monodromy input gives equal
arithmetic monodromy (Result 1), Hilbert-irreducible specialisations with degree-`N`
fields of definition (Result 2), and a primitivity-based genericity certificate that no
definable splitting of the enumerative cover exists (Result 3). It is **not** an
undecidability reduction (Result 4); its honest positive role is as an irreducibility
ingredient for keeping Manin families generically section-free (Result 5).
