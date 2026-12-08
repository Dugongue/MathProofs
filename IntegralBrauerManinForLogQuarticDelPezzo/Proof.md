# The Brauer group of the log quartic del Pezzo surface

Informal mathematics, for review. All cohomology is continuous Galois (profinite) cohomology; `Γ = Gal(Q̄/Q)`.

## 0. Setup and inputs

Let `W̄ ⊂ P⁴` be a smooth complete intersection of two quadrics over `Q`; equivalently a smooth del Pezzo
surface of degree `4` embedded anticanonically, `W̄ = P(H⁰(W̄, −K))`. Then:

- `K² = (−K)² = 4`; the hyperplane class `H` of the embedding equals `−K`.
- Over `Q̄`, `W̄ ≅ Bl_5 P²` (five points in general position). `Pic W̄_{Q̄} ≅ Z⟨ℓ, e₁,…,e₅⟩`, intersection
  form `diag(1,−1,−1,−1,−1)`, `−K = 3ℓ − Σ eᵢ`. Rank `6`.
- `W̄` contains exactly `16` lines (the `(−1)`-curves): `eᵢ` (5), `ℓ − eᵢ − eⱼ` (10), `2ℓ − Σᵢ eᵢ` (1).
- `Γ` acts on `Pic W̄_{Q̄}` through a finite quotient landing in `Aut(Pic, ·, −K) = W(D₅)` (order `1920`), the
  group permuting the `16` lines and fixing `−K`.

Inputs used as cited:

- **(KST)** Kunyavskiĭ–Skorobogatov–Tsfasman, *Del Pezzo surfaces of degree four*, Mém. Soc. Math. France
  37 (1989): the classification of the possible images of `Γ → W(D₅)` and, for each, the value of
  `H¹(Γ, Pic W̄_{Q̄})`. The possible values are `0`, `Z/2`, `(Z/2)²`.
- **(HS)** The Hochschild–Serre / Leray spectral sequence `H^p(Γ, H^q_{ét}(X̄, 𝔾_m)) ⇒ H^{p+q}_{ét}(X, 𝔾_m)`
  with its five-term exact sequence.
- **(Pur)** Grothendieck's purity for the Brauer group of a smooth variety: for `X` smooth over a field,
  `U = X ∖ D` with `D` a smooth divisor, the residue sequence
  `0 → Br(X) → Br(U) → H¹(κ(D), Q/Z)` (sum over components of `D`), exact in codimension one.
- For a number field `k`: `Br(k) ↪ ⊕_v Br(k_v)`, `H³(k, 𝔾_m) = 0`, and `Br₀(X) := im(Br k → Br X)`.

Write `Br₁(X) = ker(Br X → Br X̄)` (algebraic Brauer group). For a geometrically rational surface
`Br(X̄) = 0`, so `Br(X) = Br₁(X)` for the *projective* `W̄`; the open `V` is different (Result 3).

## 1. The projective Brauer group (Result 1)

Apply (HS) to `W̄/Q`. Since `W̄` is projective, smooth and geometrically rational, `Q̄[W̄]^× = Q̄^×`,
`Pic W̄ = (Pic W̄_{Q̄})^Γ` modulo nothing new, `Br(W̄_{Q̄}) = 0`, and `H³(Q, 𝔾_m) = 0`. The five-term
sequence collapses to
```
0 → Br₀(W̄) → Br(W̄) → H¹(Γ, Pic W̄_{Q̄}) → 0,
```
so `Br(W̄)/Br₀(W̄) ≅ H¹(Γ, Pic W̄_{Q̄})`. Because `Γ` acts through the finite group `W(D₅)`, inflation from
the finite image computes this, and by (KST) the answer is one of `0, Z/2, (Z/2)²`, with explicit criteria:

- `H¹ = 0` iff the `Γ`-action is "large enough" (e.g. transitive on the 16 lines with no invariant
  index-two refinement); generic `W̄` fall here.
- The `Z/2` factors are detected by the two `Γ`-stable *pencils of conics* / pairs of conjugate rulings and
  by the splitting field of the `(2,2,2,2,2)`-type decompositions of the lines, exactly as tabulated in
  (KST). Each nonzero class is represented by a quaternion algebra `(f, g)` with `f, g` products of the
  linear forms cutting out the relevant lines.

**Computability.** The Galois action on the 16 lines is computed from `q₁, q₂` by factoring the finite
étale algebra parametrising the lines (the lines of a `(2,2)` complete intersection are cut by an explicit
degree-16 resolvent; its splitting field and the permutation action are computable). Looking up the (KST)
table then returns `Br(W̄)/Br(Q)` and generators as quaternion algebras. ∎(Result 1)

## 2. Units and Picard group of the open surface

Let `H_∞ = W̄ ∩ {x₀ = 0}`, a member of `|−K|`, assumed **reduced**. Over `Q̄`, `H_∞` is an anticanonical
curve of arithmetic genus `1`. Two regimes:

- **(I) `H_∞` geometrically integral** (the generic case: a smooth genus-one curve, or an integral nodal/
  cuspidal rational curve). Then `H_∞` is `Γ`-irreducible and `[H_∞] = −K` is primitive in `Pic W̄_{Q̄}`.
- **(II) `H_∞` geometrically reducible** (splits into lines/conics over `Q̄`): treated in §5 and in the
  companion package; it is the "toric-like" boundary where extra units appear.

In regime (I): a rational function on `V̄` invertible on `V̄` has divisor supported on `H_∞`, hence a
multiple of `[H_∞] = −K`; but `−K` has infinite order, so the divisor is `0` and the function is constant.
Thus
```
Q̄[V̄]^× = Q̄^×.                                                        (2.1)
```
Picard group: restriction gives the exact sequence of `Γ`-modules
```
0 → Z·(−K) → Pic W̄_{Q̄} → Pic V̄ → 0,                                  (2.2)
```
because the only divisor class killed in passing from `W̄` to the open `V̄` is the class of the removed
irreducible `H_∞`. Since `−K` is `Γ`-invariant and primitive, `Pic V̄ ≅ Z⁵` is torsion-free and `Γ` acts on
it as the quotient of its action on `Pic W̄_{Q̄}`. (Note `(−K)^⊥ ⊂ Pic W̄_{Q̄}` is the `D₅` root lattice, and
`(−K)^⊥ ↪ Pic V̄` with finite cokernel of order dividing `K² = 4`.)

## 3. The algebraic Brauer group of `V` (Result 2)

Apply (HS) to `V/Q` in regime (I). By (2.1), `Q̄[V̄]^× = Q̄^×`, so again the five-term sequence gives
```
0 → Br₀(V) → Br₁(V) → H¹(Γ, Pic V̄) → 0,  i.e.  Br₁(V)/Br₀(V) ≅ H¹(Γ, Pic V̄).   (3.1)
```
Now take `Γ`-cohomology of (2.2). The module `Z·(−K)` is the trivial `Γ`-module `Z` (as `−K` is fixed), so
`H¹(Γ, Z) = Hom_cont(Γ, Z) = 0` and `H²(Γ, Z) ≅ H¹(Γ, Q/Z) = Hom_cont(Γ, Q/Z)` (from
`0 → Z → Q → Q/Z → 0`, `H^i(Γ, Q) = 0` for `i ≥ 1`). The long exact sequence reads
```
0 → H¹(Γ, Pic W̄_{Q̄}) → H¹(Γ, Pic V̄) → Hom_cont(Γ, Q/Z) → H²(Γ, Pic W̄_{Q̄}).     (3.2)
```
Combining (3.1), (3.2) and Result 1:
```
0 → Br(W̄)/Br₀(W̄) → Br₁(V)/Br₀(V) → 𝒱 → 0,                                      (3.3)
```
where `𝒱 := ker( Hom_cont(Γ, Q/Z) → H²(Γ, Pic W̄_{Q̄}) )` is the group of **vertical classes**: algebraic
Brauer classes of `V` with a non-trivial residue along `H_∞`. A character `χ ∈ Hom_cont(Γ, Q/Z)` lies in
`𝒱` iff the cup product `χ ∪ (−K) = 0` in `H²(Γ, Pic W̄_{Q̄})`, i.e. iff the extension class of (2.2) pushed
by `χ` is trivial — a finite, explicitly checkable condition since `Γ` acts through `W(D₅)` and the relevant
`H²` of the finite group is finite.

**Finiteness and computability.** `H¹(Γ, Pic V̄)` is finite (finite module, cohomology of a finite group
after inflation), hence `Br₁(V)/Br₀(V)` is finite and computable: factor the line resolvent (as in §1) to
get the `Γ`-action, form `Pic V̄` by (2.2), and compute `H¹` and the connecting maps of (3.2) over the
finite image group. The vertical part `𝒱` is spanned by residue classes that are, concretely, Hilbert
symbols `(d, f(x₀,…,x₄)/g(…))` whose residue along `H_∞` is the class of the extension `Q(√d)/Q` — these are
the "constant-at-the-boundary" classes responsible for the integral (as opposed to rational) obstruction.
∎(Result 2)

Two consequences worth stating:

- **Lower bound.** `Br₁(V)/Br(Q)` can be strictly larger than `Br(W̄)/Br(Q)`. Already for `W̄` with
  `H¹(Γ, Pic W̄) = 0` (BM-trivial for rational points) the open `V` can carry nonzero vertical classes `𝒱`,
  so the integral problem sees obstructions invisible to the rational one. This is the precise sense in
  which (Δ) is harder than "rational points on `W̄`".
- **Upper bound.** `𝒱` is a finite subgroup of `Hom(Γ, Q/Z)`; its classes are unramified outside the primes
  of bad reduction of `W̄` and of `H_∞`, so only finitely many primes enter the adelic test (§6).

## 4. The geometric/transcendental Brauer group and the boundary genus-one coupling (Result 3)

Unlike the projective `W̄` (where `Br(W̄_{Q̄}) = 0`), the *open* `V̄` can have a nonzero geometric Brauer
group. By purity (Pur) for the smooth pair `(W̄, H_∞)` over `Q̄`:
```
0 → Br(W̄_{Q̄}) → Br(V̄) → H¹(H̄_∞, Q/Z),                                          (4.1)
```
and `Br(W̄_{Q̄}) = 0`, so `Br(V̄) ↪ H¹(H̄_∞, Q/Z) = Hom(π₁^{ét}(H̄_∞), Q/Z)`. When `H_∞` is a smooth
genus-one curve, `H¹(H̄_∞, Q/Z) ≅ (Q/Z)²` (the Tate module duals), so
```
Br(V̄) ⊆ (Q/Z)²,                                                                   (4.2)
```
a subgroup carried entirely by the genus-one curve at infinity. (For a nodal/cuspidal integral `H_∞` the
toric/`𝔾_a` part of `Pic⁰ H̄_∞` replaces one or both `Q/Z` factors.) Over `Q`, a transcendental Brauer class
of `V` is a `Γ`-equivariant such character, i.e. essentially an unramified character of the genus-one curve
`H_∞` — the *same data* that core (Γ) must control.

**Consequence (the coupling).** Evaluating the transcendental Brauer–Manin obstruction on `V` requires
knowing the `Γ`-action on `H¹(H̄_∞, Q/Z)`, hence the `2`-descent / division-point arithmetic of the
Jacobian of `H_∞`. **The genus-one difficulty of core (Γ) re-enters core (Δ) through the boundary divisor
`H_∞`.** This is not a defect of the method: it is forced, because `(W̄, H_∞)` is log Calabi–Yau and the
boundary is an honest genus-one curve. It explains structurally why one expects (Δ) and (Γ) to be coupled,
and why the transcendental part needs its own hypothesis (H3), which is `Ш`-conditional exactly as (Γ). ∎(Result 3)

## 5. Why integral BM is insufficient in general (Result 4)

`V = W̄ ∖ H_∞` with `[H_∞] = −K` satisfies `K_{W̄} + H_∞ ∼ 0`: the pair is **log Calabi–Yau**, and `V` is a
log Calabi–Yau (log K3-adjacent "log del Pezzo complement") surface. For such open surfaces the integral
Hasse principle and the sufficiency of the integral Brauer–Manin obstruction are **known to fail**:

- Integral points on log Calabi–Yau / punctured surfaces exhibit *thin* behaviour and failures of strong
  approximation that are not always captured by `Br(V)` (Colliot-Thélène–Xu record the need for additional
  conditions already for affine quadrics with several variables removed; for log K3 and log CY the integral
  BM set can be nonempty while `V(Z) = ∅`).
- Concretely, the finite vertical group `𝒱` (§3) and the transcendental `(Q/Z)²` (§4) are *finite-rank*
  objects, whereas integral-point deficiency on log-CY surfaces can be caused by an infinite-order
  "fundamental-domain" obstruction (the absence of strong approximation off `∞`), which no finite Brauer
  computation can see.

So: **there is no unconditional reduction of (Δ) to a finite Brauer–Manin test.** Any decidability statement
must assume that integral BM is the only obstruction (hypothesis (H1)); this is a genuine assumption, known
to fail for some log-CY surfaces, and we flag it as such. ∎(Result 4)

## 6. The conditional decidability (Result 5)

**Theorem (conditional).** Let `W̄` be smooth with `H_∞` reduced. Assume:

- **(H1)** `V(A_Z)^{Br(V)} ≠ ∅ ⟹ V(Z) ≠ ∅` (integral BM, w.r.t. the full `Br(V)`, is the only obstruction
  to integral points off `∞`);
- **(H2)** strong approximation off the archimedean place holds for the torsors under the Néron–Severi torus
  used in the Colliot-Thélène–Xu / Colliot-Thélène–Wittenberg descent on `V`;
- **(H3)** the transcendental part `Br(V)/Br₁(V) ⊆ (Q/Z)²` (§4) is effectively computable, together with
  the local invariant maps `inv_p` on it — equivalently, the relevant `2`-power division arithmetic of the
  Jacobian of `H_∞` is effective (a core-(Γ) computation, hence conditional on `(Ш)`).

Then (Δ) restricted to this subfamily is **decidable**.

*Proof.* By Results 1–3, `Br(V)/Br(Q)` is finite; under (H3) the whole of it (algebraic `Br₁(V)/Br₀` and
transcendental `Br(V)/Br₁`) is computable, with explicit algebra representatives `A₁,…,A_r`. The integral
adelic Brauer–Manin set
```
V(A_Z)^{Br(V)} = { (P_v) ∈ V(R) × ∏_{p} V(Z_p) : Σ_v inv_v(A_j(P_v)) = 0, j = 1,…,r }
```
is effectively decidable for emptiness:

1. **Finitely many primes matter.** Each `A_j` is unramified outside a computable finite set `S` (bad
   reduction of `W̄`, of `H_∞`, and the ramification of the `A_j`). Outside `S` the local invariant is `0`
   for every `Z_p`-point, and `V(Z_p) ≠ ∅` for `p ∉ S` by smooth reduction + Hensel (an effective
   condition). So only `p ∈ S` and the real place carry constraints.

2. **Each local condition is constructible.** For `p ∈ S`, `V(Z_p)` is a compact `p`-adic analytic set
   decomposed into finitely many residue-disc classes mod `p^N` (`N` computable from the conductors); on
   each disc the invariants `inv_p(A_j(·)) ∈ (1/m)Z/Z` are locally constant and computable. At the real
   place `V(R)` and the sign conditions `inv_∞(A_j) ∈ {0, ½}` are a semialgebraic set.

3. **Emptiness is decidable.** The product set with the finite linear conditions `Σ_v inv_v = 0` over the
   finite group `(1/m)Z/Z` is a finite union of constraint systems, each a `p`-adic residue-class condition
   (finite check) times a semialgebraic real condition (decidable by Tarski–Seidenberg). So one decides
   `V(A_Z)^{Br(V)} ≠ ∅` in finite time.

Under (H1) this is equivalent to `V(Z) ≠ ∅`; under (H2) the descent that justifies (H1) for this class of
surfaces is the Colliot-Thélène–Xu mechanism (fibration into principal homogeneous spaces + strong
approximation off `∞`). Hence (Δ) is decided on the subfamily. ∎(Result 5)

**Placement (Result 6).** Even the *rational*-point analogue is only conditional: for smooth intersections
of two quadrics `W̄ ⊂ P⁴`, Brauer–Manin is the only obstruction to `W̄(Q) ≠ ∅` by Wittenberg (LNM 1901,
2007), **conditional on finiteness of `Ш` and Schinzel's Hypothesis (H)**. The integral problem (Δ) sits
strictly above this: it needs the rational input *and* (H1)+(H2)+(H3). The parent decomposition
(`3fac23e`, Cor. 2) listed (Δ) as classically open; this package pins the obstruction theory and isolates
the three hypotheses under which it becomes decidable, while recording (Result 4) that one of them (H1) is
known to fail in general for log Calabi–Yau surfaces.

## 7. What was not obtained

- No unconditional decidability of (Δ) on any non-trivial smooth subfamily. The split-boundary (regime (II))
  "toric-like" case, where Gross–Hacking–Keel cluster structures might force integral BM to be the only
  obstruction unconditionally, is left to the companion package and to future work.
- No example *certifying* the insufficiency of integral BM for a dP4 complement specifically (Result 4
  argues it from the general log-CY theory; an explicit `V(A_Z)^{Br} ≠ ∅ = V(Z)` dP4-complement instance
  was not constructed).
- The transcendental group `Br(V̄)` was bounded by `(Q/Z)²` but its exact size as a function of the Galois
  action on `Jac(H_∞)[n]` was not tabulated.
