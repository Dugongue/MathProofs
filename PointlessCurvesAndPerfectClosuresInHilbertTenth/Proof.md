# Parameter-free H10 over pointless curves equals H10 of the perfect closure with parameters

Status: written proof, not independently audited.

Notation. p is a prime. U is a smooth, geometrically integral affine curve over F_p, A = F_p[U] its coordinate ring,
X the smooth projective model of U, g its genus. A^perf = ∪_n A^{1/p^n} is the perfect closure of A (inside a perfect
closure of the function field). H10_Z(R) is the set of finite systems of polynomial equations with integer coefficients
solvable in R. H10(R; P) is the same for coefficients from a subset P ⊂ R (given as elements of A^perf by formulas in
fixed generators). We fix generators x = (x_1, …, x_m) of A and integer polynomials G_U = (G_1, …, G_r) whose reductions
mod p generate the ideal of U ⊂ A^m (coefficients in F_p lift to integers, so this is possible).

## 1. Two elementary facts (any U)

**Lemma 1 (perfect closure is invisible without parameters).** H10_Z(A) = H10_Z(A^perf).

*Proof.* ⊆ is clear. If G(y) = 0 with y in A^{1/p^n}, raise to the p^n-th power: Frobenius is a ring endomorphism fixing
integer coefficients, so G(y^{p^n}) = 0 with y^{p^n} ∈ A. ∎

**Lemma 2 (reformulation).** G ∈ H10_Z(A) iff the F_p-variety V_G has an F_p-point or there is a non-constant F_p-morphism
U → V_G. If U(F_p) = ∅, then every F_p-morphism U → U is non-constant (constants of A are F_p, U geometrically
integral), so the solutions of G_U in A are exactly the pull-backs φ*(x), φ ∈ End_{F_p}(U). ∎

## 2. Main theorem (genus at least 2, no F_p-point)

**Theorem 3.** Assume U(F_p) = ∅ and g ≥ 2. Then

  H10(A^perf; A^perf) ≡_m H10_Z(A),

the right side parameter-free, the left side with arbitrary parameters from the perfect closure.

*Proof.* (≥) Integer systems are particular systems with parameters, and Lemma 1.

(≤) Step 1: endomorphisms. Let φ: U → U be an F_p-morphism. It is non-constant (Lemma 2) and extends to φ̄: X → X. A
non-constant map of smooth projective curves factors as φ̄ = β ∘ F^k with F the p-power Frobenius of X (an F_p-morphism,
since X is defined over F_p, and the identity on the underlying space) and β separable. By Riemann–Hurwitz,
2g − 2 ≥ deg β·(2g − 2), so deg β = 1 and β ∈ Aut(X). Since F^k is the identity on points, β(U) ⊆ U, hence
β(X ∖ U) ⊇ X ∖ U, so β(U) = U by finiteness. Thus End_{F_p}(U) = {β ∘ F^k : β ∈ Aut(U), k ≥ 0}, and pull-back gives
φ*(x) = β*(x)^{p^k}.

Step 2: A^perf-points of U. If x′ ∈ (A^perf)^m satisfies G_U, choose n with x′ ∈ (A^{1/p^n})^m. Then (x′)^{p^n} ∈ A^m
satisfies G_U, so (x′)^{p^n} = β*(x)^{p^k} by Step 1, hence x′ = β*(x)^{p^{k−n}} in A^perf (Frobenius is bijective on
A^perf). Conversely every β*(x)^{p^j}, j ∈ Z, is a solution.

Step 3: reduction. Every parameter from A^perf has the form a^{1/p^n} with a = h(x), h ∈ Z[x]; replace it by a new
unknown z with z^{p^n} = h(x). So a system with parameters is S(x, y) with S ∈ Z[x, y]. Map S to the parameter-free system
T_S(x′, y) := G_U(x′) ∧ S(x′, y). If S(x, y) = 0 has a solution y in A^perf, then (x′, y) = (x, y) solves T_S in A^perf,
so T_S ∈ H10_Z(A^perf) = H10_Z(A) (Lemma 1). Conversely, if T_S is solvable in A^perf, Step 2 gives
x′ = β*(x)^{p^j}. The ring automorphism β* of A extends to A^perf, and Frobenius F is an automorphism of A^perf; both fix
integer coefficients. Applying (β*)^{−1} ∘ F^{−j} to S(β*(x)^{p^j}, y) = 0 gives S(x, y″) = 0 with y″ in A^perf. ∎

**Corollary 4.** Under the hypotheses of Theorem 3, parameter-free H10 over A is undecidable iff H10 over the perfect ring
A^perf with parameters is undecidable. The same argument with the function field K = F_p(X) and X(F_p) = ∅ gives
H10(K^perf; K^perf) ≡_m H10_Z(K) (K-points of X are morphisms X → X).

*Proof of the field statement.* K-points of X are the F_p-morphisms X → X (curves: rational maps from a smooth curve to
a projective curve extend), all non-constant since X(F_p) = ∅; Step 1 applies verbatim with U = X; Steps 2–3 are the
same, with Lemma 1 for K. To use X inside H10 one writes X by affine charts; the existential sentence asks for a point
in one of finitely many charts. ∎

**Example 5.** p odd, N a non-square in F_p, X the smooth model of y² = N((x^p − x)² + 1). The right side is squarefree
of degree 2p (it is (x^p − x − i)(x^p − x + i) with i² = −1 in F_{p²}, each factor separable and the two coprime), so
g = p − 1 ≥ 2. For x ∈ F_p the right side is N, a non-square; the two points at infinity are conjugate over F_{p²}
because the leading coefficient N is a non-square. So X(F_p) = ∅, and Theorem 3 applies to the affine part
U: y² = N((x^p − x)² + 1) and Corollary 4 to K = F_p(X).

## 3. What this does and does not settle

- The parameter-free problem over a rigid pointless curve is not a new kind of problem: it is exactly H10 with
  parameters, but over the perfect closure. The usual undecidability proofs over F_q[t], F_q(t) and their finite
  extensions (Pheidas, Videla, Shlapentokh, Eisenträger, Eisenträger–Shlapentokh, Daans) use p-th power predicates that
  collapse in a perfect ring, so they do not apply directly.
- Known input on the perfect side: Eisenträger proved that integrality at a prime is Diophantine over the perfect closure
  of a global field of characteristic p > 2 (arXiv math/0310224, used as cited); the abstract describes this as one of
  the two steps needed for undecidability. We did not find a proof of undecidability of H10 with parameters over
  K^perf or A^perf.
- Genus 0 and 1, or pointless U whose compactification has F_p-points: End(U) can be larger (translations, isogenies,
  other maps P^1 → P^1 preserving U), and Theorem 3 does not apply as stated.

Status: Theorem 3, Corollary 4, Example 5 PROVED. Decidability of H10_Z(A) for pointless U: OPEN, now equivalent (g ≥ 2)
to H10 of the perfect closure with parameters.
