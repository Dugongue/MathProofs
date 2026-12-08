# Effective Mordell–Lang for finitely generated groups: proofs

Notation. A is an abelian variety over a number field F, embedded by explicit charts (projective coordinates with
r + 1 entries) with an explicit addition law, as in `EffectiveFaltingsCosets.lean`. X ⊂ A is closed, given by
homogeneous equations. For X ⊂ A put

  Z(X) = ⋃ {P + B : B ⊂ A abelian subvariety, dim B ≥ 1, P + B ⊂ X}   (the Ueno locus),
  Stab(X) = {a ∈ A : a + X = X}.

## 0. Reading the announced statement

(a) `OffCosetsWith a B`: for every F, A, X closed (cut out by σ), law valid on X, sizes ≤ g, and every point P of X
with coordinates z ∈ F^{r+1}: either there is an infinite subgroup H ⊂ A(Q̄) with P + H ⊂ X, or
log h(z) ≤ a(g)·(Σ coefficient heights of σ and of the law) + B(g, [F:Q])·(1 + log|D_F|).

(b) "P + H ⊂ X with H infinite" ⇔ P ∈ Z(X). Indeed, let H̄ be the Zariski closure of H; it is an algebraic subgroup
(closure of a subgroup), of positive dimension because H is infinite, and P + H̄ ⊂ X since X is closed. Its identity
component B is a positive-dimensional abelian subvariety with P + B ⊂ X. Conversely B(Q̄) is an infinite subgroup.

(c) `CutOutInWeight`: in the first alternative one can choose H and P + H to be cut out, as sets of Q̄-points, by
homogeneous equations of degree ≤ e(g) = (g + 2)^{2(g+2)²}. Such an H is Zariski closed, hence an algebraic subgroup.

(d) `AdditionLawsExist`: for every closed X (in particular X = A) explicit polynomial laws computing P − Q on X exist.
We use the law on all of A to express "is a subgroup" and "is a translate" by polynomial identities.

(e) The bound depends on F only through [F:Q] and D_F, and holds for every number field F.

## 1. Tools (known)

- (QE) Effective quantifier elimination for algebraically closed fields of characteristic 0 (Tarski, Chevalley; any
  Gröbner-based elimination): from a first-order formula over Q̄ with parameters in F one computes the defined
  constructible set, its Zariski closure, its irreducible components and its dimension.
- (UK) Ueno, Kawamata: for X ⊂ A irreducible, if Stab(X) is finite then Z(X) is a proper Zariski-closed subset of X; in
  general Z(X) is closed. (Abramovich extended this to semiabelian varieties.)
- (MW-rel) Masser: given points γ₁, …, γ_s ∈ A(F′), the lattice of relations {n ∈ Z^s : Σ nᵢγᵢ = 0} has a basis of
  effectively bounded size. Hence membership of a point in ⟨γ₁, …, γ_s⟩, kernels and images of maps between such groups,
  and intersections of cosets are computable.
- (Comp) Poincaré reducibility with effective degrees (Masser–Wüstholz factorisation estimates): for an abelian
  subvariety B ⊂ A one can compute an abelian subvariety C with B + C = A and B ∩ C finite.
- (Nor) Points of P^r(F′) of bounded height are finitely many and can be listed.

## 2. Theorem 1

**Theorem 1 (CONDITIONAL on `EffectiveFaltingsCosets.lean`).** There is an algorithm which, given (A, X, γ₁, …, γ_s)
with Γ = ⟨γ₁, …, γ_s⟩ ⊂ A(Q̄), outputs finitely many cosets δⱼ + Γⱼ (Γⱼ ≤ Γ given by generators) whose union is Γ ∩ X.

*Proof.* Let F′ be the number field generated over F by the coordinates of the γᵢ; then Γ ⊂ A(F′), and F′ is computable.
We induct on dim X; for dim X = 0, X is a finite computable set of points and (MW-rel) decides which lie in Γ. We may
assume X irreducible over Q̄ (compute components by (QE) and take the union of the answers); if a component is not
defined over F′, its F′-points lie in the intersection with a conjugate, which has smaller dimension, so we may also
assume each component is defined over F′.

Case 1: Stab(X) is finite. (Decidable: Stab(X) is defined by a first-order formula using the law on A, and (QE)
computes its dimension.) Let g be the size of the data. By (a)–(c), every P ∈ X(F′) either has log height ≤ C, with C
computed from the announced bound over F′, or lies in

  Z_e(X) = {Q ∈ X : ∃ H algebraic subgroup of positive dimension, H and Q + H cut out by equations of degree ≤ e(g),
            Q + H ⊂ X}.

Z_e(X) is defined by a first-order formula over Q̄ with parameters in F′: quantify over the coefficient vectors of
finitely many homogeneous polynomials of degree ≤ e(g) (the number of equations needed to cut out a set by equations of
degree ≤ e can be bounded by the dimension of the space of such polynomials); "the common zero set is a subgroup" and
"Q + (zero set) ⊂ X" are universal statements in the law; "positive dimension" is first-order because dimension of a
definable family is definable in algebraically closed fields. By (QE) we compute Y = closure of Z_e(X). Since
Z_e(X) ⊂ Z(X) and Stab(X) is finite, (UK) gives Y ⊊ X, so dim Y < dim X. Then

  Γ ∩ X = (Γ ∩ {points of X(F′) of height ≤ C}) ∪ (Γ ∩ Y).

The first set is finite and computable by (Nor) and (MW-rel); the second by induction.

Case 2: B := Stab(X)° has positive dimension (computable by (QE)). Then X + B = X. By (Comp) compute C with B + C = A,
B ∩ C finite, and the isogeny φ : B × C → A, (b, c) ↦ b + c. Because X + B = X,

  φ⁻¹(X) = B × X_C,  X_C := X ∩ C,  and dim X_C = dim X − dim B < dim X.

Let Γ̃ = φ⁻¹(Γ), a finitely generated group (generated by chosen preimages of the γᵢ, defined over a computable finite
extension, together with the finite group ker φ), and let p : Γ̃ → C(Q̄) be the second projection, Γ_C = p(Γ̃). Then
Γ̃ ∩ φ⁻¹(X) = p⁻¹(Γ_C ∩ X_C). By induction Γ_C ∩ X_C is a computable finite union of cosets; preimages of cosets under p
and images of cosets under φ are cosets, computable by (MW-rel). Finally Γ ∩ X = φ(Γ̃ ∩ φ⁻¹(X)). ∎

Remark. Without `CutOutInWeight` the argument breaks in Case 1: one would know that the remaining points lie in Z(X), but
there is no a priori algorithm computing Z(X) from X. The degree bound turns Z(X) (or a closed set between Z_e(X) and
Z(X) that contains all relevant rational points) into an elimination problem.

## 3. Corollary 2

**Corollary 2 (CONDITIONAL).** (a) If X is irreducible with Stab(X) finite, one can compute a proper closed subset
Y ⊂ Z(X), Y ⊊ X, such that X(F) \ Y is finite and computable (no oracle). (b) Given
generators of A(F) (a Mordell–Weil oracle), X(F) is computable as a finite union of cosets of subgroups of A(F); in
particular "X(F) ≠ ∅" is decidable relative to that oracle.

*Proof.* (a) Case 1 of the proof of Theorem 1 with F′ = F: every point of X(F) outside Y = closure of Z_e(X) has height
≤ C, Y ⊂ Z(X) (Z(X) is closed) and Y ⊊ X. List the points of height ≤ C by (Nor) and discard those in Y. We do not
claim that X(F) \ Z(X) itself is computable: deciding whether a given point of small height lies in Z(X) needs Z(X),
and the announced degree bound only controls the subgroups attached to points that are not of small height.
(b) is Theorem 1 with Γ = A(F). ∎

This is the abelian-variety analogue of the round-one statement that two-unknown equations over K are decidable relative
to ranks: the announced statements decide everything except the Mordell–Weil group itself.

## 4. Proposition 3 (semiabelian, sketch)

`CosetsUniform` concerns an algebraic group given by a homogeneous model ρ, a structure ω of logarithmic forms (spanning,
closed, invariant under a polynomial group law G) and a "boundary count" of the primes at which the point meets the
boundary. For a semiabelian variety the invariant logarithmic differentials supply such ω. If Γ ⊂ G(F) is finitely
generated, there is a finite set S of primes outside which all generators, hence all of Γ, are integral and away from
the boundary, so the boundary count of every P ∈ Γ is ≤ Σ_{v ∈ S} log Nv. The statement then gives: either P + H ⊂ X for
an infinite H, or the height of P is bounded. The rest of the argument of Theorem 1 goes through with (UK) replaced by
Abramovich's semiabelian version, except that `CosetsUniform` has no cut-out degree bound; the companion clause
`CosetListWith` describes the subgroup H by a "sized" generic point of bounded algebraic size, which should play the
same role. We have not written this out; status: sketch. For split tori the full statement is the effective Laurent
theorem, already derived from `EffectiveSubspace.lean` in the companion package.

## 5. Theorem 4: the frontier for G = G_a^k × A

Problem ML(G): given closed X ⊂ G and generators of a finitely generated Γ ⊂ G(Q̄), decide whether Γ ∩ X ≠ ∅.

(i) k = 0: decidable, CONDITIONAL (Theorem 1; Proposition 3 for semiabelian A, sketch; tori: effective Laurent).

(ii) k ≥ 11, any A (even A = 0): undecidable. Take Γ = Z^k ⊂ G_a^k(Q) and X = {P = 0} for P ∈ Z[x₁, …, x_k]; then
Γ ∩ X ≠ ∅ is integer solvability of P, undecidable for k ≥ 11 (Sun 2021; unconditionally known threshold).

(iii) A = 0, k ≤ 2: k = 1 is root-finding; k = 2 is integer points on plane curves, decidable conditionally on the
announced effective Siegel statement (`EffectiveMordellSharp.lean`; repository package
TwoUnknownEquationsAndMordellWeilRanks). So for pure vector groups the undecidability threshold lies in [3, 11].

(iv) k = 1, A a torus G_m^n: Γ = Z × Γ′ and X ⊂ A¹ × G_m^n: the problems "∃ x ∈ Z, γ ∈ Γ′ with P(x, γ) = 0". With n = 2s
and X : x·(Σ cⱼ yⱼ) = Σ dⱼ zⱼ this contains the divisibility problem u_m | v_n for linear recurrences with roots in Γ′
(x the quotient, y = (α^m), z = (β^n)). It is the first open cell (companion package
DivisibilityBetweenRecurrenceTermsUnderAnnouncedSubspace treats its single-index and large-divisor parts).

(v) Mixing does not lower the k ≥ 11 bound by itself: with fixed bases, the torus and abelian coordinates contribute
only linear exponents (points of Γ′ are Σ nᵢγᵢ), and a quadratic exponent is not available (it would need the base to
vary, cf. the companion package, Theorem B). Whether k = 1 or 2 with a torus factor can encode multiplication is open.

## 6. Theorem 5: finite-rank groups

Let Γ_div = {P ∈ A(Q̄) : nP ∈ Γ for some n ≥ 1}. Mordell–Lang holds for Γ_div (McQuillan), ineffectively. The announced
bound applies to points of X(F′) for each number field F′, with a constant depending on [F′:Q] and D_{F′}. Points of
Γ_div have unbounded degree (the n-division points of a non-torsion point generate extensions of degree growing like a
power of n, by Kummer theory on abelian varieties, Bashmakov–Ribet), so the constants are unbounded on Γ_div and no
finite search results. What would suffice: a bound for h(P), P ∈ (Γ_div ∩ X) \ Z(X), independent of the degree of P.
Since the canonical height of P ∈ Γ_div is determined by nP ∈ Γ (ĥ(P) = ĥ(nP)/n²), such a bound would follow from a
lower bound for ĥ on (X \ Z(X)) that is uniform in degree, i.e. an effective Bogomolov-type statement combined with a
"no small points of Γ_div near X" statement; neither is part of the announcement. Status: the announced statements do
not reach Γ_div; effective version OPEN.

## Sources

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz
  (`EffectiveFaltingsCosets.lean`, `EffectiveMordellSharp.lean`).
- G. Faltings, The general case of S. Lang's conjecture (1994); P. Vojta, Integral points on subvarieties of semiabelian
  varieties I (1996); M. McQuillan, Division points on semi-abelian varieties, Invent. Math. 120 (1995).
- K. Ueno, Classification theory of algebraic varieties (1975); Y. Kawamata, On Bloch's conjecture (1980); D. Abramovich,
  Subvarieties of semiabelian varieties, Compositio Math. 90 (1994).
- D. Masser, Linear relations on algebraic groups (1988); D. Masser, G. Wüstholz, Factorization estimates for abelian
  varieties, Publ. IHÉS 81 (1995).
- M. Laurent (1984); Z.-W. Sun, Further results on Hilbert's tenth problem, Sci. China Math. 64 (2021).
- K. Ribet, Kummer theory on extensions of abelian varieties by tori (1979).
