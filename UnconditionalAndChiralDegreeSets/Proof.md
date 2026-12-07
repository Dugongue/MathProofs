# Mapping degree sets II: removing the rigidity hypothesis, residue-class squares, and a limit of polynomial images

Informal written proofs, checked once by hand, not independently audited. Date 2026-12-06. No computation is used in any proof.

This continues the folder **PolynomialMappingDegreeSets** of this repository, cited as [I]. Notation follows [I]: D(M,N) is the set of degrees of maps M → N between closed oriented connected manifolds of equal dimension; S(μ;η_1,η_2) = {⟨ξ_1ξ_2ξ_3,[Y]⟩ : ξ_1∪ξ_2 = η_1, ξ_2∪ξ_3 = η_2}.

## 0. Results and status

| | Statement | Status |
|---|---|---|
| §1 | Hypothesis (H_P) of [I] is not needed. Theorem A of [I] holds with any closed orientable hyperbolic 3-manifold P with trivial isometry group, b_1(P) ≥ 2 and vol(P) > v_3‖Y‖; such P exist with arbitrarily large volume by the proof of Belolipetsky–Lubotzky. Theorems A and C of [I] become unconditional (modulo cited classical theorems). | Proved (informal) |
| §2 | {0} ∪ {n²} and {0} ∪ Z_{≥0} are already known degree sets; an elementary family D(#ε_iCPⁿ, CPⁿ) = {Σ ε_ik_iⁿ}. Correction to a novelty remark of [I]. | Known / elementary |
| §3 | Parity lemma: torus-base designs of odd base rank only give symmetric sets. | Proved (informal) |
| §4 | **Theorem D.** For all m ≥ 1 and a ∈ Z, {0} ∪ {d² : d ≡ a (mod m)} is a mapping degree set of closed oriented 7-manifolds (and a general two-parameter family; sums over a common target). | Proved (informal) |
| §5 | A four-coordinate design on Y³ × S¹ always gives finite sets. | Route ruled out (proof) |
| §6 | **Lemma E.** In {0} ∪ ±Q(Zⁿ), Q a nonconstant integer polynomial, every nonzero element has infinitely many multiples. So {0} ∪ ±{primes} is never of this form; the general computably enumerable case needs polynomial images restricted to Diophantine sets, and every symmetric c.e. set containing 0 has the form {0} ∪ ±{y_1 : P(y) = 0}. | Proved (informal) |
| §7 | Asymmetric {0} ∪ q(Z) for general q; progressions with finitely many positive terms; general c.e. sets. | Open |

## 1. Removing (H_P)

### 1.1 What the proof of Theorem A in [I] uses

Reading [I, §3] line by line: Lemma 3.1 needs that no nontrivial element of Q = π_1P centralises a finite-index subgroup; Lemma 3.2 needs b_1, b_2 ∈ H²(P;Z) rationally independent; Cases A and B need cyclic centralisers and "every self-map of nonzero degree is homotopic to the identity". The hypothesis b_1(P) = 2 entered only through (P3) of [I], used in Case A (the H²(P)-comparison) and in Case C. Both uses can be removed.

### 1.2 Hypotheses

(H*) P is a closed orientable hyperbolic 3-manifold with Isom(P) = 1 and b_1(P) ≥ 2. For a given Y we also ask vol(P) > v_3·‖Y‖, where ‖·‖ is simplicial volume and v_3 the volume of the regular ideal tetrahedron. Choose rationally independent b_1, b_2 ∈ H²(P;Z) (possible since b_2(P) = b_1(P) ≥ 2).

**(P2\*)** Every self-map σ of P with deg σ ≠ 0 is homotopic to id_P.
*Proof.* ‖P‖ = vol(P)/v_3 > 0 (Gromov, Thurston), so |deg σ| ≤ 1. A map of degree ±1 is π_1-surjective. Q is finitely generated and linear, hence residually finite (Mal'cev) and Hopfian, so σ_* is an automorphism. By Mostow rigidity Out(Q) ≅ Isom(P) = 1, so σ_* is inner, and σ ≃ id_P because P is aspherical. ∎

### 1.3 The revised case analysis

Keep the notation of [I, §3]: g = (h,x): P × Y → P × T³, x_i = a_i + ξ_i with a_i ∈ H¹(P), ξ_i ∈ H¹(Y), and deg f = det K · deg g.

*Case A* (h_*(Q × 1) non-elementary). As in [I], h ≃ σ∘pr_P; if deg σ = 0 then deg g = 0, otherwise σ ≃ id by (P2\*) and deg g = μ_Y(ξ_1,ξ_2,ξ_3), since only the H⁰(P)⊗H³(Y) part of x_1x_2x_3 pairs with ω_P × 1. Suppose deg f ≠ 0. Then μ_Y(ξ) ≠ 0, so ξ_1, ξ_2, ξ_3 are linearly independent over Q. The H¹(P)⊗H¹(Y) component of g^*E_1 = Σ_ℓ K_{1ℓ}e_ℓ reads

a_1⊗ξ_2 − a_2⊗ξ_1 = 0,

because the e_ℓ have no mixed component (H¹(P)⊗H¹(Y) embeds in H²(P × Y;Z) by Künneth, both groups being free). Since ξ_1, ξ_2 are independent, a_1 = a_2 = 0; the E_2 component a_2⊗ξ_3 − a_3⊗ξ_2 = 0 then gives a_3 = 0. With a = 0 the H²(P) component is b_ℓ = Σ_ℓ' K_{ℓℓ'}b_ℓ', so K = I, and the H²(Y) component gives ξ_1ξ_2 = η_1, ξ_2ξ_3 = η_2. Hence deg f = μ_Y(ξ) with ξ a solution. No property of cup products in P was used.

*Case B* (h_*(Q × 1) cyclic and nontrivial) is unchanged: h factors through S¹ and deg g = 0.

*Case C* (h_*(Q × 1) = 1). Then h ≃ h'∘pr_Y with h': Y → P, and deg g = ±⟨a_1a_2a_3,[P]⟩·deg h'. Gromov's inequality ‖Y‖ ≥ |deg h'|·‖P‖ together with ‖P‖ = vol(P)/v_3 > ‖Y‖ gives deg h' = 0.

The converse (every solution ξ is realised by g = (pr_P, ξ) with K = I) and Lemma 3.3 of [I] (D(N,N) = {0, ±1}; here Y = T³ and ‖T³‖ = 0) are unchanged.

**Theorem A\*.** For every closed oriented 3-manifold Y with H_1(Y;Z) torsion-free and all η_1, η_2 ∈ H²(Y;Z) there are closed oriented 8-manifolds M, N with D(M,N) = {0} ∪ S(μ_Y;η_1,η_2). *Status: proved (informal), given Lemma 1.4.*

**Theorem C\*.** For every Q in the class 𝒬_n of [I, §5] (in particular every one-variable integer polynomial), {0} ∪ Q(Zⁿ) ∪ −Q(Zⁿ) is a mapping degree set of closed oriented 8-manifolds. *Status: proved (informal).* Order of choices: Theorem B of [I] gives (μ,α,γ); Sullivan's realisation theorem gives Y; Lemma 1.4 gives P with vol(P) > v_3‖Y‖.

### 1.4 Existence of P

**Lemma 1.4.** For every V > 0 there is a closed orientable hyperbolic 3-manifold P with Isom(P) = 1, b_1(P) ≥ 2 and vol(P) > V.

*Source.* M. Belolipetsky and A. Lubotzky, *Finite groups and hyperbolic manifolds*, Invent. Math. 162 (2005), arXiv:math/0406607 [BL]. The statement of [BL, Theorem 1.1] does not mention Betti numbers; the bound b_1 ≥ 2 is read off from the proof, using only the following items of [BL]:

* §3, setting: Γ finitely generated, Δ a finite-index normal subgroup, M ⊲ Δ with Δ/M free of rank r ≥ 2, N = N_Γ(M), C = C_N(Δ/M) the kernel of the conjugation action on Δ/M, D = ΔC, and the displayed identity D/M = Δ/M × C/M with C/M finite.
* Theorem 3.1 and its proof, case G = {e}: a subgroup A of finite index in Δ with M ⊆ A, and B = AC with B ∩ Δ = A and N_Γ(B) = B; different choices of the parameter x give infinitely many such B.
* Proposition 4.1 (n = 3): Γ a maximal cocompact non-arithmetic lattice in Isom(H³), equal to the commensurator of a Gromov–Piatetski-Shapiro lattice, with D torsion-free; hence N_{Isom(H³)}(B) = N_Γ(B), and Isom(B\H³) ≅ N_Γ(B)/B = 1 (end of §4).
* Remark 5.3: D lies in a principal congruence subgroup inside SO_0(3,1), so B\H³ is orientable.
* Proposition 2.2 (Schreier): a subgroup of index k in a free group of rank r is free of rank 1 + k(r − 1).

*Proof.* Let P = B\H³. It is compact (Γ cocompact), a manifold (B ⊆ D torsion-free), orientable, and Isom(P) = 1. Since A ⊆ Δ, C ⊆ D, [C,Δ] ⊆ M and A ∩ C ⊆ Δ ∩ C = M, the internal direct product D/M = Δ/M × C/M restricts to B/M = A/M × C/M. Projecting onto the first factor gives an epimorphism B → A/M. A/M has finite index in Δ/M ≅ F_r, so it is free of rank at least 1 + (r − 1) ≥ 2. Hence H_1(P;Z) surjects onto Z², so b_1(P) ≥ 2. Infinitely many distinct finite-index subgroups B of the finitely generated group Γ have unbounded index, and vol(P) = [Γ:B]·vol(Γ\H³). ∎

### 1.5 Remarks

* Isometries are harmless when they act on span(b_1,b_2) by diagonal matrices with entries ±1, in either orientation: the substitution ξ_1 ↦ ε_1ξ_1, ξ_3 ↦ ε_2ξ_3 shows S(μ;ε_1η_1,ε_2η_2) = ε_1ε_2·S = S, since S is symmetric. Not needed after Lemma 1.4.
* In dimension k ≥ 4 a hyperbolic P with trivial isometry group and b_2(P) ≥ 2 would work without any volume condition (Case C vanishes for degree reasons), but [BL] controls b_1, not b_2.

## 2. Known asymmetric sets, and a correction to [I]

* D(CPⁿ,CPⁿ) = {kⁿ : k ∈ Z} (Neofytidis–Sun–Tian–Wang–Wang, arXiv 2303.11922, Example 1.6). In particular {0} ∪ {n²} = D(CP²,CP²), and ±{cubes} = D(CP³,CP³).
* Z_{≥0} is a mapping degree set (Costoya–Muñoz–Valverde-Morales–Viruel, arXiv 2607.27993, Example 2.2(1)(a)).
* Elementary family (likely folklore). For a closed oriented 2n-manifold M, homotopy classes M → CPⁿ correspond to classes y ∈ H²(M;Z), since CPⁿ → CP^∞ is (2n+1)-connected, and the degree is ⟨yⁿ,[M]⟩. For M = #_{i=1}^s ε_iCPⁿ (ε_i an orientation sign) the cross terms vanish, so D(M,CPⁿ) = {Σ ε_ik_iⁿ : k ∈ Z^s}. With n = 2, s = 4 and all ε_i = +1 this is Z_{≥0} (Lagrange). For n = 2 and any M, D(M,CP²) is the value set of the intersection form of M.

**Correction.** [I] says that {±n²} "contains no infinite arithmetic progression, so it is outside every class realised in the literature". The first half is true. The second is not justified by that argument: {kⁿ} (above) and the norm-form value sets D(X,X) of 2607.27993 (Proposition 3.1, Remark 3.2) are realised and contain no infinite progression. What remains new in Theorem C of [I] is the realisation of {0} ∪ ±q(Z) for every one-variable q, including non-multiplicative sets such as ±{n² + 1}.

## 3. Parity lemma

**Lemma 3.1.** Let N be a principal T^r-bundle over P × T^m with Euler classes E_ℓ = b_ℓ + ω_ℓ, ω_ℓ ∈ ∧²H¹(T^m), b_ℓ ∈ H²(P) (some b_ℓ may vanish). If m is odd, then −1 ∈ D(N,N), and every D(M,N) is symmetric.
*Proof.* id_P × (−I) pulls every E_ℓ back to itself, since 2-forms are even. By the converse part of [I, Lemma 3.2] there is a bundle self-map with fibre matrix I, of degree det(−I) = −1. Composition gives D = −D. ∎

So in this framework a 3-manifold Y (m = 3) can never give an asymmetric set, whatever pins are used. Mixed pins c⊗t_i with c ∈ H¹(P) break the symmetry, but they force ξ_i to equal a fixed class, and a fixed x, y or z makes the output constant (x fixed: D = γ(x_0); z fixed: D = α(z_0); y fixed: [I, Prop. 4.1]). Even base rank is needed.

## 4. Theorem D: squares in a residue class

Let P be as in Lemma 1.4 (only Isom(P) = 1 and b_1(P) ≥ 1 are used; no volume condition). Fix b ∈ H²(P;Z) of infinite order and integers c_1, c_2, n_1, n_2 with c_2 ≠ 0 and n_2 ≠ 0. Let τ and σ be the fundamental classes of the target and source 2-tori.

* Target N⁷: the principal T²-bundle over P × T² with Euler classes E_1 = b + c_1τ, E_2 = c_2τ.
* Source M⁷: the principal T²-bundle over P × T² with Euler classes e_1 = b + n_1σ, e_2 = n_2σ.

**Theorem D.** D(M,N) = {0} ∪ { (c_2/n_2)·d² : d ∈ Z, n_2 | c_1d − n_1, n_2 | c_2d }.

*Proof.* *Centraliser.* An element of π_1N over (q,v) ∈ Q × Z² that centralises a finite-index subgroup has q = 1 (centralisers in Q), and its commutator with a lift of w ∈ Z² is (c_1ω(v,w), c_2ω(v,w)) with ω = t_1∧t_2; since c_2 ≠ 0 this forces v = 0. The Euler classes have no mixed P/T² term, so lifts of Q commute with lifts of Z². Hence the centraliser is the fibre Z², and [I, Lemma 3.2] applies verbatim (e_1, e_2 are rationally independent because n_2 ≠ 0 and b has infinite order): every map of nonzero degree is homotopic to a bundle map over some g = (h,x) with fibre matrix K, g^*E = Ke and deg f = det K · deg g.

*Cases.* If h_*(Q) is cyclic, deg g = 0 as in [I]. If h_*(Q) = 1, then h^*ω_P comes from H³(T²) = 0, so deg g = 0. Otherwise h ≃ pr_P by (P2\*) and deg g = d := ⟨ξ_1ξ_2,[T²]⟩. If d ≠ 0, then ξ_1, ξ_2 are independent and the mixed component of g^*E_2, c_2(a_1⊗ξ_2 − a_2⊗ξ_1) = 0, gives a_1 = a_2 = 0. The H²(P) components give b = K_{11}b and 0 = K_{21}b, so K_{11} = 1 and K_{21} = 0. The σ components give

c_1d = n_1 + K_{12}n_2,  c_2d = K_{22}n_2.

So deg f = det K · d = K_{22}d = c_2d²/n_2, and integrality of K_{12}, K_{22} is exactly the two divisibility conditions.

*Converse.* For d satisfying them, take g = (pr_P, A) with A: T² → T² of degree d, and K with rows (1, (c_1d − n_1)/n_2) and (0, c_2d/n_2). Then g^*E = Ke, and the converse part of [I, Lemma 3.2] gives a map of degree c_2d²/n_2. ∎

**Corollary D1.** With c_1 = 1, c_2 = m and (n_1,n_2) = (a, m): D(M,N) = {0} ∪ {d² : d ≡ a (mod m)}. With n_2 = −m: {0} ∪ {−d² : d ≡ a (mod m)}. The target has D(N,N) = {0} ∪ {d² : d ≡ 1 (mod m)}, which does not contain −1.

**Corollary D2 (sums over one target).** N is aspherical, so by the connected-sum lemma (2303.11922, Lemma 3.5; 2607.27993, Lemma 3.3) D(#_iM_i, N) = Σ_i D(M_i,N). Hence for fixed m every sumset Σ_i ε_i({0} ∪ {d² : d ≡ a_i (mod m)}), ε_i = ±1, is a mapping degree set.

**Comparison with known classes.** For m ≥ 3 and a ≢ 0, ±1 (mod m), the set A = {0} ∪ {d² : d ≡ a (mod m)} is:
* not multiplicatively closed (m = 5, a = 2: 4, 9 ∈ A but 36 ∉ A), so it is not a self-mapping degree set;
* infinite without an infinite arithmetic progression, so it lies outside the classes realised in 2607.27993 (every infinite set in their class C contains an infinite progression);
* not the value set of an integral quadratic form (9 = Q(y) would give Q(2y) = 36), so it is not D(M,CP²) for any M.

We did not find it in the sources we read. For m = 2 the set {0} ∪ {(2k+1)²} may already occur among self-mapping degree sets of 3-manifolds computed by Sun–Wang–Wu–Zheng (Osaka J. Math. 49 (2012)); this was not checked.

## 5. A ruled-out route: four coordinates on Y³ × S¹

Lemma 3.1 forces even base rank; the first even case with a 3-manifold-like source is m = 4 with the star constraints ξ_1∪ξ_j = η_j (j = 2,3,4) and degree Ω = ⟨ξ_1ξ_2ξ_3ξ_4,[Y⁴]⟩. Its target is chiral (on T⁴ the constraints force ξ_1 = λt_1, λ = ±1, and degree λ⁴ = 1).

**Proposition 5.1.** For Y⁴ = Y³ × S¹, and more generally any mapping torus of a closed 3-manifold, the star degree set is finite.
*Proof.* Let θ be the circle class; write ξ_i = u_i + s_iθ, η_j = η_j' + ζ_jθ, and let α_j be the functional of η_j' as in [I, §4]. The constraints are μ(u_1,u_j,·) = α_j and s_ju_1 − s_1u_j = ζ_j, and Ω = s_1μ(u_2,u_3,u_4) − s_2α_3(u_4) + s_3α_2(u_4) − s_4α_2(u_3) (fixed sign convention).
* If s_1 ≠ 0: u_j = (s_ju_1 − ζ_j)/s_1, hence μ(u_1,ζ_j,·) = −s_1α_j. Substituting, every term cancels except Ω = −μ(ζ_2,ζ_3,ζ_4)/s_1², a finite set of values.
* If s_1 = 0 and u_1 ≠ 0: s_ju_1 = ζ_j. If all ζ_j vanish, all s_j vanish and Ω = 0. Otherwise u_1 is one of finitely many fixed vectors, the s_j are then fixed, and each α_i(u_k) = −α_k(u_i') depends only on fixed data.
* If s_1 = 0 and u_1 = 0, then ξ_1 = 0 and Ω = 0.
For a mapping torus the same algebra holds: H¹ = Zθ ⊕ (invariant classes), θ² = 0, and the θ-part of a product is s_ju_1 − s_1u_j. ∎

A useful four-dimensional source therefore needs a cup structure on H¹ that is not of this fibred form, together with a realisation theorem for it. We have neither.

## 6. Polynomial images cannot reach all c.e. sets

**Lemma E.** Let Q ∈ Z[y_1,…,y_n] be nonconstant and S = {0} ∪ Q(Zⁿ) ∪ −Q(Zⁿ). Every s ∈ S∖{0} has infinitely many distinct multiples in S.
*Proof.* Replacing Q by −Q if necessary, s = Q(z_0). Let Q_D be the top-degree homogeneous part (D ≥ 1) and choose b ∈ Zⁿ with Q_D(b) ≠ 0. Then q(t) = Q(z_0 + tb) has degree D, q(ks) ≡ q(0) = s ≡ 0 (mod s) for every k ∈ Z, and |q(ks)| → ∞. ∎

**Corollary.** {0} ∪ ±{primes} is not of the form {0} ∪ ±Q(Zⁿ) for any integer polynomial Q in any number of variables. In particular, extending Theorem B of [I] to all integer polynomials (removing the multinomial divisibility) would not by itself give all symmetric c.e. sets: Putnam's device x(1 − P²) produces values x(P² − 1) of the wrong sign, which become unwanted positive values after symmetrisation, and Lemma E shows that no polynomial avoids such values for the primes.

**Normal form.** Let A ∋ 0 be symmetric and computably enumerable. Then T = A ∩ Z_{>0} is c.e., hence T = {t : ∃w P_0(t,w) = 0} (Davis–Putnam–Robinson–Matiyasevich). With P(y_1,w,u) = P_0(y_1,w)² + (y_1 − 1 − u_1² − u_2² − u_3² − u_4²)²,

A = {0} ∪ ±{ y_1 : P(y) = 0 }.

So the symmetric case of the realisation conjecture is equivalent to realising {0} ∪ ±{y_1 : P(y) = 0} for every P: images of a coordinate on a Diophantine set, not images of polynomials.

**Why the sets of Theorem A are not limited by Lemma E (heuristic).** By [I, Prop. 4.1], S(μ;α,γ) = {D(y) : y ∈ Y_good}, where Y_good = {y : α, −γ ∈ β_y(U)} is defined by solvability of a linear system whose matrix depends linearly on y. Such conditions include divisibilities between linear forms in y; Step 1 of Theorem B in [I], which forces p = ±1, is one. With coordinates forced to be units, bilinear terms x_iy_j with x_i = y_i forced would express products y_iy_j, so systems of quadratic equations look expressible. The obstruction is cross-talk: the equation attached to a basis vector e_k is xᵀA_ky = α_k with (A_k)_{ij} = μ(e_i,e_j,e_k) totally antisymmetric, so each coefficient appears in three equations. No complete design was found.

## 7. Open problems

1. Asymmetric {0} ∪ q(Z) for every one-variable q. The even-rank mechanism of §4 gives only quadratics in one variable on residue classes. A four-coordinate version needs a four-dimensional analogue of Sullivan's theorem (cup products H¹ × H¹ → H² and the 4-form) and of Theorem B of [I]; §5 rules out the fibred sources.
2. Arithmetic progressions containing 0 with finitely many positive terms, listed as open in 2607.27993. Not reached: every asymmetric set produced here is a sum of sets each infinite in one sign, and CPⁿ targets are closed under multiplication by n-th powers.
3. Problem B\* of [I], in the normal form of §6.

## 8. What the results rest on

* Belolipetsky–Lubotzky [BL], as itemised in §1.4 (read in full text).
* Mostow rigidity; Gromov's inequality ‖M‖ ≥ |deg f|·‖N‖ and ‖P‖ = vol(P)/v_3 for closed hyperbolic 3-manifolds; Mal'cev's theorem (finitely generated linear groups are residually finite). Standard; cited from memory.
* Sullivan, *On the intersection ring of compact three dimensional manifolds*, Topology 14 (1975): every alternating trilinear form on a free abelian group of finite rank is the triple cup product form of a closed oriented 3-manifold with torsion-free H_1. Cited from memory, as in [I]; needed only for Theorem C\*.
* The connected-sum lemma (2303.11922, Lemma 3.5; 2607.27993, Lemma 3.3) and D(CPⁿ,CPⁿ) = {kⁿ} (2303.11922, Example 1.6), read in full text.
* Davis–Putnam–Robinson–Matiyasevich.

## 9. Weakest steps

1. Lemma 1.4: b_1(P) ≥ 2 is read off from the proof of [BL] (the identities B = AC and D/M = Δ/M × C/M), not from a stated theorem.
2. Sullivan's realisation theorem with torsion-free H_1 (Theorem C\* only): cited from memory, not re-read.
3. Novelty of Theorem D for m = 2 (see §4).
