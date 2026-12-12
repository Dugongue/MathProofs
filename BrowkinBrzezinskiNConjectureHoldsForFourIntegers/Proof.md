# The n-conjecture of Browkin and Brzeziński for n = 4

Inputs: VojtaConjecture (statement 24 of Alpöge et al., Dec 2026), taken as a theorem, in the truncated form recorded in its Lean statement; classical facts on curves (Riemann–Hurwitz degree of a differential, Weil heights on curves); a Wronskian argument (Voloch 1985; Brownawell–Masser 1986), which is proved in full in §2.

## 0. Statement

For a nonzero integer N, rad(N) is the product of the distinct primes dividing N.

**Conjecture (Browkin–Brzeziński 1994).** Let n ≥ 3. For every ε > 0 there is C(n, ε) such that for all integers a_1, …, a_n with
(i) a_1 + … + a_n = 0, (ii) gcd(a_1, …, a_n) = 1, (iii) no subsum Σ_{i∈I} a_i with ∅ ≠ I ⊊ {1,…,n} vanishes,
one has max|a_i| ≤ C(n, ε) · rad(a_1 ⋯ a_n)^{2n−5+ε}.

For n = 3 this is the abc conjecture (statement 4 itself; not repackaged). Condition (iii) for |I| = 1 says every a_i ≠ 0.

**Theorem 1.** The conjecture holds for n = 4: for every ε > 0 there is C(ε) with max|a_i| ≤ C(ε) rad(a_1a_2a_3a_4)^{3+ε} for every quadruple satisfying (i)–(iii).

**Theorem 2 (shape of the extremal set).** For every ε > 0 there is a finite union Z_ε of irreducible plane curves such that every quadruple satisfying (i)–(iii), with (a_1 : a_2 : a_3) ∉ Z_ε, satisfies max|a_i| ≤ C'(ε) rad(a_1a_2a_3a_4)^{1+ε}. On each curve C ⊂ Z_ε (degree e, geometric genus g, s geometric points of the normalisation over the four lines a_i = 0) the exponent is e/(2g − 2 + s) + ε, and e/(2g − 2 + s) ≤ 3 for every curve that is not one of the four lines a_i = 0 or one of the three lines a_i + a_j = 0.

Theorem 1 is Theorem 2 plus the bound e/(2g−2+s) ≤ 3. The exponent 3 = 2n − 5 cannot be lowered: Browkin and Brzeziński gave polynomial families attaining it.

## 1. Set-up

Work in P² with coordinates (X_1 : X_2 : X_3) and the four linear forms ℓ_i = X_i (i = 1, 2, 3), ℓ_4 = −(X_1 + X_2 + X_3), so ℓ_1 + ℓ_2 + ℓ_3 + ℓ_4 = 0. Let D_i = {ℓ_i = 0} and D = D_1 + D_2 + D_3 + D_4. Any three of the ℓ_i are linearly independent, so no three D_i pass through one point: D is a reduced normal-crossings divisor on P². For i ≠ j let P_ij = D_i ∩ D_j (six distinct points).

A quadruple (a_1, …, a_4) satisfying (i)–(ii) is the same as a point P = (a_1 : a_2 : a_3) ∈ P²(ℚ) written in primitive integer coordinates, with a_4 = ℓ_4(a). Condition (iii) says P ∉ D and P is not on one of the three *diagonal lines* L_{12|34} = {X_1 + X_2 = 0}, L_{13|24} = {X_1 + X_3 = 0}, L_{14|23} = {X_2 + X_3 = 0} (note a_i + a_j = 0 ⇔ a_k + a_l = 0 for {i,j,k,l} = {1,2,3,4}). Call a curve *admissible* if it is irreducible and is none of these seven lines.

Heights. h(P) = log max(|a_1|, |a_2|, |a_3|). Since |a_4| ≤ 3 max(|a_1|,|a_2|,|a_3|), log max_i |a_i| ≤ h(P) + log 3.

Truncated counting function. For P ∈ P²(ℚ) \ D and a finite set S of primes,
  N^{(1)}_{D,S}(P) = Σ_{p ∉ S} min(λ_{D,p}(P), log p),
where λ_{D,p}(P) = Σ_i ord_p(a_i) log p is the standard local height of D at p in primitive coordinates. This is the quantity `truncatedCount` of the Lean statement: there the local height of the whole divisor D is truncated at log Nw, once per place. Any other choice of Weil functions differs from this one only at the finitely many primes dividing a fixed integer N' (IsWeilFunction in the Lean file), and those primes may be put into S. Hence

  (1.1)  N^{(1)}_{D,S}(P) ≤ Σ_{p | a_1a_2a_3a_4} log p = log rad(a_1a_2a_3a_4).

**Vojta's inequality (statement 24, VojtaBothDegrees with F = k = ℚ).** Let V be a smooth projective geometrically integral variety over ℚ, K a canonical divisor, D a normal-crossings divisor, A a big divisor, S a finite set of places and ε > 0. There are a proper Zariski-closed Z ⊂ V containing the supports and a constant C such that for all P ∈ V(ℚ) \ Z,
  h_K(P) + h_D(P) ≤ N^{(1)}_{D,S}(P) + ε h_A(P) + C.

## 2. The Wronskian bound for curves

**Lemma 2.1.** Let k be an algebraically closed field of characteristic 0 and F/k a function field of one variable of genus g. Let x_1, x_2, x_3 ∈ F^× be linearly independent over k, and put x_4 = 1 with x_1 + x_2 + x_3 + x_4 = 0. Let S be the set of places of F at which some x_i has a zero or a pole, and H = Σ_v −min_i v(x_i) (the height of (x_1 : x_2 : x_3 : x_4)). Then
  H ≤ 3(2g − 2 + |S|).

*Proof.* Fix a non-constant t ∈ F and the derivation D_t = d/dt. For y_1, y_2, y_3 ∈ F let W(y_1, y_2, y_3) = det(D_t^j y_i)_{1≤i≤3, 0≤j≤2}. In characteristic 0, W(x_1,x_2,x_3) ≠ 0 because x_1, x_2, x_3 are linearly independent over the constants. W is multilinear and alternating, and x_4 = −x_1 − x_2 − x_3; so for every 3-element T ⊂ {1,2,3,4}, W(x_T) = ±W(x_1,x_2,x_3) =: ±W.

For each place v let m_v = min_i v(x_i), pick an index e_v with v(x_{e_v}) = m_v, and let T_v = {1,2,3,4} \ {e_v}. Write
  W(x_{T_v}) = (Π_{i∈T_v} x_i) · Δ_v,   Δ_v = det(D_t^j x_i / x_i)_{i∈T_v, j}.
Then v(W) = Σ_{i∈T_v} v(x_i) + v(Δ_v). Sum over all places. Σ_v v(W) = 0 and Σ_v v(x_i) = 0 for each i (degrees of principal divisors), so
  0 = Σ_v (Σ_{i=1}^4 v(x_i) − m_v) + Σ_v v(Δ_v) = H + Σ_v v(Δ_v).

Lower bound for v(Δ_v). Let z be a local parameter at v. Then D_t = (dz/dt) D_z, and by induction D_t^j y = (dz/dt)^j D_z^j y + Σ_{i<j} c_{ij} D_z^i y with c_{ij} independent of y. Row operations give W_t = (dz/dt)^{0+1+2} W_z, so
  v(Δ_v) = −3 ord_v(dt) + v(det(D_z^j x_i / x_i)).
If x = z^m u with u a unit at v, Leibniz' rule shows D_z^j x / x has a pole of order ≤ j at v; if moreover m = 0, it is regular at v. So v(det(D_z^j x_i/x_i)) ≥ −(0+1+2) = −3 when v ∈ S, and ≥ 0 when v ∉ S. Summing, and using Σ_v ord_v(dt) = 2g − 2,
  Σ_v v(Δ_v) ≥ −3(2g − 2) − 3|S|.
Hence H = −Σ_v v(Δ_v) ≤ 3(2g − 2 + |S|). ∎

**Corollary 2.2.** Let C ⊂ P²_{ℚ̄} be an admissible curve of degree e, with normalisation ν : C̃ → C of genus g, and let s = #ν^{−1}(D) (geometric points). Then 2g − 2 + s ≥ 1 and e ≤ 3(2g − 2 + s).

*Proof.* Case 1: C is not a line. Put x_i = (ℓ_i/ℓ_4)∘ν ∈ ℚ̄(C̃) for i = 1, 2, 3, so x_1 + x_2 + x_3 + 1 = 0. A nontrivial k-linear relation among x_1, x_2, x_3 would be a linear form vanishing on C, so they are linearly independent. A place v has v(x_i) ≠ 0 for some i exactly when ν(v) ∈ D (if ν(v) lies on D_4 only, all x_i have poles; on D_i only, x_i has a zero; off D, all are units). So |S| = s. The height H of (x_1:x_2:x_3:1) = (ℓ_1:ℓ_2:ℓ_3:ℓ_4)∘ν is the degree of ν^*O(1) pulled back through a linear embedding P² → P³, which is e. Lemma 2.1 gives 1 ≤ e ≤ 3(2g − 2 + s), and 2g − 2 + s ≥ 1/3, so ≥ 1.

Case 2: C is a line, so g = 0, e = 1. C ≠ D_i, so C meets each D_i in one point, and each point of C ∩ D lies on at most two D_i. Hence s ≥ 2, and s = 2 only if C passes through P_ij and P_kl with {i,j} ∩ {k,l} = ∅ (if {i,j} ∩ {k,l} = {i}, then C = D_i). The line through P_12 and P_34 is X_1 + X_2 = 0, since at P_12 both X_1, X_2 vanish and at P_34 one has X_3 = 0 and X_1 + X_2 = −X_3 − ℓ_4 = 0; likewise for the other two pairings. These are the diagonal lines, excluded. So s ≥ 3 and e = 1 ≤ 3(s − 2). ∎

## 3. Proof of Theorem 2

Fix ε ∈ (0, 1/2).

**Step 1 (the plane).** Apply Vojta's inequality on V = P², K = −3H, D as in §1, A = H, with ε and S = ∅. K + D ~ H, so h_K + h_D = h + O(1). There are a proper closed Z_ε ⊂ P² and C_1 with
  h(P) ≤ N^{(1)}_{D}(P) + ε h(P) + C_1   for P ∈ P²(ℚ) \ Z_ε.
By (1.1), (1 − ε) h(P) ≤ log rad(a_1a_2a_3a_4) + C_1, so max|a_i| ≤ C'(ε) rad^{1+3ε} off Z_ε. Re-scale ε.

**Step 2 (curves of Z_ε).** Z_ε is a finite union of points and irreducible curves over ℚ. Points contribute finitely many quadruples. Curves contained in D or in a diagonal line contain no quadruple satisfying (iii). An irreducible ℚ-curve that is not geometrically irreducible has finitely many rational points (they lie in the intersection of two distinct conjugate components). So let C be an admissible, geometrically irreducible curve over ℚ, of degree e, with normalisation ν : C̃ → C over ℚ (smooth projective, genus g), and let D'' = (ν^*D)_red, a reduced divisor of degree s on C̃, defined over ℚ because D is. On a curve every reduced divisor has normal crossings.

Apply Vojta's inequality on V = C̃ with K_C̃ (degree 2g − 2), D'', A = ν^*H (degree e, ample), ε, and S the finite set of primes of bad reduction described below. For Q ∈ C̃(ℚ) outside a finite set,
  h_{K}(Q) + h_{D''}(Q) ≤ N^{(1)}_{D'',S}(Q) + ε h_A(Q) + C_2.

Heights on a curve: for divisors E of degree δ, h_E = (δ/e) h_A + O(√h_A + 1) (quadraticity of heights on the Jacobian; for g = 0 the error is O(1)). And h_A(Q) = h(ν(Q)) + O(1). By Corollary 2.2, δ := 2g − 2 + s ≥ 1. So
  (δ/e − ε) h(P) ≤ N^{(1)}_{D'',S}(Q) + O(√h(P) + 1),   P = ν(Q).

Truncated count on C̃. Choose a proper regular model of C̃ over ℤ[1/M] on which ν extends to ℙ²_{ℤ[1/M]}, the s points of D'' have disjoint closures, and the local heights of D'' and ν^*D are those of the model; put the primes dividing M into S. For p ∉ S, λ_{D'',p}(Q) > 0 forces the reduction of Q to meet the support of ν^*D, hence λ_{D,p}(P) > 0, that is p | a_1a_2a_3a_4. Truncation counts such p at most log p. So N^{(1)}_{D'',S}(Q) ≤ log rad(a_1a_2a_3a_4), and

  h(P) ≤ (e/δ)(1 + 2eε) log rad(a_1a_2a_3a_4) + O_C(√h(P) + 1).

Absorb the √h term: for h(P) large it is ≤ ε h(P). This gives max|a_i| ≤ C_C(ε) rad^{e/δ + O(ε)} on C, with e/δ ≤ 3 by Corollary 2.2. There are finitely many curves, so Theorem 2 holds with C'(ε) the maximum over Step 1 and the curves of Z_ε, and Theorem 1 follows. ∎

## 4. Remarks and limits

1. **Exactly where the exponent 3 comes from.** Exponent > 1 + ε occurs only for points on the finitely many curves of Z_ε, and exponent close to 3 only on curves with e = 3(2g − 2 + s), the equality case of Lemma 2.1. The Browkin–Brzeziński families realise it, so Theorem 1 is sharp.
2. **Why n = 4 and not n ≥ 5.** For n terms the same plane argument on P^{n−2} with n hyperplanes gives exponent 1 + ε off a closed set Z. But (a) Z now has components of dimension up to n − 3, on which one needs a log-general-type bound for subvarieties, not only for curves; and (b) even on curves the Wronskian method gives H ≤ ((n−1)(n−2)/2)(2g − 2 + |S|), and (n−1)(n−2)/2 > 2n − 5 for n ≥ 5 (6 > 5 at n = 5). For n = 4 both obstacles disappear: Z is a union of curves, and (n−1)(n−2)/2 = 3 = 2n − 5. So the case n ≥ 5 is not reached by this argument.
3. **Strong form.** Under pairwise coprimality the conjectured exponent is 1 + ε. Step 1 gives it off Z_ε. On the curves of Z_ε, pairwise-coprime points avoid the points over the P_ij at good primes, but Vojta's inequality on C̃ does not exploit that, and we do not decide the strong form for n = 4.
4. **Effectivity.** Z_ε in the second clause of statement 24 is not explicit, so C(ε) is not computed. The first clause (VojtaExplicitWith) makes the exceptional set and constants explicit in tower form; we do not track them.
5. **Consistency.** The k = 2 sums-of-three-cubes family (1 + 6t³)³ + (1 − 6t³)³ + (−6t²)³ − 2 = 0 has max ≍ t⁹ and radical ≪ t⁸, far inside exponent 3.

## References

J. Browkin, J. Brzeziński, Some remarks on the abc-conjecture, Math. Comp. 62 (1994) 931–939. P. Vojta, A more general abc conjecture, IMRN 1998, no. 21, 1103–1116. J. F. Voloch, Diagonal equations over function fields, Bol. Soc. Brasil. Mat. 16 (1985) 29–39. W. D. Brownawell, D. W. Masser, Vanishing sums in function fields, Math. Proc. Cambridge Philos. Soc. 100 (1986) 427–434. M. Hindry, J. H. Silverman, Diophantine Geometry: An Introduction, GTM 201 (heights on curves). Alpöge et al. (Dec 2026), VojtaConjecture.
