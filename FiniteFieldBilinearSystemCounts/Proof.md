# Counting solutions of fixed-form bilinear systems over finite fields: congruences, orbit parsimony, and the F_2 exception

Written proof, not independently audited.

## 0. Setting

Let F = F_q, q = p^a, and fix a nonzero bilinear map B: F^m × F^n → F^p. A *B-system* S over F has r left unknowns u_1, …, u_r ∈ F^m, r right unknowns v_1, …, v_r ∈ F^n (pad with unused unknowns to equalise) and rows Σ_{i,j} a^{(s)}_{ij} B(u_i, v_j) = c_s with a^{(s)}_{ij} ∈ F, c_s ∈ F^p. This is the input language of Manin's Conjecture 7.2 transplanted to F. Write Sol(S) for its solution set and c = 0 for "all right sides vanish".

rad_L = {u : B(u, ·) = 0}, rad_R likewise, U = F^m/rad_L, V = F^n/rad_R, β: U × V → F^p the induced nondegenerate map. Let

  G_B = {(A, D) ∈ GL_m(F) × GL_n(F) : B(Au, Dv) = B(u, v) for all u, v},

and Aut(β) the analogous group on U × V. For g = (A, D) let U^g = ker(A − 1) ⊆ F^m, V^g = ker(D − 1) ⊆ F^n, and B_g = B restricted to U^g × V^g.

**Lemma 0.1 (symmetries of every system).** For every B-system S:
- (i) Sol(S) is invariant under G_B acting diagonally, (u_i, v_j) ↦ (Au_i, Dv_j);
- (ii) Sol(S) is invariant under independent radical translations u_i ↦ u_i + ρ_i, v_j ↦ v_j + τ_j with ρ_i ∈ rad_L, τ_j ∈ rad_R;
- (iii) the scalars (λ·1, λ^{-1}·1), λ ∈ F^×, lie in G_B.

*Proof.* Each row is a combination of terms B(u_i, v_j), each preserved. ∎

## 1. Congruences

**Theorem 1.1 (PROVED).** Let S be any B-system over F_q with r ≥ 1.
- (a) #Sol(S) ≡ [c = 0] (mod q − 1).
- (b) If rad_L ≠ 0 or rad_R ≠ 0, then q^r divides #Sol(S).
- (c) If g ∈ G_B has prime order ℓ, then #Sol(S) ≡ #Sol_{B_g}(S) (mod ℓ), where Sol_{B_g}(S) is the solution set of the same rows with all unknowns restricted to U^g, V^g (a B_g-system).
- (d) Consequently, if B_g = 0 for some g of prime order ℓ ≠ p, then #Sol(S) ≡ [c = 0]·q^{r(dim U^g + dim V^g)} (mod ℓ), and q is invertible mod ℓ. If B_g is zero or degenerate for some g of order p, then #Sol(S) ≡ 0 (mod p).

*Proof.* (a) F^× acts by Lemma 0.1(iii). The action on tuples is free away from the all-zero tuple: if some u_i ≠ 0 then λu_i ≠ u_i for λ ≠ 1, and otherwise some v_j ≠ 0 and λ^{-1}v_j ≠ v_j. The zero tuple is a solution iff c = 0. (b) The translation group of Lemma 0.1(ii) acts freely, with orbits of size |rad_L|^r|rad_R|^r ≥ q^r. (c) ⟨g⟩ has orbits of size 1 or ℓ, and the fixed solutions are exactly the solutions with every unknown in U^g, V^g. (d) If B_g = 0, the restricted rows read 0 = c_s, so Sol_{B_g}(S) is all of (U^g)^r × (V^g)^r if c = 0 and empty otherwise. If g has order p then g is unipotent, so U^g ≠ 0 and V^g ≠ 0, and |U^g|^r ≡ 0 (mod p) when B_g = 0; if B_g is degenerate, (b) for B_g gives p | #Sol_{B_g}(S). ∎

Part (c) can be iterated: B_g is again a bilinear map with its own group G_{B_g}.

**Corollary 1.2 (no parsimonious reduction; PROVED).** Suppose a polynomial-time map f sends 3-CNFs φ to B-systems over F_q with #Sol(f(φ)) = #SAT(φ) whenever #SAT(φ) ≤ 1. Each of the following implies NP ⊆ RP:
- q ≥ 3;
- rad_L ≠ 0 or rad_R ≠ 0;
- some g ∈ G_B of prime order has B_g = 0, or has order p and B_g degenerate (or this happens after iterating 1.1(c)).

In the second and third cases with ℓ = p, f is outright impossible if its outputs have at least one unknown.

*Proof.* In each case Theorem 1.1 shows that for systems with r ≥ 1 either #Sol mod ℓ is determined by whether c = 0 (with ℓ | q − 1 for q ≥ 3, or ℓ ≠ p as in 1.1(d)), or #Sol ≡ 0 (mod p), in which case no system with r ≥ 1 has exactly one solution. Systems with r = 0 have #Sol = [c = 0]. In all cases [#Sol(f(φ)) = 1] versus [#Sol(f(φ)) = 0] is decidable in polynomial time from f(φ), which solves Unique-SAT. By Valiant–Vazirani, NP ⊆ RP. ∎

## 2. Exact counts and orbit counts

**Lemma 2.1.** Let C be the centre of the adjoint algebra 𝒜 = {(L, R) : β(Lu, v) = β(u, Rv)} over F. Then C is a finite commutative F-algebra with 1 ≠ 0, and it has a primitive idempotent e ≠ 0.

*Proof.* C is finite, so it has finitely many idempotents; take a minimal nonzero one for X ≤ Y ⟺ XY = X. ∎

The compiler of the feasible Manin package (frame rows, adjoint and centre rows, gates) uses only linear algebra over the coefficient ring and the frame lemma for a nondegenerate β. Both hold verbatim over F: the frame rows β(a_i, b_j) = β(e_i, f_j) define (A, D) with β(Au, Dv) = β(u, v), and A, D are injective because β has zero radicals. So Construction 1.2 of that package, with e from Lemma 2.1, gives for each 3-CNF φ a B-system S_φ over F, computable in polynomial time, whose solutions correspond bijectively to triples (g, σ, λ): g ∈ Aut(β)(F), σ a satisfying assignment of φ, and λ a choice of radical lift of each unknown (Lemma 1.3 and Proposition 1.4 there, same proofs).

**Theorem 2.2 (PROVED).** For every nonzero B over F_q and every 3-CNF φ:

  #Sol(S_φ) = |Aut(β)(F_q)| · q^{r_L·dim rad_L + r_R·dim rad_R} · #SAT(φ),

where r_L, r_R are the numbers of left and right unknowns of S_φ. So #BSys(B) over F_q is #P-complete under reductions that divide by a known factor, for every B and every q. If G_B = 1, which forces q = 2 and rad_L = rad_R = 0, the reduction is parsimonious.

*Proof.* Count the triples. If G_B = 1 then Lemma 0.1(iii) forces q = 2, and the unipotent elements (1 + N, 1) with N: F^m → rad_L, N(rad_L) = 0 lie in G_B, which forces rad_L = 0 (similarly rad_R = 0). So Aut(β) = G_B = 1 and the factor is 1. ∎

Example: B(u, v) = uv on F_2 × F_2 has G_B = 1, so counting solutions of B-systems over F_2 is #P-complete under parsimonious reductions. Over F_2 the dot product on F_2² is killed by Corollary 1.2: the involution g = (A, A^{−T}) with A = [[1,1],[0,1]] fixes e_1 on the left and e_2 on the right, and B(e_1, e_2) = 0. So every system with r ≥ 1 for that form has an even number of solutions.

**Definition 2.3.** For a B-system S let Γ_S = G_B ⋉ (rad_L^r × rad_R^r) act on Sol(S) by Lemma 0.1, and let #Orb(B) be the function S ↦ number of Γ_S-orbits on Sol(S).

**Theorem 2.4 (PROVED).** For every nonzero B over every F_q:
- (a) #Orb(B) ∈ #P;
- (b) #Orb(B)(S_φ) = #SAT(φ).
So orbit counting is #P-complete under parsimonious reductions for every B and every q, including every case in which Corollary 1.2 forbids parsimonious reductions for plain counts.

*Proof.* (a) Fix a complement to rad_L and to rad_R, giving coordinates on U and V. The translations act transitively on lifts, and whether a tuple is a solution depends only on its classes. So the Γ_S-orbits on Sol(S) are in bijection with the Aut(β)(F)-orbits on the set of class tuples (w_i, z_j) ∈ U^r × V^r that satisfy the rows (G_B maps onto Aut(β): lift (A′, D′) by acting as A′ on the complement and as the identity on rad_L). B and q are fixed, so Aut(β)(F) is a fixed finite group, listed once. A nondeterministic machine guesses a class tuple, checks the rows, and checks that the tuple is lexicographically least among its at most |Aut(β)(F)| images. The accepting paths are the orbits. (b) Aut(β) acts freely on solution class tuples of S_φ, since the frame classes form bases. So the orbits correspond to normalised solutions, hence to satisfying assignments. ∎

## 3. Relation to the integer statements

Over Z the feasible Manin package proves: symmetric boxes kill exact parsimony via the involution −1 (Theorem 3.2 there), the box [0, 1] for B = d·uv is parsimonious (Theorem 3.3), and orbit counts are exact (Proposition 3.4). Theorem 1.1 is the finite-field form of the involution argument. Here the obstruction group is all of F^× together with every prime-order element of G_B whose fixed spaces pair to zero, and there is no box to break the symmetry. Theorem 2.2 shows that the only finite-field analogue of the [0, 1] box is the case G_B = 1 over F_2.

## 4. What is open

- **Exact criterion over F_2.** If G_B(F_2) ≠ 1, is parsimony always impossible (unless NP ⊆ RP)? Theorem 1.1 covers every B having, possibly after iterating 1.1(c), a prime-order element whose fixed-space restriction is zero (odd order) or zero or degenerate (order 2). Example: B = β_1 ⊕ β_2, with β_1 = uv on F_2 and β_2 the dot product on F_2², is covered by iterating once. The involution of β_2, extended by the identity, has fixed-space restriction β_1 ⊕ (zero form on ⟨e_1⟩ × ⟨e_2⟩), which is degenerate. A form with G_B(F_2) ≠ 1 that escapes every such descent has not been ruled out.
- **Counting tensor automorphisms.** For 3-tensors over F_q, #Iso(T, T′) ∈ {0, |Aut(T)|}. Membership of T ↦ |Aut(T)| in FP^{TI}, the analogue of Mathon's #GI ∈ FP^{GI}, is not settled here. The generic stabiliser-chain argument needs orbit sizes up to q^n.

## 5. Self-check

- 1.1(a): freeness checked separately for "some u_i ≠ 0" and "all u_i = 0". The rows are preserved because B(λu, λ^{-1}v) = B(u, v).
- 1.1(d), order p: a p-element of GL over a field of characteristic p is unipotent and fixes a nonzero vector.
- 1.2 uses only the promise #SAT ≤ 1, which is the case Valiant–Vazirani needs.
- 2.4(a): the canonical form is computed on class tuples, not raw tuples. Otherwise two unknowns with equal classes and different lifts would break the bijection.
- Weakest step: the transplant of the compiler of the integer package to F_q. Its rows are linear identities, and its two lemmas (frame lemma, idempotent below e is 0 or e) were re-proved above for fields. I did not re-derive the adjoint and centre rows of the source compiler line by line.

## References

F. Manin, Rational homotopy type and computability, arXiv:2007.10632. L. G. Valiant, V. V. Vazirani, NP is as easy as detecting unique solutions, TCS 47 (1986). R. Mathon, A note on the graph isomorphism counting problem, IPL 8 (1979). A. Ehrenfeucht, M. Karpinski, The computational complexity of (XOR, AND)-counting problems, ICSI TR-90-033 (1990), for #P-completeness of counting zeros of low-degree polynomial systems over finite fields. Repository package FeasibleManinBilinearSystems.
