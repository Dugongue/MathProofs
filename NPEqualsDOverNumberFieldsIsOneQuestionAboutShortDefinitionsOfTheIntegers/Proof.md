# Proofs

Status: written proof, not independently audited. NP = D over ℤ is J. Yu's theorem (Hexagon 2612.00279; short proof in the repository package ShortProofNPEqualsD); we use it as a theorem.

## 0. Definitions

F is a number field of degree d with a fixed primitive element α₀ ∈ O_F. Every c ∈ F has a reduced code (a₀, …, a_{d−1}, b), c = (Σ aᵢα₀ⁱ)/b, b ≥ 1, gcd = 1; the length |c| is the number of bits of this code. For tuples, lengths add. R is one of: F, or O_{F,S} with S a finite set of primes of F (S = ∅ gives O_F).

**Honest Diophantine.** L ⊆ R^m is honestly Diophantine over R if there are G ∈ O_F[x₁, …, x_m, w₁, …, w_k] and a polynomial p with:
- x ∈ L ⟹ ∃ w ∈ R^k with G(x, w) = 0 and |w| ≤ p(|x|);
- x ∈ R^m ∖ L ⟹ no w ∈ R^k with G(x, w) = 0, of any length.

**NP over R.** L ⊆ R^m is in NP if the set of reduced codes of its elements is in NP. Honestly Diophantine sets are in NP (membership in R of a code is decidable in polynomial time: for O_{F,S}, c ∈ O_{F,S} iff c·s^{|c|} ∈ O_F with s a fixed product of generators of powers of the primes of S). "NP = D over R" means every NP subset of every R^m is honestly Diophantine.

**Tools.**
- (C) Combining equations: for a rational prime p that is not a square in F, S₁ = f₁, S_{j+1} = S_j² − p f_{j+1}² has a zero in any subring of F iff all f_j do (Lemma 1.3 of HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField). The unknowns and their lengths are unchanged.
- (Γ) There are rational primes p, q such that Γ(s) = (s² − p)(s² − q)(s² − pq) has no root in F and a root modulo every positive integer (Lemmas 1.1–1.2 of the same package).
- (Y) NP = D over ℤ (Yu).
- (L) Every natural number n is a sum of four squares of integers of length ≤ |n|.

## 1. Theorem 1 (the single question)

**Theorem 1.** NP = D over R ⟺ ℤ is honestly Diophantine in R.

*Proof.* (⇒) ℤ ∩ R = ℤ is in NP (in P: test b = 1 and a₁ = ⋯ = a_{d−1} = 0).

(⇐) Let φ(t) ≡ ∃ v ∈ R^j Φ(t, v) = 0 define ℤ in R honestly, and let L ⊆ R^m be in NP. Let L′ ⊆ ℤ^{m(d+1)} be the set of tuples (a⁽¹⁾, b₁, …, a⁽ᵐ⁾, b_m) with every b_l ≥ 1, every c_l = (Σᵢ aᵢ⁽ˡ⁾α₀ⁱ)/b_l in R, and (c₁, …, c_m) ∈ L. Codes need not be reduced; reducing them is polynomial time, so L′ ∈ NP. By (Y) there are E ∈ ℤ[z, y] and a polynomial p′ with: z ∈ L′ ⟹ ∃ y ∈ ℤ^r, |y| ≤ p′(|z|), E(z, y) = 0; z ∉ L′ ⟹ no integer y.

Consider the system in unknowns a, b, y, the four-square variables t, and the ℤ-witnesses v, over R:

 Φ(ξ, v_ξ) = 0 for every integer-intended unknown ξ ∈ {a, b, y, t};
 b_l = 1 + t_{l1}² + ⋯ + t_{l4}²;
 b_l·x_l = Σᵢ aᵢ⁽ˡ⁾α₀ⁱ;
 E(a, b, y) = 0;

combined into one equation by (C). Soundness: a solution in R makes all a, b, y, t integers, b_l ≥ 1, x_l the element coded by (a⁽ˡ⁾, b_l), and (a, b) ∈ L′; so x ∈ L. Completeness: for x ∈ L take reduced codes (length ≤ |x|), y of length ≤ p′(|x|), four-square representations of b_l − 1 by (L), and honest ℤ-witnesses of polynomial length. ∎

## 2. Theorem 2 (transfers)

**Theorem 2.** (a) If ℤ is honestly Diophantine in F, then it is honestly Diophantine in O_{F,S} for every finite S (in particular in O_F). (b) If F ⊆ L are number fields and ℤ is honestly Diophantine in L, then it is honestly Diophantine in F.

*Proof.* (a) Let ∃ w ∈ F^k G(x, w) = 0 define ℤ honestly in F; clearing denominators we may take G ∈ O_F[x, w], of degree e in w. Put Ĝ(x, u, s) = Γ(s)^e G(x, u/Γ(s)) ∈ O_F[x, u, s]. For x ∈ R = O_{F,S}:

- If Ĝ(x, u, s) = 0 with u ∈ R^k, s ∈ R, then Γ(s) ≠ 0 by (Γ), and w = u/Γ(s) ∈ F^k satisfies G(x, w) = 0, so x ∈ ℤ.
- If x ∈ ℤ, take w ∈ F^k with G(x, w) = 0 and |w| ≤ p(|x|). Let D ≥ 1 be the product of the denominators of the codes of the w_j; then D·w ∈ ℤ[α₀]^k ⊆ O_F^k and |D| ≤ |w|. By (Γ) choose s ∈ {0, …, D − 1} with D | Γ(s). Then Γ(s) is a nonzero integer of length O(|D|), u = Γ(s)w ∈ O_F^k ⊆ R^k, and Ĝ(x, u, s) = 0. All lengths are polynomial in |x|.

(b) Let n = [L:F] and β₁, …, β_n an F-basis of L. Write w_j = Σ_l y_{jl}β_l with y_{jl} ∈ F. Expanding products of the β_l in the basis, G(x, w) = Σ_l g_l(x, y) β_l with g_l having coefficients in F (clear denominators into O_F). For x ∈ F: G(x, w) = 0 ⟺ every g_l(x, y) = 0. Combine the g_l by (C) over F. Soundness: an F-solution y gives the L-solution w. Completeness: the coordinates y of w are obtained by a fixed F-linear map, so |y| = O(|w| + 1). ∎

**Corollary 3.** (i) The class 𝒩 = {F : NP = D over F} is closed under subfields; if it is nonempty, it contains ℚ. (ii) If NP = D over F, then NP = D over O_{F,S} for every finite S. (iii) In particular, NP = D over any single number field implies NP = D over ℚ, which by ShortSolutionsPolynomialRings Theorem 5(a) is the open question whether ℤ is honestly Diophantine in ℚ.

*Proof.* Theorems 1 and 2. ∎

## 3. Remarks

1. **What (★) gives and does not give.** (★) gives a Diophantine definition of ℤ in F, so the sets Diophantine over F with arbitrary witnesses are exactly the c.e. sets. It does not give honest witnesses. By Theorem 2(b), an honest definition in any F would restrict to an honest definition in ℚ. The Bhargava–Burungale formula over ℚ is not honest (ShortSolutionsPolynomialRings, Theorem 4: some integers need witnesses of Q^{24} bits), so a different construction would be needed.
2. **Rings of integers.** Over ℤ and ℤ[1/N], NP = D holds (Yu; ShortSolutionsPolynomialRings Theorem 5(b)). For O_F with F ≠ ℚ, Theorem 1 reduces NP = D to an honest definition of ℤ in O_F. All known definitions of ℤ in O_F (Denef–Lipshitz, Pheidas, Shlapentokh, Koymans–Pagano) pass through Pell-type equations or multiples of points of elliptic curves and have exponentially long witnesses. We do not know whether ℤ is honestly Diophantine in O_F for a single F ≠ ℚ.
3. **The converse of Theorem 2(a)** (honest in O_F ⇒ honest in F) would need an honest definition of O_F in F with witnesses that clear denominators. We do not have it.
4. **Bounded H10 is not the issue.** For every F the problem "does P have a zero in F of length ≤ k" (k in unary) is NP-complete: the equations x² = x encode SAT in every field. NP = D asks for something else: that one fixed polynomial has short witnesses for all members and none for non-members.
