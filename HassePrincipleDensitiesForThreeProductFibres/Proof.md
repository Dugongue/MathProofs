# Hasse principle densities for the quadric fibres of three-product systems: proofs

Informal written proof, not independently audited. Date 2026-12-07. No computation is used.

GRH labels. **[D-GRH]**: uses GRH for Dirichlet L-functions, Lean-verified (L. Alpöge with Claude, Nov 2026), not
human-checked. **[ERH]**: conditional on the announced statement ExtendedRiemannHypothesis (L. Alpöge and coauthor,
Dec 2026, statement released without proof). [ERH] is not used anywhere in this note.

Cited packages (same repository): [Free] FreeThreeProductSystemsDecidable, [Ter] ThreeProductTernaryFibresDecidable,
[Real] ThreeProductTernaryRealPlace, [RQ] ThreeProductTernaryRealQuadraticCase, [SB] ThreeProductSearchBoundsAndGRH.

## 0. Setting

The ternary stratum of H_3 (notation of [Ter] §0):

 (E1) γpq = f(x) = L(x) + c₁, (E2) Q₃(x) = αp + βq + c, (p, q, x) ∈ Ω (a coset of a full lattice in Q⁵),

Q₃ a nondegenerate indefinite isotropic ternary form of discriminant d, α ≠ 0. The fibre over q ∉ E is

 X_q : Q₃(x − x₀(q)) = κ(q), q²κ(q) = h(q) = βq³ + cq² + (αc₁/γ)q + K,

E = {0} ∪ {roots of h} (finite since h ≢ 0, which we assume), x₀(q) with denominators q and D-units.
We assume L ≠ 0. (If L = 0 then γpq = c₁ with p, q in lattice cosets, so q takes finitely many values and each is an
H_2 instance by [Free] Lemma A.)

D is the integer of [Ter] §1, enlarged so that: every prime where Ω_ℓ ≠ Z_ℓ⁵, every prime in a numerator or
denominator of a nonzero coefficient of (E1), (E2), L, h, of d, of h₁(0), and of the numerators and denominators of the
elements of E, divides D. Write h = q^j h₁, h₁(0) ≠ 0.

The q-coordinates of Ω form a coset Λ = q* + λZ (λ ∈ Q_{>0}). For ℓ | D let U_ℓ ⊆ Q_ℓ ∖ E be the set of [Ter] §2
(q-values over which X_q has a Q_ℓ-point in Ω_ℓ-position). Counting functions, for X → ∞:

- N_loc(X) = #{q ∈ Λ ∖ E : |q| ≤ X, X_q has an admissible point at every place},
- N_sol(X) = #{q ∈ Λ ∖ E : |q| ≤ X, X_q has a global admissible point (a solution of the instance with this q)},
- N_obs(X) = N_loc(X) − N_sol(X).

## 1. Local solubility at good primes holds for every fibre

**Lemma 1.1.** Let q ∈ Λ ∖ E and ℓ ∤ D a prime. Then X_q has a point x ∈ Z_ℓ³ with p = f(x)/(γq) ∈ Z_ℓ.
Moreover X_q(R) ≠ ∅. **PROVED.**

*Proof.* [Ter] Lemma 1 proves this for q = gP; we remove that restriction. Note q ∈ Z_ℓ since ℓ ∤ D.

Case ℓ ∤ q. Then x₀(q) ∈ Z_ℓ³ and κ(q) = h(q)/q² ∈ Z_ℓ. Q₃ is unimodular at ℓ, so its reduction is a nondegenerate
ternary form over F_ℓ, which has a zero y ≠ 0 of Q₃ − κ̄ with nonzero gradient (if κ̄ ≠ 0 the conic Q₃ = κ̄ has
ℓ ± 1 or ℓ points, all smooth; if κ̄ = 0 take a nonzero isotropic vector, a smooth point of the cone). Hensel lifts it
to y ∈ Z_ℓ³ with Q₃(y) = κ; x = y + x₀ is ℓ-integral, and p = f(x)/(γq) is ℓ-integral since γ, q are ℓ-units.

Case ℓ | q, any valuation v_ℓ(q) ≥ 1. Consider Φ(x) := γq·(Q₃(x) − βq − c) − α(L(x) + c₁) ∈ Z_ℓ[x]. Its zeros
with q ≠ 0 are exactly the points of X_q written in the x-coordinates (multiply the fibre equation
Q₃(x) − α f(x)/(γq) − βq − c = 0 by γq). Modulo ℓ, Φ ≡ −α(L(x) + c₁), an affine function whose linear part is
nonzero (α is an ℓ-unit, and L ≠ 0 has a coefficient that is a D-unit). Take a zero x̄ mod ℓ; ∂Φ/∂x_i ≡ −αL_i is a
unit for some i, so Hensel lifts x̄ to x ∈ Z_ℓ³ with Φ(x) = 0. Then α·p = α f(x)/(γq) = Q₃(x) − βq − c ∈ Z_ℓ, and α is a
unit, so p ∈ Z_ℓ.

At ℓ ∤ D the coset condition is "all coordinates in Z_ℓ" (choice of D), so these points are admissible.
Real points: Q₃ is indefinite and κ(q) ≠ 0 (q ∉ E). □

**Corollary 1.2.** For q ∈ Λ ∖ E, X_q is locally soluble (in admissible position) everywhere iff q ∈ U_ℓ for every
ℓ | D. Hence N_loc(X) = #{q ∈ Λ, |q| ≤ X, q ∈ ∩_{ℓ|D} U_ℓ} − O(1). □

**Lemma 1.3 (local density).** N_loc(X) = c_loc · 2X + O(1), where c_loc := λ^{-1}·∏_{ℓ|D} μ_ℓ(U_ℓ ∩ Λ̄_ℓ)/μ_ℓ(Λ̄_ℓ)
(μ_ℓ Haar measure, Λ̄_ℓ the ℓ-adic closure of Λ), and c_loc > 0 iff every U_ℓ ∩ Λ̄_ℓ ≠ ∅. c_loc is computable.
**PROVED.**

*Proof.* U_ℓ is open ([Free] Lemma B) and definable in the language of valued fields (an existential formula over
Q_ℓ). A definable subset of Q_ℓ differs from a finite union of balls by a finite set (Macintyre's quantifier
elimination; one-variable definable sets are finite Boolean combinations of balls and sets {P(q) ∈ λ'·Q_ℓ^{×n}},
which are finite unions of balls up to the finitely many zeros of P). So ∩ U_ℓ ∩ Λ is, up to finitely many points, a
finite union of residue classes of Λ modulo some M, and the count follows. The measure is computable (Denef: such
p-adic volumes are effectively computable rationals). □

## 2. The moving case: obstructions live on a thin set

Assume h₁ is not a constant times the square of a polynomial (the case decided in [Ter]). Write h₁ = c'·w²·u with
u ∈ Z[q] squarefree, nonconstant, coprime to w; k := deg u ≥ 1.

**Proposition 2.1.** Let q ∈ Λ ∖ E be integral, X_q locally soluble everywhere. If some prime r ∤ D has v_r(h₁(q))
odd, X_q has a global admissible point. Consequently every q counted by N_obs satisfies

 h₁(q) = u₀ · t² with t ∈ Z and u₀ ∈ 𝒰_D := {±∏_{ℓ∈T} ℓ : T ⊆ primes of D} (|𝒰_D| = 2^{ω(D)+1}).

**PROVED, given Colliot-Thélène–Xu** (as in [Ter]).

*Proof.* r ∤ q: a common prime of q and h₁(q) divides h₁(0), hence D. So v_r(h(q)) = v_r(h₁(q)) is odd and r ∤ Dq;
[Ter] Lemma 2 says the Brauer generator takes both local values on admissible r-adic points. Fix admissible local
points elsewhere (they exist by Lemma 1.1 and local solubility at D), choose the r-adic point to make the invariant
sum 0, and apply strong approximation with Brauer–Manin obstruction (Colliot-Thélène–Xu) exactly as in [Ter] §2.
(If −dh(q) is a square there is no Brauer condition at all.) For the consequence: if no prime outside D has odd
valuation in h₁(q), then h₁(q) = ±(D-unit)·(square of a rational) and, absorbing squares of D-primes,
h₁(q) = u₀t² with u₀ ∈ 𝒰_D and t rational with t² ∈ Z, so t ∈ Z. (For q ∈ Λ non-integral, rescale q by the
denominator of λ, which is a D-unit; we suppress this.) □

**Theorem 2.2 (thin exceptional set).** In the moving case:

(a) N_obs(X) ≤ C(k, ε) · 2^{ω(D)+1} · (H_u X)^{1/2+ε} for every ε > 0, where H_u bounds the coefficients of c'u
 and C(k, ε) is the Bombieri–Pila constant. **PROVED** (unconditional).

(b) If k ≥ 3 the set of q counted by N_obs is finite, with an effectively computable height bound. **PROVED**
 (unconditional; Baker's effective bound for integral points on hyperelliptic curves).

(c) If k = 2 then N_obs(X) ≪ (log X)^{ω(D)+1}. If k = 1 the bound √X of (a) is attained in order of magnitude
 by the set of (a) (not necessarily by N_obs). **PROVED** for the upper bounds.

(d) Hence N_sol(X) = N_loc(X) − O(X^{1/2+ε}) = c_loc · 2X + o(X): the Hasse principle holds for a density-one set of
 fibres, with a power saving. **PROVED.**

*Proof.* By Proposition 2.1, q counted by N_obs gives (q, s) ∈ Z² on one of the curves C_{u₀}: u₀ s² = c'u(q).
Indeed h₁(q) = u₀t² and h₁ = c'w²u give u₀s² = c'u(q) with s = t/w(q) rational (w(q) ≠ 0 as q ∉ E); scaling so that
c'u has integer coefficients, u₀s² is an integer and u₀ is squarefree, so the denominator of s is 1. Each C_{u₀} is absolutely irreducible (u squarefree,
nonconstant), of degree max(2, k), and its integral points with |q| ≤ X lie in a box of side N ≤ max(X, (H_uX^k)^{1/2}).
(a) Bombieri–Pila: at most C(d, ε)N^{1/d+ε} integral points, d = max(2, k). If k ≥ 2, N^{1/k+ε} ≤ H_u^{1/(2k)+ε}X^{1/2+kε};
if k = 1, N ≤ H_uX and N^{1/2+ε} ≤ (H_uX)^{1/2+ε}. Rename ε. Sum over the 2^{ω(D)+1} values of u₀.
(b) For k ≥ 3, C_{u₀} has genus ≥ 1, and Baker (1969) gives an effective bound on its integral points; finitely many u₀.
(c) k = 2: u₀s² = c'u(q) is a conic; completing the square gives a binary quadratic equation, whose integral points
with |q| ≤ X are O(log X) per class (Pell orbits) or finitely many (definite case); here u₀ ranges over a fixed finite
set, so in fact O(log X). (The exponent ω(D) + 1 above is a safe bound if one prefers to allow s ∈ Z[1/D].) k = 1:
c'u(q) = u₀s² has ≍ √X solutions when solvable.
(d) Combine with Lemma 1.3. □

**Corollary 2.3 (first solvable fibre without a Dirichlet prime).** Suppose c_loc > 0 and let M be the modulus of
Lemma 1.3 (one residue class b + MZ of Λ lies in ∩U_ℓ). Then there is a solvable fibre q ≡ b (mod M) with

 |q| ≪_ε M^{2+ε} · 2^{(2+ε)ω(D)} · H_u^{1+ε} (any moving instance), |q| ≤ M·(|E| + B₀ + 2) (k ≥ 3),

with B₀ the (finite, effective) number of exceptional q of Theorem 2.2(b). **PROVED, unconditional.**

*Proof.* The class contains ≥ 2X/M − 1 elements of [−X, X]; at most |E| lie in E and at most the bound of Theorem
2.2 are obstructed. Solve 2X/M − 1 − |E| > C·2^{ω(D)+1}(H_uX)^{1/2+ε}. □

**Remark 2.4 (comparison).** [Ter] and [SB] reach a solvable fibre as q = gP with P a Dirichlet prime modulo M·r²
(r the Schur prime). Unconditionally (Linnik–Xylouris) P ≪ (Mr²)^5; under [D-GRH], P ≤ (φ(Mr²) log(Mr²))². Corollary
2.3 has the [D-GRH] exponent 2 in M without any hypothesis, needs no auxiliary prime r, and in the generic case
(αβ ≠ 0, Q₃^∨(L) ≠ 0, h a squarefree cubic, k = 3) is linear in M. It does not change the overall witness bound of
[SB], which is dominated by small solutions of the ternary quadric (Dietmann).

## 3. The constant splitting field cases

Now h = q^j ρ w(q)².

**3.1 Real-place cases** (j odd; or j even and −dρ < 0). [Real] chooses the sign of q so that the splitting field is
imaginary and the real place takes both values of the Brauer class. On that half-line every locally soluble fibre is
solvable (same proof as [Real], with Lemma 1.1 replacing the choice q = gP). So N_sol^{±}(X) = N_loc^{±}(X) − O(1) on
the selected half-line, c_loc^{±}X + o(X). **PROVED, given Colliot-Thélène–Xu.** The other half-line is not classified
here (OPEN).

**3.2 Shape h = ρ(q − a)², δ := −dρ > 0 not a square, F := Q(√δ).** Enlarge D by the primes of a.
By [RQ] Lemma 1.1, if an inert prime ℓ ∉ D of F, ℓ ∤ q, divides the numerator of q − a, the class takes both values
at ℓ; since a common prime of q and q − a divides a, the condition is just: num(q − a) has an inert prime factor
outside D. Hence

 N_obs(X) ≤ S_δ(X) := #{|n| ≤ X' : every prime factor of n outside D is split or ramified in F}, X' ≍ X.

**Proposition 3.2.1.**
(a) For fixed δ, S_δ(X) ≍_δ X/√(log X) (Landau–Selberg–Delange). So N_sol(X) = c_loc·2X + O_δ(X/√log X).
 **KNOWN** (Landau) applied; **PROVED** combination.
(b) [D-GRH], uniformly in the instance: for X ≥ (log δ)^{10},
 S_δ(X) ≪ X · (log log δ / log X)^{1/2} · log log(3D),
 with an effective absolute constant. **KNOWN-IMPLICATION** ([D-GRH] for the single quadratic character χ_δ, plus the
 Selberg upper-bound sieve); the uniform statement for the project's family is new as stated.
(c) Unconditionally the same bound holds, effectively, only for log X ≫ (log δ)² (prime ideal theorem for F with the
 classical zero-free region; a possible exceptional zero only increases the proportion of inert primes and so does
 not hurt the upper bound). **KNOWN-IMPLICATION.**

*Proof.* (b) Selberg's sieve (dimension 1/2) removing the inert primes p ∉ D with p ≤ z = X^{1/2} gives
S_δ(X) ≪ X·∏_{p≤z, inert, p∉D}(1 − 1/p). Under GRH for L(s, χ_δ) (Dirichlet; covered by [D-GRH]):
Σ_{p≤y} χ_δ(p) log p ≪ √y·log²(δy), so by partial summation |Σ_{z₀<p≤z} χ_δ(p)/p| ≪ log²(δz₀)/√z₀ = O(1) for
z₀ = (log δ)^5. For p ∤ δ, 1_{inert}(p) = (1 − χ_δ(p))/2, so
Σ_{z₀<p≤z, p∤δ, inert} 1/p ≥ ½(log log z − log log z₀) − O(1). The ramified primes divide D and are already excluded;
removing the remaining primes of D costs a factor ∏_{p|D}(1 − 1/p)^{-1} ≪ log log 3D. Exponentiating,
∏_{p≤z, inert, p∉D}(1 − 1/p) ≪ (log z₀/log z)^{1/2}·log log 3D = (5 log log δ/log z)^{1/2}·log log 3D. (c) As in (b), with the effective unconditional prime ideal theorem for F
valid for log y ≫ (log δ)². □

**Corollary 3.2.2 (first solvable fibre, shape (ii)).** Let ℓ₀ be the least prime inert in F with ℓ₀ ∤ D. Choose q in
the local class b mod M and q ≡ a mod ℓ₀ (CRT; ℓ₀ ∤ M). Then ℓ₀ | q − a, ℓ₀ ∤ q, so the fibre is solvable; there is one
with |q| ≤ M ℓ₀ (|E| + 2). Under [D-GRH], ℓ₀ ≤ 2 log²(δ·rad D) (Bach, applied to the Dirichlet character χ_δ times
the principal character mod rad D); unconditionally ℓ₀ ≪ (δ rad D)^{1/(4√e)+ε} (Burgess–Vinogradov).
**PROVED** (unconditional form) and **KNOWN-IMPLICATION** ([D-GRH] form). No Dirichlet prime fibre is needed;
[D-GRH] improves the exponent of M from about 1.15 to 1 + o(1) (since δ | D up to squares and D ≤ M).

**3.3 Shapes h = ρ and h = ρq² (δ > 0).** By [RQ] Lemma 2.1 every place outside D contributes invariant 0 for every
q ∉ E and every admissible point. For ℓ | D let I_ℓ(q) ⊆ {0, ½} be the set of invariants of the Brauer generator on
admissible ℓ-adic points of X_q. Then X_q (q ∈ Λ ∖ E) is solvable iff q ∈ ∩U_ℓ and 0 ∈ Σ_{ℓ|D} I_ℓ(q)
(Colliot-Thélène–Xu, Lemma 1.1 off D). Each I_ℓ(q) is definable in q over Q_ℓ (Hilbert symbols are definable), so

 N_sol(X) = c_sol · 2X + o(X), c_sol computable, 0 ≤ c_sol ≤ c_loc,

and c_sol = 0 < c_loc occurs ([RQ] example: x₂ = pq, x₃² + x₁x₂ = p + 2, p ≡ 3 mod 8). **PROVED, given
Colliot-Thélène–Xu.** Here the failures have positive density, and they are not thin: this is the only regime of the
stratum where the Hasse principle fails for a positive proportion of fibres.

## 4. The free stratum (|S| = 2, α ≠ 0)

[Free] §2: γ = 1, (E1) pq = L(x) + c₁, (E2) Q̄(x) = αp + βq + c with Q̄ = σx₁x₂ − τx₃x₄ of rank 4, fibring over q.

**Proposition 4.1.** If α ≠ 0 and L ≠ 0, every q ∈ Λ ∖ E with q ∈ ∩_{ℓ|D}U_ℓ is a solvable fibre. Hence
N_sol(X) = N_loc(X) = c_loc·2X + o(X), and a solvable fibre exists with |q| ≤ M(|E| + 2), with no prime and no
hypothesis. **PROVED, given Colliot-Thélène–Xu for n ≥ 4 ([Free] Q2).**

*Proof.* Lemma 1.1 verbatim (quaternary unimodular split form at ℓ ∤ Dq; elimination Φ = q(Q̄ − βq − c) − α(L + c₁)
at ℓ | q, any valuation). X_q(Q) ≠ ∅ and X_q(R) ≠ ∅ (hyperbolic plane), and for rank 4 there is no Brauer–Manin
condition ([Free] Q2). □

The other configurations of [Free] (|S| = 3, other fibre parameters, α = 0 with Φ^fix) were not re-checked; the
same replacement applies wherever the (F2) verification of [Free] works for every valuation of the fibre parameter.

## 5. Where GRH enters (and where it cannot)

**Proposition 5.1.** In the quadric-fibre strata above, every Galois input is a quadratic field (the splitting fields
E_q = Q(√(−dh(q))) and F = Q(√δ)). Hence every GRH-type refinement of the counting statements needs only GRH for
quadratic Dirichlet characters, covered by [D-GRH]; [ERH] is never needed. [D-GRH] changes no density, no exponent of
X in Theorem 2.2, and no decidability status; it only (i) makes the threshold of Proposition 3.2.1 polylogarithmic in δ
instead of exp((log δ)²), and (ii) makes the steering prime of Corollary 3.2.2 polylogarithmic. **PROVED** (inspection
of §§1–4).

**Remark 5.2 (prior art).** For a fixed ternary form and varying n, integers locally but not globally represented
lie in finitely many square classes (spinor exceptions; Schulze-Pillot, Earnest–Hsia), hence O(√X) of them:
Theorem 2.2 is the fibre-family analogue, with the square-class condition transported along κ(q) = h(q)/q².
Counting integral Brauer–Manin failures over all coefficients of ax² + by² + cz² = n: Mitankin (arXiv:1604.08510),
Santens (arXiv:2010.11763). Serre's and Loughran–Smeets' counts of locally soluble fibres concern families with
non-split fibres over codimension-one points; here every fibre over q ∉ E is locally soluble off D (Lemma 1.1), so the
Loughran–Smeets exponent Δ is 0 and the local count is a positive proportion.

## 6. Weakest steps

1. Colliot-Thélène–Xu and the Brauer generator, quoted as in [Ter], [Real], [RQ].
2. Lemma 1.3: the "definable ⇒ finite union of balls up to finite set" step for U_ℓ (standard model theory of Q_ℓ, not
 re-derived), and computability of c_loc, c_sol.
3. Theorem 2.2(c), k = 2: the count of integral points on the conics is stated, not written in coordinates.
4. Proposition 3.2.1(b): the constant tracking for ramified primes (absorbed into D).
5. §3.1 relies on [Real]'s sign selection; the opposite half-line is not classified.
