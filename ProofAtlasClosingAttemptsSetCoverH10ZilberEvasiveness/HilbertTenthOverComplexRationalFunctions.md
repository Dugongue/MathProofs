# Hilbert's Tenth Problem over C(t): a bounded-degree obstruction to lifting from characteristic p

**Status of the ProofAtlas problem (#256): OPEN.** We do not decide H10 over C(t). We prove an exact transfer principle between C(t) and the fields F̄_p(t): an existential sentence holds in C(t) if and only if it holds in F̄_p(t), for almost all p, *with witnesses of degree bounded independently of p*. We also give an explicit positive-existential sentence, with coefficients in Z[t], that is false in C(t) and true in F̄_p(t) for every odd prime p. So the degree bound cannot be dropped, and characteristic-p undecidability by itself, even when it holds uniformly in p, does not lift to C(t) by reduction modulo p or by ultraproducts.

## Results

| # | Statement | Status | Inputs |
|---|---|---|---|
| 1 | Th∃(k(t), t) is the same for every algebraically closed field k of characteristic 0. In particular no statement about specific transcendental complex numbers, such as Schanuel's conjecture, bears on the problem | KNOWN (folklore; Nullstellensatz) | Hilbert Nullstellensatz |
| 2 | Degree-bounded Lefschetz transfer: C(t) ⊨ φ ⟺ ∃D such that F̄_p(t) ⊨ φ with witnesses of degree ≤ D for infinitely many p ⟺ the same for all but finitely many p | PROVED | Lefschetz principle |
| 3 | Lemma on M_2(F_2): an affine map of F_2^2 pulls one order-2 subgroup back to a different one iff its linear part is not scalar; the translation part never helps | PROVED | none |
| 4 | Parity lemma: square classes of x∘φ − e on the t-line are read off from the action of φ on E[2] | PROVED | elementary curve theory |
| 5 | For an elliptic curve E: y² = g(x) over Z and an algebraically closed k of characteristic ≠ 2 where g is separable, the explicit sentence Φ_g holds in k(t) iff End(E_k) ≠ Z | PROVED | 3, 4; standard facts on isogenies |
| 6 | For g = x³ + x + 1: Φ_g is false in C(t) and true in F̄_p(t) for every prime p ∉ {2, 31}. For x³ + x, a sentence Ψ holds in F̄_p(t) iff p ≡ 3 (mod 4) and fails in C(t). Hence Φ* = Φ_g ∨ Ψ is false in C(t) and true in F̄_p(t) for every odd prime p | PROVED | 5; Deuring; supersingularity of y² = x³ + x |
| 7 | Consequences: C(t) is not existentially closed in any nonprincipal ultraproduct of the F̄_p(t), with t named; the "almost all p" existential theory strictly contains Th∃(C(t), t); the least witness degree of Φ* in F̄_p(t) tends to infinity | PROVED | 2, 6 |
| 8 | Exact form of the reduction-mod-p route: H10(C(t)) is undecidable iff there is an undecidable set S and a computable family of sentences (φ_n) with n ∈ S ⇒ bounded-degree witnesses for almost all p, and n ∉ S ⇒ failure for infinitely many p. Item 6 shows that the bounded-degree clause cannot be weakened to "truth for almost all p" | PROVED | 2, 6 |
| 9 | H10 over C(t) with t named | OPEN | |

Throughout, "sentence" means an existential sentence in the language (0, 1, +, −, ·, t). By the standard tricks it can be made positive-existential: w·a = 1 expresses a ≠ 0. A finite system of equations is equivalent to one equation, because a = b = 0 ⟺ a² − t b² = 0 in any field k(t) of characteristic ≠ 2. A disjunction becomes a product. Constants of k such as i or the roots of a cubic are introduced as existentially quantified roots of their minimal polynomials.

---

## 1. Independence of the constant field (KNOWN)

**Statement.** Let k ⊆ k′ be algebraically closed fields. For every existential sentence φ with coefficients in k[t]: k(t) ⊨ φ ⟺ k′(t) ⊨ φ. Hence Th∃(C(t), t) = Th∃(Q̄(t), t).

**Proof.** (⇒) is clear. (⇐): suppose x_i = a_i(t)/b(t) solve the system in k′(t). The coefficients of a_i and b form a finite tuple c ∈ k′^N. The conditions on c are that all t-coefficients of the cleared-denominator polynomials vanish, which are polynomial equations over k, and that some coefficient of b is nonzero (plus finitely many inequalities if φ uses ≠). This is a finite system of equations and one inequation over k, solvable in k′. By the Nullstellensatz it is solvable in k, since an inequation u ≠ 0 becomes the equation uv = 1. ∎

**Consequence.** The problem depends only on Q̄(t). We use the 2026 result of OpenAI that Schanuel's conjecture holds over C only to note that it cannot help: it is a statement about transcendence degrees of specific complex numbers, and by item 1 no such number enters the existential theory. Likewise, the 2026 results that H10 is undecidable over Q and over every number field (Bhargava–Burungale, arXiv 2611.16130, and later work) concern arithmetic in the constants, and here the constants form an algebraically closed field. Every existential question about the constants alone is decidable (Tarski, ACF₀). This was already recorded in the repository's earlier notes on C(t) (the Σ₁-elementary inclusion Q̄(t) ≼_{Σ₁} C(t)).

## 2. Degree-bounded Lefschetz transfer (PROVED)

**Definitions.** Let φ = ∃x₁…x_n ψ(t, x), with ψ a conjunction of equations F_j = 0 and inequations G_l ≠ 0, where F_j, G_l ∈ Z[t, x]. For a field k and D ≥ 0, say that *k(t) ⊨ φ in degree ≤ D* if there are polynomials a_1, …, a_n, b ∈ k[t] of degree ≤ D with b ≠ 0 such that x_i = a_i/b satisfies ψ.

**Lemma 2.1.** For every φ and D there is a sentence χ_{φ,D} in the language of rings, with no constants other than integers, such that for every field k: k(t) ⊨ φ in degree ≤ D ⟺ k ⊨ χ_{φ,D}.

*Proof.* Quantify over the (n+1)(D+1) coefficients. Let M be at least the total x-degree of every F_j and G_l. Then b^M F_j(t, a/b) and b^M G_l(t, a/b) are polynomials in t whose coefficients are integer polynomials in the quantified coefficients. ψ(t, a/b) holds iff b ≠ 0, all coefficients of every b^M F_j vanish, and for each l some coefficient of b^M G_l is nonzero. This is existential in the coefficients. ∎

**Theorem 2.** For every existential sentence φ the following are equivalent:
(a) C(t) ⊨ φ;
(b) there is D such that F̄_p(t) ⊨ φ in degree ≤ D for all but finitely many primes p;
(c) there is D such that F̄_p(t) ⊨ φ in degree ≤ D for infinitely many primes p.

*Proof.* Every solution in k(t) has some common denominator, so k(t) ⊨ φ ⟺ ∃D k ⊨ χ_{φ,D}. We use the Lefschetz principle (D. Marker, *Model Theory: An Introduction*, GTM 217, Corollary 2.2.10): for a sentence χ in the language of rings, C ⊨ χ iff F̄_p ⊨ χ for all sufficiently large p, iff F̄_p ⊨ χ for arbitrarily large p.
(a) ⇒ (b): take D with C ⊨ χ_{φ,D}; then F̄_p ⊨ χ_{φ,D} for almost all p.
(b) ⇒ (c) is trivial.
(c) ⇒ (a): F̄_p ⊨ χ_{φ,D} for arbitrarily large p, so C ⊨ χ_{φ,D}, so C(t) ⊨ φ. ∎

**Corollary 2.2.** If C(t) ⊨ φ, then F̄_p(t) ⊨ φ for all but finitely many p. ∎

So "false in characteristic 0" is inherited from characteristic p (if φ fails for infinitely many p, it fails in C(t)), but "true in characteristic 0" needs bounded-degree witnesses. Items 5 and 6 show that the converse of Corollary 2.2 is false.

## 3. A lemma on M_2(F_2) (PROVED)

Let V = F_2², with its three order-2 subgroups ("lines") H. An affine map is Q ↦ BQ + τ with B linear and τ ∈ V.

**Lemma 3.** (i) If (B + τ)⁻¹(H) = H′ for distinct lines H, H′, then B is not scalar (B ∉ {0, 1}), and B⁻¹(H) = H′.
(ii) If B is not scalar, there are distinct lines H, H′ with B⁻¹(H) = H′.

*Proof.* (i) 0 ∈ H′, so τ = B·0 + τ ∈ H, hence H + τ = H and (B+τ)⁻¹(H) = B⁻¹(H). If B = 0 this preimage is V; if B = 1 it is H. Neither is a line different from H.
(ii) The 14 non-scalar elements of M_2(F_2) are of four kinds. Write the nonzero vectors as T₁, T₂, T₃.
- A transvection fixes one T_a and swaps the other two, T_b ↔ T_c. Then B⁻¹({0, T_b}) = {0, T_c}.
- An element of order 3 permutes T₁, T₂, T₃ cyclically. Then B⁻¹({0, T₁}) = {0, B⁻¹T₁} with B⁻¹T₁ ≠ T₁.
- Rank 1 with kernel K = {0, T_k} and image {0, U}. Choose T ∉ {T_k, U}; such T exists, two choices if U = T_k and one if U ≠ T_k. For H = {0, T} we have H ∩ image = {0}, so B⁻¹(H) = K ≠ H. ∎

## 4. Isotrivial twists and the parity lemma (PROVED)

Fix an algebraically closed field k of characteristic ≠ 2 and a monic separable cubic g ∈ k[x]. Let E: s² = g(t) be the elliptic curve with function field k(t, s), so t = x and s = y on E. Let E[2] = {O, T_e : g(e) = 0} with T_e = (e, 0). For K = k(t), consider the quadratic twist

  E^g : g(t)·Y² = g(X).

**Lemma 4.1 (points of the twist).** (i) If (X, Y) ∈ K² lies on E^g and X ∈ k, then Y = 0 and g(X) = 0.
(ii) The map φ ↦ (x∘φ, (y∘φ)/s) is a bijection from the set of morphisms φ: E → E with φ∘[−1] = [−1]∘φ and φ nonconstant onto the set of points of E^g(K) with X ∉ k. Every such φ has the form φ = β + τ with β ∈ End(E) nonzero and τ ∈ E[2].

*Proof.* (i) If X ∈ k and g(X) ≠ 0, then g(t)Y² is a nonzero constant. But g(t) has simple roots, so g(t)Y² has odd order at a root of g. Contradiction.
(ii) A point (X, Y) gives (X, sY) ∈ E(k(E)), because (sY)² = g(t)Y² = g(X). That is a rational map E ⇢ E, hence a morphism φ. The involution σ: s ↦ −s of k(E)/K is [−1] on E. σ fixes X and Y, so φ∘[−1] = (X, −sY) = [−1]∘φ. Conversely such a φ gives x∘φ ∈ K, because x∘φ is [−1]-invariant, and (y∘φ)/s ∈ K, because both y∘φ and s are anti-invariant. These maps are mutually inverse. X = x∘φ is constant iff φ is constant. Every morphism E → E is β + τ with τ = φ(O) and β ∈ End(E) (Silverman, *The Arithmetic of Elliptic Curves* (AEC), Example III.4.7). The anti-invariance gives −β(P) + τ = −β(P) − τ, so 2τ = O. Finally β ≠ 0 since φ is nonconstant. ∎

For φ as above, write φ̄ = β̄ + τ for the induced affine map of E[2] ≅ F_2², where β̄ = β|_{E[2]}.

**Lemma 4.2 (parity).** Let φ be as in Lemma 4.1(ii), let e be a root of g, and let F = x∘φ − e ∈ K*. For c ∈ P¹(k), ord_c(F) is odd iff c = x(Q) for some Q ∈ E[2] with φ(Q) ∈ {O, T_e} (with x(O) = ∞).

*Proof.* On E, x − e has a double zero at T_e, a double pole at O, and no other zeros or poles. Write φ = τ_τ∘β, where τ_τ is translation by τ. Then φ has ramification index e_φ(Q) at every point equal to the inseparable degree of β, which is 1 or a power of the odd characteristic. This holds because the separable part of an isogeny is unramified (AEC Theorem III.4.10(c)) and translations are isomorphisms. Hence ord_Q(F) = 2e_φ(Q) if φ(Q) = T_e, it equals −2e_φ(Q) if φ(Q) = O, and it is 0 otherwise.

Now compare with orders on the t-line. The map x: E → P¹ has degree 2 and is ramified exactly at E[2] (char ≠ 2). If c = x(Q) with Q ∉ E[2], then t − c is a uniformiser at Q, so ord_c(F) = ord_Q(F), which is even. If c = x(Q) with Q ∈ E[2], then ord_Q(F) = 2·ord_c(F), so ord_c(F) = ±e_φ(Q) when φ(Q) ∈ {O, T_e}, which is odd, and 0 otherwise. ∎

Since k is algebraically closed, G ∈ K* is a square iff ord_c(G) is even for all c ∈ P¹(k). Indeed the divisor is then 2D with deg D = 0, D is principal on P¹, and constants are squares.

## 5. The sentence Φ_g and the endomorphism criterion (PROVED)

For a monic cubic g ∈ Z[x] define the positive-existential sentence (variables e, e′, X, Y, z, w)

  Φ_g : ∃e e′ X Y z w [ g(e) = 0 ∧ g(e′) = 0 ∧ g(t)Y² = g(X) ∧ (X − e)(t − e′) = z² ∧ w·(e − e′)·g(X) = 1 ].

**Theorem 5.** Let k be algebraically closed of characteristic ≠ 2, with g separable over k, and E: y² = g(x) over k. Then k(t) ⊨ Φ_g ⟺ End(E) ≠ Z.

*Proof.* Let A ⊆ End_{F_2}(E[2]) ≅ M_2(F_2) be the image of End(E). Reduction End(E)/2End(E) → A is injective: if β kills E[2] = ker[2], then β = γ∘[2] for some γ ∈ End(E) (AEC Corollary III.4.11, [2] being separable in char ≠ 2). End(E) is a free Z-module (AEC Proposition III.4.2(b) and Theorem III.9.3), so dim_{F_2} A = rank End(E). Thus A = {scalars} iff End(E) = Z.

(⇐) Suppose End(E) ≠ Z. Then A contains a non-scalar β̄ coming from some nonzero β ∈ End(E). Lemma 3(ii) gives roots e ≠ e′ with β̄⁻¹({O, T_e}) = {O, T_{e′}}. Take φ = β (τ = O), X = x∘β and Y = (y∘β)/s from Lemma 4.1. By Lemma 4.2 the odd-order set of X − e is {x(O), x(T_{e′})} = {∞, e′}, which is also the odd-order set of t − e′. So (X − e)(t − e′) has even order everywhere and is a square z². X is nonconstant, so g(X) ≠ 0, and with e ≠ e′ the element w exists.

(⇒) Given a solution, w gives e ≠ e′ and g(X) ≠ 0, so X ∉ k by Lemma 4.1(i). By Lemma 4.1(ii), X = x∘φ with φ = β + τ. (X − e)(t − e′) is a square, so X − e has odd-order set {∞, e′}. By Lemma 4.2 this says φ̄⁻¹({O, T_e}) = {O, T_{e′}}. Lemma 3(i) then says β̄ is not scalar. Since every integer n has n̄ scalar, β ∉ Z. ∎

**Variant with a fixed subgroup.** For g₀ = x³ + x (roots 0, ±i) let

  Ψ : ∃e′ X Y z w [ e′² + 1 = 0 ∧ (t³ + t)Y² = X³ + X ∧ X·(t − e′) = z² ∧ w·X·(X² + 1) = 1 ].

This is Φ_{g₀} with e = 0 forced. The same proof, with Lemma 3(i) giving B⁻¹(H₁) = H′ for H₁ = {O, T₀} and some line H′ ≠ H₁, shows: **k(t) ⊨ Ψ iff some β̄ ∈ A satisfies β̄⁻¹(H₁) = H′ for a line H′ ≠ H₁.** If every element of A maps H₁ into H₁, then β̄⁻¹(H₁) ⊇ H₁ for all β̄ ∈ A and Ψ fails. If A = M_2(F_2), the transvection fixing T_i and swapping T₀ ↔ T_{−i} has β̄⁻¹(H₁) = {O, T_{−i}}, and Ψ holds.

## 6. Explicit separating sentences (PROVED)

**Theorem 6.** (a) For g₁ = x³ + x + 1, the sentence Φ_{g₁} is false in C(t) and true in F̄_p(t) for every prime p ∉ {2, 31}.
(b) Ψ is true in F̄_p(t) for exactly the odd primes p ≡ 3 (mod 4), and false in C(t).
(c) Φ* := Φ_{g₁} ∨ Ψ (a single positive-existential sentence with coefficients in Z[t]) is false in C(t) and true in F̄_p(t) for every odd prime p.

*Proof.* (a) disc(g₁) = −4 − 27 = −31, so g₁ is separable over F̄_p for p ∉ {2, 31}. j(E₁) = 1728·4/31 ∉ Z. CM j-invariants are algebraic integers (Silverman, *Advanced Topics in the Arithmetic of Elliptic Curves*, Theorem II.6.1), so End(E₁ ⊗ C) = Z and Theorem 5 gives C(t) ⊭ Φ_{g₁}. For p ∉ {2, 31}, E₁ is defined over F_p and the p-power Frobenius π is an endomorphism of E₁ ⊗ F̄_p of degree p. If π = n ∈ Z then p = deg π = n², which is impossible. So End ≠ Z, and Theorem 5 gives F̄_p(t) ⊨ Φ_{g₁}.

When g₁ has a root not in F_p, an explicit witness is X = t^p, Y = g₁(t)^{(p−1)/2}, e′ = a root of g₁ moved by Frobenius, and e = e′^p. Then g₁(t)Y² = g₁(t)^p = g₁(t^p) and (X − e)(t − e′) = (t − e′)^{p+1} is a square. The witness has degree p, as Theorem 2 forces.

(b) For C and for p ≡ 1 (mod 4): E₀: y² = x³ + x has the automorphism [i](x, y) = (−x, iy), so Z[i] ⊆ End. Over C, End(E₀) = Z[i]. For p ≡ 1 (mod 4), E₀ is ordinary (AEC Example V.4.5), so End is an order in an imaginary quadratic field (AEC Theorem V.3.1). It contains Z[i], hence equals the maximal order Z[i]. In both cases A = {0, 1, ī, 1 + ī}. Here ī fixes T₀ = (0, 0) and swaps T_{±i}, and 1 + ī sends T₀ ↦ O. So every element maps H₁ = {O, T₀} into H₁, and Ψ fails.
For p ≡ 3 (mod 4), E₀ is supersingular (AEC Example V.4.5), so End has rank 4 (AEC Theorem V.3.1). By the injectivity in the proof of Theorem 5, dim A = 4, so A = M_2(F_2) and Ψ holds.

(c) An odd prime p ≠ 31 is covered by (a). p = 31 ≡ 3 (mod 4) is covered by (b). In C(t) both disjuncts fail. ∎

## 7. Consequences (PROVED)

**Corollary 7.** (i) Let 𝒰 be a nonprincipal ultrafilter on the odd primes and U = ∏ F̄_p(t)/𝒰, with t named by the class of (t)_p. The ultraproduct of the F̄_p is algebraically closed of characteristic 0, so U ⊇ C(t) for a suitable embedding fixing t. Then U ⊨ Φ* (Łoś) but C(t) ⊭ Φ*. So C(t) is not existentially closed in U, and Th∃(C(t), t) ≠ Th∃(U, t).
(ii) Let T_∞ = {φ : F̄_p(t) ⊨ φ for all but finitely many p}. Then Th∃(C(t), t) ⊊ T_∞. Inclusion is Corollary 2.2 and strictness is Φ*.
(iii) Let d_p be the least D with F̄_p(t) ⊨ Φ* in degree ≤ D. Then d_p → ∞. Otherwise d_p ≤ D for infinitely many p, and Theorem 2(c) would give C(t) ⊨ Φ*.

Reading (iii) back through Theorem 5 recovers a known fact: for non-CM E/Q, the least degree of a non-integer endomorphism of E mod p tends to infinity with p.

**Proposition 8 (exact shape of the reduction-mod-p route).** H10(C(t)) is undecidable iff there are an undecidable S ⊆ N and a computable sequence of existential sentences (φ_n) such that:
(1) n ∈ S ⇒ ∃D_n with F̄_p(t) ⊨ φ_n in degree ≤ D_n for almost all p;
(2) n ∉ S ⇒ F̄_p(t) ⊭ φ_n for infinitely many p.

*Proof.* (⇐) By Theorem 2, (1) gives C(t) ⊨ φ_n, and (2) with Corollary 2.2 gives C(t) ⊭ φ_n. So n ↦ φ_n reduces S to H10(C(t)).
(⇒) Take S = H10(C(t)) and φ_n the n-th sentence. Then (1) and (2) follow from Theorem 2 and Corollary 2.2. ∎

In (1), "in degree ≤ D_n" cannot be replaced by "F̄_p(t) ⊨ φ_n for almost all p": by Theorem 6(c), the weakened condition admits sentences that are false in C(t).

## Enumeration-only data

`m2f2_check.cpp` (C++, run time under a second) enumerates all 16 linear maps B of F_2² and all 4 translations τ. It confirms Lemma 3: some (H, H′) with (B+τ)⁻¹(H) = H′ exists iff B is not scalar, and τ = 0 always suffices. Output: 0 mismatches. This is a check of a finite lemma that is also proved by hand above. No other computation was used.

## Open questions

1. (The target.) Is H10 over C(t), with t named, decidable?
2. Is T_∞ (Corollary 7(ii)) decidable? Is it undecidable via a uniform version of the characteristic-p constructions? This would not settle question 1, by Theorem 6, but it would show exactly how much is lost by the degree bound.
3. For every existential φ, is {p : F̄_p(t) ⊨ φ} equal, up to a finite set, to a finite Boolean combination of sets defined by Frobenius conditions, such as supersingularity sets and Chebotarev sets? The examples here are of this form: all primes, and p ≡ 3 (mod 4).
4. Does there exist, for some fixed D, a computable family as in Proposition 8 built from the Artin–Schreier or Pheidas mechanisms? Those mechanisms use witnesses such as t^{p^N}, whose degree grows with p, so they do not satisfy (1) as they stand.

## Relation to earlier work

Undecidability of H10 is known for F_q(t) (Pheidas, Invent. Math. 103 (1991), q odd; Videla, char 2), for function fields over non-algebraically-closed constant fields of characteristic p (Kim–Roush; Eisenträger–Shlapentokh), for R(t) and formally real constant fields (Denef), and for C(t₁, t₂) (Kim–Roush 1992; Eisenträger 2004 for higher-dimensional function fields over C). The one-variable case C(t) is open (Eisenträger 2006, arXiv math/0610162; Koenigsmann, arXiv 1309.0441). The repository's earlier work on C(t) proved that the curve layer of H10(C(t)) is equivalent to computing Picard numbers of elliptic surfaces. That work also proved the Σ₁-inclusion Q̄(t) ≼ C(t) (item 1) and showed the CM-predicate and absolute-value routes to first-order undecidability are blocked. A separate repository note proposed a uniform positive-existential interpretation of F_p[T] in k(t) for every field k of characteristic p, by Artin–Schreier equations. That interpretation depends on p and uses witnesses of degree p^N. The present note turns the question "does it lift to characteristic 0?" into an exact criterion (Theorem 2, Proposition 8). It also shows by an explicit isotrivial elliptic-curve sentence that truth in characteristic p for every p does not imply truth in C(t) (Theorem 6), because endomorphism rings jump under reduction. We did not find Theorems 2 and 6 stated in the literature. Theorem 2 is a direct application of the Lefschetz principle and may be folklore.
