# Parsimonious polynomial-height Diophantine representations: UP = D₁, and #P is exactly the class of witness counts

## 0. Question and answer

NP = D (Yu, [hexagon 2612.00279](https://hexagonmath.org/pdf/2612.00279v1); a short proof is in [ShortProofNPEqualsD](../ShortProofNPEqualsD/), cited below as "the source") says that every NP set has a Diophantine representation with witnesses of polynomial bit length. An invariant of a set S defined as a minimum over *all* its representations is representation-invariant by construction. The simplest such invariants count witnesses: can S be represented with at most one witness per input (single-fold), with polynomially many, or with an odd number? This note shows that these infima are exactly the classical ambiguity and counting classes, with no Diophantine content left over.

- **Theorem 1 (parsimonious NP = D).** For every nondeterministic polynomial-time machine 𝔐 there is a polynomial-height Diophantine representation whose number of witnesses on input x equals the number of accepting computations of 𝔐 on x, for every x. The bijection between witnesses and computations is polynomial-time in both directions.
- **Corollary 2.** D₁ = UP, D_{≤k} = UP_{≤k}, D_few = FewP. The witness-count functions of polynomial-height representations are exactly #P, and ⊕P, SPP, C₌P, PP and GapP are characterised in the same way.
- **Proposition 3.** The *global* version (at most one zero in all of N^m, not only in the height box) is at least as strong as the single-fold MRDP theorem: P ⊆ D₁^glob implies that every c.e. set has a single-fold Diophantine representation over N.
- **Proposition 4.** Counting invariants carry no information about the geometry of the fibres. A factor with exactly one natural point, for example the genus-3 curve X⁴ + 2Y⁴ = 1, can be attached to any representation without changing any witness count.

Theorem 1 works over N (natural-number unknowns), and witnesses are counted inside the polynomial height box. This is the convention of the Lean statement `InD` in the source. The version with integer unknowns is open (§6).

How it is done. The source's construction is unique in its data but not in its auxiliary unknowns. Six places carry free choices: the first index in the power gadget, the multiplier L of the Padé gadget, the approximant a of the binomial gadget, the modulus B, the set of primes used as CRT rows, and the bijection between rows and bit positions (n! choices). §2 removes the first four by local canonical choices; Gauss–Legendre monotonicity of Padé approximants is the one non-obvious input. §3 removes the last two. The row set becomes *all* primes in (U, 2U), pinned down by a factorial. The labelling becomes the order-preserving one, certified by a successor wire that uses only CRT sums and no bitwise operation.

## 1. Definitions

ℓ(x) is the binary length of x, and n = ℓ(x).

A **polynomial-height representation** is a pair (F, p) with F ∈ Z[x, w₁, …, w_m] and p a polynomial.
- Its **box** at x is Box(x) = {w ∈ N^m : w_i < 2^{p(ℓ(x))} for all i}.
- Its **witness set** is W_F(x) = {w ∈ Box(x) : F(x, w) = 0}, and its **count** is c_F(x) = |W_F(x)|.
- It represents S_F = {x : W_F(x) ≠ ∅}.

The classes:
- D = sets with a polynomial-height representation (= NP).
- D₁: some representation has c_F(x) ≤ 1 for all x.
- D_{≤k}: some representation has c_F ≤ k.
- D_few: some representation has c_F(x) ≤ q(ℓ(x)) for a polynomial q.
- D₁^glob: some F has, for every x, at most one zero in all of N^m, and that zero lies in Box(x).

UP, UP_{≤k}, FewP, #P, ⊕P, GapP, SPP, C₌P and PP are the standard classes (Valiant 1976; Allender 1986; Fenner–Fortnow–Kurtz 1994).

**Equivalence used.** Two witness relations R(x, ·) and R'(x, ·) are *parsimoniously equivalent* if there are polynomial-time maps φ, ψ such that φ(x, ·) is a bijection R(x) → R'(x) with inverse ψ(x, ·). This is the polynomial-time witness-map equivalence, with a bijection.

**Trivial inclusions.** D₁ ⊆ UP, D_{≤k} ⊆ UP_{≤k}, D_few ⊆ FewP and c_F ∈ #P. A machine guesses w ∈ Box(x) (polynomially many bits) and checks F(x, w) = 0; its accepting paths are in bijection with W_F(x).

## 2. Functional gadgets

The source turns finitely many conditions on natural numbers into one equation: polynomial equations, inequalities, congruences, quotients with remainder, powers, binomial coefficients, CRT sums, bitwise inclusion. Each condition is a *gadget* G(ā, z̄), with visible numbers ā and auxiliary unknowns z̄: the relation ρ(ā) holds iff some z̄ in the box satisfies G.

**Definition.** A gadget is **functional** if, whenever ρ(ā) holds, exactly one z̄ in the box satisfies G(ā, z̄), and that z̄ is polynomial-time computable from ā.

All unknowns range over N and lie in the box. Functional gadgets compose: in a conjunction, written as a sum of squares over disjoint auxiliaries, and by substituting the graph of one gadget into another.

**(F1) Basic relations.** Each auxiliary below is determined.
- a ≤ b: a + z = b. a < b: a + 1 + z = b. a ≠ b: (a − b)² = 1 + z.
- Quotient and remainder of a by d ≥ 1: a = dq + r with r + 1 + z = d.
- A congruence a ≡ b mod d with an integer quotient: a − b = d(q⁺ − q⁻), q⁺q⁻ = 0. An integer has exactly one such decomposition.
- A residue that the construction fixes only modulo Q is replaced by its representative in [0, Q).

**(F2) gcd and coprimality.** For c, d ≥ 1, gcd(c, d) = 1 iff there is u ∈ [0, d) with uc ≡ 1 mod d (integer quotient as in F1); u is the inverse, unique in [0, d). gcd(q, q') = g iff g | q, g | q' and gcd(q/g, q'/g) = 1.

**(F3) Powers y = gᵉ (g ≥ 2), with the height budget.** This is the source's §2 with guard (i), changed in one place. For C ≥ 4, the pairs 0 ≤ s < t with s² − Cst + t² = 1 are exactly (u_j, u_{j+1}), one per index j, and u_j ≡ j mod C − 2.

Let V = x + κ, with κ chosen so that every box coordinate has fewer than V − 2 bits (source §2(i): the box exponent is polynomial in ℓ(x), and the honest lengths grow only polylogarithmically in κ).
- First pair at c = V + g + e + 5, with s₀ ≡ e mod c − 2. Its index j₀ satisfies j₀ ≤ ℓ(t₀) < V − 2 < c − 2 and j₀ ≡ e mod c − 2 with e < c − 2, so j₀ = e. (The source takes c = g + e + 5, where the index is only ≥ e and is not unique.) So t₀ = u_{e+1}(c) ≥ (c − 1)ᵉ > gᵉ.
- A = t₀ + g² + y + e + V + 10 and m = Ag − g² − 1. Second pair (s, t) at A with s ≡ e mod A − 2. Its index is e by the same argument. Finally y ≡ t + (g − A)s mod m, with an integer quotient.

Soundness is as in the source, since u_{e+1} + (g − A)u_e ≡ gᵉ mod m and y, gᵉ < m. Every auxiliary is determined by (g, e): each pair by its index, A and m by formulas, the quotient by division. The bases 0 and 1 are fixed separate cases.

**(F4) The Padé gadget for log(1 + b/a), made canonical.** The source's Lemma 4 takes ν ≥ 1, a > 2^{7ν}b, and either b = 1 or (a odd and b > 2ν a power of two). Its conditions

 1 ≤ L ≤ 4^ν, ν(p_{ν−1}q − p_ν q') = 2Lb^{2ν−1}, 0 ≤ q ≤ (b/a)Lp_ν

determine λ = q/(Lp_ν) uniquely. Here p_ν = p_ν(a, b) is a base-R digit of ((R + a)(R + a + b))^ν, which is functional by F1 and F3.

The source's uniqueness argument shows more: every solution has q = Lq_ν and q' = Lq_{ν−1}, for fixed rationals q_ν = b^ν κ_ν and q_{ν−1}. Let d be their least common denominator. Then the solutions are exactly the multiples L of d in [1, 4^ν], so L is not unique.

*Fix.* Add the condition gcd(L, gcd(q, q')) = 1, which is functional by F2.
- If L = td, then (q, q') = t(dq_ν, dq_{ν−1}), so t | gcd(L, q, q'). The added condition forces t = 1.
- L = d satisfies it: a prime r dividing d, dq_ν and dq_{ν−1} would make d/r a common denominator.
- d divides lcm(1, …, ν) ≤ 4^ν, so L = d is admissible.

So the gadget is functional, with value λ = κ_ν/π_ν.

**(F5) Monotonicity (KNOWN).** Put y = a/b. Then κ_ν/π_ν is the ν-point Gauss–Legendre quadrature of ∫₀¹ dt/(y + t). Indeed, [1 − P_ν(t)/P_ν(−y)]/(y + t) is the polynomial of degree ν − 1 interpolating 1/(y + t) at the zeros of the shifted Legendre polynomial P_ν. Gauss quadrature integrates it exactly, and its integral is κ_ν/π_ν by the definition of ε_ν in the source.

So κ_ν/π_ν = Σ_i w_i/(y + t_i), with weights w_i > 0 and nodes t_i ∈ (0, 1). *It is strictly decreasing in y > 0, hence in a.* This is the classical identification of Padé approximants of Stieltjes functions with Gauss quadratures (Baker–Graves-Morris, *Padé Approximants*, ch. 5).

**(F6) Binomial sums, made canonical.** The source's Lemma 5 determines W(T) = Σ_{j≤U} C(T, j)B^{U−j}, for B ≥ (2^{16}T)^{U+2} and ν = U + 1, from four conditions:
1. λ₁, from F4 for (B, 1);
2. an odd a and a power of two b > 2ν with b²B ≤ a², and λ₂ from F4 for (a, b);
3. |λ₂ − Tλ₁| ≤ B^{−U−1};
4. |B^U(1 + b/a) − W| < 1/2.

Here b is any large power of two, and a is any odd number in an interval of length far above 1.

*Fix b.* Set b = 2^{(U+3)ℓ(B)} ≥ B^{U+3}. This is functional by F3 and 2^{ℓ−1} ≤ B < 2^ℓ.

*Fix a.* Put θ = Tλ₁ and δ = B^{−U−1}. Replace condition 3 by

 b²B ≤ (a − 2)², λ₂(a) ≤ θ + δ < λ₂(a − 2),

where λ₂(a − 2) is a second copy of F4, for (a − 2, b). By F5, at most one odd a satisfies this. Such an a exists, and it satisfies the original condition 3:
- *Start.* At the bottom of the range, (a − 2)/b ≈ B^{1/2}, so λ₂(a − 2) ≈ B^{−1/2}. But θ ≤ T log(1 + 1/B) ≤ T/B ≤ B^{−1+1/(U+2)} ≤ B^{−2/3}. So λ₂ starts above θ + δ and decreases to 0, crossing θ + δ inside the range.
- *Crossing.* At the crossing, 0 ≤ θ + δ − λ₂(a) < λ₂(a − 2) − λ₂(a). This step is at most
  |log(1 + b/(a − 2)) − log(1 + b/a)| + 2(b/(a − 2))^{2ν+1} ≤ 2b/(a − 2)² + 2B^{−U−3/2} ≤ 2/(bB) + 2B^{−U−3/2} < δ.
  So |λ₂(a) − θ| ≤ δ.

The source's soundness proof uses only conditions 1–4, so W is correct. Every auxiliary is now determined: λ₁, b, a, both copies of λ₂, and W. Consequently these gadgets are functional:
- C(T, U) = W mod B when B > T^U, with B given by a formula or taken least (F1).
- U! = ⌊T₀^U / C(T₀, U)⌋ with T₀ = U^{U+3} (source, Theorem 3).

## 3. A functional CRT basis

The source proves bitwise inclusion with CRT "rows":
- M is a product of distinct primes in (U, 2U), and Q = M^{2k}.
- A wire P ≡ p mod p^{2k} on each row.
- A label wire T ≡ i_p mod p^{2k}, a bijection p ↦ i_p onto {0, …, N − 1}.
- E = W_{U,B}(T) ≡ 2^{i_p}.
- Sums Σ(G) of row values.
- Idempotents s with s ≡ bit of a at position i_p.

There, *which* primes divide M and *which* bijection is used are free. We fix both.

**Parameters.** U = U(n) is an explicit polynomial in n, with N := π(2U) − π(U) at least the word length needed and N < U. This is possible by explicit Chebyshev bounds: π(2x) − π(x) ≥ x/(3 log x) for x ≥ x₀ (Rosser–Schoenfeld 1962). We take w = K(N + 2) + 2U with K = ℓ(2U) + 2, and k = w². These are larger than the source's w = 2U; the source's Lemma 6 only needs the row values to sum to less than 2^w and w·Σ_p g_p p^{−w} < 1.

**(R1) All primes in (U, 2U).** M is determined by

 M·R = C(2U, U), gcd(M, U!) = 1, R | (U!)^{ℓ(2U)}.

C(2U, U) and U! are functional by F6. (C(2U, U) is also a base-2^{2U+1} digit of (2^{2U+1} + 1)^{2U}.)
- Every prime in (U, 2U) divides C(2U, U) exactly once.
- No prime in (2U, ∞) divides it, and 2U is not prime.
- For a prime r ≤ U, ν_r(C(2U, U)) ≤ log_r(2U) < ℓ(2U) ≤ ℓ(2U)·ν_r(U!).

So the three conditions hold iff M = ∏_{U<p<2U} p and R = C(2U, U)/M, and both are then unique.

**(R2) Row wires.** As in the source, (A) gives T' ∈ [1, Q] with C(T', U) ≡ 0 mod Q and T' + U ≡ 0 mod M. This forces T' ≡ p − U mod p^{2k}, so T' is unique in [1, Q], and P = T' + U. Also:
- H ∈ [0, Q) with 2H ≡ P^w − 1 mod Q.
- For any wire G with small row values, Σ(G) is computed through c ∈ [0, Q), Y ∈ [0, M^k) and τ (source, §5(C), Lemma 6), and all of these are unique.
- Σ(1) = N, and N is then determined.

**(R3) Labels.** T ∈ [1, Q] with C(T, U) ≡ 0 mod Q, so T ≡ i_p mod p^{2k} with i_p < U.
- B is the least number ≡ 1 mod Q with B ≥ (2^{16}T)^{U+2} (F1, F3).
- E = W_{U,B}(T) (F6), so E ≡ 2^{i_p}.
- Σ(E) = 2^N − 1 forces p ↦ i_p to be a bijection onto {0, …, N − 1} (source, §5(D)).

For each bijection σ there is exactly one T in [1, Q]. So up to here the count is N! times the count of the data. The next gadget removes the N!.

**(R4) The labelling is order-preserving.** Let E_K ∈ [0, Q) with E_K ≡ E^K mod Q, so E_K ≡ 2^{K i_p}. Since every prime in (U, 2U) is below 2^{K−2}, K-bit blocks never overflow. Require:

1. Z₁ = Σ(P·E_K). Row values p·2^{K i_p} < 2^{K(N+1)}, so Z₁ = Σ_j π_j 2^{Kj}, where π_j is the prime with label j.
2. A wire ν = U + 1 + ν' with ν' ∈ [0, Q) and C(ν', U) ≡ 0 mod Q. As for T' in the source, ν' ≡ ν'_p mod p^{2k} with ν'_p ∈ [0, U): every p exceeds U, so U! is prime to p and at most one of ν', ν' − 1, …, ν' − U + 1 is divisible by p. Hence ν ≡ ν_p mod p^{2k} with ν_p ∈ [U + 1, 2U].
3. Z₂ = Σ(ν·E_K·2^K). Row values ν_p 2^{K(i_p+1)} < 2^{K(N+1)}.
4. Z₁ = 2^K h + r₀ with 0 ≤ r₀ < 2^K, and Z₂ = Z₁ − r₀ + 2U·2^{KN}.
5. Δ ∈ [0, Q) with Δ ≡ ν − P − 1 mod Q and C(Δ, U) ≡ 0 mod Q.

*Soundness.* Both sides of 4 are sums of K-bit blocks with values below 2^K. Comparing blocks gives ν_{π_j} = π_{j+1} for j < N − 1, and ν_{π_{N−1}} = 2U. By 5, on row π_j the residue of Δ is some δ ∈ [0, U) with δ ≡ ν_{π_j} − π_j − 1 mod π_j^{2k}. Both sides have absolute value below 2U < π_j^{2k}, so δ = ν_{π_j} − π_j − 1 ≥ 0. So π_{j+1} > π_j for every j: the labelling is order-preserving.

*Existence and uniqueness.* For the order-preserving labelling, take ν_p = the next prime (2U after the last), Δ_p = ν_p − p − 1 ∈ [0, U), and the CRT representatives. Every auxiliary is then determined.

Only CRT sums and integer arithmetic are used here, no bitwise inclusion. This avoids the regress that a sortedness test by inclusion would cause: listing N primes needs about NK bits, more than the N positions of the basis.

**(R5) Inclusion.** For a, b < 2^N: a ⊆ b iff there are s, s' ∈ [0, Q) with s² ≡ s, s'² ≡ s', ss' ≡ s (mod Q), Σ(sE) = a and Σ(s'E) = b. Every modulus p^{2k} is a prime power, so idempotents are 0 or 1 on each row. With the labelling fixed by R4, s and s' are the binary digits of a and b in [0, Q), so they are unique.

**Proposition 5.** The basis R1–R4 is functional, its auxiliaries depend only on n, and any number of inclusions between words of fewer than N bits can share it, each with its own functional (s, s').

## 4. Theorem 1

**Theorem 1.** Let 𝔐 be a nondeterministic one-tape machine with time bound t(n), a polynomial. There is a polynomial-height representation F_𝔐 over N such that, for every x:
- c_{F_𝔐}(x) equals the number of accepting computations of 𝔐 on x;
- the map from witnesses to computations and its inverse are polynomial-time.

*Proof.* Normalise 𝔐 so that every computation has length exactly t(n), by idling deterministically in halting states. This changes no count. Take the tableau system of the source's §6: words X_σ of m = S² bits, with S = t(n) + n + 4 and the chosen transition written into the head cell.
- Accepted tableaux are in bijection with accepting computations (source, §6), and the computation is read off the tableau and back in polynomial time.
- Every condition there is a Boolean combination built from: equalities; inclusions u ⊆ v; AND words z = u ∧ v, defined by three inclusions, so z is determined; the condition X_acc ≠ 0 (F1); and the length certificate 2^{n−1} ≤ x < 2^n (F3).
- All inclusions share the basis of §3, with U = U(n) chosen so that N > 4m. The fixed words 2^m − 1, (2^{S²} − 1)/(2^S − 1) and 4(2^n − 1) are functional by F1 and F3.

So, given the tableau, every auxiliary is determined and polynomial-time computable, and every solution in the box yields an accepting tableau (source soundness, which holds inside the box with guard (i)). ∎

## 5. Corollaries

**Corollary 2.**
- (a) D₁ = UP, D_{≤k} = UP_{≤k} and D_few = FewP.
- (b) {c_F : F a polynomial-height representation} = #P.
- (c) ⊕P = {S : some F has c_F(x) odd ⟺ x ∈ S}. C₌P and PP are characterised the same way through #P.
- (d) GapP is the set of differences c_{F₁} − c_{F₂}, or equivalently the signed counts Σ_{w ∈ W_F(x)} (−1)^{w₁}. S ∈ SPP iff such a signed count equals the characteristic function of S.

*Proof.* "⊆" is §1. "⊇": apply Theorem 1 to a machine whose accepting paths realise the given #P function. For (d), the difference of two #P functions is the signed count of the disjoint union, with a sign coordinate w₁ ∈ {0, 1}. ∎

**Reading.** An invariant defined as a minimum or maximum over all polynomial-height representations of a function of the witness counts (fold number, parity, gap) is exactly the corresponding invariant of NP machines. It is invariant under parsimonious equivalence and carries no information beyond classical counting complexity. In particular "single-fold NP = D" is not a new hypothesis: it is the statement D₁ = UP, which is proved above. Separating D₁ from D is the open question UP ≠ NP.

## 6. The global version, and integer unknowns

**Proposition 3.** If {⟨e, y⟩ : y = 2^e} ∈ D₁^glob (a set in P; ⟨·,·⟩ the Cantor polynomial), then every c.e. subset of N^n has a single-fold Diophantine representation over N.

*Proof.* A globally single-fold representation F(⟨e, y⟩, w) of this set is a single-fold Diophantine definition of the graph of e ↦ 2^e over N. By Matiyasevich (1974), as recorded by Miller–Shlapentokh (APAL 2021, §1), this implies single-fold representations of all c.e. sets. ∎

So P ⊆ D₁^glob is at least as strong as the single-fold MRDP theorem. That theorem was open from 1974 until a claimed proof in 2026 (OpenAI preprint, 24 September 2026; simplified by Cantone–Omodeo, arXiv 2611.38234; not checked here). That proof does not give polynomial heights. **OPEN:** UP ⊆ D₁^glob, even P ⊆ D₁^glob.

The box version escapes this because guard (i) needs soundness only inside the box. A global version would have to use guard (ii) (the window on the curve 37a1) and make the choice of window point canonical; we did not attempt this.

**Integer unknowns. OPEN.** Over Z, every positivity certificate we know is a sum of squares, with multiplicity r₄ and a sign ambiguity. A single-fold, polynomial-height definition of N ∩ [0, 2^P) over Z would transfer Theorem 1 to integer unknowns, by substituting it for each natural unknown. This is the bounded form of the open question "SF_{N⊆Z}" in [SolutionCountLevelsUnderSingleFoldRepresentations](../SolutionCountLevelsUnderSingleFoldRepresentations/), §6.

## 7. Counting does not see the fibres

**Proposition 4.** Let G(z₁, z₂) = z₁⁴ + 2z₂⁴ − 1. The curve G = 0 is a smooth plane quartic (projectively X⁴ + 2Y⁴ = Z⁴), so it has genus 3, and its only point in N² is (1, 0). For any representation F, the representation F' = F² + G² has c_{F'} = c_F, the same witnesses up to the constant (1, 0), and polynomial-time witness maps both ways.

The rational points of the fibre of F' are those of V_x × {G = 0}. When nonempty, this product is not special in Campana's sense, because it fibres onto a curve of general type.

So every set in UP (resp. FewP, …) has a single-fold (resp. few-fold, …) representation whose rational fibres have a general-type factor. Replacing G by a curve or variety with exactly k natural points multiplies every count by k. Counting classes and fibre speciality are independent.

*Caution on the product picture.* Over C, the hypersurface {F² + G² = 0} is {(F + iG)(F − iG) = 0}, the union of two conjugate hypersurfaces, not V_x × C. The statement "the fibre is V_x × C" holds for the scheme {F = 0, G = 0} and for rational and real points (where a sum of squares vanishes only if both terms do), hence for Zariski closures of witness sets. This also applies to Proposition C of [IntegerTermSectionsOfDiophantineRepresentations](../IntegerTermSectionsOfDiophantineRepresentations/). Its conclusion is correct for the closure of the rational points, which is the reading needed there.

## 8. Self-check and weakest steps

- **Quantifier order.** U, N, κ and the box exponent depend only on n and the machine. κ is chosen after the box polynomial, and the honest lengths depend on κ only polylogarithmically (source, §2(i)).
- **Uniqueness is inside the box.** It uses guard (i) twice: the index of each Pell pair, and soundness of all powers.
- **Weakest step 1: F6, fixing a.** It relies on the exact identification λ₂ = κ_ν/π_ν, which the source proves, and on the step estimate. The estimate needs a − 2 to satisfy the hypotheses of Lemma 4 as well; it does, since (a − 2)/b ≥ B^{1/2} > 2^{7ν}.
- **Weakest step 2: R4.** It uses the source's sum lemma with a larger w. The lemma's proof only needs Σ_p g_p < 2^w and w·Σ_p g_p p^{−w} < 1. Here the row values are below 2^{K(N+1)} ≤ 2^{w−2U}, there are fewer than U rows, and p ≥ 3, so both hold.
- **Weakest step 3: R1.** It needs 2U composite and Kummer's bound on ν_r(C(2U, U)). Both are standard.
- **Not checked:** the exact exponent (the witness length is still polynomial, of order n⁸ times polylogarithmic factors at worst; k now grows like U², as in the source); the bijection with computations for machines with several tapes (only one-tape machines are used).
