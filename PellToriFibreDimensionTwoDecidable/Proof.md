# Fibre dimension two: proofs

## 0. The language

Fix distinct non-zero integers β₁, β₂. By Theorem B of PellExponentialLinksOverPolynomialRings, a system of fibre
dimension 2 built from the scaled Pell tori T_{β₁}, T_{β₂} has a solution over k[z] iff there are (n₁, n₂) ∈ Z² with:

- (Base) P(n₁, n₂) = 0 for finitely many P ∈ Z[x, y];
- (Link at β₁) R(n₁, X_{n₂}(m₂₁), Y_{n₂}(m₂₁)) = 0, m₂₁ = 2β₁/β₂ − 1; (Link at β₂) symmetric with m₁₂ = 2β₂/β₁ − 1;
- (Split at z₀) R(X_{n₁}(m₁), Y_{n₁}(m₁), X_{n₂}(m₂), Y_{n₂}(m₂)) = 0, m_i = 2z₀/β_i − 1;

with R ∈ Z[…] (in a link the pair for the index itself is (1, n_j), so the only polynomial dependence is on n_j).
Here X_n(m) = T_n(m), Y_n(m) = U_{n−1}(m) (Chebyshev), for rational m ≠ ±1.

Pell values as Laurent polynomials. Put γ = γ(m) = m + √(m² − 1) ∈ L_m = Q(√(m² − 1)). Then γ·γ̄ = 1 and

  X_n(m) = (γ^n + γ^{−n})/2,  Y_n(m) = (γ^n − γ^{−n})/(γ − γ^{−1}).

So every condition is a polynomial in the indices that appear polynomially and a Laurent polynomial in u_i = γ_i^{n_i}.

γ is a root of unity iff m ∈ {0, ±1/2}: 2m = γ + γ^{−1} = 2cos θ is rational, and by Niven's theorem a rational cos θ with
θ/π rational is 0, ±1/2 or ±1. In that case n ↦ (X_n(m), Y_n(m)) is periodic of period w ∈ {4, 6}. Otherwise h(γ) > 0
and h(γ^n) = |n|·h(γ).

## 1. Elementary sets

A **parameter set** is a finite union of points and half-progressions {t ∈ Z : t ≡ a mod M, ±t ≥ t₀}. An
**elementary set** in Z² is one of:

- (Pt) a single point;
- (Per) a set {n ∈ Z² : n ≡ a mod M} (full congruence class);
- (Fam) a family Φ = {(φ₁(t), φ₂(t)) : t ∈ 𝒯}, 𝒯 a parameter set, t ↦ φ(t) finite-to-one, φ(𝒯) ⊂ Z², of one of three kinds:
  - (Poly) φ₁, φ₂ ∈ Q[t], not both constant, t ↦ φ(t) a proper (birational onto its image) parametrisation;
  - (Pell) φ_i(t) = A_i(η^t), A_i Laurent polynomials over a real quadratic field, η a unit of infinite order, both A_i
    non-constant;
  - (Graph) one coordinate is a t + b (a ≠ 0) and the other is E(t) = Σ_j e_j δ^{jt}, a non-constant Laurent polynomial
    in δ^t with algebraic coefficients, δ algebraic and not a root of unity. "Graph at β₁" means n₁ = E(t), n₂ = at + b;
    "graph at β₂" the transpose.

(Poly) and (Pell) families lie on irreducible algebraic curves (their Zariski closures C_Φ, computable by
implicitisation): genus 0 with one place at infinity, respectively genus 0 with two places at infinity conjugate over a
real quadratic field. Graph families are not contained in any algebraic curve (Lemma D, case 2).

## 2. Lemma A: one condition at a time

**(Split).** A split equation is a Laurent polynomial equation in u₁ = γ₁^{n₁}, u₂ = γ₂^{n₂} with constant coefficients,
i.e. an equation on the subgroup ⟨γ₁, γ₂⟩ of rank ≤ 2. By the companion package's Theorem D (Bombieri–Gubler Thm 5.4.5,
unconditional) its solution set is a computable finite union of cosets of subgroups of Z²: points, (Poly) families of
degree 1 (lines with rational slope through lattice points), and (Per) sets. Roots of unity among the γ_i only make the
dependence on that index periodic and are handled by splitting into residue classes. PROVED.

**(Base).** Factor P over Q̄ (computable). Points on a component not defined over Q lie on its intersection with a
conjugate: finitely many, computable. For a component C defined over Q with genus g and n places at infinity:
- 2g + n > 2: finitely many integer points with height bounded by `EffectiveMordellSharp.lean`, AllDegrees.Siegel, with
  K = Q and S = ∅ (the statement requires G absolutely irreducible, of genus g, with n places where x or y has a pole,
  2 < 2g + n: exactly this situation). Unconditionally effective when g = 0 (Baker; Poulakis) or g = 1 (Baker–Coates).
- g = 0, n = 1: the place at infinity is Galois-stable, hence rational; the integer points are given by finitely many
  proper polynomial parametrisations over parameter sets (Poulakis–Voskos): (Poly) families.
- g = 0, n = 2: places rational or conjugate over an imaginary quadratic field: finitely many points; conjugate over a
  real quadratic field: finitely many (Pell) families (Poulakis–Voskos).
So base conditions are finite unions of elementary sets; the only conditional input is Siegel for g ≥ 2.

**(Link at β₁)**, with γ = γ(m₂₁). If γ is a root of unity, for each residue r of n₂ mod w the condition is a polynomial
in n₁: finitely many values or identically satisfied, giving points, vertical (Poly) lines {(c, t) : t ≡ r mod w}, and
(Per) sets. Assume now h(γ) > 0. Clearing powers of u, the condition is R̃(n₁, u) = 0 with u = γ^{n₂}, R̃ ∈ L[x, u],
L = L_{m₂₁}. Let W be the curve R̃ = 0 in A¹ × G_m and decompose it into components over L̄. Components not defined over L
meet their conjugates in finitely many points. For a component W₁ over L:

- W₁ = {u = u₀}: at most one n₂ with γ^{n₂} = u₀ (|n₂| = h(u₀)/h(γ); test), giving a horizontal line {(t, n₂)}.
- W₁ = {x = x₀}: if x₀ ∈ Z, the vertical line {(x₀, t)}.
- Otherwise x and u are both non-constant on W₁. Let W₁° = W₁ ∩ (A¹ × G_m); its places at infinity are the places of the
  smooth model where x = ∞ or u ∈ {0, ∞}; let g, n be its genus and number of such places. The points we need are
  (x, u) with x ∈ Z and u ∈ γ^Z, i.e. S-integral points of W₁° for S = the primes at which γ is not a unit.

  (i) Graph-free case 2g + n > 2. Choose c ∈ Q^× such that (x, u) ↦ (x, y), y = u + c/u, maps W₁ birationally onto a
  plane curve G = 0. This fails for at most finitely many c: if W₁ were invariant under u ↦ c/u and u ↦ c′/u it would be
  invariant under u ↦ (c/c′)u; for c/c′ not a root of unity the orbits are infinite, forcing W₁ ⊂ {x = const}, excluded;
  and for each root of unity ζ there is at most one class of c with c/c′ = ζ, and only the finitely many roots of unity
  of the relevant degree occur. On the smooth model the poles of y are exactly the places where u ∈ {0, ∞}, so the places
  where x or y has a pole are exactly the places at infinity of W₁°: the Lean data Type' g n of G match those of W₁°, and
  2 < 2g + n holds. With S enlarged by the primes of c, y is S-integral at our points, so AllDegrees.Siegel over K = L
  bounds h(x) and h(y); then h(u) ≤ h(y) + h(c) + log 2 (u is a root of u² − yu + c), so |n₂| ≤ h(u)/h(γ) and |n₁| are
  bounded. Finitely many points, computable. Unconditionally effective when g = 0 (S-unit equations, Baker, Győry) or
  g = 1 (Baker–Coates, Coates for S-integral points).

  (ii) 2g + n ≤ 2. Since u and u⁻¹ are regular and non-constant on W₁°, n ≥ 2, so g = 0, n = 2 and W₁° ≅ G_m over L̄,
  with u = κ·t^a (a ≠ 0) and x = Q(t, t⁻¹) a Laurent polynomial (units of L̄[t, t⁻¹] are monomials). Given n₂, the
  points over it have t^a = γ^{n₂}/κ. Split n₂ = a s + ρ (0 ≤ ρ < |a|); then t = ζ·κ_ρ·γ^s with κ_ρ a fixed a-th root of
  γ^ρ/κ and ζ ∈ μ_a, and

    n₁ = E_{ρ,ζ}(s) := Q(ζκ_ργ^s, (ζκ_ργ^s)^{−1}),

  a non-constant Laurent polynomial in γ^s. The admissible s are those with E_{ρ,ζ}(s) ∈ Z, a parameter set by Lemma
  B(iii). So this component contributes finitely many (Graph) families at β₁. PROVED (no Diophantine input).

In particular a link of the form c·n₁ = R₀(X_{n₂}(m₂₁), Y_{n₂}(m₂₁)) defines the curve x = R₀(u)/c, which is ≅ G_m
(parametrised by u), so it is always in case (ii): graph-type links are unconditional.

## 3. Lemma B: residues and integrality

(i) (Poly) If Dφ ∈ Z[t] then φ(t + MD) − φ(t) ∈ MZ for t ∈ Z (each D·c_k((t + MD)^k − t^k) is divisible by MD), so
φ(t) mod M is periodic of period MD.

(ii) (Pell) If D·A has integral coefficients and η is a unit, η^t modulo M·D·O is periodic, so A(η^t) mod M is periodic.

(iii) (Graph) Let E(t) = Σ e_j δ^{jt} and let 𝒯 be the set of t with E(t) ∈ Z; we show 𝒯 is a computable parameter set
and that t ↦ E(t) mod M is eventually periodic on each infinite direction of 𝒯.

Rationality: E(t) ∈ Q iff E^σ(t) = E(t) for all σ in the Galois group of the field generated by δ and the e_j. In our
situation δ = γ with γ̄ = γ⁻¹, so every E^σ(t) − E(t) is a Laurent polynomial in γ^t with constant coefficients: a
one-variable equation on a group of rank 1, whose solution set is a computable finite union of points and progressions
(companion package, Proposition C′). For general δ the base group ⟨δ^σ⟩ may have larger rank; this does not occur here.

Integrality at a prime p: fix one place v | p of the field. For a rational number z and c ∈ Z, p^k | (z − c) iff
v(z − c) ≥ k·e(v/p), so it suffices to work at v. If δ is a v-unit, δ^t mod v^K is periodic in t and the e_j have
bounded denominators, so v(E(t)) ≥ 0 and the residue of E(t) mod p^k are periodic conditions. If v(δ) ≠ 0, then on the
direction t → +∞ (resp. −∞) the terms e_jδ^{jt} have valuations v(e_j) + j t v(δ), pairwise distinct for large |t|.
If some non-zero term has j·t·v(δ) → −∞, the one with the most negative slope dominates and v(E(t)) → −∞: only finitely
many t (effectively bounded) of that direction lie in 𝒯. Otherwise all non-constant terms tend to 0 v-adically and E(t)
is eventually ≡ e₀ mod v^K: the residue is eventually constant. Only the finitely many p dividing denominators of the
e_j or with δ a non-unit matter for integrality; for residues mod M also the primes of M. Combine by the Chinese
remainder theorem. PROVED.

## 4. Lemma C: growth of exponential graphs

Let E(t) = Σ_j e_j δ^{jt} be non-constant, δ not a root of unity, and suppose E(t) ∈ Z for infinitely many t → +∞ in 𝒯.
Since E is non-constant, some j ≠ 0 has e_j ≠ 0; δ^j is not a root of unity, so by the product formula (and Kronecker)
there is a place v with |δ^j|_v > 1, i.e. |δ|_v^j > 1. Among the j′ with e_{j′} ≠ 0 let j* maximise |δ|_v^{j′}; it is
unique because |δ|_v ≠ 1, and |δ|_v^{j*} ≥ |δ|_v^j > 1. Then |E(t)|_v ≥ ½|e_{j*}|_v·(|δ|_v^{j*})^t for t ≥ t₀, with t₀
effective. If v is finite, this contradicts |E(t)|_v ≤ 1 for integers E(t), so the direction t → +∞ contains only
finitely many points of 𝒯 (effectively bounded). If v is archimedean, |E(t)| = |E(t)|_v ≥ c·Λ^t with Λ = |δ|_v^{j*} > 1.
The direction t → −∞ is the same argument with δ replaced by δ⁻¹. Conclusion: on every infinite direction of 𝒯,
|E(t)| ≥ c·Λ^{|t|} for |t| ≥ t₀, with c > 0, Λ > 1, t₀ effective. PROVED.

## 5. Lemma D: intersections

Intersections with (Pt) are membership tests: for a family, solve φ(t) = point, a one-variable equation (polynomial;
or Laurent in η^t; or t determined by the affine coordinate). Intersections with (Per) are handled by Lemma B. For two
families Φ, Ψ:

1. **Algebraic–algebraic.** If C_Φ ≠ C_Ψ, they meet in finitely many points (resultant); test membership. If
   C_Φ = C_Ψ = C: both are (Poly) or both (Pell) (the number of places at infinity of C decides). Two proper polynomial
   parametrisations of C differ by an automorphism of A¹: s = αt + β; intersecting parameter sets under an affine map
   gives a parameter set. Two (Pell) parametrisations differ by an automorphism of G_m: η₂^s = κ·η₁^{±t}; since η₁, η₂ are
   units of the same real quadratic field, they are multiplicatively dependent and this is a linear condition on (t, s)
   (rank 1, Theorem D): a coset, hence a parameter set in t.
2. **Graph–algebraic.** Say Φ = {(E(t), at + b)} and Ψ on C = {F = 0}. Then G(t) := F(E(t), at + b) = Σ_j c_j(t)δ^{jt}
   with polynomial coefficients c_j. G is not identically zero: δ^t and t are algebraically independent as functions of
   t, so G ≡ 0 would force F(E(Y), aS + b) = 0 in Q̄[S, Y, Y⁻¹], and since E is non-constant, E(Y) takes infinitely many
   values, so F would vanish on infinitely many vertical lines, i.e. F = 0. Hence G has finitely many zeros, computable by
   the companion package's Proposition C′ (one unknown, rank-1 base, polynomial coefficients). Test membership in Ψ.
3. **Graphs at the same point.** Φ = {(E₁(s), a₁s + b₁)}, Ψ = {(E₂(t), a₂t + b₂)}. The second coordinates force
   t = (a₁s + b₁ − b₂)/a₂; restrict s to the progression where this is an integer, s = s₀ + a₂′k. Then E₁ = E₂ becomes a
   one-variable Laurent equation in k on the group generated by δ₁, δ₂ (rank ≤ 2): by Theorem D a finite union of points
   and progressions in k. Result: finitely many points and graph subfamilies.
4. **Crossed graphs.** Φ = {(E₁(s), a₁s + b₁)} (graph at β₁) and Ψ = {(a₂t + b₂, E₂(t))} (graph at β₂). A common point
   satisfies E₁(s) = a₂t + b₂ and a₁s + b₁ = E₂(t). If |s| ≥ s₀ on an infinite direction, Lemma C gives
   |a₂t + b₂| ≥ c₁Λ₁^{|s|}, so |t| ≥ (c₁Λ₁^{|s|} − |b₂|)/|a₂|, and then (if |t| ≥ t₀) |a₁s + b₁| ≥ c₂Λ₂^{|t|} ≥
   c₂Λ₂^{(c₁Λ₁^{|s|} − |b₂|)/|a₂|}: the left side is linear in |s| and the right side doubly exponential, so |s| is bounded
   effectively. If |t| < t₀ then |a₁s + b₁| = |E₂(t)| is bounded and so is s. Finitely many candidates; test. PROVED.

In every case the intersection is a computable finite union of elementary sets of the same kinds, with parameter sets
replaced by smaller parameter sets. Lemma D is PROVED.

## 6. Theorems

**Theorem 1 (CONDITIONAL on `EffectiveMordellSharp.lean`, AllDegrees.Siegel).** Every finite system of base equations,
links and split equations in fibre dimension 2 is decidable, and its set of index pairs (n₁, n₂) is computable as a
finite union of elementary sets.

*Proof.* By Lemma A each condition's solution set is a computable finite union of elementary sets. A conjunction is the
intersection; distribute over the unions and apply Lemma D repeatedly (the class is closed under intersection). An
elementary set is non-empty iff its parameter set is non-empty (or, for (Per), always). ∎

This proves the conjecture recorded in FixedBaseExponentialEquationsAndPellToriDecidability, and replaces its
Proposition G sketch by Lemma A (the plane model y = u + c/u is what makes the Lean Siegel statement, which is about
plane curves with integral coordinates, applicable to curves in A¹ × G_m with unit coordinate).

**Theorem 2 (unconditional).** (a) If every hyperbolic component met in Lemma A has genus ≤ 1, the effective inputs
there are Baker-type and Theorem 1 holds unconditionally. (b) If the system contains a link c·n_j = R₀(X_{n_i}(m_ij),
Y_{n_i}(m_ij)) (i ≠ j) with γ(m_ij) not a root of unity and R₀ non-constant in γ^{n_i}, the system is decidable
unconditionally, whatever the other conditions are.

*Proof of (b).* The link's solution set is a single graph {n_j = E(n_i), n_i ∈ 𝒯} (Lemma A(ii), Lemma B(iii)). Substitute
it into each other condition instead of decomposing that condition:
- a base equation gives P(t, E(t)) = 0 (or transposed): one unknown, rank-1 base, polynomial coefficients (Prop. C′);
- a link at β_j gives a Laurent equation in γ(m_ij)^t and polynomial in E(t), again one unknown of rank 1;
- a link at β_i reads R″(t, γ′^{E(t)}) = 0 with γ′ = γ(m_ji). If γ′ is a root of unity, E(t) mod w is eventually periodic
  (Lemma B) and the condition is polynomial in t on each class. Otherwise, for each t with R″(t, ·) ≢ 0, γ′^{E(t)} is a
  root of a polynomial whose coefficients are polynomials in t, so h(γ′^{E(t)}) ≤ C₁ log(|t| + 2) + C₂; but it equals
  |E(t)|·h(γ′) ≥ cΛ^{|t|}h(γ′) by Lemma C: t is bounded. The t with R″(t, ·) ≡ 0 are finitely many or all t;
- a split equation reads R(γ_a^{t}, γ_b^{E(t)}) = 0 (the index n_i = t enters through γ_a^t, n_j = E(t) through
  γ_b^{E(t)}); the same height argument (now h of the root ≤ C₁|t| + C₂) bounds t unless degenerate or γ_b is a root of
  unity, handled as before.
Each step yields a computable parameter set; intersect them. ∎

**Corollary 3 (CONDITIONAL, as Theorem 1).** In the notation of PellExponentialLinksOverPolynomialRings (Corollary C),
ν_exp ≥ 3. Combined with ν_exp ≤ 11 (Sun), 3 ≤ ν_exp ≤ 11.

## 7. Self-check

- Integer index range: Theorem B uses n_i ∈ Z (both signs); all parameter sets above are subsets of Z, with both
  directions treated. 
- Uniformity: everything is uniform in the input (β₁, β₂, the polynomials); all bounds are computed from the data.
- Effectivity from the Lean statement: AllDegrees.Siegel bounds the absolute log height of each coordinate of an
  S-integral point of an absolutely irreducible plane curve of type (g, n) with 2g + n > 2, over every number field and
  every finite S. Used over Q (base) and over the quadratic fields L_{m} (links). Nothing else is used.
- Weakest points: the finitely-many-bad-c argument in Lemma A(i) in degenerate configurations, and the use of
  Poulakis–Voskos for proper parametrisations; both are standard but not re-proved here.

## Sources

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (`EffectiveMordellSharp.lean`).
- J. Denef, The Diophantine problem for polynomial rings and fields of rational functions, Trans. AMS 242 (1978).
- D. Poulakis, E. Voskos, On the practical solution of genus zero Diophantine equations, J. Symbolic Comput. 30 (2000);
  Solving genus zero Diophantine equations with at most two infinite valuations, J. Symbolic Comput. 33 (2002).
- A. Baker, J. Coates, Integer points on curves of genus 1, Proc. Cambridge Philos. Soc. 67 (1970); J. Coates, An
  effective p-adic analogue of a theorem of Thue III (1970); K. Győry (S-unit equations).
- E. Bombieri, W. Gubler, Heights in Diophantine Geometry (2006), Thm 5.4.5.
- I. Niven, Irrational Numbers (1956) (rational values of cosine).
- Z.-W. Sun, Further results on Hilbert's tenth problem, Sci. China Math. 64 (2021).
