# Proofs — UniformMordellCountClausesVacuityAndHierarchyPlacement

Given the 41 announced statements (Alpöge, Dec 2026; proofs not public), statements 16, 20, 22 and 23 as named. ack is Mathlib's `ack`: ack(0, n) = n + 1, ack(m+1, 0) = ack(m, 1), ack(m+1, n+1) = ack(m, ack(m+1, n)). Standard facts used: ack is strictly increasing in n, ack(m, n) ≤ ack(m+1, n), n < ack(m, n), and ack(4, n) = 2↑↑(n+3) − 3.

Definitional note. Genus and points use the hand-built `SmoothCurve` structure of the Lean files. We read them as the standard notions for smooth projective geometrically integral curves.

## 1. Vacuity of `Model`

Let C/F have genus g and [F:Q] = d with g + d + 5 ≤ ack(18, g+4). By `Count`, #C(F) ≤ ack(11, g+d+5). By monotonicity in n and then in m, this is ≤ ack(11, ack(18, g+4)) ≤ ack(17, ack(18, g+4)). By the recursion, the last term equals ack(18, g+5). So the hypothesis ack(18, g+5) < #C(F) of `Model` never holds. For g = 2, ack(18, 6) ≥ ack(4, 6) = 2↑↑9 − 3. ∎

## 2. The correction

Item 3.5 of AnnouncedHeightLowerBoundsTorsionAndRanks (Proof §3.5): "the set of t ∈ Q with #𝒞_t(Q) > ack(18, g+5) is finite and computable". For F = Q (d = 1), §1 applies because g + 6 ≤ ack(18, g+4). So the set is empty. The statement is true but void. The same package's second clause, #𝒞_t(Q) ≤ ack(11, g+6), is the actual content.

## 3. Non-vacuity in large degree

Let f(x) = x^{2g+1} − 1 and C : y² = f(x), genus g. Choose primes p₁ < … < p_r not dividing 2(2g+1). For each i, choose x_i ∈ Z with x_i ≡ 1 mod p_i and x_i ≢ 1 mod p_i², and x_i ≡ 2 mod p_j for j ≠ i (CRT). Then 1 is a simple root of f mod p_i, because f'(1) = 2g+1 ≢ 0. So v_{p_i}(f(x_i)) = 1. Also v_{p_i}(f(x_j)) = 0 for j ≠ i, since 2^{2g+1} − 1 ≢ 0 mod p_i after excluding the finitely many p_i dividing it. Hence the f(x_i) are multiplicatively independent modulo squares, and F = Q(√f(x_1), …, √f(x_r)) has degree exactly 2^r. C(F) contains the 2r points (x_i, ±√f(x_i)) and the point at infinity. So #C(F) ≥ 2r + 1.

Monotonicity in d. If d' | d and F' has degree d', take E = Q(ℓ^{1/(d/d')}) with ℓ a prime unramified in F'. E is totally ramified at ℓ and F' is unramified there, so they are linearly disjoint and F'E has degree d. Points survive base change, so N(g, d) ≥ N(g, d'). Hence N(g, 2^r m) ≥ 2r + 1.

With r = ack(18, g+5), the hypothesis of `Model` holds for C over F. **Finiteness and computability for fixed F.** By `Model`, every genus-g curve over F with more than ack(18, g+5) points has a plane model of degree ≤ ack(18, g+5) and height ≤ ack(18, g+d+5)(1 + log|D_F|). The plane model determines the curve (Proof of the companion package, §1(i)). So there are finitely many candidates. For each candidate, its F-points are computable: compute the geometric genus of each component; for components of genus ≥ 2, the points have height ≤ the bound of 16 `AllDegrees.Mordell`, so finite enumeration suffices. Keep the candidates with more than ack(18, g+5) points and remove F-isomorphic duplicates (decidable). ∎

## 4. Statement 22

`degreeBound = jump^[16] G₀` with G₀(b) = ack(4b+21, b+5) and jump(G)(b) = G^[G^[99](b)](b).

(i) If G is monotone and G(b) > b for all b, then jump(G) ≥ G pointwise. Indeed G^[99](b) ≥ 1, so jump(G)(b) = G^[k](b) for some k ≥ 1, and G^[k](b) ≥ G(b). jump(G) is again monotone and inflationary. G₀ is monotone and inflationary, so by induction degreeBound ≥ G₀ pointwise.
(ii) G₀(b) ≥ ack(11, b+5), since 4b + 21 ≥ 11. So 23 `Count` (bound ack(11, g+d+5)) implies 22 (bound degreeBound(g+d) ≥ ack(11, g+d+5)): 22 is redundant.
(iii) G₀(b) ≥ ack(b, b). The diagonal b ↦ ack(b, b) eventually dominates every primitive recursive function. So degreeBound is not primitive recursive. Sketch: it is dominated by F_{ω+c} in the fast-growing hierarchy for some finite c (each jump raises the level by a bounded amount), so it is provably total in PA. ∎

## 5. Statement 20

`StatementWith a := Computable a ∧ OffCosetsWith a (fun g d => a (g+d)) ∧ ∀ b, a b ≤ ack 17 (b+5)`. In `OffCosetsWith`, a enters only through the bound a(g)·(Σ coeffHeight) + a(g+d)·(1 + log|disc F|). Both multiplied quantities are ≥ 0 (heights are ≥ 0, and 1 + log|disc| ≥ 1). So replacing a by the larger a' = ack(17, · + 5) keeps the conclusion true. Hence `OffCosetsWith a' (fun g d => a' (g+d))` holds with the explicit a'. ∎

## 6. Placement

The constants are read from the Lean files: AbcInequalityRationals, AbcInequalityFields, AbcInequalityRelative, SzpiroConjectureSharp, HeightConjecture, EffectiveMordell, EffectiveMordellSharp, SharpMordellConjecture (ack(19, s+5), as summarised; not re-read line by line here), EffectiveShafarevich, EffectiveFaltings, UniformMordellCount, UniformMordellCountSharp. Each tower of fixed height of an elementary function is elementary (E^3). The class of ack(m, ·) is standard.

"Every derivable decision procedure for curves with g, d fixed is elementary." The procedures in the repository packages use, for two-unknown problems, the polynomial heights of 16. They use the Ackermann counts only as upper bounds on output size or query counts, and those are constants once (g, d) is fixed. For Shafarevich sets with g fixed, the candidate count of the companion package is N_S^{O_g(1)}. In every case the Ackermann functions are evaluated only at arguments that are functions of (g, d), so for fixed (g, d) they are constants.

## 7. N(g, d)

Upper bound: `Count`. Lower bounds: §3 and Mestre's construction of genus-g curves over Q with at least 8g + 12 rational points (cited by name), base-changed to any degree-d field.

## Self-check

- §1 uses `Count` at the same (F, C) as `Model`. Both quantify over all number fields and genus ≥ 2. ✓
- In §3, primes p_i dividing 2^{2g+1} − 1 are excluded at the start (finitely many). ✓
- §4(i): jump(G)(b) uses G^[99](b) iterations, and this number is ≥ 1 because G(b) > b ≥ 0. ✓
