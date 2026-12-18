# Diophantine decidability thresholds: Witt vectors, conics and quadratic systems over Q

Status of everything below: written proofs, not independently checked.

## Headline

**Frobenius over Witt vectors is fully classified.** For one Frobenius operator F_m (m ≥ 1), Hilbert's tenth problem has exactly three possible levels:
- Over the big Witt vectors W(ℤ) it is Σ¹₁-complete for every m ≥ 2. This includes every composite m, which was open.
- Over W(ℤ_p) it is decidable when m is a power of p, and Π⁰₁-complete otherwise.
- With Frobenius alone, the p-typical W_{p^∞}(ℤ_p) has exactly the same Hilbert's tenth problem as ℤ_p. So it is decidable. This was the open lower-bound question.

These results close both open rows of the repository note FrobeniusAloneOverWittVectors and replace a one-case theorem by a classification with a three-level threshold. The decidable half is a short compactness argument, and the hard halves rely on the note's ratio method and on Hooper's immortality theorem.

The secondary result is the missing degree d = 2 of the repository note IntegralZerosOfRandomPlaneCurves. For random conics the probability of an integral zero is ≫ log H / H, so it is not of order 1/H as it is for every degree d ≥ 3. In the range max(|x|,|y|) ≤ H^{1/2} it is exactly of order log H / H. The reason is the Pell-orbit structure used in QuadraticSystemsInThreeUnknownsAreDecidable.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | H10(W(ℤ_p); +,·,0,1,Φ) is decidable for every set Φ ⊆ {F_{p^a} : a ≥ 0}; it equals H10(ℤ_p) after erasing the operators. In particular H10(W_{p^∞}(ℤ_p); F) is decidable | PROVED |
| 2 | H10(ℤ_p^ℕ; +,·,σ) (one shift, ℤ_p-valued sequences) is Π⁰₁-complete | PROVED (uses Hooper's theorem in its many-one form, cited) |
| 3 | For m not a power of p, H10(W(ℤ_p); F_m) is the same set of systems as in row 2, hence Π⁰₁-complete. So for a single F_m over W(ℤ_p): decidable ⇔ m is a power of p | PROVED |
| 4 | H10(W(ℤ); F_m) is Σ¹₁-complete for every m ≥ 2, composite m included | PROVED |
| 5 | Corollary: H10(ℚ_p^ℕ; σ) is undecidable (Π⁰₁-hard) for one shift over the field ℚ_p | PROVED (exact level OPEN) |
| 6 | Random conics (degree ≤ 2 in x,y; coefficients uniform in [−H,H]): Pr(integral zero) ≥ c·log H / H, and Pr(integral zero with max(\|x\|,\|y\|) ≤ H^{1/2}) ≍ log H / H. Contrast: order 1/H for every d ≥ 3 | PROVED |
| 7 | Over ℚ: quadratic systems in ≤ 2 unknowns are decidable, and quadratic systems in 3 unknowns are Turing-equivalent to rational points on genus-one quartic curves G (G ≤ₘ QS_ℚ(3)). Over ℤ the same jump happens one unknown later | PROVED |

---

## Part I. Frobenius over Witt vectors: the classification

### I.0 Setting

We use the ghost-coordinate picture of FrobeniusAloneOverWittVectors (§0 there).

- **Big Witt vectors.** Let A be ℤ or ℤ_p. W(A) is identified with its ghost image in A^{ℕ≥1}. Both rings are torsion-free and the identity is a Frobenius lift for every prime: a^ℓ ≡ a mod ℓA holds for a ∈ ℤ, and for a ∈ ℤ_p when ℓ = p. For ℓ ≠ p the ideal ℓℤ_p is the unit ideal. So by Dwork's lemma (Hazewinkel, *Witt vectors I*, arXiv 0804.3888) the ghost image is
  {(a_n) : a_n ≡ a_{n/ℓ} mod ℓ^{v_ℓ(n)}A for every prime ℓ | n}.
  For A = ℤ_p only ℓ = p imposes anything:
  W(ℤ_p) ≅ {(a_n)_{n≥1} ∈ ℤ_p^ℕ : a_n ≡ a_{n/p} mod p^{v_p(n)} whenever p | n}. (G_p)
  Ring operations are coordinatewise, the integer c is the constant sequence, and (F_m a)_n = a_{mn}.
- **p-typical Witt vectors.** The ghost image of W_{p^∞}(A) is D_A = {(w_k)_{k≥0} : w_k ≡ w_{k−1} mod p^k}, with F the left shift.
- **Hilbert's tenth problem.** H10(R; L) is the set of finite systems of equations between L-terms with integer constants that have a solution in R. Systems are given in flat form, in which each equation is x = y + z, x = y·z, x = Θy (Θ an operator) or x = c.
- **Erasure.** The *erasure* of a system is obtained by replacing every operator by the identity. It is a system of polynomial equations over ℤ.

### I.1 Theorem 1 (p-power Frobenius over ℤ_p: decidable)

**Theorem 1.** Let Φ ⊆ {F_{p^a} : a ≥ 0}. A finite system in the language (+,·,0,1,Φ) is solvable in W(ℤ_p) if and only if its erasure is solvable in ℤ_p. The same holds for W_{p^∞}(ℤ_p) with F. Hence H10(W(ℤ_p);Φ) and H10(W_{p^∞}(ℤ_p);F) are decidable.

*Proof.* Write R = W(ℤ_p) in the form (G_p). Every n ≥ 1 is uniquely n = m·p^k with p ∤ m.

(a) *Convergence along p-power chains.* For fixed m and w ∈ R, (G_p) gives w_{mp^k} ≡ w_{mp^{k−1}} mod p^k. So (w_{mp^k})_k is p-adically Cauchy. Let λ_m(w) be its limit.

(b) *Invariance.* Each F_{p^a} is a ring endomorphism of R that fixes the integer constants, and these endomorphisms commute. A term t built from +, ·, constants and operators of Φ therefore satisfies F_{p^a}(t(w̄)) = t(F_{p^a}w̄). So the solution set S ⊆ R^r of a system is mapped into itself by each F_{p^a}. The system uses finitely many operators. If all of them are F_1 = id, the system already is its erasure, applied coordinatewise, and we are done. Otherwise let G = F_{p^b}, b ≥ 1, be one of them. Then G(S) ⊆ S.

(c) *Compactness.* R is a closed subset of the compact space ℤ_p^ℕ, and S is closed in R^r, because each coordinate of a term is a polynomial in finitely many coordinates of the unknowns. Take w̄ ∈ S. Then (G^j w)_n = w_{m p^{k+bj}} → λ_m(w) for every n = mp^k. So G^j w̄ converges coordinatewise to the tuple w̄* with (w*)_n = λ_{m(n)}(w). Since S is closed and G-stable, w̄* ∈ S.

(d) *Operators act trivially on the limit.* (F_{p^a}w*)_n = λ_{m(np^a)}(w) = λ_{m(n)}(w) = (w*)_n, because multiplying by p^a does not change the prime-to-p part. So every operator acts as the identity on w̄*. Reading the system at the coordinate n = 1 shows that (λ_1(w^{(1)}),…,λ_1(w^{(r)})) ∈ ℤ_p^r solves the erasure.

(e) *Converse.* If c̄ ∈ ℤ_p^r solves the erasure, the constant sequences c̄ lie in R, are fixed by every F_{p^a}, and solve the system.

For W_{p^∞}(ℤ_p) the same argument works with D_{ℤ_p}, F the shift and a single chain. Finally, H10(ℤ_p), and indeed the full first-order theory of ℤ_p, is decidable (Ax–Kochen; Ershov; P. J. Cohen, *Decision procedures for real and p-adic fields*, 1969). ∎

*Remark.* Theorem 1 explains Proposition 3 of FrobeniusAloneOverWittVectors (every positive-existential set containing N* contains 0) and goes further. Over ℤ_p, Frobenius is invisible to positive-existential logic. Over ℤ there is no compactness, and the same language is Σ¹₁-complete. Theorem 1 fails once Verschiebung is added: V is not a ring endomorphism, and FV ≠ VF. This is consistent with the Π⁰₁-completeness of (W_{p^∞}(ℤ_p); F, V) in the repository note ShiftCoupledSequenceRingsExactLevels.

### I.2 Theorem 2 (one shift over ℤ_p: Π⁰₁-complete)

**Input (Hooper).** A configuration of a deterministic one-tape Turing machine M is a state, a head position and an arbitrary bi-infinite tape in Γ^ℤ. M is *immortal* if some configuration has an infinite run that never halts.
- P. K. Hooper (*The undecidability of the Turing machine immortality problem*, J. Symbolic Logic 31, 1966) gives a computable map M ↦ M′ such that M halts from the blank tape iff M′ is mortal.
- Mortality is Σ⁰₁: by compactness of Γ^ℤ, a mortal machine halts from every configuration within a uniform time bound.

So immortality is Π⁰₁-complete. (See also Kari–Ollinger, *Periodicity and immortality in reversible computing*, MFCS 2008.)

**Theorem 2.** H10(ℤ_p^ℕ; +,·,0,1,σ), where σ is the left shift on ℤ_p-valued sequences, is Π⁰₁-complete.

*Upper bound.* A flat system links only the coordinates k and k+1. Let S_K be the set of sequences satisfying the equations at the coordinates 0,…,K. Each S_K is closed in the compact space (ℤ_p^r)^ℕ, the sets decrease, and their intersection is the solution set. So the system is solvable iff every S_K is nonempty. Nonemptiness of S_K is an existential sentence over ℤ_p, which is decidable. Hence unsolvability is Σ⁰₁.

*Lower bound.* Let M have states Q, halting state h and alphabet Γ. Fix c with p^c ≥ |Γ| and enlarge the alphabet to Γ′ = {0,…,p^c − 1}, making every pair (q,a) with a ∉ Γ halting. This changes nothing about immortality:
- an immortal run of M is an immortal run of the enlarged machine M̃;
- conversely, an immortal run of M̃ never reads a new symbol, so replacing every new symbol on its tape by 0 gives an immortal run of M.

Unknown sequences:
- state bits S_q for q ∈ Q, and symbol bits T_a for a ∈ Γ′;
- the head symbol A;
- left and right tapes L, R ∈ ℤ_p.

Equations, imposed at every coordinate:
- S_q(S_q−1) = 0, Σ_q S_q = 1, T_a(T_a−1) = 0, Σ_a T_a = 1, A = Σ_a a·T_a;
- S_h = 0, and S_q·T_a = 0 for every halting pair (q,a);
- for every non-halting pair with δ(q,a) = (q′,a′,move):
  - move right: S_qT_a·(σS_{q′} − 1) = 0, S_qT_a·(σL − a′ − p^cL) = 0, S_qT_a·(R − σA − p^cσR) = 0;
  - move left: S_qT_a·(σS_{q′} − 1) = 0, S_qT_a·(L − σA − p^cσL) = 0, S_qT_a·(σR − a′ − p^cR) = 0.

At each coordinate k exactly one product S_qT_a equals 1, namely for the current state and symbol, so exactly one block of equations is active. Write a ∈ ℤ_p in base p^c with digits in Γ′; this is a bijection ℤ_p ≅ (Γ′)^ℕ. The configuration at time k is: the digits of L_k, read outward to the left; the head on a_k; the digits of R_k, read outward to the right.

Take a move-right step. The equation R_k = A_{k+1} + p^cR_{k+1} with A_{k+1} ∈ Γ′ says that A_{k+1} is the lowest digit of R_k and R_{k+1} is the rest. The equation L_{k+1} = a′ + p^cL_k pushes the written symbol a′. Moving left is symmetric. So solutions correspond exactly to infinite runs of M̃ that never reach a halting pair, starting from arbitrary configurations. Hence the system is solvable iff M̃ is immortal iff M is immortal. ∎

### I.3 Theorem 3 (non-p-power Frobenius over ℤ_p)

**Theorem 3.** Suppose m is not a power of p. Pick a prime ℓ ≠ p with ℓ | m and write b = v_ℓ(m). Then a system over (+,·,F_m) is solvable in W(ℤ_p) iff the same system with F_m read as σ is solvable in ℤ_p^ℕ. Hence H10(W(ℤ_p); F_m) is Π⁰₁-complete. Every finite Φ ⊆ {F_m, V_m} gives at most Π⁰₁ (the compactness argument of Theorem 2), so every Φ ⊆ {F_m} that contains some F_m with m not a power of p gives exactly Π⁰₁-complete.

*Proof.*
- Define r: W(ℤ_p) → ℤ_p^ℕ by r(a)_j = a_{m^j}. It is a ring homomorphism that respects the constants, and r(F_m a)_j = a_{m^{j+1}} = (σ r(a))_j.
- Define s: ℤ_p^ℕ → W(ℤ_p) by s(x)_n = x_{⌊v_ℓ(n)/b⌋}. It is a coordinate selection, hence a ring homomorphism. It lands in (G_p): if p | n then v_ℓ(n/p) = v_ℓ(n), so s(x)_n = s(x)_{n/p}. Also v_ℓ(mn) = v_ℓ(n) + b, so (F_m s(x))_n = x_{⌊v_ℓ(n)/b⌋+1} = s(σx)_n.

Homomorphisms that intertwine the operators carry solutions to solutions in both directions. ∎

**Classification over ℤ_p (single Frobenius).** H10(W(ℤ_p); F_m) is decidable if m = p^a (a ≥ 0), and Π⁰₁-complete otherwise.

### I.4 Theorem 4 (every Frobenius F_m, m ≥ 2, over ℤ: Σ¹₁-complete)

FrobeniusAloneOverWittVectors proved this for prime m (and, via §5(2) there, for sets containing a prime Frobenius). It listed a single composite F_m as open, because restricting to the indices m^k does not give a ring of Witt type. The fix is to index by a floor of a valuation instead.

**Theorem 4.** For every m ≥ 2, H10(W(ℤ); +,·,0,1,F_m) is Σ¹₁-complete.

*Proof.* The upper bound Σ¹₁ is in the companion note DiophantineProblemsOverWittVectors (any finite set of F's and V's). For the lower bound, pick a prime q | m and put a = v_q(m) ≥ 1. Take Kleene's Σ¹₁-complete family of trees T_e and the countdown systems 𝒮_e over (+,·,σ) of Proposition 4.1 in FrobeniusAloneOverWittVectors. Their two properties are:
- (i) a real solution yields a path through T_e;
- (ii) a path yields an integer solution.

Form 𝒮_e^W over W(ℤ). Its unknowns are N, U, V and one X for each unknown x of 𝒮_e. Its equations are:
- F_m N = q^a N and N·U = (2V−1)(3V−1);
- X = Y + Z, N·X = Y·Z, q^a X = F_m Y and X = c·N, for the flat equations x = y+z, x = yz, x = σy and x = c respectively.

*Soundness.*
- From N·U = (2V−1)(3V−1), coordinatewise N_n·U_n = (2V_n−1)(3V_n−1) ≠ 0, so every N_n ≠ 0.
- Put x̂_n = X_n/N_n ∈ ℚ. The sum, product and constant equations give x̂ = ŷ + ẑ, x̂ = ŷẑ and x̂ = c coordinatewise.
- From q^aX_n = Y_{mn} and N_{mn} = q^aN_n we get x̂_n = Y_{mn}/N_{mn} = ŷ_{mn}.
- So j ↦ x̂_{m^j} is a rational, hence real, solution of 𝒮_e, and T_e has a path by (i).

*Completeness.* Let y be an integer solution of 𝒮_e, from (ii). Put N_n = q^{v_q(n)+1}, j(n) = ⌊v_q(n)/a⌋ and X_n = N_n·x_{j(n)} for each unknown.
- *N is a ghost vector.* For ℓ ≠ q, N_n = N_{n/ℓ}. For ℓ = q, q^{v+1} − q^v is divisible by q^v, where v = v_q(n).
- *X is a ghost vector.* For ℓ ≠ q, j(n/ℓ) = j(n) and N_{n/ℓ} = N_n, so X_n = X_{n/ℓ}. For ℓ = q, X_n − X_{n/q} = q^{v+1}x_{j(n)} − q^{v}x_{j(n/q)} is divisible by q^v.
- *The equations hold.* F_mN = q^aN because v_q(mn) = v_q(n) + a. The equation q^aX = F_mY reads q^{v+a+1}x_{j(n)} = q^{v+a+1}y_{j(mn)}, and j(mn) = j(n) + 1, so it is the equation x = σy. The product, sum and constant equations hold coordinatewise because N_n² = N_n·N_n.
- *The certificate U, V.* Lemma 2.4(2) of FrobeniusAloneOverWittVectors, for the prime q, gives U_D, V_D in the q-typical ghost ring D_q with N*·U_D = (2V_D−1)(3V_D−1), where N*_k = q^{k+1}. Apply the ring homomorphism s(w)_n = w_{v_q(n)} of §5(2) there. It maps D_q into W(ℤ) and N* to N, so U = s(U_D), V = s(V_D) work.

The map e ↦ 𝒮_e^W is computable. ∎

**The resulting table (one Frobenius F_m):**

| ring | m = 1 | m ≥ 2 a power of p | m ≥ 2 otherwise |
|---|---|---|---|
| W(ℤ) | Σ⁰₁-complete (DPRM) | Σ¹₁-complete | Σ¹₁-complete |
| W(ℤ_p) | decidable | decidable | Π⁰₁-complete |
| W_{p^∞}(ℤ) with F | — | Σ¹₁-complete | — |
| W_{p^∞}(ℤ_p) with F | — | decidable | — |

### I.5 Corollary 5 (one shift over the field ℚ_p)

**Corollary 5.** H10(ℚ_p^ℕ; +,·,σ) is Π⁰₁-hard, in particular undecidable.

*Proof.* ℤ_p is existentially definable in ℚ_p:
- for odd p, x ∈ ℤ_p ⇔ ∃y: y² = 1 + p x²;
- for p = 2, x ∈ ℤ_2 ⇔ ∃y: y² = 1 + 8x².

If v(x) ≥ 0 the right side is a square by Hensel's lemma. If v(x) < 0 it has odd valuation and is not a square. Impose this coordinatewise on L, R (and on the bits, which are already forced into {0,1}) in the system of Theorem 2. ∎

Pogudin–Scanlon–Wibmer (arXiv 1909.03239) prove undecidability for one shift over ℝ, and for ℕ², ℤ² or free-monoid actions over every field of characteristic 0. Corollary 5 adds the field ℚ_p with a single shift. Over ℚ_p the exact level is open, because ℚ_p is not compact.

---

## Part II. Random conics: degree 2 is different

### II.1 Statement

Let f(x,y) = a₀₀ + a₁₀x + a₀₁y + a₂₀x² + a₁₁xy + a₀₂y², with the six coefficients independent and uniform on the integers of [−H,H], H ≥ 2. Write b(x,y) = max(|x|,|y|). For every d ≥ 3, IntegralZerosOfRandomPlaneCurves proves Pr(∃ integral zero) ≍_d 1/H.

**Theorem 6.** There are absolute constants c, C > 0 such that for all large H:
1. Pr(∃(x,y) ∈ ℤ²: f(x,y) = 0) ≥ c·log H / H;
2. Pr(∃(x,y) ∈ ℤ²: f(x,y) = 0, b(x,y) ≤ H^{1/2}) ≤ C·log H / H.

So the 1/H law of IntegralZerosOfRandomPlaneCurves fails in degree 2.

### II.2 Proof

For a point P = (x,y) put m_P = (1, x, y, x², xy, y²).

**Lemma A (one point).** Let 1 ≤ b(P) = β ≤ H^{1/2}. Then
c₀/(Hβ²) ≤ Pr(f(P) = 0) ≤ 1/((2H+1)β²)·(2H/(2H+1)) + 1/(2H+1)²,
with an absolute c₀ > 0 (for H ≥ 40).

*Proof.* By the symmetry x ↔ y (which swaps a₂₀ and a₀₂), assume |x| = β. Fix a₁₀, a₀₁, a₁₁, a₀₂ and put T = −(a₁₀x + a₀₁y + a₁₁xy + a₀₂y²). Then f(P) = 0 ⇔ a₀₀ + a₂₀x² = T.

*Upper bound.* a₂₀ must lie in the interval [(T−H)/x², (T+H)/x²], of length 2H/β², and then a₀₀ is determined. So there are at most 2H/β² + 1 pairs, and the probability is at most (2H/β² + 1)/(2H+1)².

*Lower bound.* Restrict a₁₀, a₀₁, a₁₁, a₀₂ to [−H/8, H/8]. There are at least (H/5)⁴ such choices for H ≥ 40. Then |T| ≤ (H/8)(2β + 2β²) ≤ Hβ²/2. The a₂₀ interval has centre T/x² of absolute value ≤ H/2 and half-length H/β².
- If β² ≥ 2, the interval lies inside [−H,H].
- If β = 1, its intersection with [−H,H] still has length ≥ H.

So it contains at least 2H/β² − 1 ≥ H/β² integers when β² ≤ H, each giving a valid a₀₀ ∈ [−H,H]. Hence Pr ≥ (H/5)⁴·(H/β²)/(2H+1)⁶ ≥ c₀/(Hβ²). ∎

**Lemma B (two points).** For P ≠ Q, Pr(f(P) = f(Q) = 0) ≤ 1/(2H+1)².

*Proof.* m_P and m_Q both have first entry 1 and are distinct, so they are linearly independent. Some 2×2 minor is therefore nonzero. Fixing the other four coefficients determines the remaining two uniquely. ∎

*Proof of Theorem 6.*

(1) Let B = ⌊H^{1/5}⌋. The number of P with b(P) = β ≥ 1 is 8β. Bonferroni gives
Pr(∪_{1≤b(P)≤B}{f(P)=0}) ≥ Σ_{β=1}^{B} 8β·c₀/(Hβ²) − (2B+1)⁴/(2H+1)² ≥ (8c₀/H)·log B − O(H^{4/5−2}).
This is ≥ c·log H/H, because log B ≥ (1/5)log H − 1.

(2) The union bound over P = 0 (probability 1/(2H+1)) and 1 ≤ β ≤ H^{1/2} (Lemma A) gives
1/(2H+1) + Σ_{β≤H^{1/2}} 8β·(1/(Hβ²) + 1/(2H+1)²) ≤ (4 log H + O(1))/H + 8(H + H^{1/2})/(4H²) ≤ C·log H/H. ∎

### II.3 Why (the link with QuadraticSystemsInThreeUnknownsAreDecidable)

In degree d ≥ 3 the single-point probabilities are ≍ 1/(Hβ^d), and Σ 8β·β^{−d} converges. In degree 2 they are ≍ 1/(Hβ²), and the sum diverges logarithmically. Geometrically, by step 6(iii) of QuadraticSystemsInThreeUnknownsAreDecidable, a conic with irrational real asymptotes that has one integral point has infinitely many. They come in finitely many orbits under a unit η of a real quadratic order, and integrality is periodic along each orbit. So every scale range [B, B·η] carries points of the same conic. The degree-3 tail theorem of IntegralZerosOfRandomPlaneCurves has no analogue here, which is why only the range b ≤ H^{1/2} is controlled from above.

**Upper bound in the full range.** Every integral zero is a rational zero of the ternary form z²f(x/z, y/z). By Bhargava–Cremona–Fisher–Jones–Keating (arXiv 1311.5543 and 1502.05992), the product of the p-adic isotropy densities for ternary forms diverges to 0. Hence Pr(∃ integral zero) → 0. We use this as cited. The true order between log H/H and o(1) is open; see the open questions below.

---

## Part III. Quadratic systems over ℚ: the threshold moves down by one

Let QS_ℚ(v) be the problem: given q₁,…,q_m ∈ ℤ[x₁,…,x_v] of degree ≤ 2, do they have a common zero in ℚ^v? Let G be the problem of deciding C(ℚ) ≠ ∅ for a smooth intersection C ⊂ ℙ³ of two quadrics over ℚ, a genus-one curve (as in QuadraticSystemsInThreeUnknownsAreDecidable, Theorem B).

**Theorem 7.**
1. QS_ℚ(1) and QS_ℚ(2) are decidable.
2. G ≤ₘ QS_ℚ(3), with instances of two equations in three unknowns.
3. QS_ℚ(3) ≤_T G.

So QS_ℚ(3) ≡_T G. By contrast, QS_ℤ(3) is decidable and G ≤ QS_ℤ(4) (QuadraticSystemsInThreeUnknownsAreDecidable, Theorems A and B). Since ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv 2611.16130), QS_ℚ(v) is undecidable for all large v.

*Proof.*

(1) The one-unknown case is trivial. For two unknowns, let g be the gcd over ℚ of the nonzero q_i. Then V = V(g) ∪ Z with Z finite and computable.
- V(g) is a line, a pair of lines or a conic.
- An irreducible affine conic over ℚ has a rational point iff its projective closure has a rational point off the line at infinity. If the projective conic is smooth with one rational point, it has infinitely many (it is ℙ¹). The line at infinity meets it in at most two points. Existence of a projective point is decided by Legendre / Hasse–Minkowski.
- Degenerate conics reduce to lines and points.

(2) The points of C on the plane X₀ = 0 are a computable finite set. If one of them is rational, output a fixed solvable instance. Otherwise C(ℚ) ≠ ∅ iff the system q₁(1,x,y,z) = q₂(1,x,y,z) = 0 has a rational solution.

(3) Run the component analysis of QuadraticSystemsInThreeUnknownsAreDecidable, Theorem A, steps 1–4, over ℚ instead of ℤ. A ℚ-irreducible but geometrically reducible component reduces to lower dimension, as in step 1 there.
- *Dimension 3.* Everything vanishes, so the answer is yes.
- *Dimension 2 (a plane or a quadric surface V(g)).* An affine plane over ℚ has rational points. For an irreducible quadric of rank ≥ 3, decide by Hasse–Minkowski whether the projective quadric has a smooth rational point. If it does, rational points are Zariski dense (project from that point), so affine points exist. Otherwise the only possible rational point is the vertex of a cone; test whether it is affine.
- *Dimension 0.* Finite; test directly.
- *Curves.* By Lemma 4.1 of QuadraticSystemsInThreeUnknownsAreDecidable the geometric genus is ≤ 1.
- *Genus 0.* The normalisation of the curve is a conic over ℚ: decide by Hasse–Minkowski. If it has one rational point, it has infinitely many, and only finitely many map to singular points or to infinity. Singular points are finite and checked directly.
- *Genus 1.* Then C̄ ⊂ ℙ³ is nondegenerate of degree 4 (Lemma 4.1 of QuadraticSystemsInThreeUnknownsAreDecidable). Its arithmetic genus is ≤ 1 = geometric genus, so C̄ is smooth. A smooth elliptic quartic in ℙ³ lies on a pencil of quadrics and is their complete intersection. The pencil is Galois-stable, so it has a ℚ-basis, and C̄ is an instance of G.
  - Ask G whether C̄(ℚ) ≠ ∅. If not, the answer for this component is no.
  - If yes, compute a Weierstrass model E of the elliptic curve (C̄, P₀), and its 2-Selmer group Sel²(E). This is effective by 2-descent (Birch–Swinnerton-Dyer; Cassels).
  - Each Selmer element is a 2-covering y² = g(x,z), which maps to an instance of G by Theorem B(c) of QuadraticSystemsInThreeUnknownsAreDecidable. It lies in the image of E(ℚ)/2E(ℚ) iff that 2-covering has a rational point. So the G oracle computes |E(ℚ)/2E(ℚ)| = |E(ℚ)[2]|·2^{rank}, and hence the rank.
  - If the rank is positive, E(ℚ) is infinite. Only finitely many points of C̄ lie at infinity, so affine points exist.
  - If the rank is 0, E(ℚ) is the computable torsion group. List the points of C̄(ℚ) and test whether one is affine. ∎

*Remark.* Under the finiteness of Ш(E/ℚ)[2^∞] for all E (the standard conjecture), G is decidable. Then QS_ℚ(3) is decidable, and the first open case over ℚ is QS_ℚ(4), which contains del Pezzo surfaces of degree 4.

---

## What is new relative to the sources

- **1.** Closest is Proposition 3 of FrobeniusAloneOverWittVectors, which only gives "every set containing N* contains 0" and leaves the level open. New: exact decidability, by an erasure-to-ℤ_p theorem.
- **2.** Closest are Pogudin–Scanlon–Wibmer (one shift over ℝ undecidable) and Hooper (immortality). New: one shift over the compact ring ℤ_p, with exact level Π⁰₁-complete.
- **3.** No prior statement found. The dichotomy p-power versus non-p-power is new.
- **4.** Closest is Theorem 1(1)–(3) of FrobeniusAloneOverWittVectors, for prime Frobenius only. New: every composite m, via the index ⌊v_q(n)/v_q(m)⌋ and the ghost vector q^{v_q(n)+1}.
- **5.** Closest is Pogudin–Scanlon–Wibmer over ℝ. New for ℚ_p with one shift (lower bound only).
- **6.** Closest is IntegralZerosOfRandomPlaneCurves (≍ 1/H for d ≥ 3, unconditional) and BCFJK (isotropy densities). New: d = 2 has order ≥ log H/H, and exactly log H/H in the polynomial range b ≤ H^{1/2}.
- **7.** Closest is QuadraticSystemsInThreeUnknownsAreDecidable, Theorems A and B, over ℤ. New: the exact ℚ-analogue (threshold 2 versus 3, with QS_ℚ(3) ≡_T G). The Selmer-rank step is standard; the combination is, as far as we found, not stated in the literature.

## Enumeration-only data

The program conics.cpp (kept beside this report) estimates by Monte Carlo the probability of an integral zero for random conics, with 4·10⁵ samples per H and points with b ≤ ⌊H^{1/2}⌋. Sanity check only:

| H | 30 | 100 | 300 | 1000 | 3000 | 10000 |
|---|---|---|---|---|---|---|
| p·H | 6.20 | 9.10 | 11.67 | 14.16 | 16.22 | 19.53 |
| p·H/log H | 1.82 | 1.98 | 2.05 | 2.05 | 2.03 | 2.12 |

p·H grows while p·H/log H is stable, as Theorem 6 predicts.

The program conics_wide.cpp uses the wider range b ≤ min(H²/10, 4000), with 6·10⁴ samples:

| H | 30 | 100 | 300 |
|---|---|---|---|
| p·H/log H | 2.74 | 3.73 | 4.34 |

So points beyond H^{1/2} contribute further, consistent with a per-point probability ≍ 1/(Hβ²) persisting past H^{1/2}.

## Open questions

1. **Random conics.** What is the order of Pr(∃ integral zero)?
   - It lies between c·log H/H (Theorem 6) and o(1) (BCFJK).
   - The Pell-orbit structure suggests it may be comparable to the probability of a rational point.
   - A precise first step: is Pr(∃ zero with b ≤ H^K) ≍_K log H / H for every fixed K?
2. **One shift over ℚ_p.** Is H10(ℚ_p^ℕ; σ) Π⁰₁-complete, or higher?
3. **Several Frobenius operators over W(ℤ).** For example F_2 and F_3 together, or all F_m with Verschiebung removed. Theorem 4 already gives Σ¹₁-hardness whenever some m ≥ 2 occurs, so only the upper bound question for infinite operator sets remains.
4. **Positive characteristic.** W(𝔽_p[t]) with Frobenius only. The ghost map is not injective there.
5. **QS_ℤ(4) and QS_ℚ(4).** Decidability is open. For QS_ℤ(4): is there any reduction to G plus effective Siegel plus integral points on quartic del Pezzo surfaces?

## Credits

- B. Dwork; M. Hazewinkel (ghost description, Frobenius as Adams operations).
- J. Ax and S. Kochen; Yu. Ershov; P. J. Cohen (decidability of ℤ_p).
- P. K. Hooper; J. Kari and N. Ollinger (immortality).
- S. C. Kleene ($\Sigma^1_1$-complete tree problem).
- G. Pogudin, T. Scanlon and M. Wibmer (countdown method; difference equations over ℝ).
- M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich (DPRM).
- M. Bhargava, J. E. Cremona, T. A. Fisher, N. G. Jones, J. P. Keating (isotropy densities).
- M. Bhargava and A. Burungale (ℤ Diophantine in ℚ; treated as established).
- C. L. Siegel; F. Grunewald and D. Segal; A. Baker and J. Coates; D. Poulakis; G. Castelnuovo (inputs to QuadraticSystemsInThreeUnknownsAreDecidable).
- A. M. Legendre; H. Hasse and H. Minkowski; B. J. Birch and H. P. F. Swinnerton-Dyer; J. W. S. Cassels (2-descent).
- Repository notes: FrobeniusAloneOverWittVectors, DiophantineProblemsOverWittVectors, ShiftCoupledSequenceRingsExactLevels, IntegralZerosOfRandomPlaneCurves, QuadraticSystemsInThreeUnknownsAreDecidable.
