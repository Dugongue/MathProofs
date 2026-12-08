# Equations in two unknowns over number fields, S-integers, Z and N, against the announced effective Mordell and Siegel statements

Written proof, not independently audited. Conditional results depend on statements announced without proof.

## 0. The announced statements used, read literally

All files are from L. Alpöge and coauthor, announced statements, December 2026 (alpo.ge/statements_only.tar.gz). Status label used below: "CONDITIONAL on <file / name> (Alpöge and coauthor, Dec 2026; statement released without proof)".

**EffectiveMordell.lean, `Statement = Plane ∧ PlaneGenus`.**

- `Plane`: for all d, δ, every number field K with [K:Q] = d, every embedding i: K → Q̄, every G ∈ K[x, y] with total degree ≤ δ such that `HasLargeHeight (map i G)`, every real H bounding the absolute logarithmic heights h(c) := log H₁(c)/[K:Q] of all coefficients of G, and **every** P ∈ K² with G(P) = 0, each coordinate satisfies

  h(P_j) ≤ (15δd)^{2·10⁹ d} (1 + H + log|disc K|) + (15δd)^{4·10¹⁶ d}.

- `HasLargeHeight G` means: G is irreducible in Q̄[x, y], and the function field Q̄(x, y) of G = 0 has genus g ≥ 2 in the Riemann–Roch sense (`Genus Ω g`: for divisors D of large degree on the places of Ω trivial on Q̄, ℓ(D) + g = deg D + 1).
- `PlaneGenus`: `HasLargeHeight G` holds iff G is irreducible and the function field is that of a smooth proper geometrically integral curve over Q̄ of genus ≥ 2 (genus = dimension of regular differentials).

So `Plane` bounds the height of every K-point of the affine plane curve, including singular points, explicitly and uniformly in K. Effective: the bound is a computable function of (d, δ, H, disc K).

**EffectiveMordellSharp.lean, `AllDegrees.Siegel`.** For all δ, g, n, every number field K, every G ∈ K[x, y] of degree ≤ δ with `Type' (map i G) g n` (G absolutely irreducible, function field of genus g, exactly n places at which x or y has a pole) and 2 < 2g + n, every finite set S of finite primes of O_K, and every P ∈ K² with G(P) = 0 and v(P_j) ≤ 1 for v ∉ S (multiplicative valuation, i.e. P is S-integral), each coordinate satisfies

h(P_j) ≤ δ^{2^{420}} (H + (Σ_{v∈S} log Nv)/[K:Q] + log|disc K|/[K:Q] + (1 + log[K:Q])^{2^{55}}).

This is effective Siegel for every affine plane curve to which Siegel's theorem applies, uniformly in K and S. `AllDegrees.Mordell` is a variant of `Plane` with a different explicit constant.

**MordellPlaneCurves.lean** restates `Plane` with max over the two coordinates. Nothing below needs it separately.

**Not used, and not available:** no announced file states anything about Mordell–Weil ranks, Selmer groups or Tate–Shafarevich groups. A search of all 41 files for these notions finds only Galois-image and Szpiro statements, which concern elliptic curves but not ranks.

## 1. Systems to single equations (PROVED)

**Lemma 1.** Let R be a domain whose fraction field K has a non-square a (every number field has one, e.g. a prime of Z that is not a square in K). Put N(u, v) = u² − a v². For u, v ∈ K, N(u, v) = 0 iff u = v = 0. So f_1 = f_2 = 0 ⟺ N(f_1, f_2) = 0, in the same unknowns, and by iteration any finite system in two unknowns is equivalent to one equation in two unknowns over R.

*Proof.* If v ≠ 0 then a = (u/v)², contradiction; so v = 0 and then u = 0. □

All problems below may therefore be stated for one equation or for systems.

## 2. The genus-one problems are all equivalent (PROVED, unconditional)

Definitions (all uniform in the number field K, given by a minimal polynomial):

- RANK(K): given E/K in Weierstrass form, output rank E(K).
- MW(K): given E/K, output generators of E(K).
- G1(K): given a smooth projective geometrically integral genus-one curve C/K (equations), decide C(K) ≠ ∅.
- G1aff(K): given an absolutely irreducible f ∈ K[x, y] whose function field has genus one, decide whether f has a zero in K².

**Theorem 2.** RANK(K) ≡_T MW(K) ≡_T G1(K) ≡_T G1aff(K), uniformly in K.

*Proof.*

(a) MW ≤ RANK. KNOWN. Torsion E(K)_tors is computable (reduction at two good primes bounds it; then test the finitely many candidates). Given r, search K-points until r of them have non-zero regulator (the canonical height pairing determinant is a computable real number, so non-vanishing is semi-decidable and is eventually certified). This gives a finite-index subgroup. Saturation is effective: explicit bounds on the difference between naive and canonical height (Silverman) plus a lower bound for the canonical height of non-torsion points bound the index, and p-saturation for the finitely many relevant p is a finite computation (Siksek's method). RANK ≤ MW is trivial.

(b) RANK ≤ G1aff and RANK ≤ G1. This is the new step.
- Compute E(K)[2] (roots in K of the cubic) and the 2-Selmer group Sel²(E/K) ⊂ L^×/L^{×2}, L = K[θ]/(f(θ)). This is a finite computation with S-unit and class groups of the étale algebra L, which are computable unconditionally (GRH only speeds it up).
- For ξ ∈ Sel²(E/K), the 2-covering C_ξ is everywhere locally soluble, so it carries a K-rational divisor class of degree 2. The obstruction to that class containing a K-rational divisor lies in Br(K)[2]. It is locally trivial, because C_ξ has local points, hence globally trivial (Hasse–Brauer–Noether). So C_ξ is a double cover of P¹ over K, with a model y² = g_ξ(x), g_ξ ∈ K[x] squarefree of degree 4 (or 3). Producing g_ξ needs a K-point on a conic, which can be found by search once Hasse–Minkowski guarantees existence. This is the classical 2-descent (Birch–Swinnerton-Dyer, Cassels, Cremona; Simon over number fields).
- The affine curve y² = g_ξ(x) is smooth because g_ξ is squarefree. Its smooth completion adds the places over x = ∞: two of them if deg g_ξ = 4, and both are K-rational iff the leading coefficient is a square in K; one K-rational place if deg g_ξ = 3. Hence C_ξ(K) ≠ ∅ ⟺ (the leading coefficient is a square, or deg g_ξ = 3) or (y² = g_ξ(x) has a zero in K²).
- The second disjunct is one G1aff query; the whole condition is one G1 query.
- Finally ξ ∈ δ(E(K)/2E(K)) ⟺ C_ξ(K) ≠ ∅, and #δ(E(K)/2E(K)) = 2^{r + dim E(K)[2]}. So r is computed with #Sel² queries.

(c) G1 ≤ MW. KNOWN machinery.
- First test local solubility at all places (finitely many relevant places; decidable). If C is not everywhere locally soluble, the answer is no.
- Otherwise compute E = Jac(C) and its period n. The class of C lies in Sha(E/K)[n]. Period equals index for elements of Sha (Cassels), so C has a K-rational divisor D of degree n, findable by search. |D| embeds C as a genus-one normal curve of degree n and makes it an n-covering, with class ξ ∈ Sel^n(E/K). Changing D changes ξ by δ(E(K)).
- C(K) ≠ ∅ ⟺ ξ ∈ δ(E(K)/nE(K)). Given generators of E(K) (oracle MW), the finitely many classes δ(P) are explicit n-coverings. Equality of two n-coverings is decided by testing whether the finite K̄-scheme of isomorphisms of n-coverings (a torsor under E[n]) has a K-point (Cremona–Fisher–O'Neil–Simon–Stoll, explicit n-descent).

(d) G1aff ≤ MW (using (c)).
- Compute the normalisation C of f = 0, the finite set Z of places of C lying over singular points or at infinity, and the finite set Σ of K-rational singular points of the affine curve.
- f has a zero in K² ⟺ Σ ≠ ∅ or C(K) ⊄ Z. (A K-point of C outside Z maps to a smooth affine K-point; conversely a smooth affine K-point lifts uniquely to C(K) ∖ Z.)
- Decide C(K) ≠ ∅ by (c). If it is non-empty, fix O ∈ C(K) (found by search), identify (C, O) ≅ E, and compute E(K) by MW. If the rank is positive, C(K) is infinite and the answer is yes. If the rank is 0, C(K) is finite and listed, and C(K) ∖ Z is checked directly.

Chaining: G1aff ≤ MW ≤ RANK ≤ G1aff, and G1 ≤ MW ≤ RANK ≤ G1. □

**Corollary 2′ (PROVED, unconditional).** RANK(K) ≤_T D_2(K). A decision procedure for single equations in two unknowns over K computes ranks of all elliptic curves over K, and also #Sha(E/K)[2] (= #Sel²/#δ(E(K)/2)).

## 3. Two unknowns over K: the exact obstruction (CONDITIONAL on EffectiveMordell.lean)

**Theorem 3.** CONDITIONAL on EffectiveMordell.lean / `Statement`: D_2(K) ≤_T G1aff(K), uniformly in K. Hence D_2(K) ≡_T RANK(K) ≡_T MW(K) ≡_T G1(K).

*Proof.* Given f ∈ K[x, y]: if f ≡ 0, answer yes. Otherwise factor f over K; f has a zero iff some irreducible factor h does.

- **h univariate**, say h(x): compute its K-roots. A root a gives the solutions (a, y) for every y, so the answer is yes iff a root exists. A nonzero constant gives no.
- **h not absolutely irreducible.** Over a finite Galois extension, h = c · Π_σ h_1^σ with h_1 absolutely irreducible and at least two distinct conjugates. A K-point of h lies on every conjugate, hence in h_1 ∩ h_1^σ for some σ with h_1^σ ≠ h_1. That set is finite and computable; test its K-points.
- **h absolutely irreducible.** Compute the geometric genus g (algorithmic: adjoint curves or Puiseux expansions). By `PlaneGenus` this g agrees with the Lean `Genus`.
  - g ≥ 2. Then `HasLargeHeight (map i h)` holds. By `Plane`, every zero P ∈ K² has h(P_j) ≤ B, with B explicit in d = [K:Q], δ = deg h, the coefficient heights and disc K. The elements of K of absolute height ≤ B form a finite, effectively enumerable set (effective Northcott: bounded height and degree give bounded minimal polynomials). Test them all.
  - g = 0. The normalisation C is a conic over K. Decide C(K) ≠ ∅ by Hasse–Minkowski (decidable). If C(K) = ∅, the only possible zeros are K-rational singular points: finitely many, computable. If C(K) ≠ ∅, then C ≅ P¹_K has infinitely many K-points, and all but finitely many map to smooth affine K-points: answer yes.
  - g = 1. One G1aff query. □

**Corollary 3′.** CONDITIONAL on EffectiveMordell.lean: for every number field K, **H10 for equations (or systems) in two unknowns over K is decidable if and only if Mordell–Weil ranks over K are computable.** In particular the least number of unknowns ν(Q) for which H10 over Q is undecidable (if it is at all) satisfies ν(Q) ≥ 3 iff RANK(Q) is computable.

**Corollary 3″ (KNOWN-IMPLICATION plus Theorem 3).** If, for every E/K, Sha(E/K)[p^∞] is finite for some prime p, then RANK(K) is computable: p-power descents give upper bounds on the rank that reach it once the divisible part of Sha[p^∞] is zero, and point search gives matching lower bounds (Cassels; standard). So D_2(K) is decidable, CONDITIONAL on EffectiveMordell.lean and that finiteness. The BSD-type input is necessary in the sense of Corollary 2′: any decision procedure for D_2(K) computes ranks.

*Self-check.*
- Quantifier order: `Plane` is ∀ K ∀ G ∀ P with an explicit bound, so the algorithm is uniform in K.
- Effectivity: the bound is a closed-form expression in d, δ, H, log|disc K|. H is computed from the coefficients.
- Number field versus Q: `Plane` quantifies over all number fields.
- Singular points: `Plane` bounds every zero of G, smooth or not, so no separate argument is needed for genus ≥ 2.
- Weakest point: `PlaneGenus` is needed only to match the Lean `Genus` with the classical genus. If that matching failed, the case split would need the classical genus of the Lean statement's own definition, which is the Riemann–Roch genus and agrees classically anyway.

## 4. Two unknowns over S-integers, Z and N (CONDITIONAL on EffectiveMordellSharp.lean / `AllDegrees.Siegel`)

**Theorem 4.** CONDITIONAL on `AllDegrees.Siegel`: D_2(O_{K,S}) is decidable, uniformly in (K, S, f). When the zero set in O_{K,S}² is finite, it is computable.

*Proof.* Reduce to one absolutely irreducible h as in Theorem 3. Univariate and non-absolutely-irreducible factors are handled identically. (A univariate h(x) with a root a ∈ O_S gives infinitely many solutions (a, y), y ∈ O_S.) Let g be the genus and n the number of places at infinity (n ≥ 1 since x is non-constant on the curve, or y is). The pair (g, n) is computable and is exactly the Lean `Type' h g n`.

- **2g + n > 2.** `Siegel` bounds h(P_j) explicitly for S-integral zeros. Enumerate.
- **(g, n) = (0, 1).** KNOWN. The unique place at infinity is Galois-stable, hence K-rational, so the normalisation is P¹_K with that place at ∞. Its affine part is A¹ = Spec K[t], with x = X(t), y = Y(t) ∈ K[t].
  - t is integral over K[x, y], say with a monic equation whose coefficients lie in D⁻¹O_S[x, y] for some D ∈ O_K ∖ 0. Then for a zero (x, y) ∈ O_S², Dt is integral over O_S, so t ∈ D⁻¹O_S.
  - Write t = s/D. The conditions X(s/D), Y(s/D) ∈ O_S depend only on s modulo a computable nonzero ideal 𝔪, so they are a finite check over O_S/𝔪. A good class gives infinitely many solutions.
  - Add the finitely many singular points, checked directly.
- **(g, n) = (0, 2).** KNOWN (Alvanos–Bilu–Poulakis over number fields; Poulakis–Voskos over Z). The affine normalisation U is a torsor under G_m or under a norm-one torus T_L, with L/K quadratic. If U(K) = ∅, only singular points remain. Otherwise U ≅ the torus.
  - The S-integrality conditions confine the torus coordinate t to finitely many cosets of a finitely generated group: S-units, or norm-one S-units of L. This is the same integral-closure argument applied to t and t⁻¹.
  - The conditions X(t), Y(t) ∈ O_S are congruence conditions modulo a fixed ideal, so on each coset they cut out a finite union of cosets of a finite-index subgroup. That is decidable.

**Remark 4′ (the Siegel part is not stronger in kind than `Plane`).** KNOWN-IMPLICATION. If 2g + n > 2, there is a finite cover Y → C̃, étale over the affine part, with genus(Y) ≥ 2:
- for g = 0, n ≥ 3, a Fermat-type cover of P¹ ∖ {0, 1, ∞};
- for g ≥ 1, n ≥ 1, a cyclic cover ramified only over the boundary.

By effective Chevalley–Weil, S-integral points lift to L-rational points of Y for a computable finite set of number fields L (bounded degree, unramified outside an explicit set of primes; Hermite). `Plane` over each L bounds them. So `Plane` alone already implies an effective Siegel theorem. The announced `Siegel` adds an explicit, uniform constant.

**Corollary 4″ (over Z and N).** CONDITIONAL on `AllDegrees.Siegel` (or on `Plane` via 4′):
- (i) D_2(Z) is decidable. This turns the conditional clause "in general decidable under effective Siegel" of the earlier package InfinitelyManySolutionsAndTwoUnknowns (Theorem B1) into a statement conditional only on the announcement.
- (ii) D_2(N) is decidable. The finite cases are enumerated. In case (0, 1), X(t), Y(t) are polynomials on a residue class, and their signs stabilise beyond an explicit root bound. In case (0, 2) over Q, the split torus has the units ±1 only (finite). In the non-split real quadratic case the coordinates are X(±cε^k) = Σ α_i ε^{ik} with real algebraic α_i, and the dominant exponent fixes the sign for |k| beyond an explicit threshold. The imaginary quadratic case is finite.
- (iii) Let ν(R) be the least number of unknowns for which H10 over R is undecidable. Then 3 ≤ ν(Z) ≤ 11 and 3 ≤ ν(N) ≤ 9. Lower bounds: (i), (ii) and one unknown (trivial). Upper bounds KNOWN: Z.-W. Sun, *Further results on Hilbert's tenth problem*, Sci. China Math. 64 (2021), 11 unknowns over Z; Matiyasevich, 9 unknowns over N (Jones, J. Symbolic Logic 1982).
- (iv) For K a number field, ν(O_K) ≥ 3 likewise. H10 over every O_K is undecidable (Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman), so ν(O_K) is finite.

## 5. Reverse direction: what the project's results say about the announced statements

1. **Consistency of the explicit bound with the genus.** `Plane` has no exception set and covers all K-points of all genus ≥ 2 plane curves. That is exactly the shape of the classical consequence of explicit uniform abc over number fields (Elkies, *ABC implies Mordell*, IMRN 1991), and AbcInequalityFields.lean announces such a uniform abc with a log|disc| term. So `Plane` is what one expects to follow from the announced abc. Nothing here is stronger than advertised.
2. **Where the announcement stops.** No announced statement controls ranks or Sha. By Corollary 2′ (unconditional), any procedure for D_2(K) computes ranks over K, so the announced statements cannot by themselves decide D_2(Q) unless ranks are computable. The announced package leaves exactly the genus-one rank problem open.
3. **Integral versus rational.** Over O_S the announcement closes the two-unknown problem completely; over K it leaves exactly RANK(K). The difference is that affine genus-one curves always have a place at infinity, so their integral points are governed by Baker's method, while their rational points are governed by Mordell–Weil.
4. **No conflict with project undecidability results.** The project's undecidability thresholds over Z (products: 3 ≤ m* ≤ 99, 107, 214; unknowns ≤ 11) all concern at least three unknowns. Nothing in this package lowers or contradicts them.

## 6. Self-check (adversarial)

- *Uniformity in the input.* All reductions take (K, f) as input. The constants in `Plane` and `Siegel` are explicit in d, δ, H, disc K and S.
- *Effectivity actually available.* Both bounds are closed-form expressions with no hidden ineffective constant. The Lean statements quantify over all number fields, with explicit dependence on disc K.
- *Number field versus Q.* Every step is over a general number field. Over Q, disc = 1.
- *Integral versus rational.* Section 3 is rational points (`Plane`), Section 4 integral points (`Siegel`). They are not mixed.
- *Possible gap in Theorem 2(b):* the leading-coefficient test assumes the model y² = g_ξ(x) is the one produced by the double-cover structure. That is the case by construction.
- *Weakest step:* Theorem 2(c), quoted machinery (period = index for Sha elements; decidability of equality of explicit n-coverings).

## References

Alpöge and coauthor, announced statements, December 2026. C. L. Siegel (1929). A. Baker, J. Coates, *Integer points on curves of genus 1*, Proc. Cambridge Philos. Soc. 1970. D. Poulakis, E. Voskos, J. Symbolic Comput. 30 (2000). P. Alvanos, Yu. Bilu, D. Poulakis, *Characterizing algebraic curves with infinitely many integral points*, Int. J. Number Theory 2009. J. W. S. Cassels, *Lectures on Elliptic Curves*. J. Cremona, T. Fisher, C. O'Neil, D. Simon, M. Stoll, *Explicit n-descent on elliptic curves I–III*. S. Siksek, *Infinite descent on elliptic curves*, Rocky Mountain J. Math. 1995. N. Elkies, IMRN 1991. M. Surroca, *Sur l'effectivité du théorème de Siegel et la conjecture abc*. Z.-W. Sun, Sci. China Math. 2021. J. P. Jones, *Universal Diophantine equation*, J. Symbolic Logic 1982. P. Koymans, C. Pagano; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman (Hilbert's tenth problem over rings of integers, 2024).
