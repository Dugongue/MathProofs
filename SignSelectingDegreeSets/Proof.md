# Mapping degree sets V: mixed-sign computably enumerable sets by sign selection

Informal written proof, checked by hand once, not independently audited. Date 2026-12-07. No computation is used.

This continues the folders **PolynomialMappingDegreeSets** [I], **UnconditionalAndChiralDegreeSets** [II], **SymmetricComputablyEnumerableDegreeSets** [III] and **OneSignedComputablyEnumerableDegreeSets** [IV] of this repository, and uses Lemma P of **MappingDegreeSetObstructions** [O]. Manifolds are closed, oriented and connected; D(M,N) = {deg f : f: M → N}.

## 0. Results and status

| | Statement | Status |
|---|---|---|
| Thm 1 | An 8-dimensional version of [II, Thm D]: for m ≥ 1 and n_2 ≠ 0 there are aspherical 8-manifolds with D(M(n_1,n_2), N(m)) = {0} ∪ {(m/n_2)d² : n_2 ∣ d − n_1, n_2 ∣ md}. | PROVED-informal |
| Cor 2 | **Sign selectors.** For m ≥ 1 and r > 0, each of (r + mZ) ∪ (−mZ_{≥0}), (−r + mZ) ∪ mZ_{≥0} and (r + mZ) ∪ mZ is D(M,N(m)) for a suitable M. | PROVED-informal |
| Lemma 3 | Cross terms vanish between the target N(m) and the target of [III, Cor H]. | PROVED-informal, given large b_1 (Lemma 3.3) |
| Lemma 4 | Adding S¹ × S⁷ summands to a source makes every degree onto an aspherical target π_1-surjectively realised. | PROVED-informal |
| **Thm 5** | **Sign-selection principle.** Let E be one of the sets of Cor 2. Every c.e. A with 0 ∈ A, A ⊆ E and E ∩ (−A) ⊆ A is a mapping degree set of 8-manifolds. | PROVED-informal, given [III, Cor H] and [IV, Prop 1, Lemma 2] |
| **Thm A** | Let m ≥ 3, ρ ∈ Z with 2ρ ≢ 0 (mod m), and A c.e. with 0 ∈ A ⊆ (ρ + mZ) ∪ mZ. If A ∩ mZ is symmetric, or contained in Z_{≥0}, or contained in Z_{≤0}, then A = D(M,N) for closed oriented 8-manifolds. | PROVED-informal (corollary of Thm 5) |
| §7 | The new sets include {0} ∪ (1 + 3Z), {0} ∪ {n ≡ 1 (mod 4) : \|n\| prime}, and undecidable mixed-sign sets. They are not symmetric, not one-signed, not of the form R·F of [IV], and (when infinite with no element of mZ other than 0) contain no infinite progression through 0, so they lie outside the class C of Costoya–Muñoz–Valverde-Morales–Viruel. | PROVED-informal |
| Prop 8 | **Limit of sign selection.** If A = S ∩ E with S symmetric then E ∩ (−A ∖ A) = ∅. For the half-cofinite sets H(T) = {0} ∪ T ∪ Z_{<0} this forces E = H(T); so Z_{≤1} cannot be obtained by intersecting with symmetric sets. | PROVED-informal |
| Prop 9 | Sums of the sets of Thm 1 over one target never give Z_{≤1}. | PROVED-informal |
| Remark 10 | Z_{≤1} = {0,1} + Z_{≤0}; a target N with π_{n−1}(N) = 0 carrying sources with degree sets {0,1} and Z_{≤0} would realise it. | Reduction; OPEN |
| §9 | Z_{≤1}, general H(T), a union lemma, sets with A ∪ −A = Z. | OPEN |

## 1. What is used

* (Q1) [III, Cor H] and its construction: for every symmetric c.e. S ∋ 0 there are a closed oriented 3-manifold Y with H_1(Y;Z) torsion-free, a closed hyperbolic 3-manifold P with Isom(P) = 1, b_1(P) ≥ 2 and vol(P) > v_3‖Y‖, and 8-manifolds M_1, N_1 with D(M_1,N_1) = S. Here N_1 is the principal T²-bundle over P × T³ with Euler classes b_1 + t_1t_2, b_2 + t_2t_3, and M_1 the principal T²-bundle over P × Y with Euler classes b_ℓ + η_ℓ (b_1, b_2 ∈ H²(P;Z) rationally independent).
* (Q2) [I, Lemma 3.1]: every finite-index subgroup of π_1(N_1) has centraliser exactly the fibre subgroup Z².
* (Q3) [IV, Lemma 2]: every nonzero degree of D(M_1,N_1) is the degree of a π_1-surjective map.
* (Q4) [IV, Prop 1] (intersection principle; rests on the gluing lemma of Rong–Wang and Sun–Wang–Wu–Zheng, read as stated in Neofytidis, arXiv 2607.26926, Lemma 3.11): if π_{n−1}(N_i) = 0, D(M_i,N_j) = {0} for i ≠ j, and every nonzero d ∈ ∩_i D(M_i,N_i) is the degree of a π_1-surjective map M_i → N_i for each i, then D(#M_i, #N_i) = ∩_i D(M_i,N_i).
* (Q5) Connected sums of sources (Costoya–Muñoz–Viruel, arXiv 2301.13719, Lemma 3.1): if π_{n−1}(N) = 0 then D(#M_i, N) = Σ_i D(M_i,N).
* (Q6) [I, Lemma 3.2] (fibre preservation): let N be a principal T^r-bundle over an aspherical base B_N such that every finite-index subgroup of π_1N has centraliser the fibre Z^r, and M a principal T^r-bundle over B_M with rationally independent Euler classes. If deg f ≠ 0 then f is homotopic to a fibre-preserving map covering some g: B_M → B_N with fibre matrix K, g^*E = Ke, and deg f = det K · deg g. Conversely every (g,K) with g^*E = Ke is realised. (The proof in [I] uses nothing else.)
* (Q7) [II, (P2\*)]: for a closed hyperbolic 3-manifold P with Isom(P) = 1, every self-map of nonzero degree is homotopic to the identity.
* (Q8) If deg f ≠ 0 then f^*: H^*(N;Q) → H^*(M;Q) is injective (Poincaré duality).
* (Q9) Belolipetsky–Lubotzky (Invent. Math. 162 (2005)), as read in [II, §1.4]. We need slightly more than [II] states: hyperbolic P with Isom(P) = 1 and **b_1(P) arbitrarily large** (Lemma 3.3).
* Lagrange's four-square theorem.

## 2. Theorem 1: an 8-dimensional residue-class square theorem

Let P_E be a closed hyperbolic 3-manifold with Isom(P_E) = 1 and b_1(P_E) ≥ 2. Let b, b' ∈ H²(P_E;Z) be rationally independent, τ the generator of H²(T²;Z) for the target base torus and σ the same for the source base torus. Let m ≥ 1 and n_1, n_2 ∈ Z with n_2 ≠ 0.

* **Target N(m).** The principal T³-bundle over P_E × T² with Euler classes E_0 = b', E_1 = b + τ, E_2 = mτ.
* **Source M(n_1,n_2).** The principal T³-bundle over P_E × T² with Euler classes e_0 = b', e_1 = b + n_1σ, e_2 = n_2σ.

Both are closed, orientable, aspherical 8-manifolds; orient total spaces as base followed by fibre.

**Theorem 1.** D(M(n_1,n_2), N(m)) = {0} ∪ { (m/n_2)·d² : d ∈ Z, n_2 ∣ d − n_1, n_2 ∣ md }.

*Centraliser.* Let γ ∈ Γ = π_1N(m) lie over (q,v) ∈ Q_E × Z², Q_E = π_1P_E, and centralise a finite-index subgroup. Then q centralises a finite-index subgroup of the torsion-free hyperbolic group Q_E, so q = 1. The Euler classes have no H¹(P_E)⊗H¹(T²) part, so lifts of Q_E commute with lifts of Z². The commutator of lifts of v, w ∈ Z² is the fibre element (0, ω(v,w), mω(v,w)), ω = t_1∧t_2. If this vanishes for all w in a finite-index sublattice then v = 0. So the centraliser is the fibre Z³.

*Rational independence.* e_0, e_1, e_2 are rationally independent in H²(P_E × T²;Q) because b, b' are and n_2 ≠ 0.

*Proof of Theorem 1.* Let deg f ≠ 0. By (Q6), f covers g = (h, x): P_E × T² → P_E × T² with fibre matrix K, g^*E = Ke, deg f = det K · deg g. Write x^*t_i = a_i + ξ_i, a_i ∈ H¹(P_E), ξ_i ∈ H¹(T²), and d = ⟨ξ_1ξ_2,[T²]⟩.

* If h_*(Q_E) is trivial, h factors through T² up to homotopy and h^*ω_{P_E} = 0 (H³(T²) = 0), so deg g = 0.
* If h_*(Q_E) is cyclic and nontrivial, h_*(Z²) lies in its centraliser, the image of h_* is cyclic, h factors through S¹ and deg g = 0.
* Otherwise h_*(Z²) centralises a non-elementary subgroup, hence is trivial, h ≃ s∘pr_{P_E}, and either deg s = 0 (then deg g = 0) or s ≃ id by (Q7). Then deg g = d.

So assume h = pr_{P_E} and d ≠ 0; then ξ_1, ξ_2 are independent. The Künneth decomposition H²(P_E × T²;Z) = H²(P_E) ⊕ H¹(P_E)⊗H¹(T²) ⊕ H²(T²) holds integrally (T² is torsion-free). The mixed component of g^*E_1 is that of x^*τ, namely ±(a_1⊗ξ_2 − a_2⊗ξ_1), while Ke has no mixed component; independence of ξ_1, ξ_2 gives a_1 = a_2 = 0. Now g^*E_0 = b', g^*E_1 = b + dσ, g^*E_2 = mdσ. Comparing components (H²(P_E) rationally, H²(T²) integrally):

* row 0: K_00 = 1, K_01 = 0, K_02 n_2 = 0, so K_02 = 0;
* row 1: K_10 = 0, K_11 = 1, d = n_1 + K_12 n_2;
* row 2: K_20 = K_21 = 0, md = K_22 n_2.

So K is upper triangular with diagonal (1, 1, K_22), det K = md/n_2, and deg f = (md/n_2)·d. Integrality of K_12 and K_22 is exactly n_2 ∣ d − n_1 and n_2 ∣ md.

Conversely, for such d take x linear of degree d, h = pr_{P_E}, and K as displayed; then g^*E = Ke and (Q6) gives a map of degree md²/n_2. And 0 is the degree of a constant map. ∎

**Special pieces.** Write Q_m(n_1,n_2) for the set of Theorem 1.

* (P1) n_2 = −1: Q_m = {0} ∪ {−md² : d ∈ Z} (−1 divides everything). Likewise n_2 = 1 gives {md²}.
* (P2) (n_1, n_2) = (t, mt) with t ≠ 0: the conditions read mt ∣ d − t and mt ∣ md, i.e. d = tx with x ≡ 1 (mod m), and the value is tx². So Q_m(t, mt) = {0} ∪ {tx² : x ≡ 1 (mod m)}.

Theorem 1 is [II, Thm D] with an extra pinned circle (E_0 = e_0 = b') that raises the dimension from 7 to 8; the computation is unchanged.

## 3. Corollary 2: sign selectors

N(m) is aspherical, so (Q5) applies.

**Corollary 2.** Let m ≥ 1 and r > 0.

(a) For M^- = M(r, mr) # (#_4 M(0,−1)): D(M^-, N(m)) = E^-_{r,m} := (r + mZ) ∪ (−mZ_{≥0}).
(b) For r' < 0 with r' ≡ r (mod m) and M^+ = M(r', mr') # (#_4 M(0,1)): D(M^+, N(m)) = E^+_{r,m} := (r + mZ) ∪ mZ_{≥0}.
(c) For M^± = M(r, mr) # (#_4 M(0,1)) # (#_4 M(0,−1)): D(M^±, N(m)) = E^±_{r,m} := (r + mZ) ∪ mZ.

*Proof.* (a) By (Q5) and (P1), (P2), the degree set is {εrx² − m(y_1² + … + y_4²) : ε ∈ {0,1}, x ≡ 1 (mod m), y ∈ Z⁴}. With ε = 0 this is −mZ_{≥0} (Lagrange). With ε = 1 every value is ≡ r (mod m), since x² ≡ 1. Conversely, for n ≡ r (mod m) choose x ≡ 1 (mod m) with rx² ≥ n; then rx² − n is a nonnegative multiple of m, hence m times a sum of four squares. (b) The same with signs reversed: r'x² ≤ n for large x, and n − r'x² ∈ mZ_{≥0}. (c) Combine: ε = 0 gives mZ_{≥0} − mZ_{≥0} = mZ, ε = 1 gives r + mZ. ∎

**Sign selection.** E^-_{r,m} ∩ (−E^-_{r,m}) = {0} when m ∤ r and m ∤ 2r: if n ≠ 0 and ±n ∈ E, then either both lie in r + mZ (so 2r ≡ 0), or one lies in r + mZ and the other in mZ (so r ≡ 0), or both lie in −mZ_{>0} (impossible). The same holds for E^+_{r,m}. For E^±_{r,m} one has E ∩ (−E) = mZ.

## 4. Lemma 3: cross terms

Fix a symmetric c.e. S ∋ 0 and the data (Y, P, M_1, N_1) of (Q1). Choose P_E as in §2 with, in addition,

(★) b_1(P_E) ≥ b_1(P) + b_1(Y) − 1.

**Lemma 3.1 (larger fibre into smaller centre).** Let M be a principal T³-bundle over an aspherical base. Then D(M, N_1) = {0}. In particular D(M(n_1,n_2), N_1) = {0}.

*Proof.* Let deg f ≠ 0 and Φ = f_*. Then Φ(π_1M) has finite index (otherwise f lifts to an infinite cover, whose top homology vanishes). The fibre group Z³ is central in π_1M, so Φ(Z³) centralises the finite-index subgroup Φ(π_1M), and lies in the fibre Z² of π_1N_1 by (Q2). The homomorphism Z³ → Z² has a kernel containing a primitive vector v. The circle subgroup S¹_v ⊂ T³ acts freely and M → M/S¹_v is a principal circle bundle over a closed aspherical 7-manifold, with π_1(M/S¹_v) = π_1M/⟨v⟩. Since Φ(v) = 1 and N_1 is aspherical, f is homotopic to a map that factors through M/S¹_v, so deg f = 0, a contradiction. ∎

**Lemma 3.2 (Betti numbers).** D(M_1, N(m)) = {0} under (★).

*Proof.* For a principal torus bundle with rationally independent Euler classes, the Serre spectral sequence gives H¹(total;Q) = H¹(base;Q), because d_2: H¹(fibre) → H²(base) is injective. Hence b_1(M_1) = b_1(P) + b_1(Y) and b_1(N(m)) = b_1(P_E) + 2 > b_1(M_1) by (★). A map of nonzero degree would induce an injection H¹(N(m);Q) → H¹(M_1;Q) by (Q8). ∎

**Lemma 3.3 (existence of P_E).** For every B there is a closed orientable hyperbolic 3-manifold P_E with Isom(P_E) = 1 and b_1(P_E) ≥ B.

*Proof from the reading of [BL] in [II, §1.4].* In the notation recalled there, P = B\H³ with B = AC, B ∩ Δ = A ⊇ M and Δ/M free of rank r ≥ 2, and B surjects onto A/M, which is free of rank 1 + [Δ:A](r − 1) by Schreier. So b_1(P) ≥ 1 + [Δ:A]. It remains to see that [Δ:A] is unbounded. Since D = ΔC and C ⊆ B, the cosets δB (δ ∈ Δ) cover D, and δB = δ'B iff δ^{−1}δ' ∈ B ∩ Δ = A; so [D:B] ≤ [Δ:A]. The construction gives infinitely many distinct B of finite index in the finitely generated group Γ, so [Γ:B] = [Γ:D][D:B] is unbounded, and so is [Δ:A]. ∎

This inherits the weakest step of [II]: b_1 is read off the proof of [BL], not from a stated theorem.

## 5. Lemma 4: π_1-surjective realisation

**Lemma 4.** Let N be aspherical of dimension n ≥ 3 with π_1N generated by γ_1, …, γ_k, and let M' = M # (#_k S¹ × S^{n−1}). Then D(M',N) = D(M,N), and every element of D(M,N) is the degree of a π_1-surjective map M' → N.

*Proof.* A map S¹ × S^{n−1} → N is determined up to homotopy by its π_1-homomorphism, so it factors through S¹ and has degree 0. By (Q5), D(M',N) = D(M,N) + {0}. Given f: M → N of degree d, made based, and g_i: S¹ × S^{n−1} → S¹ → N sending the circle to γ_i, compose the pinch map M' → M ∨ ⋁_i(S¹ × S^{n−1}) with f ∨ ⋁g_i. The pinch map has degree one on each summand and is an isomorphism on π_1 onto the free product, so the composite has degree d and its π_1-image contains every γ_i. ∎

## 6. The sign-selection principle and Theorem A

**Theorem 5.** Let m ≥ 1, r > 0, and E ∈ {E^-_{r,m}, E^+_{r,m}, E^±_{r,m}}. Let A ⊆ Z be computably enumerable with 0 ∈ A, A ⊆ E and E ∩ (−A) ⊆ A. Then A = D(M,N) for closed oriented connected 8-manifolds M, N.

*Proof.* S = A ∪ (−A) is symmetric, computably enumerable and contains 0, so (Q1) gives (M_1, N_1) with D(M_1,N_1) = S. Then

S ∩ E = (A ∩ E) ∪ ((−A) ∩ E) = A,

since A ⊆ E and (−A) ∩ E ⊆ A. Choose P_E by Lemma 3.3 satisfying (★) (this choice is made after Y and P), let N_E = N(m), let M_E be the source of Corollary 2 for E, and let M_E' = M_E # (#_k S¹ × S⁷) with k the number of generators of a finite generating set of π_1N_E. Apply (Q4) to (M_1,N_1) and (M_E',N_E):

1. N_1 and N_E are aspherical, so π_7 = 0.
2. D(M_1,N_E) = {0} by Lemma 3.2. D(M_E',N_1) = Σ D(summands, N_1) by (Q5); each summand M(n_1,n_2) gives {0} by Lemma 3.1, and each S¹ × S⁷ gives {0}.
3. Nonzero degrees in S ∩ E are realised π_1-surjectively on M_1 → N_1 by (Q3) and on M_E' → N_E by Lemma 4 together with D(M_E',N_E) = D(M_E,N_E) = E.

Hence D(M_1 # M_E', N_1 # N_E) = S ∩ E = A. ∎

**Theorem A.** Let m ≥ 3, ρ ∈ Z with 2ρ ≢ 0 (mod m), and A c.e. with 0 ∈ A ⊆ (ρ + mZ) ∪ mZ. Suppose A ∩ mZ is symmetric, or contained in Z_{≥0}, or contained in Z_{≤0}. Then A is a mapping degree set of closed oriented 8-manifolds.

*Proof.* Note ρ ≢ 0 (mod m). Take r > 0 with r ≡ ρ and E = E^±_{r,m}, E^+_{r,m} or E^-_{r,m} respectively. Then A ⊆ E. The set −A is contained in (−ρ + mZ) ∪ mZ, and (−ρ + mZ) ∩ E = ∅ because −ρ ≢ ρ and −ρ ≢ 0 (mod m). So (−A) ∩ E = (−(A ∩ mZ)) ∩ E. In the symmetric case this is A ∩ mZ ⊆ A. In the case A ∩ mZ ⊆ Z_{≥0} with E = E^+, the set −(A ∩ mZ) ⊆ −mZ_{≥0} meets E^+ only in 0 ∈ A. Likewise for Z_{≤0} with E^-. Theorem 5 applies. ∎

**Remark (one-signed and symmetric cases recovered).** Taking A ⊆ mZ recovers, inside mZ, the symmetric and one-signed theorems of [III], [IV] (for subsets of mZ); the new content is the residue class ρ + mZ.

## 7. Examples, and comparison with known classes

**Examples.** Each of the following is a mapping degree set of 8-manifolds by Theorem A (with A ∩ mZ = {0}):

1. A_1 = {0} ∪ (1 + 3Z) = {0, 1, −2, 4, −5, 7, …}.
2. A_2 = {0} ∪ {n ≡ 1 (mod 4) : |n| is prime} = {0, 5, 13, 17, 29, …} ∪ {−3, −7, −11, −19, …}.
3. A_3 = {0} ∪ {3k + 1 : k ∈ K} ∪ {−3k − 2 : k ∈ K}, for K ⊆ Z_{≥0} computably enumerable and undecidable (e.g. the halting set). A_3 is undecidable and has infinitely many elements of each sign if K is infinite.
4. With m = 3, ρ = 1 and A ∩ 3Z symmetric: {0} ∪ ±{3p : p prime} ∪ {1 + 3p : p prime}.

**Proposition 7.** Let A be infinite, with A ∖ {0} ⊆ ρ + mZ (m ≥ 3, 2ρ ≢ 0), and suppose A has infinitely many positive and infinitely many negative elements (A_1, A_2, and A_3 for infinite K). Then:

(a) A is not symmetric and not contained in Z_{≥0} or Z_{≤0}.
(b) A contains no set {kd : k ≥ 1} with d ≠ 0. Hence A is not in the class C of arXiv 2607.27993 (sets obtained from additive submonoids of Z by finitely many sums and products), since every infinite set of C contains such a set.
(c) A_1 and A_2 are not of the form R·F with R ⊆ Z_{≥0} or R ⊆ Z_{≤0} computably enumerable and F finite (the class of [IV, Cor 4]).

*Proof.* (a) a ∈ A ∖ {0} gives a ≡ ρ, −a ≡ −ρ ≢ ρ, so −a ∉ A. (b) If kd ∈ A for all k ≥ 1, then d ≡ 2d ≡ ρ, so d ≡ 0 ≡ ρ, a contradiction. For C: additive submonoids contain 0, and sums and products of sets containing 0 contain 0. An infinite submonoid contains {kd} for any nonzero element d. If X + Y is infinite then X or Y is infinite, say X ⊇ {kd}, and then X + Y ⊇ {kd + 0}. If X·Y is infinite then one factor, say X, is infinite with X ⊇ {kd}, and Y ≠ {0}; for y ∈ Y ∖ {0}, XY ⊇ {k(dy)}. By induction every infinite set of C contains some {kd}. (c) Suppose A = R·F with R ⊆ Z_{≥0} (the other case is symmetric). Every positive prime p in A equals f·s with f ∈ F, f > 0, s ∈ R; as F is finite and p is prime, f = 1 for all but finitely many such p, so 1 ∈ F and these p lie in R. Every negative −q in A (q prime) similarly forces −1 ∈ F and q ∈ R for infinitely many q. Then 1·q = q ∈ A, but q > 0 and −q ∈ A contradict (a). For A_1 apply the same argument to the primes q ≡ 2 (mod 3) (−q ∈ A_1) and p ≡ 1 (mod 3) (p ∈ A_1). ∎

The sources we checked (arXiv 2109.13790, 2301.13719, 2303.11922, 2607.26926, 2607.27993, and the earlier folders of this repository) contain asymmetric mixed-sign infinite sets of two kinds: unions of full residue classes mod |π_1(N)| for spherical space-form targets (2607.26926, Example 2.11; these contain |π_1(N)|Z) and sums of residue-class squares ([II, Cor D2]). None contains A_1, A_2 or any undecidable mixed-sign asymmetric set. We make no novelty claim beyond this comparison.

## 8. Limits: Z_{≤1} and the half-cofinite sets

Write H(T) = {0} ∪ T ∪ Z_{<0} for T ⊆ Z_{>0}. By [IV, Prop 5] every c.e. set containing 0 is an intersection H(A_+) ∩ (−H(A_−)); Z_{≤1} = H({1}) is the case named open in arXiv 2607.27993.

**Proposition 8.** If A = S ∩ E with S symmetric, then A ⊆ E and E ∩ (−A ∖ A) = ∅. If A ∪ (−A) = Z, in particular if A = H(T), then E = A.

*Proof.* S ⊇ A ∪ (−A), so (−A) ∩ E ⊆ S ∩ E = A. If A ∪ (−A) = Z, then E ⊆ A ∪ (Z ∖ (−A ∖ A)) = A ∪ (Z ∖ (Z ∖ A)) = A, because −A ∖ A = Z ∖ A. For H(T): H(T) ∪ −H(T) ⊇ Z_{<0} ∪ Z_{>0} ∪ {0}. ∎

So intersecting with symmetric sets, the mechanism of Theorem 5 and of [IV, Thm 3], cannot reach Z_{≤1}, any H(T), or any set with A ∪ (−A) = Z, such as {0} ∪ {odd n > 0} ∪ {even n < 0}.

**Proposition 9.** Let M be a connected sum of sources M(n_1,n_2) (any n_1, n_2 ≠ 0) and copies of S¹ × S⁷. If D(M, N(m)) is bounded above, it is contained in Z_{≤0}. In particular it is never Z_{≤1}.

*Proof.* By (Q5) the set is Σ_i Q_m(n_1^{(i)}, n_2^{(i)}), a sum of sets containing 0. Each summand is {0} or {0} ∪ {(m/n_2)d² : d in a nonempty union of residue classes}, which is unbounded of the sign of m/n_2. A sum of sets containing 0 contains each summand, so if it is bounded above every nonzero summand has m/n_2 < 0, and then every summand is ⊆ Z_{≤0}. ∎

**Lemma P (from [O]).** If D(M,N) is infinite and primitive (no a with |a| ≥ 2 has aD ⊆ D), then N is inflexible. Z_{≤1} is primitive: for a ≥ 2, a·(−1) ∉ Z_{≤1}; for a ≤ −2, a·1 ∉ Z_{≤1}. So any target for Z_{≤1} has D(N,N) finite. The targets N(m) are flexible (Q_m(1,m) = {0} ∪ {d² : d ≡ 1 (mod m)} = D(N(m),N(m))), which is another reason why Proposition 9 must hold. Simply connected targets such as CP⁴ give value sets of quartic forms, closed under multiplication by k⁴, so they fail as well.

**Remark 10 (a reduction).** Z_{≤1} = {0,1} + Z_{≤0}. So if a closed n-manifold N with π_{n−1}(N) = 0 admits sources M_a, M_b with D(M_a,N) = {0,1} and D(M_b,N) = Z_{≤0}, then D(M_a # M_b, N) = Z_{≤1} by (Q5). In the same way {0, k} + Z_{≤0} = Z_{≤k} for every k ≥ 1, so a source with degree set {0, k} would give Z_{≤k}. By Lemma P such an N must be inflexible, and it must be chiral (−1 ∉ D(N,N)). We do not know such an N. HP² has π_7 = 0 and admits sources with degree set Z_{≤0} (connected sums of copies of −HP²), but we found no source with degree set {0,1}.

## 9. Open questions

1. Z_{≤1}, and more generally H(T) for c.e. T (with the side conditions of [IV, Prop 5] this would give every c.e. set). Proposition 8 shows intersection with symmetric sets cannot help; Remark 10 isolates a sufficient target.
2. A union lemma: is D_1 ∪ D_2 a degree set whenever D_1, D_2 are? Even the case D_1 finite would give Z_{≤1}.
3. Sets with A ∪ (−A) = Z other than Z, e.g. {0} ∪ {odd n > 0} ∪ {even n < 0}.
4. Sign-selecting A (A ∩ −A = {0}) that lie in no single residue class ρ + mZ (together with one-signed parts of mZ), e.g. {0, 1, −2, 3, −4, 5, …}: same as question 3.
5. Dimension: everything here is in dimension 8, as in [III], [IV].

## 10. What it rests on; weakest steps

* [III, Cor H] and through it [II, Thm A\*] (Mostow rigidity, Gromov's inequality, Belolipetsky–Lubotzky), Sullivan's realisation theorem with torsion-free H_1 (cited from memory in [I]–[III]), and Davis–Putnam–Robinson–Matiyasevich.
* [IV, Prop 1, Lemma 2] and the gluing lemma of Rong–Wang (1992) and Sun–Wang–Wu–Zheng (2012), read only as stated in arXiv 2607.26926, Lemma 3.11.
* Costoya–Muñoz–Viruel, arXiv 2301.13719, Lemma 3.1 (sums over aspherical targets).
* [I, Lemma 3.2] and [II, Thm D], whose computation is repeated in §2.

Weakest steps:

1. Lemma 3.3: large b_1(P_E) with Isom(P_E) = 1 is read off the proof of Belolipetsky–Lubotzky, as in [II, §1.4], with one more line (the index bound [D:B] ≤ [Δ:A]). A different route to Lemma 3.2 avoiding (★), for instance a direct computation of degrees M_1 → N(m) via fibre integration, was not completed.
2. Everything inherited from [III, Cor H] and the quoted gluing lemma.
3. Orientation conventions: we orient every bundle as base followed by fibre for both source and target, so deg f = det K · deg g carries no extra sign. A global sign error would replace each E by −E; it is corrected by reversing the orientation of N(m), since D(M,−N) = −D(M,N). Theorem A is unaffected in any case: its hypothesis is invariant under replacing ρ by −ρ and swapping the two one-signed cases.
