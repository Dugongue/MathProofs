# Generic hyperbolic equations under the announced height statements: proofs

"Announced" refers to the Lean statements of L. Alpöge and coauthor (December 2026), released without proofs.

## 0. The announced statements, read literally (BombieriLangHeights.lean)

Notation: a polynomial is g-bounded if its total degree is ≤ g and the sum of the absolute values of its coefficients
is ≤ 2^g. `IsForm g a P` (P in variables θ, y_0..y_M): P is homogeneous of degree a in y (θ has weight 0) and g-bounded.
`value θ y P` evaluates P at (θ, y). `Exceptional g ![θ]`: θ is a root of a nonzero g-bounded integer polynomial in one
variable.

**`ProjectiveHeights.HyperbolicWith G`, G(g) = ack(21, g + 6).** For all g, M, every set E of forms with M ≤ g and every
P ∈ E of the form `IsForm g a P`, every number field F with an embedding σ : F → C, and every θ ∈ F with
`Exceptional g ![θ]`: for every y ∈ F^{M+1}, y ≠ 0, with value θ y P = 0 for all P ∈ E, if

- `NoEntireCurve (zerosAt (σ θ) E)`: every holomorphic f : C → C^{M+1} with values in the cone {z ≠ 0 : P(σθ, z) = 0}
  satisfies f(z)_i f(w)_j = f(z)_j f(w)_i for all z, w, i, j,

  (or a variant with an exceptional form h), then logHeight y ≤ G(g + [F:Q])(1 + log|disc F|).

**`LogarithmicHeights.HyperbolicWith G`, G(g) = ack(21, g + 5).** For forms E_i (equations), B_j (boundary, all of
degree e) and h, with M + r ≤ g, `IsForm g a_i E_i`, `IsForm g e B_j`, `IsForm t a' h`; for every number field F,
σ : F → C and θ ∈ O_F with `Exceptional g ![θ]`: if `HyperbolicModulo (cone (σθ) E B) {x : h(σθ, x) = 0}`, then every
y ∈ cone(θ) E B (y ≠ 0, all E_i(y) = 0, some B_j(y) ≠ 0) with h(θ, y) ≠ 0 satisfies

    logHeight y ≤ G(g)·boundary(y) + G(g + [F:Q])(1 + log|disc F|),

where boundary(y) = Σ log N𝔭 over primes 𝔭 at which, for every j, B_j(y) is more 𝔭-divisible than y_b^e for some b.

`HyperbolicModulo S Δ`: for p, q ∈ S, if for every ε > 0 there is a chain from p to q of length < ε, then q = c·p for some
c ∈ C, or p, q ∈ Δ. A chain is built from holomorphic discs X : D → S, each step adding log((1 + |a|)/(1 − |a|)) (the
Kobayashi length from X(0) to X(a)), with free rescaling by nonzero constants.

## 1. From hyperbolicity to the Lean hypotheses (PROVED)

**Lemma 1.1.** Let Y ⊂ P^M_C be closed, with affine cone Ŷ ∖ {0} ⊂ C^{M+1} ∖ {0}. If Y is Brody hyperbolic, then
`NoEntireCurve (Ŷ ∖ {0})` holds.

*Proof.* Let f : C → Ŷ ∖ {0} be holomorphic. Then π∘f : C → Y ⊂ P^M is holomorphic, hence constant by Brody
hyperbolicity. So f(z) and f(w) are proportional, which is exactly f(z)_i f(w)_j = f(z)_j f(w)_i. ∎

**Lemma 1.2.** Let Y ⊂ P^M be closed and D = Y ∩ {B = 0}. If Y ∖ D is Kobayashi hyperbolic, then
`HyperbolicModulo (cone E B) ∅` holds, taking h = 1 (the constant form of degree 0, so Δ = {1 = 0} = ∅).

*Proof.* Let S be the cone over Y ∖ D, minus 0. A holomorphic disc X : D → S projects to a holomorphic disc π∘X in Y ∖ D,
and rescaling does not change the projection. So a chain from p to q of length L projects to a chain of Kobayashi discs
from [p] to [q] in Y ∖ D of the same length. Hence d_{Y∖D}([p], [q]) ≤ L. If L can be taken arbitrarily small, then
d_{Y∖D}([p], [q]) = 0, so [p] = [q] by hyperbolicity, i.e. q = c·p. ∎

**Lemma 1.3.** θ = 0 satisfies `Exceptional g ![0]` for every g ≥ 1 (the polynomial X is 1-bounded and vanishes at 0).

## 2. Hyperbolic hypersurfaces (Result 1)

**Theorem 2.1 (CONDITIONAL on `ProjectiveHeights.Hyperbolic`).** Let P ∈ Z[x_1..x_N] have degree d, homogenisation
P^h(y_0..y_N), and V̄ = {P^h = 0} ⊂ P^N. Suppose V̄_C is Kobayashi hyperbolic. Put g = max(N, d, ⌈log₂ ‖P‖₁⌉), where ‖P‖₁ is
the sum of the absolute values of the coefficients. Then every y ∈ V̄(F) satisfies
logHeight y ≤ ack(21, g + [F:Q] + 6)(1 + log|disc F|).

*Proof.* Take M = N and E = {P^h}. P^h is `IsForm g d`. θ = 0 (Lemma 1.3). NoEntireCurve holds by Lemma 1.1, since compact
Kobayashi hyperbolic equals Brody hyperbolic (Brody). Apply `ProjectiveHeights.Hyperbolic`. ∎

**Corollary 2.2.** Under the same hypothesis, V(F) is finite and computable for every number field F (enumerate the
points of bounded height: Northcott, effective), and so are V(O_{F,S}), V(Z), V(N). The algorithm needs no rank oracle
and no exceptional set.

## 3. Generic decidability (Result 2)

**Theorem (Demailly, effective form of Brotbek's theorem; Takagi lectures, Theorem 0.19).** Let Z be a projective manifold
of dimension n + 1 and A very ample. For a general σ ∈ H^0(Z, A^d) with d ≥ d_n = ⌊(en)^{2n+2}/3⌋, the hypersurface
X = σ^{−1}(0) is Kobayashi hyperbolic (in fact algebraically jet hyperbolic). "General" means a dense Zariski-open set:
the proof shows that ampleness of a twisted jet line bundle, an open condition, holds on a dense open set.

With Z = P^N (n = N − 1), polynomials of degree exactly d in N unknowns correspond bijectively to their homogenisations.
So there is a dense Zariski-open U_{N,d} ⊂ C^{coeff} such that V̄_P is hyperbolic for P ∈ U_{N,d} whenever
d ≥ D_N := ⌊(e(N−1))^{2N}/3⌋.

**Theorem 3.1 (CONDITIONAL on `ProjectiveHeights.Hyperbolic`).** For N ≥ 3 and d ≥ D_N, the algorithm A_{N,d} ("compute
the bound of 2.1, enumerate points of V(F) up to it") decides V(R) ≠ ∅ correctly for all P ∈ U_{N,d} ∩ Z^{coeff} and all
R ∈ {Z, N, Q, O_{F,S}, F}. The integer coefficient vectors with entries in [−H, H] outside U_{N,d} number
O(H^{c−1}), where c is the number of coefficients.

*Proof.* Correctness: Corollary 2.2. Counting: the complement of U_{N,d} is a proper closed subset of C^c. The Zariski
closure over Q of its rational points is a proper Q-closed set, contained in a hypersurface; its integer points in the
box are O(H^{c−1}). Z^c is Zariski dense, so U_{N,d} contains integer points. ∎

Numbers: D_3 = ⌊(2e)^6/3⌋ ≈ 8.6·10³, D_4 = ⌊(3e)^8/3⌋ ≈ 6.5·10⁶.

## 4. Complements and cyclic covers (Results 3, 4)

**Theorem (Brotbek–Deng, GAFA 2019, Main Theorem).** Let Y be a smooth projective variety of dimension n ≥ 2 and A very
ample. For a general smooth D ∈ |A^d| with d ≥ (n+2)^{n+3}(n+1)^{n+3}: (i) Y ∖ D is hyperbolically embedded in Y, in
particular Kobayashi hyperbolic; (iv) the cyclic cover of Y obtained by taking the d-th root along D is Kobayashi
hyperbolic.

**Theorem 4.1 (CONDITIONAL on `LogarithmicHeights.Hyperbolic`).** Let n ≥ 2, d ≥ (n+2)^{n+3}(n+1)^{n+3}, and F ∈ Z[x_0..x_n]
a form of degree d with {F = 0} general in the sense above. With g = max(n + 1, d, ⌈log₂ ‖F‖₁⌉), every primitive
x ∈ Z^{n+1} with F(x) ≠ 0 satisfies

    log max_i |x_i| ≤ ack(21, g + 5)·Σ_{p | F(x)} log p + ack(21, g + 6).

Over a number field F_0 the same holds with the general bound (boundary count, [F_0:Q], disc F_0).

*Proof.* M = n, no equations (s = 0), boundary B = (F), e = d, h = 1, θ = 0. HyperbolicModulo holds by Lemma 1.2 applied
to Y = P^n, using Brotbek–Deng (i). For primitive x, min_b v_p(x_b) = 0, so p contributes to boundary(x) iff p | F(x). Over
Q, [F:Q] = 1 and disc = 1. For primitive x, logHeight x = log max|x_i|. ∎

**Corollary 4.2.**
- (a) For every m ≠ 0, F(x) = m has finitely many integer solutions, all computable. Write x = c·x′ with x′ primitive;
  then c^d | m, and F(x′) = m/c^d has boundary ≤ log rad(m).
- (b) For every finite S, F(x) ∈ ±⟨S⟩ with x primitive has finitely many computable solutions.
- (c) The value set F(Z^{n+1}) is decidable (0 = F(0)).

Thue's theorem is n = 1, where it is unconditional (Thue; effective by Baker). For n ≥ 2 and a single general
component, finiteness is not known unconditionally.

**Theorem 4.3 (CONDITIONAL on `ProjectiveHeights.Hyperbolic`).** Same n, d, F. The hypersurface X = {w^d = F(x_0..x_n)} ⊂
P^{n+1} is the cyclic cover of (iv), hence hyperbolic. By Theorem 2.1 (with M = n + 1 and E = {w^d − F}), X(F_0) is finite
and computable for every number field F_0. Dehomogenising at x_0: all rational solutions of y^d = f(x_1, …, x_n), with
f = F(1, x_1, …, x_n) of degree d, are computable. ∎

## 5. Systems (Result 5)

Debarre's conjecture, proved by Brotbek–Darondeau and by Xie (Invent. Math. 2018): a general complete intersection
X ⊂ P^N of c hypersurfaces of sufficiently large degrees, with c ≥ N/2, has ample cotangent bundle. Ampleness is a Zariski
open condition. Ample cotangent bundle implies Kobayashi hyperbolicity. Theorem 2.1 with E = the c homogenised
equations then gives: generic systems of c equations in N unknowns with 2c ≥ N and degrees above the explicit bound of
Xie have finitely many, computable solutions over every number field. CONDITIONAL on `ProjectiveHeights.Hyperbolic`.
The degree bound is taken from those papers and not restated here.

## 6. The map of shapes (Result 6)

Write UL(N, d) for the undecidability locus of H10(Z) at shape (N unknowns, degree ≤ d): the smallest Zariski-closed set
of coefficient vectors off which solvability is decidable (repository package GenericDecidabilityAtFixedShape).

| shape | UL(N, d) | source |
|---|---|---|
| d ≤ 2 | empty | Siegel; Grunewald–Segal (KNOWN) |
| N ≤ 2 | empty | effective Siegel (CONDITIONAL on the announced abc or Mordell statements; repository) |
| N = 3, d ≥ 4 | proper | `LogarithmicHeights.Special` (repository, ThreeUnknownEquationsDecidableOutsideDegreeThree) |
| N > (d−1)2^d | proper | inhomogeneous Birch (unconditional; repository) |
| d ≥ D_N | proper | this package, CONDITIONAL on `ProjectiveHeights.Hyperbolic` |
| N = 3, d = 3; 4 ≤ N ≤ (d−1)2^d with 3 ≤ d < D_N | unknown | open band |

For n + 1 ≤ d the announced `Special` gives dimension drop but not generic decidability, because the exceptional
surfaces are not controlled on a Zariski-open set (companion package IntegralPointsInManyUnknownsUnderAnnouncedLangVojta).
Kobayashi's conjecture in the expected optimal degree 2N − 1 would shrink the open band to d < 2N − 1.

## 7. Consistency (Result 7)

- Sun's universal equation in 11 unknowns and Jones's degree-4 equation in 58 unknowns: their fibres over the parameter
  form a family A of polynomials of fixed shape. By Theorem 3.1, A ∩ U_{N,d} has decidable solvability. So the
  undecidable part lives in the proper closed complement, which contains a whole infinite sub-family. No contradiction:
  universal families are thin (they lie in linear subspaces of the coefficient space). For Jones's shape d = 4 < D_58 the
  theorem is silent anyway.
- The height bound grows with log|disc F|: consistent with hyperbolic varieties having points of bounded degree with
  heights growing with the discriminant.
- No announced statement is used beyond its literal hypotheses. Lemmas 1.1–1.2 establish those hypotheses from
  hyperbolicity in the direction needed.

## 8. Self-check

- Quantifiers: `HyperbolicWith` quantifies over all F and σ. We need the Lean hypothesis for σ(θ) = 0, i.e. hyperbolicity
  of the fixed complex variety V̄_C. That is independent of F and σ.
- Effectivity: the bound is explicit in g, [F:Q] and disc F. Enumeration of bounded-height points over F is effective.
- Integral versus rational: Theorems 2.1 and 4.3 give all rational points. Theorem 4.1 gives integral points of the
  complement only, which is all its hypothesis allows.
- "General": the open sets U are not explicit, so 3.1 is a statement about one algorithm correct on a dense open set
  (weakest step (a)/(c) in the README).
- Not checked: the exact form of the Brotbek–Deng bound beyond its statement in the paper's introduction; Xie's bound.

## References

Alpöge and coauthor, announced statements, December 2026. R. Brody, Compact manifolds and hyperbolicity, Trans. AMS 1978.
D. Brotbek, On the hyperbolicity of general hypersurfaces, Publ. Math. IHÉS 126 (2017). Y. Deng, Effectivity in the
hyperbolicity-related problems, arXiv 1606.03831. J.-P. Demailly, Recent results on the Kobayashi and Green–Griffiths–Lang
conjectures, Japan. J. Math. 2020 (arXiv 1801.04765), Theorem 0.19. D. Brotbek and Y. Deng, Kobayashi hyperbolicity of the
complement of general hypersurfaces of high degree, GAFA 29 (2019) (arXiv 1804.01719). D. Brotbek and L. Darondeau,
Complete intersection varieties with ample cotangent bundles, Invent. Math. 212 (2018). S.-Y. Xie, On the ampleness of
the cotangent bundles of complete intersections, Invent. Math. 212 (2018). S. Lang, Hyperbolic and Diophantine analysis,
Bull. AMS 1986. A. Baker (1968). W. M. Schmidt; J.-H. Evertse and K. Győry. Z.-W. Sun (2021). J. P. Jones (1982).
