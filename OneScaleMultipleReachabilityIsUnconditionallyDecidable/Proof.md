# Proofs

Notation: R̄ = (R, +, ·, <, 0, 1). Real algebraic numbers are ∅-definable in R̄, so we use them freely as constants. For M ∈ Q^{d×d}, P_M = {M^n : n ∈ N} ⊂ R^{d×d} = R^{d²}. "Defines" means ∅-definable, unless parameters are stated. All matrices obtained from M by eigenvector computations have algebraic entries, and their real and imaginary parts are real algebraic.

## 0. Decomposition of M

Let K be the generalised kernel of M and E the sum of the generalised eigenspaces for nonzero eigenvalues. Both are M-invariant, defined over Q, and R^d = E ⊕ K. Choose a rational basis adapted to this splitting: M = g(M_E ⊕ N_0)g^{-1}, with M_E invertible, N_0 nilpotent and g ∈ GL_d(Q). Since N_0^d = 0, for n ≥ d

  M^n = g(M_E^n ⊕ 0)g^{-1}.   (0.1)

So P_M and Q_M := {g(M_E^n ⊕ 0)g^{-1} : n ∈ N} differ by finitely many explicitly computable matrices: M^0, …, M^{d−1} and g(M_E^n ⊕ 0)g^{-1} for n < d. Each of these sets is ∅-definable from the other. All conditions (i)–(iii) of 𝒯 and all the cases below concern M_E only.

## 1. Theorem 1 (tame side)

Let M ∈ 𝒯. Condition (i) says that M_E is diagonalizable over C. Write its eigenvalues as λ_i = ζ_i|λ_i| with ζ_i roots of unity (condition (ii)). Let L ≥ 1 be the lcm of their orders.

*Rank 0.* All |λ_i| = 1. Then M_E^L has all eigenvalues 1 and is diagonalizable, so M_E^L = I. Hence P_M is a finite computable set and the theory of (R̄, P_M) is the theory of R̄ with finitely many named algebraic points. This is decidable by Tarski–Seidenberg.

*Rank 1.* The group ⟨|λ_i|⟩ ⊂ R_{>0} is finitely generated, torsion-free and of rank 1, hence cyclic. Let α > 1 be its generator, so |λ_i| = α^{e_i} with e_i ∈ Z, not all zero. The number α is real algebraic, being a product of integer powers of the |λ_i|. It is computable from M by computing the multiplicative relations among the |λ_i| (Masser's bound; this is also Step 3 of Goel's Lemma 4.1). The matrix M_E^L has the positive real eigenvalues α^{L e_i} and is diagonalizable. Its eigenvectors can therefore be chosen real: M_E^L = h D h^{-1} with h ∈ GL(E) real algebraic and D = diag(α^{L e_i}). For t > 0 put

  F(t) := h · diag(t^{L e_1}, …, t^{L e_r}) · h^{-1}.

The entries of F(t) are Laurent polynomials in t with real algebraic coefficients, and F(α^k) = M_E^{Lk}. Writing n = Lk + s with 0 ≤ s < L,

  Q_M = ⋃_{s=0}^{L−1} { g(M_E^s F(t) ⊕ 0)g^{-1} : t ∈ α^Z, t ≥ 1 }.   (1.1)

The set α^N = α^Z ∩ [1, ∞) is ∅-definable in (R̄, α^Z). So by (1.1) and §0, P_M is ∅-definable in (R̄, α^Z) by an explicitly computable formula. Every sentence of (R̄, P_M) therefore translates effectively into a sentence of (R̄, α^Z) with the same truth value.

Van den Dries proved that Th(R̄, α^Z) is decidable for recursive α > 1. We use this as stated by Hieronymi, arXiv:0906.4972, p. 1: van den Dries "axiomatized its theory, showed that it has quantifier elimination and is decidable, if α is recursive". Gallego-Hernández and Mansutti (STACS 2025, p. 2) state that the result extends to every fixed algebraic number. Avigad and Yin (arXiv:cs/0610117, end of Section 4) state explicitly that their effective quantifier elimination goes through unchanged for any real algebraic α > 1, presented by a polynomial p and an isolating interval (u, v), by adding the axioms p(c) = 0 and u < c < v, and that the resulting theory is decidable. This gives uniformity in M. Real algebraic α is recursive. Hence Th(R̄, P_M) is decidable, uniformly in M. ∎

## 2. Theorem 2 (all first-order orbit questions)

Let M ∈ 𝒯 have modulus rank 1. Then n ↦ M^n is injective on N. Indeed, if M^a = M^b with a < b, then by (0.1) M_E^{b−a} = I for large exponents, which forces every |λ_i| = 1, a contradiction. (For a, b < d apply M^d to both sides.)

Interpret the two-sorted structure 𝔒_M = (R̄; N, +, <; act), act(n, x) = M^n x, in (R̄, P_M):
- the time sort is P_M itself, via n ↦ M^n;
- addition is matrix multiplication, M^a M^b = M^{a+b};
- order is A ≺ B :⟺ ∃C ∈ P_M (B = A·M·C), which means b = a + 1 + c;
- the action is act(A, x) = A x.

By injectivity this is an isomorphism of the time sort with (N, +, <), so 𝔒_M is interpretable in (R̄, P_M) and its theory is decidable by Theorem 1. Each problem in the table is a sentence of 𝔒_M:
- OMR_m: ∃x ∈ S ∃n_1 < … < n_m ⋀_j act(n_j, x) ∈ T_j;
- MR_m: ∃x ∈ S ∃n_1 < … < n_m ⋀_j act(n_j, x) ∈ T;
- MR_∞: ∃x ∈ S ∀N ∃n > N act(n, x) ∈ T;
- exactly m visits: MR_m ∧ ¬MR_{m+1} for a fixed x, inside one ∃x;
- every point visits at least m times: ∀x ∈ S (…);
- "every x ∈ S visits T at most k times": a sentence for each fixed k. Boundedness over all k is not a single first-order sentence, and is not claimed;
- parity or other Presburger constraints on the times: definable in (N, +, <). ∎

## 3. Theorem 3 (complexity of OMR)

Let M ∈ 𝒯 have rank 1, with α, e_i, h, g, L as in §1, and let I = (M, S, T_1, …, T_m) be an instance. Put d0 := L·⌈d/L⌉ + L ≥ d, and M_s(s, t) := g(M_E^s F(t) ⊕ 0)g^{-1}. By (0.1), M^{Lk+s} = M_s(s, α^k) whenever Lk + s ≥ d. A time n is encoded by a key (t, σ) ∈ R²:
- an early time n < d0 by (0, n);
- a late time n = Lk + s ≥ d0 by (α^k, s), with α^k ≥ α^{d0/L}.

Then n < n' iff (t, σ) <_lex (t', σ'), because α > 1 and all early keys have t = 0. For each j introduce a matrix variable A_j and key variables (t_j, σ_j) with the constraint

  ⋁_{n<d0} (A_j = M^n ∧ t_j = 0 ∧ σ_j = n)  ∨  ( α^Z(t_j) ∧ t_j ≥ α^{d0/L} ∧ ⋁_{s<L} (A_j = M_s(s, t_j) ∧ σ_j = s) ).

The sentence is ∃x ∃(A_j, t_j, σ_j)_j [x ∈ S ∧ (constraints) ∧ ⋀_j A_j x ∈ T_j ∧ ⋀_{j<m} (t_j, σ_j) <_lex (t_{j+1}, σ_{j+1})]. Every satisfying assignment corresponds to times n_1 < … < n_m with M^{n_j} x ∈ T_j, and conversely. The size is O(m·(d0 + L)·poly(|I|)). Monomials t^{N} with large N are written with O(log N) auxiliary variables by repeated squaring, and negative powers through u·t^N = 1. The real algebraic constants (entries of g, h, M^s, the number α) are replaced by existentially quantified variables. Each is constrained by its minimal polynomial and a rational isolating interval, which is polynomial in the input size by standard bounds.

Gallego-Hernández and Mansutti, Theorem 1(1): for algebraic α > 0 given canonically, satisfiability of existential sentences of (R; 0, 1, α, +, ·, α^Z, <, =) is in ExpSpace. Hence OMR_m for 𝒯 is decidable in space 2^{poly(|I|·L)}.

For d×d rational matrices, every root of unity ζ_i has degree φ(ord ζ_i) ≤ d. So ord ζ_i ≤ C·d·log log d, and L ≤ (C d log log d)^d is bounded by a function of d alone. For fixed d the algorithm runs in exponential space. ∎

## 4. Theorem 4 (wild side)

Assume some nonzero eigenvalue has modulus ≠ 1 and M ∉ 𝒯. One of (i), (ii), (iii) fails, which gives the cases (a)–(d) below.

**(a) A Jordan block of size ≥ 2 at λ ≠ 0.** Let c ∈ GL_d(Q̄) put M_E in Jordan form with this block in the upper left corner. For A = M^n, n ≥ d, the 2×2 upper-left corner of c^{-1}(A|_E)c is [[λ^n, nλ^{n−1}], [0, λ^n]]. Hence

  n = λ · (c^{-1}Ac)_{12} / (c^{-1}Ac)_{11}.

Taking real and imaginary parts, the right-hand side is a semialgebraic function of A with real algebraic coefficients. So {n : n ≥ d} is ∅-definable in (R̄, P_M). Adding finitely many points and taking negatives, Z is ∅-definable. (This is the argument of Hieronymi–Walsberg–Xu, arXiv:1809.02273, Lemma 4.1 and Corollary 4.3, which use the quotient of the two entries for two powers a^i, a^j.)

From now on M_E is diagonalizable, M_E = c·diag(λ_1, …, λ_r)·c^{-1}, and the maps A ↦ λ_i-coordinate of c^{-1}(A|_E)c are semialgebraic (into C = R²). Their images on P_M are {λ_i^n : n ≥ d} up to finitely many points.

**(b) Some λ with |λ| ≠ 1 and λ/|λ| not a root of unity.** The set {λ^n : n ∈ N} ⊂ C = R² is definable, and so is S := λ^Z = λ^N ∪ {z^{-1} : z ∈ λ^N}. Write λ = a e^{iθ} with a ≠ 1 and θ ∉ 2πQ. Hieronymi, arXiv:0906.4972, Theorem 1.6 and its proof (third case, a ≠ 1 and θ ∉ 2πQ) shows that (R̄, S) defines Z. Explicitly, the map a^k ↦ sin(kθ) is definable, it is defined on a closed discrete set, and it has dense image, so Theorem 1.1 there applies.

**(c) Some λ with |λ| = 1 and λ not a root of unity.** By assumption some μ has |μ| ≠ 1. Put β := max(|μ|, |μ|^{-1}) > 1. The set D := {β^n : n ∈ N} is closed and discrete in R, and definable: it is the set of values |μ-coordinate|^{±1}. The relation

  f := {(β^n, Im λ^n) : n ∈ N}

is definable as the image of P_M (minus finitely many points) under a semialgebraic map. It is the graph of a function D → R, because n ↦ β^n is injective. Its image {sin(nθ)}, with λ = e^{iθ} and θ ∉ 2πQ, is dense in [−1, 1]. Hieronymi's Theorem 1.1 (arXiv:0906.4972: D ⊂ R closed and discrete, f: D^n → R with somewhere dense image ⇒ (R̄, f) defines Z) gives the claim.

**(d) Modulus rank ≥ 2.** If all moduli were pairwise multiplicatively dependent, they would all be rational powers of one of them and the rank would be ≤ 1. So there are eigenvalues μ_1, μ_2 with β_1 = |μ_1| and β_2 = |μ_2| multiplicatively independent, both ≠ 1. The sets β_i^N are definable as images of coordinates, and so are β_i^Z = β_i^N ∪ (β_i^N)^{-1}. Since log β_1 / log β_2 ∉ Q, Hieronymi's Theorem 1.3 (arXiv:0906.4972) shows that (R̄, β_1^Z, β_2^Z) defines Z.

If (i) fails we are in (a). If (ii) fails at some λ, we are in (b) or (c). If (iii) fails we are in (d). ∎

An expansion of R̄ that defines Z defines (N, +, ·) and every projective subset of R^n (Hieronymi–Walsberg–Xu, p. 1, citing Kechris 37.6). In particular its theory is undecidable.

## 5. Theorem 5

This is immediate from Theorems 1 and 4. If some nonzero eigenvalue has modulus ≠ 1 and M ∈ 𝒯, then the modulus rank is exactly 1 and Theorem 1 applies. ∎

## 6. The remark on Liouville (why no Diophantine input is needed)

This explains Theorem 1 and is not used in the proofs above. Let α > 1 be real algebraic of degree δ, and let Σ_{i=1}^q c_i α^{k_i} be a sum with nonzero algebraic c_i and k_1 ≥ … ≥ k_q. Suppose it has no vanishing subsum consisting of the top j terms, for any j. If there is a gap k_j − k_{j+1} = G, write U for the sum of the top j terms. U is nonzero and equals α^{k_1}·u with u = Σ_{i≤j} c_i α^{k_i − k_1}. The height of u is O(spread_j · h(α) + Σ h(c_i)), where spread_j = k_1 − k_j. Liouville gives |u| ≥ exp(−C(spread_j + 1)). The tail is at most C' α^{k_1 − G}. So either the sum is dominated by U, or G ≤ C''(spread_j + 1). By induction the total spread of a near-vanishing non-degenerate sum is effectively bounded. This is the one-generator case of Goel's Theorem 3.2. Theorem 3.2 itself needs the Subspace theorem only because the monomials there come from a group of rank ≥ 2.
