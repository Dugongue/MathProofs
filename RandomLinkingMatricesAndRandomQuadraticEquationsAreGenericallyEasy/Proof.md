# Random linking matrices and random quadratic equations: proofs

## 0. Models and encodings

- **Random linking matrix.** A ∈ Sym_N(Z) has entries a_ij (i ≤ j) independent and uniform on {−H, …, H}, where H ≥ 1 is fixed and N → ∞. Write Q_A(x) = xᵀAx. Every symmetric integer matrix is the linking matrix of a framed link: take N unknots with pairwise linking numbers a_ij and framings a_ii. The associated 4-dimensional 2-handlebody X_A has H₂(X_A) ≅ Z^N with intersection form A, and its boundary is a rational homology sphere iff det A ≠ 0.
  - **Question REP(A, d):** is there a class x ∈ H₂(X_A) with x·x = d, i.e. is d ∈ Q_A(Z^N)?
  - Encoding: the matrix A and the integer d, in binary.
- **Random quadratic equation.** f(x) = Σ_{i≤j} q_ij x_i x_j + Σ_i l_i x_i + c in N unknowns, with all coefficients independent and uniform on {−H, …, H}.
  - **Question EQ(f):** does f have an integer zero?
  - By the companion package on extension into S² with one top cell, EQ with unary coefficients reduces in polynomial time to the one-top-cell extension problem into S² with H⁴(X, A) ≅ Z. Solutions correspond to the cohomology classes realised by extensions. A random f therefore induces a polynomial-time samplable distribution on extension problems, the push-forward. This is the only "natural" distribution on extension problems we can offer.

Throughout, *generically decidable* means an errorless algorithm that may abstain, with abstention probability → 0. *Coarsely decidable* means an algorithm that always answers and errs with probability → 0.

## 1. Local universality from small blocks

For S ⊂ {1, …, N}, A_S is the principal submatrix. The span of {e_i : i ∈ S} is a sublattice on which Q_A restricts to Q_{A_S}. So Q_A represents, over any ring, everything Q_{A_S} does.

**Lemma 1.** Let p be odd, |S| = 3 and p ∤ det A_S. Then Q_{A_S}(Z_p³) = Z_p.

*Proof.* Q_{A_S} mod p is a nondegenerate ternary form over F_p. It has a nonzero zero v̄ by Chevalley–Warning, and v̄ is a smooth point because the gradient 2A_S v̄ ≠ 0. Hensel's lemma gives a primitive isotropic v ∈ Z_p³. Unimodularity gives w with B(v, w) = 1. Then Q(xv + yw) = 2xy + Q(w)y², and y = 1 already gives every element of Z_p. ∎

**Lemma 2.** Let |S| = 5, det A_S odd, and a_ii odd for some i ∈ S. Then Q_{A_S}(Z_2⁵) = Z_2.

*Proof.* L = (Z_2⁵, A_S) is an odd unimodular Z_2-lattice. Forms of rank ≥ 5 over Q_2 are isotropic, so there is a primitive isotropic v ∈ L and a w with B(v, w) = 1. The plane P = ⟨v, w⟩ is unimodular, so L = P ⊥ L′ with L′ unimodular of rank 3. Since even unimodular Z_2-lattices have even rank, L′ is odd and contains a vector of odd norm b.
- If Q(w) is even, P ≅ H represents 2Z_2. Odd numbers lie in b + 2Z_2. So L is universal.
- If Q(w) is odd, the values 2xy + Q(w)y² of P contain all odd numbers (y = 1) and all of 4Z_2 (y = 2). Finally 2·(odd) = b + (2·odd − b), and the second summand is odd, so it is represented by P. ∎

**Lemma 3** (Eichler–Kneser). Let L be a nondegenerate indefinite Z-lattice of rank ≥ 4 and a ≠ 0. If a ∈ Q(L ⊗ Z_p) for every p, then a ∈ Q(L).

*Reference.* For indefinite L of rank ≥ 3 the spinor genus equals the class (Eichler, Kneser). For rank ≥ 4 every integer represented by the genus is represented by every spinor genus; spinor exceptions occur only in rank 3 (Kneser 1956; see Cassels, *Rational Quadratic Forms*, Ch. 11, and Hsia's survey of indefinite representations). A number represented by every L ⊗ Z_p and by L ⊗ R is represented by some lattice of the genus (Hasse–Minkowski).

**Lemma 4** (degenerate forms). Let R = ker A ⊂ Z^N, a saturated sublattice, and L̄ = Z^N/R. Then Q_A descends to a nondegenerate form Q̄ on L̄ with the same values. If A_S is nonsingular, the span of e_S meets R trivially and maps isometrically into L̄.

## 2. Random linking matrices

Define the following events.
- E_ind: some a_ii > 0 and some a_jj < 0.
- E_2: one of the ⌊N/5⌋ disjoint 5-blocks {5k+1, …, 5k+5} has odd determinant and an odd diagonal entry.
- E_∞: one of the ⌊N/3⌋ disjoint 3-blocks has nonzero determinant.
- E_p, for odd p ≤ 6H³: one of the disjoint 3-blocks has determinant prime to p.

**Theorem A.** On E_ind ∩ E_2 ∩ E_∞ ∩ ⋂_{p ≤ 6H³} E_p we have Q_A(Z^N) = Z. Moreover

P(Q_A(Z^N) ≠ Z) ≤ 2((H+1)/(2H+1))^N + (1 − 3^{−15})^{⌊N/5⌋} + (6H³ + 1)(1 − (2H+1)^{−6})^{⌊N/3⌋}.

*Proof.*
- *Local universality.* Odd p > 6H³: a 3-block with det ≠ 0 has |det| ≤ 6H³ < p, so Lemma 1 applies. Odd p ≤ 6H³: E_p and Lemma 1. p = 2: E_2 and Lemma 2. So Q_A(Z_p^N) = Z_p for all p.
- *Pass to L̄ (Lemma 4).* The 5-block of E_2 is nonsingular, so L̄ has rank ≥ 5 and contains that block. L̄ is indefinite: e_i and e_j from E_ind have Q > 0 and Q < 0, so they are not in R. The values over Z_p are unchanged.
- *Global.* Lemma 3 gives every d ≠ 0, and d = 0 is Q(0).

*Probabilities.*
- P(E_ind fails) ≤ P(all a_ii ≥ 0) + P(all a_ii ≤ 0).
- For E_2: each entry is odd, and each is even, with probability ≥ 1/3. So a 5-block is ≡ I₅ mod 2 with probability ≥ 3^{−15}, and the blocks are independent.
- For E_∞ and E_p: a 3-block equals I₃ with probability (2H+1)^{−6}, and there are at most 6H³ odd primes p ≤ 6H³. ∎

**Corollary A1** (generic decidability). The following algorithm is errorless and runs in time linear in the input: look for the blocks of E_ind, E_2, E_∞ and E_p; if all are found answer "yes" for every d, otherwise abstain. It abstains with probability ≤ C_H θ_H^N for some θ_H < 1. The same holds conditionally on det A ≠ 0 (rational homology sphere boundary), since P(det A = 0) → 0 for random symmetric matrices with independent entries (Costello–Tao–Vu; Nguyen).

**Comparison with the worst case.** For smooth definite 2-handlebodies with rational homology sphere boundary, REP is NP-complete (companion package on maps to CP²). Definite A requires all diagonal entries to have the same sign, an event of probability ≤ 2((H+1)/(2H+1))^N. So the hard instances live on an exponentially small set, and outside it the answer is always "yes".

## 3. Random quadratic equations and one-top-cell extensions

**Theorem B.** For the random equation f in N unknowns:

P(f has no integer zero) ≤ (1 − 2(2H+1)^{−2})^N.

*Proof.* If q_ii = 0 and l_i = ±1 for some i, then f(t e_i) = ±t + c vanishes at t = ∓c. These events, one per i, are independent, each of probability 2(2H+1)^{−2}. ∎

**Corollary B1.**
- EQ is generically decidable, and generically *solvable*, in linear time under the uniform-coefficient distribution: the algorithm outputs an explicit zero. Its abstention probability is exponentially small in N.
- The same holds for the push-forward distribution on one-top-cell extension problems into S². An extension exists with probability ≥ 1 − (1 − 2(2H+1)^{−2})^N, and the explicit zero gives an explicit realised cohomology class.

**Remarks.**
1. Theorem B uses vanishing coefficients, whose probability depends on H. It is a statement about fixed H, and it is honest only as such. A version robust as H → ∞ would use the local-block argument of Section 2 together with the integral Hasse principle for representations by a coset of a lattice: after completing the square, f(x) = 0 becomes z ∈ l + BZ^N with zᵀ adj(B) z = a, where B is the Gram matrix of the quadratic part. That Hasse principle holds for nondegenerate indefinite forms of rank ≥ 5 and a ≠ 0. It follows from strong approximation for the spin group, because the stabiliser, a spin group of rank ≥ 4, is simply connected (Kneser; Colliot-Thélène–Xu). We record this as a sketch and do not state a theorem from it.
2. The worst-case hardness instances of the companion packages (exact-cover gadgets) have rigid coefficient patterns, of exponentially small probability in this model. Their existence is not contradicted.

## 4. Adversarial self-check

- *Lemma 2:* the case analysis covers both isotropic planes. The step "L′ is odd" uses only that even unimodular Z_2-lattices have even rank.
- *Lemma 3* is stated for rank ≥ 4. We apply it with rank ≥ 5. Spinor exceptions in rank 3 are irrelevant here.
- *Degenerate A:* handled by Lemma 4. The certifying 5-block also certifies rank ≥ 5 of L̄.
- *Independence:* the blocks are disjoint principal submatrices with disjoint sets of entries. The diagonal entries used in E_ind overlap the blocks, but E_ind is bounded separately by a union bound.
- *Not claimed:* average polynomial time in Levin's sense. That needs an exact fallback of running time 2^{O(N)} on the abstention set, which we do not have. Also not claimed: a polynomial-time algorithm that finds x with Q_A(x) = d on the generic set (Corollary A1 decides but does not construct).
- **Weakest step:** Lemma 3, cited (the rank-≥ 4 local–global principle for indefinite forms), not re-proved.
