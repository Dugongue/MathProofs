# Circle-method main terms of Diophantine encodings of circuits

Informal mathematics. Written proof, not independently audited.

## 0. The programme under test and the verdict

The programme: encode a TC⁰ circuit C on n inputs parsimoniously as an integer polynomial system F in a box, so that the number of box solutions equals #SAT(C), the number of accepted inputs; estimate this count by the Hardy–Littlewood main term 𝔖·𝔍 (singular series times singular integral, a product of local densities); control the error by a rank dichotomy (high rank: equidistribution; low rank: recurse); reach a deterministic 2ⁿ/n^{ω(1)} CAPP algorithm and hence, by the algorithms-to-lower-bounds engine of Williams, a lower bound such as NQP ⊄ TC⁰.

**Verdict.** The programme fails at step 3 (the estimator) for every encoding that enforces Booleanness by one of the four available mechanisms, and its recursion (step 4) degenerates to exhaustive search:

- Booleanness by equations v² = v (Theorems A, B): the point counts modulo every prime power at every good prime equal #SAT(C) exactly, so each local factor is the original counting problem; with a Boolean parameter block and positive-dimensional fibres the Euler product of the singular series diverges.
- Booleanness by the real place (definite sum of squares, Theorem C): the singular integral is exactly 0 for every circuit.
- Booleanness by a fixed box (Theorem D): the main term can be exponentially wrong even at maximal rank, with every hypothesis of Birch's theorem satisfied; padding to a large box changes no local factor.
- The rank recursion (Theorem E) must fix every input variable at every leaf, so it has at least #SAT(C) leaves.

No barrier (relativisation, natural proofs, pseudorandom functions) is needed for the kill, and none applies cleanly (Section 6). The surviving variants are known algorithms (Section 7).

## 1. Notation

F = (F₁, …, F_R) ⊂ Z[v₁, …, v_N]. For a prime power q = p^k, c_F(q) := #{v ∈ (Z/q)^N : F(v) ≡ 0}. The p-adic density is σ_p(F) := lim_k p^{−k(N−R)} c_F(p^k) when the limit exists; 𝔖(F) = ∏_p σ_p(F). For a box P ⊂ R^N, the singular integral is 𝔍_P(F) := lim_{ε→0} (2ε)^{−R} vol{t ∈ P : |F_i(t)| < ε for all i}. The circle-method prediction for the count N_F(B·P) of integer solutions in B·P is 𝔖(F)·𝔍_P(F)·B^{N−D}, D = Σ deg F_i (for homogeneous top forms; in general 𝔍 is computed for the scaled box and B absorbed).

"Local data at p" means the sequence (c_F(p^k))_{k≥1}. Any version of the main term is a function of local data at all p and of the real density.

## 2. Theorem A (Boolean-closed encodings: every local factor is #SAT)

**Definition.** An encoding F of a circuit C is *Boolean-closed with check height H* if its variables split into

1. idempotent variables v, each with the equation v² − v ∈ F;
2. determined variables z, each with one equation z − g(earlier variables) ∈ F, g ∈ Z[·];
3. and the remaining equations E₁, …, E_t ∈ F (checks) take integer values of absolute value ≤ H at every assignment in which idempotent variables are 0 or 1 and determined variables are set by their equations;

and if the integer assignments satisfying all of F are in bijection with the accepted inputs (parsimony).

**Examples (explicit).** Inputs xᵢ idempotent. AND: z − xy. OR: z − x − y + xy. NOT: z − 1 + x. Output check: z_out − 1 (H = 1). Threshold gate y = [S ≥ θ], S = Σ wᵢ aᵢ with integer weights, |S| + |θ| + 1 < 2^K: y idempotent, bits u₀, …, u_{K−1} idempotent, check

  E = (2y − 1)(S − θ) − (1 − y) − Σ_{j<K} 2^j u_j.

For y = 1 the check says S − θ = Σ 2^j u_j ≥ 0; for y = 0 it says θ − S − 1 = Σ 2^j u_j ≥ 0. Exactly one y works and its bits are the binary expansion, so the encoding is parsimonious; |E| < 2^{K+1} =: H. All equations have degree ≤ 2. A TC⁰ circuit of size s with poly(s)-bit weights gives a Boolean-closed encoding with poly(s) variables and H = 2^{O(log s)} = poly(s).

**Theorem A.** If F is Boolean-closed with check height H for C, then for every prime p > H and every k ≥ 1,

  c_F(p^k) = #SAT(C).

If the encoding has no checks other than z_out − 1 (AND/OR/NOT circuits), this holds for every prime p, including p = 2.

*Proof.* Z/p^k is a local ring, so its only idempotents are 0 and 1 (if e² = e then e(1 − e) = 0, and one of e, 1 − e is a unit). Hence every solution mod p^k has idempotent variables in {0, 1}; the determined variables are then forced, and equal the integer values. Each check E_ℓ then takes an integer value of absolute value ≤ H < p ≤ p^k, so E_ℓ ≡ 0 mod p^k if and only if E_ℓ = 0 in Z. The solutions mod p^k are therefore exactly the reductions of the integer solutions, which by parsimony number #SAT(C), and distinct integer solutions (all coordinates in a set of integers that inject into Z/p) stay distinct. For AND/OR/NOT the only check is z_out − 1 ∈ {−1, 0}, so p > 1 suffices. ∎

**Corollary A1 (the local factor is the problem).** For every good p, the local data of F at p consist of the single number #SAT(C) (the same for all k). With the standard normalisation, σ_p(F) = lim_k p^{k(R−N)}·#SAT(C), which is 0, #SAT(C) or +∞ according as R < N, R = N, R > N; the examples have R ≥ N (each threshold gate contributes one more equation than variables). So an algorithm computing, or approximating to relative error 1/10, a single local factor at one prime p ∈ (H, 2H] (a prime of polynomial size, by Bertrand) in time T computes, or approximates, #SAT(C) in time T + poly(s). Relative approximation decides satisfiability. Deterministic satisfiability for polynomial-size TC⁰ circuits in time 2ⁿ/n^{ω(1)} is itself sufficient for NEXP ⊄ TC⁰ by Williams' theorem (KNOWN; Williams 2013, 2014, for circuit classes closed under the mild compositions TC⁰ has). The "cheap main term" is therefore at least as hard as the input that the engine needs. This is a circularity, not an impossibility: it says the factorisation into local densities removes none of the difficulty.

**Corollary A2 (rank).** Each v² − v has top form v² of rank 1, so the Birch rank of F (minimum rank over nonzero combinations of top forms) is ≤ 1, and Birch's singular-locus condition fails. In a Boolean-closed encoding the "high-rank part" is empty.

## 3. Theorem B (Boolean parameter block with positive-dimensional fibres)

Let F = {xᵢ² − xᵢ : i ≤ n} ∪ G(x, w), with w ∈ A^m and G = (G₁, …, G_r). For x ∈ {0,1}^n write G_x = G(x, ·), a system in m variables with expected dimension m − r ≥ 0. Here N − R = m − r.

**Theorem B.** (i) For every p and k, c_F(p^k) = Σ_{x∈{0,1}^n} c_{G_x}(p^k); hence σ_p(F) = Σ_x σ_p(G_x) whenever the fibre limits exist.
(ii) If x is algebraically rejected (G_x has no zero over Q̄), then σ_p(G_x) = 0 for all but finitely many p.
(iii) If G_x defines a geometrically integral variety of dimension m − r over Q (accepted or not), then σ_p(G_x) ≥ 1 − O(p^{−1/2}), the constant depending only on m, r and the degrees.
(iv) Consequently, if at least two fibres are geometrically integral of dimension m − r, the Euler product 𝔖(F) = ∏_p σ_p(F) diverges to +∞.

*Proof.* (i) As in Theorem A, the x-coordinates of a solution mod p^k lie in {0,1}, and the normalisations agree because N − R = m − r. (ii) By the Nullstellensatz, 1 = Σ h_j G_{x,j} with h_j ∈ Q[w]; clearing denominators, c = Σ h'_j G_{x,j} with 0 ≠ c ∈ Z and h'_j ∈ Z[w]; for p ∤ c there is no solution mod p, hence none mod p^k. (iii) By Lang–Weil, the variety V_x has p^{m−r} + O(p^{m−r−1/2}) points over F_p, and its singular locus, of dimension < m − r, has O(p^{m−r−1}) of them (constants depending only on the degree data, which are uniform in x). Each smooth F_p-point at which the Jacobian of G_x has rank r lifts to exactly p^{(k−1)(m−r)} points mod p^k (Hensel). If G_x generates the ideal of V_x near its smooth points (true for complete intersections, the case of interest), this gives σ_p(G_x) ≥ #V_x^{sm}(F_p)/p^{m−r} = 1 − O(p^{−1/2}). (iv) For all large p, σ_p(F) ≥ 2(1 − O(p^{−1/2})) ≥ 3/2, since all terms in (i) are ≥ 0; the product diverges. ∎

**Reading.** At large primes the main term sees each fibre through its geometry over Q̄: algebraically rejected inputs disappear (so the large-prime data again count #SAT, Theorem A in disguise), while geometrically integral fibres contribute about 1 *whether or not they have integer points in the box*. If rejection is arithmetic (the rejected fibre is a geometrically integral variety with no box points), the large-prime factors are the same for C and for the circuit that accepts everything, and the acceptance information sits only at finitely many places or in the error term. In every case the whole-system main term has the wrong shape: it is ∏_v Σ_x σ_v(G_x), a product of sums, while the correct heuristic is Σ_x ∏_v σ_v(G_x). Repairing the shape means evaluating 2ⁿ fibre main terms, which is exhaustive search over x.

## 4. Theorem C (Booleanness by the real place: the singular integral vanishes)

The re-encoding U = Σ_j U_j² of a system (U_j) into one equation keeps the integer solutions and therefore the count.

**Theorem C.** Let (U_j) be a Boolean-closed encoding of C with N ≥ 3 variables and U = Σ_j U_j². Then 𝔍_P(U) = 0 for every bounded box P. So the circle-method main term of U is 0 for every circuit C, while N_U = #SAT(C).

*Proof.* Real solutions of the system: idempotent variables satisfy v² = v over R, so v ∈ {0,1}; determined variables are forced; checks are then integers. So the real zero set Z is the finite set of integer solutions. At each z ∈ Z the Jacobian of the system (Booleanity equations and gate equations alone) is triangular, with diagonal entries 2v − 1 = ±1 and 1, so it has rank N. Hence U(t) = |U⃗(t)|² ≥ c|t − z|² for |t − z| ≤ ρ, with c, ρ > 0, and U ≥ η > 0 on P minus the ρ-balls (compactness). For ε < min(η, cρ²), {t ∈ P : |U(t)| < ε} lies in the union of #Z balls of radius (ε/c)^{1/2}, of total volume O(ε^{N/2}). Dividing by 2ε gives O(ε^{N/2 − 1}) → 0 for N ≥ 3. ∎

The same holds for any semidefinite single equation whose real zero set is finite and nondegenerate in this sense. The p-adic factors of U are those of one equation in N ≥ 5 variables and are positive, so the main term is 0 because of the real place alone: the count is entirely in the error term.

## 5. Theorem D (Booleanness by a fixed box: exponential failure at maximal rank)

**Theorem D.** Let N ≥ 5, m = ⌊N/2⌋, F(y) = y₁² + … + y_N² − m, P = [0,1]^N. Then

- the top form is nonsingular of rank N (strength ≥ N/2); Birch's condition N − dim Sing > 2^{d−1}(d − 1)R(R + 1) = 4 holds;
- N_F(P) = C(N, m) ≥ 2^N/(N + 1);
- 𝔖(F)·𝔍_P(F) ≤ 5e⁶·(πe/4)^{N/2}, and (πe/4)^{1/2} < 1.462.

So the main term is smaller than the count by a factor ≥ (1.368)^N/(5e⁶(N + 1)), at maximal rank.

*Proof.* Integer points of P are {0,1}^N, where yᵢ² = yᵢ, so F = 0 means exactly m coordinates equal 1. Singular series: 𝔖 = ∏_p σ_p with σ_p = Σ_{t≥0} A(p^t), A(q) = q^{−N} Σ_{a mod q, (a,q)=1} S(a,q)^N e(−am/q), S(a,q) = Σ_{y mod q} e(ay²/q). For odd q, |S(a,q)| = q^{1/2}, so |A(p^t)| ≤ p^{t(1 − N/2)} and σ_p ≤ 1 + 2p^{1−N/2} ≤ 1 + 2p^{−3/2}; the product over odd p is ≤ exp(2ζ(3/2)) < e⁶. For q = 2^t, |S(a,q)| ≤ (2q)^{1/2}, so |A(2^t)| ≤ 2^{N/2}·2^{t(1−N/2)} and σ₂ ≤ 1 + 2^{N/2}·2·2^{1−N/2} = 5. Singular integral: 𝔍_P = ∫_{S∩P} dσ/|∇F| with S the sphere of radius r = m^{1/2} ≤ (N/2)^{1/2} and |∇F| = 2r. The part of S in P lies in the positive orthant, of area 2^{−N}·2π^{N/2}r^{N−1}/Γ(N/2). So 𝔍_P ≤ 2^{−N}π^{N/2}r^{N−2}/Γ(N/2) ≤ 2^{−N}π^{N/2}(N/2)^{N/2−1}(2e/N)^{N/2−1} ≤ (πe/4)^{N/2}, using Γ(x) ≥ (x/e)^{x−1} for x ≥ 1. ∎

**Remarks.** (1) As B → ∞ the count in B·P is asymptotic to 𝔖𝔍B^{N−2} (Birch; for quadrics also the classical theory), so the failure is exactly the fixed-box regime. Rank does not rescue a fixed box. The same phenomenon (main term versus 2^N on the Booleanity sphere Σ(vᵢ² − vᵢ) = 0) was found independently in the companion rank analysis of this run; for representation numbers it matches the known asymptotics of r_N(N).

(2) *Fixed box sees p = B.* If B = p is prime and the box is {0, …, p − 1}^N, reduction mod p injects box solutions into F_p-solutions, so N_F(box) ≤ c_F(p), with equality iff every F_p-solution's representative lifts. For the AND/OR/NOT arithmetisation with box Booleanness (B = 2) the equations are correct over F₂, so c_F(2) = #SAT(C): the level-one count at p = 2 is again the problem.

(3) *Padding changes nothing.* Adding free variables t ∈ [0, B)^a (so that the box is large) multiplies c_F(p^k) by p^{ka} and the count by B^a, and leaves every normalised σ_p and the normalised real density unchanged. Lifting a Boolean input to x = 2q + b with b ∈ {0,1} and q free is padding plus a Boolean variable. A large box obtained this way carries no new information into the main term; the circle method needs all variables in one expanding box, and any variable of bounded range is effectively summed explicitly.

(4) *Aggregation.* Several equations with bounded values on {0,1}^N can be aggregated into one with super-increasing coefficients (classical aggregation of integer equations), producing one equation of high rank and exponential coefficient height. This is Theorem D's regime: the box is fixed while Birch-type theorems require B larger than a power of the coefficient height.

## 6. Theorem E (the low-rank recursion is exhaustive search) and barriers

**Recursion model.** A node is an affine subspace A of the variable space together with the system F restricted to A. If some nonzero linear combination of the top forms of F|_A has rank < r (r ≥ 2), write it through linear forms ℓ₁, …, ℓ_k (k < r for quadrics) and branch on their values, restricting A further; stop when every nonzero combination of top forms of F|_A has rank ≥ r, and return the main term of the leaf. Leaves must cover the solution set.

**Theorem E.** If the linear span of F contains xᵢ² − xᵢ for every input variable, every leaf has every xᵢ constant on A. Hence the number of leaves is at least #SAT(C), at least 2^{n−1} on circuits accepting half their inputs.

*Proof.* On A, xᵢ restricts to an affine function aᵢ = λᵢ + cᵢ. If λᵢ ≠ 0, then xᵢ² − xᵢ restricts to a polynomial with top form λᵢ², of rank 1 < r, in the span of the top forms of F|_A, so A is not a leaf. So at a leaf all xᵢ are constant, and a leaf contains at most one accepted input. Covering gives ≥ #SAT(C) leaves. ∎

This replaces the seed concern that regularity costs tower-type bounds. That concern is outdated in part: Lampert and Ziegler (Relative rank and regularization, Forum Math. Sigma 2024, arXiv:2106.03933) regularise with a number of steps polynomial in the initial number of polynomials, using relative rank. The obstruction is not the cost of regularity but that regularity must split every Boolean coordinate. An encoding without xᵢ² − xᵢ in its span moves Booleanness into the box or the real place, which is Theorem C or D.

**Barriers and pseudorandomness (no kill).**

- *Black-box impossibility (KNOWN, folklore).* A deterministic algorithm that only queries C cannot estimate Pr[C = 1] within ±1/10 with fewer than 0.8·2ⁿ queries: an adversary answers 0 on queried points and can set the remaining ≥ 0.2·2ⁿ points to 0 or to 1. The circle-method estimator uses the description of C, so this does not apply to it.
- *Pseudorandom functions.* TC⁰ computes Naor–Reingold PRFs, but CAPP for PRF circuits is trivial (≈ 1/2). CAPP is given the circuit, key included, so no cryptographic assumption is contradicted by a fast CAPP algorithm. No contradiction found.
- *Natural proofs.* Williams (Natural proofs versus derandomization, STOC 2013; SICOMP 2016) shows that for typical classes, NEXP ⊄ C holds iff there is a constructive property useful against C, with no largeness required. Algorithm-based proofs need not be natural. The rank dichotomy is a property of encodings (circuits), not of truth tables. A truth-table property "every encoding has high rank" is not constructive, and by Section 5 (4) it is false anyway (rank is an encoding artefact). So the natural-proofs barrier is not what stops the programme.
- *"High rank implies the main term is accurate" uniformly* would be the natural place for a pseudorandomness contradiction. Theorem D already refutes it unconditionally in the fixed-box regime the encodings live in.

## 7. Salvage: what survives

1. **Local counting as a CAPP algorithm (KNOWN).** By Theorem A, counting F_p- or F₂-points of the encoded system is #SAT. Nontrivial algorithms for polynomial systems over F₂ exist: Lokshtanov, Paturi, Tamaki, Williams, Yu (SODA 2017) for solving degree-d systems faster than 2ⁿ; Björklund, Kaski, Williams (ICALP 2019), O*(2^{(1−1/(2.7d))n}) via parity counting; Dinur (2021), O*(2^{(1−1/(2d))n}). These are the honest form of "compute the local factor". The encodings of TC⁰ have degree 2 but poly(s) ≫ n variables, so such running times in the number of variables N are useless for 2ⁿ/n^{ω(1)} in the number of inputs n. Eliminating auxiliary variables raises the F₂-degree to the circuit's degree, which for TC⁰ (majority) is Θ(n).
2. **Fibrewise main terms.** Σ_x 𝔖(G_x)𝔍(G_x) is the correct shape (Theorem B) and costs 2ⁿ fibre evaluations.
3. **The circle method in its own regime.** For a fixed high-rank system and B → ∞, the main term is correct. A parsimonious encoding has count ≤ 2ⁿ at a single box B₀. To be resolved, this needs an error term c(F)·B₀^{N−D−δ} ≤ 2ⁿ/10. In Birch's regime N − D is large, so this asks for nearly the full power saving at a specific box. No encoding meeting this is known, and Theorems A–D show the four ways of producing a count ≤ 2ⁿ all put the count outside the main term.

What is not killed: an encoding whose Booleanness and acceptance are invisible at every place (no idempotent equations in the span, no definite real enforcement, no bounded-range variables) yet whose box count is #SAT. Theorem B shows that for such an encoding the large-prime factors do not depend on C. The C-dependence would then have to sit at finitely many places, where Theorems A and C apply, or in the error term, contrary to the programme's premise. Turning this into a theorem about all encodings is OPEN.

## 8. Self-check (adversarial)

- *Quantifiers.* Theorem A: for each fixed encoding and each p > H, all k. H is polynomial for TC⁰ with polynomial weights, so a polynomial-size good prime exists.
- *Box versus equations.* Theorem A uses no box: the idempotent equations do the work. Theorem D uses the box only. Theorem C uses the real place only. These are disjoint mechanisms; a hybrid (some variables of each kind) falls under the theorem for each kind of variable. In particular any idempotent equation in the span triggers Theorem E.
- *Which field.* Densities are p-adic (Theorems A and B) or real (Theorem C). Theorem D bounds both factors.
- *Normalisation.* Theorem A is stated for raw counts c_F(p^k), so it does not depend on whether R ≤ N.
- *Weakest steps.* Theorem B(iii) needs G_x to generate the ideal of V_x near smooth points (complete intersections). Theorem E is proved for the stated recursion model; a recursion allowed to re-encode at each node is a new encoding and falls back to Theorems C or D. Corollary A1's link to lower bounds quotes Williams' engine; the exact closure conditions are not re-checked here.
