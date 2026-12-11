# Proofs

Conventions as in the companion package: semialgebraic data have real algebraic coefficients; Tarski–Seidenberg gives effective quantifier elimination over (R; +, ·, <) and decides sentences with real algebraic parameters. Equality and order of real algebraic numbers are decidable.

## Result 1 (MR_∞ for torsion arguments)

Let M ∈ Q^{d×d} have torsion arguments.

**Step 0: computing a period.** For each nonzero eigenvalue λ, the number λ/λ̄ = (λ/|λ|)² is algebraic of modulus 1; whether it is a root of unity, and its order, are decidable (compute its minimal polynomial and compare with the finitely many cyclotomic polynomials of the right degree). Hence one computes L ≥ 1 with λ^L > 0 for every nonzero eigenvalue λ: take twice a common multiple of the orders of the roots of unity λ/|λ| (the order of λ/|λ| is at most twice that of (λ/|λ|)²).

**Step 1: splitting residues** (Goel, opening of §7). For x ∈ R^d,

{n : M^n x ∈ T} is infinite ⇔ ∃ r ∈ {0, …, L−1}: {q : (M^L)^q (M^r x) ∈ T} is infinite.

Put A := M^L; its nonzero eigenvalues are positive reals.

**Step 2: discarding the nilpotent part.** Let V_0 be the generalized 0-eigenspace of A and V_+ := A^d R^d, the sum of the other generalized eigenspaces; both are A-invariant, R^d = V_0 ⊕ V_+, and both are rational subspaces. Let π be the projection onto V_+ along V_0. For q ≥ d, A^q y = A^q π(y). Finitely many q do not matter, so y visits infinitely often iff π(y) does under B := A|_{V_+}, which is invertible with positive spectrum.

**Step 3: exponential-polynomial form.** Choose a real Jordan basis of V_+ for B; it has real algebraic coordinates and is computable, since the eigenvalues μ_1, …, μ_s > 0 are real algebraic. On a Jordan block, B = μ(I + N) with N nilpotent, and B^q = μ^q Σ_{k} binom(q, k) N^k for q ∈ N. Hence every coordinate of B^q w, w ∈ V_+, is Σ_i μ_i^q P_i(q, w) with P_i polynomial in q and linear in w, with real algebraic coefficients.

Let P be one of the finitely many polynomials appearing in the quantifier-free formula of T (in V_+-coordinates after composing with the basis change). Expanding, for q ∈ N,

P(B^q w) = Σ_{(ν, k) ∈ I} ν^q q^k Q_{ν,k}(w),     (∗)

where ν runs over the distinct values of products of at most deg P of the μ_i (the empty product 1 included), grouped by equality of the real algebraic numbers, k ≤ k_max, and Q_{ν,k} ∈ R_alg[w] are computable.

Order I lexicographically: (ν, k) ≻ (ν', k') iff ν > ν', or ν = ν' and k > k'. For fixed w, if some Q_{ν,k}(w) ≠ 0, let (ν*, k*) be the ≻-largest such index. Then

P(B^q w) / (ν*^q q^{k*}) → Q_{ν*,k*}(w) ≠ 0 as q → ∞,

because every other term is ν^q q^k / (ν*^q q^{k*}) → 0: for ν < ν* the ratio (ν/ν*)^q decays exponentially and beats q^{k − k*}; for ν = ν* and k < k* it is q^{k−k*}. Hence sgn P(B^q w) is eventually constant, equal to sgn Q_{ν*,k*}(w); if all Q_{ν,k}(w) = 0 it is identically 0.

For σ ∈ {+1, −1}, "P(B^q w) eventually has sign σ" is the quantifier-free condition

⋁_{(ν,k) ∈ I} [ Q_{ν,k}(w) σ 0 ∧ ⋀_{(ν',k') ≻ (ν,k)} Q_{ν',k'}(w) = 0 ],

and "eventually 0" is ⋀_I Q_{ν,k}(w) = 0. (Goel's example M = diag(2, 1), P = X + Y shows why all higher coefficients, not only the top one, must be required to vanish.)

**Step 4.** Membership in T is a Boolean combination of the signs of its polynomials; each is eventually constant, so membership of B^q w in T is eventually constant. Hence "infinitely many q" ⇔ "all large q" ⇔ Θ_0(w), where Θ_0 is obtained by substituting the eventual-sign conditions into the formula of T. Pulling back,

Θ(x) := ⋁_{r < L} Θ_0(π(M^r x))

is semialgebraic, computable, and x visits T infinitely often iff Θ(x), iff M^n x ∈ T for all large n in some residue class mod L. MR_∞ is the Tarski sentence ∃x (x ∈ S ∧ Θ(x)). ∎

(The statement "for all large n" in the table refers to all large n in some residue class; for real spectrum with L chosen as 2 or 1 this is the parity refinement.)

## Result 2 (unbounded counts, eigenvalues roots of unity)

Let L be such that U := M^L is unipotent, and U^{(q)} the polynomial interpolation from the companion package (U^{(q)} = Σ_{k<d} binom(q,k)(U − I)^k). For x ∈ R^d and r < L let

E_{x,r} := {q ∈ [0, ∞) : U^{(q)} M^r x ∈ T},

a semialgebraic family. By cell decomposition there is K, computable, such that each E_{x,r} is a union of at most K points and intervals. The visits of x are the n = Lq + r with q ∈ N ∩ E_{x,r}; different r give different n. Let V(x) be the number of visits.

- If some E_{x,r} is unbounded it contains a half-line, so V(x) = ∞.
- Otherwise, with Λ(x) := Σ_r λ(E_{x,r}) (Lebesgue measure), each interval of length ℓ contains between ℓ − 1 and ℓ + 1 integers and each point at most one, so |V(x) − Λ(x)| ≤ LK.

Therefore sup_{x∈S} V(x) = ∞ iff [∃x ∈ S with an unbounded E_{x,r}] or [∀ℓ ∃x ∈ S: Λ(x) ≥ ℓ]. Both are first-order: the boundary points of E_{x,r} are at most 2K values, "the i-th boundary point" is definable, and Λ(x) is the sum of the gaps between consecutive boundary points whose midpoint lies in E_{x,r}; the finitely many cases (how many boundary points) are a finite disjunction. So the condition is a Tarski sentence. ∎

## Result 3 (the count for J_2 ⊕ I_7)

Let M = J_2 ⊕ I_7, T = T_9 = {X = 0} ∪ {X = 1} ∪ ⋃_{k ≤ 7}{X = Z_k}. For x = (a, b, z): if b ≠ 0, the visits are among the ≤ 9 numbers (c − a)/b, c ∈ {0, 1, z_1, …, z_7}; if b = 0, the orbit is constant and V(x) ∈ {0, ∞}. So c(S) ∈ {0, …, 9, ∞}. "c(S) = ∞" is decidable by Result 2 (or directly: ∃x ∈ S with b = 0 and a ∈ {0, 1, z_k}). "c(S) ≥ m" is MR_m, which is Σ⁰₁. "c(S) = 9" ⇔ MR_9 ∧ ¬(c(S) = ∞) is Σ⁰₁; restricted to the sources S ⊆ {b > 0} of the companion package's Theorem B (where c(S) ≤ 9), it is MR_9, which is Σ⁰₁-complete there (given Jones' universal 9-unknown equation, as in the companion package). If c were computable on {S : c(S) < ∞}, MR_9 would be decidable. ∎

## Result 4 (algebraic versus real starting points)

*Finite m.* For a fixed tuple n_1 < ⋯ < n_m, the set {x ∈ S : M^{n_j}x ∈ T for all j} is semialgebraic with real algebraic coefficients; if it is nonempty it has a point with real algebraic coordinates (R_alg is a real closed field, an elementary substructure of R). So real and algebraic witnesses coincide.

*Upper bounds for MR_∞.* Over algebraic starting points: ∃x ∈ S ∩ R_alg^d ∀k ∃n > k [M^n x ∈ T]. Algebraic points are enumerable and, for algebraic x, membership M^n x ∈ T is decidable; so the problem is Σ⁰₃. Over real starting points, x ranges over reals (coded by fast Cauchy sequences), and the matrix ∀k ∃n > k [M^n x ∈ T] is arithmetical in the code; so the problem is Σ¹₁.

*Torsion arguments.* By Result 1 the set of good starting points is the semialgebraic set S ∩ Θ, which has an algebraic point if it is nonempty. ∎

Goel's Remark 7.4 (d = 4, M = diag(2R_1, 2R_2)) exhibits a thin target hit infinitely often from Liouville-type points but from no algebraic point, so the equality in Result 4 does fail for some diagonalizable maps with non-torsion arguments.
