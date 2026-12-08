# Proofs: bounded-degree points and density degrees under the announced hypersurface statement

"CONDITIONAL" means conditional on `BombieriLangHypersurface.lean / FromEquations` or the clauses named (L. Alpöge and coauthor, Dec 2026; statement released without proof). The notation of §0 of the companion package LangExceptionalSetOfGeneralTypeHypersurfaces is used:

- V ⊂ P^M over k, of dimension n, with size parameter g;
- E is the exceptional set, 𝓗 = 𝓗_{G(g)} its finite list of polynomials;
- G(g) = ack(19, g+6).

## 1. `OneHypersurfaceOver` follows from `GeneralOver` (sketch)

The hypotheses of the two clauses are identical (plus 0 < n). Fix d and D. Let 𝓕 be the set of number fields F ⊇ k with [F:Q] ≤ d and |disc F| ≤ D. Put B = G(g+d)(1 + log D). By `GeneralOver`, every x ∈ V(F) with F ∈ 𝓕 satisfies x_b = 0, or H^hom(x) = 0 for some H ∈ 𝓗, or logHeight x ≤ B. Let S be the set of points of the third kind (points of P^M of degree ≤ d over Q, on V, and of height ≤ B).

**Step A, the exceptional factor.** Let Ψ_1 = x_b · ∏_{H∈𝓗} H^hom.

- It does not vanish on V (V is irreducible and no factor vanishes on V).
- deg Ψ_1 ≤ 1 + G·#𝓗, and its coefficient sum is at most 2^{G·#𝓗 + 1}.
- #𝓗 ≤ (2^{G+1}+1)^{binom(G+n,n)}, so log₂ #𝓗 ≤ (G+2)(G+1)^n ≤ (G+3)^{g+1} because n ≤ M ≤ g.
- Hence G·#𝓗 + 1 ≤ 2^{(G+3)^{g+2}}.

So Ψ_1 has size ≤ 2^{(G(g)+3)^{g+2}}, which is exactly the first term of the announced size bound. This strongly suggests that the announced bound was designed this way.

**Step B, the bounded-height points.** Choose a linear projection π: P^M ⇢ P^{n+1} with integer coefficients of size bounded in terms of g. It should be birational from V onto a hypersurface V' of degree ≤ deg V, and its centre should avoid V; such π exist with explicitly bounded coefficients. Then π(S) consists of points of degree ≤ d and height ≤ B + c(g), where c(g) is explicit.

Count:

- a point of degree ≤ d is determined by the minimal polynomials of its n+1 affine coordinates;
- each has degree ≤ d and coefficients ≤ 2^d e^{d(B+c)};
- so #π(S) ≤ exp((n+1)(d+1)(d(B+c) + d + 2)).

Interpolation on V' (dimension n): forms of degree e on P^{n+1} modulo the equation of V' span a space of dimension ≥ binom(e+n, n) ≥ e^n/n!. Siegel's lemma, applied to #π(S)·d linear conditions with coefficients of log size ≤ e(B+c), gives a form Φ' of degree e, not vanishing on V', vanishing on π(S), with log coefficients ≤ log U + e(B+c) + O(1), provided e^n/n! ≥ 2d·#π(S). We may take

log e ≈ ((n+1)/n)·(d+1)·d·(B + c) ≤ 2d(d+1)·G(g+d)(1 + ln D) + c'(g).

Put Φ = Φ'∘π. It does not vanish on V, its degree is e, and its log coefficient size is ≲ e(B + c''). Converting ln to log₂ and comparing with the second announced term 2^{20(d+1)²(G(g+d)(log₂D+2)+1)}: the exponent on our side is at most about 2·(d(d+1)/ln 2)·G(g+d)(log₂ D + 1) plus lower-order terms, well below 20(d+1)²·G(g+d)(log₂D+2). The extra factor e·B in the coefficient size costs only log B ≪ G in the exponent.

**Conclusion.** Ψ = Ψ_1·Φ is homogeneous after multiplying the factors by powers of x_b to equalise degrees, which keeps the size bound. It does not vanish on V, its size is within the announced bound, and it vanishes on every point counted by `OneHypersurfaceOver`. ∎ (sketch)

So `OneHypersurfaceOver` is redundant given `GeneralOver`. Weakest point: numerical constants in Siegel's lemma and in the count, checked only to order of magnitude.

`WithForms` has the same shape with the extra factor d in front of G(g+d), so its bound is weaker. Its hypothesis is "pluriform data of size g with `BigDivisorial`" instead of `IsGeneralType`.

## 2. Computing Ψ via `SizedDataExist` (CONDITIONAL)

`SizedDataExist`: every V of general type over a number field has data (θ, b, T, m, f, g₀) satisfying the size and `BigDivisorial` hypotheses of `WithForms` for all g ≥ g₀.

Algorithm: enumerate candidate data in order of size. For each candidate, check:

- the algebraic size conditions (finite);
- algebraic independence (Gröbner bases);
- `BigDivisorial`. This means the m-pluriforms f_i·(dt)^{⊗m} have independent ratios and are regular at every divisorial valuation. That holds iff they are regular on a smooth projective model, and this can be checked after an explicit resolution of singularities.

When a candidate passes, output Ψ_{d,D} for the resulting g. The search stops exactly when V is of general type, so general type is semi-decidable. This is also known unconditionally, by searching for a birational pluricanonical map. ∎

## 3. Bounded discriminant (CONDITIONAL)

The first claim is §1 together with Hermite–Minkowski. The discriminant inequality is `GeneralOver` for F = k(P) with [F:Q] = e, rearranged: log|disc F| ≥ h(P)/G(g+e) − 1 for P ∉ E.

Qualitatively the same follows from Bombieri–Lang over each of the finitely many fields of degree ≤ e and discriminant ≤ D. The announcement adds the explicit hypersurface and the explicit rate.

## 4. Line sections (CONDITIONAL)

Let X ⊂ P^n be smooth of degree d ≥ n+2 over Q. Let L be a rational line with X ∩ L = {P_1, …, P_d}, a single Galois orbit, and K_L = Q(P_1). Since E is defined over Q, either all P_i lie in E or none does. The lines meeting E ∩ X, which has dimension n − 2, form a divisor in G(1,n).

For L off that divisor, apply §3 with e = d. Also L is the line through P_1 and P_2, so its Plücker height satisfies h(L) ≤ h(P_1) + h(P_2) + log 2 = 2h(P_1) + log 2 (conjugate points have equal height). This gives the bound.

**Necessity of the divisor.** Let Z ⊂ E be a curve with Z(K) infinite for some field K, for instance a rational curve. The secant lines through pairs of points of Z(K) give infinitely many lines L, Zariski dense in a surface in G(1,n), whose fields K_L lie in a fixed finite set (compositum bounds). So the discriminant does not grow along them. These lines meet E, so there is no contradiction.

**Consistency.** Lines with bounded disc K_L come from points over finitely many fields. Since L is spanned by two points of X(K'), these points lie in E plus a finite set. Their secant lines form a family of dimension ≤ 2(n−2) < 2(n−1) = dim G(1,n), and every such line meets E. This agrees with the statement.

## 5. Density degree constructions (PROVED, unconditional)

Let X ⊂ P^n (n ≥ 2) be a geometrically irreducible hypersurface of degree d over Q.

- **(a) Degree d.** The incidence I = {(L, x) : x ∈ L ∩ X} → G(1,n) is finite of degree d. By the uniform position principle its monodromy is the full symmetric group S_d. G(1,n) is rational, so by Hilbert irreducibility the rational lines L with X ∩ L irreducible over Q of degree d form a Zariski-dense set. I is irreducible and the map is finite, so the preimage of a dense set is dense in I, and its image is dense in X. So points of degree exactly d are dense.
- **(b) Degree ≤ d−1.** Let p ∈ X(Q) be a smooth point. Each rational line through p meets X in p plus a Q-rational residual cycle of degree d−1. Rational lines through p are dense in the P^{n−1} of lines through p, and these lines sweep P^n, so the residual points are dense in X.
- **(c) Degree ≤ d−2.** Let Z ⊆ X be positive-dimensional and irreducible, meeting the smooth locus, with Z(Q) dense in Z. For p ∈ Z(Q) smooth on X, the tangent hyperplane T_pX is rational. Rational lines M through p in T_pX, with M ⊄ X, meet X at p with multiplicity ≥ 2, so they leave a residual Q-rational cycle of degree ≤ d−2. For fixed p these residual points are dense in X ∩ T_pX, which has dimension n−2. As p varies along Z: every x ∈ X lies in T_qX for some q on any curve in Z, because the condition is a form of degree d−1 ≥ 1 in q restricted to that curve. So the family {(q, x) : q ∈ Z, x ∈ X ∩ T_qX} dominates X, and restricting to the dense set Z(Q) keeps the image dense. ∎

The analogous "degree ≤ d−1−k from contact order k+1" would need rational points on the osculating cones, which are complete intersections of degrees 1, …, k. It is not unconditional for k ≥ 2.

## 6. Rational points of general-type hypersurfaces and the constructions (CONDITIONAL)

By the companion package, X(Q) ⊆ E ∪ (finite set) for X of general type, and every Z with Z(Q) dense lies in E. So construction (c) is available only along such Z inside E.

Suppose dim X ≤ 3 and X contains no curve of geometric genus ≤ 1. Then:

- every component of E of dimension ≤ 2 that is not of general type contains such curves (companion package, §5(iii)), so every component is of general type;
- the recursion (companion package, §6) ends in curves of genus ≥ 2, so X(Q) is finite and computable;
- construction (c) is unavailable, and only μ(X) ≤ d−1 (if X(Q) ≠ ∅) or μ(X) ≤ d remains. ∎

## 7. Conjecture

For a smooth X_d ⊂ P^n of general type with X(Q) finite, points of degree ≤ d−2 are not Zariski dense. For n = 2 this is Debarre–Klassen (smooth plane curves of degree d ≥ 7 have finitely many points of degree ≤ d−2).

Why the announcement does not prove it. Degree-e points of X are rational points of Sym^e X. That variety is of general type when X is of general type and dim X ≥ 2 (Arapura–Archava), so Bombieri–Lang puts these points in the special locus of Sym^e X. But special subvarieties of Sym^e X can sweep out X. For example, if X ⊃ C_1 × C_2 with hyperelliptic C_i, the points (P, Q) with P, Q quadratic have degree ≤ 4 and are dense in C_1 × C_2. A proof needs control of the non-general-type subvarieties of Sym^e X that dominate X. That is geometry the announcement does not supply. OPEN.

## 8. Self-check

- Quantifiers in §1: the hypersurface depends on (d, D), as announced, not uniformly.
- §4 uses only a single field degree e = d.
- §5 is unconditional.
- The weakest step is §1's constants.
