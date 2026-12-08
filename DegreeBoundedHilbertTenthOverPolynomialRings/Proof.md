# Degree-bounded Hilbert's tenth problem over polynomial rings

Written proof, not independently audited.

## 0. Setting and encoding

Let A be a commutative ring and z an indeterminate. An instance of **DegBd-H10(A[z])** is a finite system F_1, …, F_s ∈ Z[z, x_1, …, x_m] together with a number D, all written in unary for exponents and D, binary for integer coefficients, sparse (list of terms c·z^e·x^α). The question: is there x ∈ A[z]^m with every deg x_j ≤ D and F_i(z, x) = 0 in A[z] for all i?

**H10_sys(A)** is the problem: given a finite system G_1, …, G_r ∈ Z[y_1, …, y_N] (same encoding), is there y ∈ A^N with all G_i(y) = 0?

Unary exponents are needed: with binary exponents, x^α with x of degree D has degree αD, and the witness itself has exponential size. Nothing below depends on the choice of dense versus sparse encoding once exponents are unary.

## 1. The transfer theorem

**Theorem 1 (PROVED).** For every commutative ring A there are polynomial-time many-one reductions DegBd-H10(A[z]) ≤ H10_sys(A) and H10_sys(A) ≤ DegBd-H10(A[z]). Both are independent of A (the same map of instances works for all A).

*Proof.* (≥) Send G_1, …, G_r to the same system read in Z[z, x] with D = 0. A solution of degree ≤ 0 is a solution in A.

(≤) Step 1 (quadratisation inside A[z]). For every term c z^e x^α of every F_i, write x^α as a product of |α| unknowns and introduce new unknowns u for the successive partial products: u_1 = x_{j_1}, u_{t+1} = u_t · x_{j_{t+1}}. Give an unknown u that stands for a monomial x^β the degree bound B_u = |β| · D, and the original x_j the bound D. Each F_i becomes a linear equation Σ c_τ z^{e_τ} u_τ = 0 plus quadratic equations u = v·w with B_u = B_v + B_w. A solution of the old system, with the u set to the actual products, satisfies all new equations and all new bounds (deg x^β ≤ |β| D). Conversely the new equations force u_τ = x^{β_τ}, so the old system holds. The number of new unknowns is at most the total length of the input; the largest bound is d·D with d the maximal x-degree, which is at most the input length.

Step 2 (coefficient extraction). A[z] is a free A-module with basis 1, z, z², …. Write each unknown u = Σ_{k ≤ B_u} a_{u,k} z^k with fresh unknowns a_{u,k} ranging over A. Then

- u = v·w (with B_u = B_v + B_w) holds iff a_{u,k} = Σ_{i+j=k} a_{v,i} a_{w,j} for 0 ≤ k ≤ B_u;
- Σ_τ c_τ z^{e_τ} u_τ = 0 holds iff Σ_τ c_τ a_{u_τ, k − e_τ} = 0 for 0 ≤ k ≤ max_τ(e_τ + B_{u_τ}), where a_{u,k} := 0 outside 0 ≤ k ≤ B_u.

This is coefficient comparison, valid over any commutative ring. All equations have integer coefficients (the c_τ, and 0, ±1), degree ≤ 2, and their number and size are polynomial in the input length because D, d and the e_τ are given in unary. Solutions in A of the extracted system correspond bijectively to solutions in A[z] of the quadratised system with the bounds. ∎

*Adversarial check.* (i) The bound "deg x_j ≤ D" is imposed by the parametrisation, not by an equation, so no degree comparison has to be expressed. (ii) The auxiliary bounds are exact (B_u = B_v + B_w), so the product identity is a finite set of coefficient identities with nothing truncated. (iii) The reduction never divides, so it is valid in characteristic p and over rings with zero divisors. (iv) Inputs with coefficients in Z[z] are needed for A of positive characteristic only through their images; nothing else changes.

## 2. Consequences by ring

Let HN denote the Nullstellensatz problem: does a finite system over Z have a common zero in C? By the Nullstellensatz together with the Lefschetz principle, a system over Z has a zero in C iff it has one in Q̄, iff in any algebraically closed field of characteristic 0.

**Corollary 2.1 (C[z], Q̄[z]).** DegBd-H10(C[z]) and DegBd-H10(Q̄[z]) are polynomial-time equivalent to HN. Consequently:
1. NP-hard (KNOWN for HN: 3-colourability as x_v³ = 1, x_u² + x_u x_v + x_v² = 0 on edges). Already D = 0 and no z.
2. In PSPACE (KNOWN for HN, from the effective Nullstellensatz degree bounds and linear algebra in polylogarithmic parallel time).
3. In the counting hierarchy, unconditionally (Andrews, Garg and Schost, arXiv 2602.17904, 2026: HN lies in the counting hierarchy). Cited, not re-checked here.
4. In AM, **PROVED from announced ExtendedRiemannHypothesis.Statement** (announced December 2026, full proof not yet public), via Koiran's theorem below. Hence also in Π₂ᵖ.

**Koiran's theorem (KNOWN).** P. Koiran, *Hilbert's Nullstellensatz is in the polynomial hierarchy*, J. Complexity 12 (1996) 273–286: HN ∈ AM assuming the generalized Riemann hypothesis for Dedekind zeta functions of number fields. The hypothesis enters only through an effective prime ideal theorem in a number field K (count of prime ideals of K of norm ≤ x with error O(√x log(d_K x^{[K:Q]})), Lagarias–Odlyzko with L = K), used to show that a system solvable over C has many primes p for which it is solvable mod p; the unsolvable case uses the arithmetic Nullstellensatz and needs no hypothesis. That only Dedekind zeta functions are involved is the reading of J. M. Rojas, *Dedekind zeta functions and the complexity of Hilbert's Nullstellensatz* (arXiv math/0301111), who weakens the hypothesis further.

**Matching the announced statement.** ExtendedRiemannHypothesis.Statement says: for every number field F there is an entire Z with Z(s) = (s − 1)·ζ_F(s) for Re s > 1, where ζ_F is Mathlib's `NumberField.dedekindZeta` (the L-series of ideal norms, i.e. the Dedekind zeta function), and every zero of Z with Re s > 0 has Re s = 1/2. By the identity theorem Z is the analytic continuation of (s − 1)ζ_F. Its zeros with Re s > 0 are exactly the non-trivial zeros of ζ_F (the pole at 1 is cancelled and Z(1) is the non-zero residue; the trivial zeros have Re s ≤ 0). So the statement is GRH for every Dedekind zeta function, which is Koiran's hypothesis.

*Weakest step of 2.1.4:* the claim that Koiran's proof uses GRH only for Dedekind zeta functions of number fields (and not, say, for Artin L-functions of non-abelian extensions). This is taken from the published statement and the Rojas restatement; the 1996 proof was not re-read line by line.

**Corollary 2.2 (BSS model).** In the Blum–Shub–Smale model over C, with coefficients of F allowed in C, DegBd-H10(C[z]) is NP_C-complete; over R it is NP_R-complete. *Proof:* the reduction of Theorem 1 is a BSS polynomial-time reduction (it only copies coefficients); membership: guess the a_{u,k}; hardness: the D = 0 case is HN_C (Blum–Shub–Smale 1989, NP_C-complete) resp. feasibility of real polynomial systems (NP_R-complete, same paper). PROVED from KNOWN.

**Corollary 2.3 (R[z]).** DegBd-H10(R[z]) is ∃R-complete. *Proof:* Theorem 1 with A = R; H10_sys(R), feasibility of integer polynomial systems over R, is ∃R-complete (Schaefer 2009; Schaefer–Štefankovič). PROVED from KNOWN. The same holds for polynomial witnesses in any ring of real-valued functions that contains R[z] and is contained in the functions on a set containing a point (see Proposition 4.1 for the lower bound in general).

**Corollary 2.4 (finite fields).** For a fixed finite field F_q, DegBd-H10(F_q[z]) is NP-complete. *Proof:* membership — guess the (D+1)m coefficients and the auxiliary ones, verify the extracted system; hardness — D = 0 and SAT with y(y − 1) = 0. Over the algebraic closure of F_p it is equivalent to HN over F̄_p (NP-hard, in the counting hierarchy by Andrews–Garg–Schost). PROVED.

**Corollary 2.5 (Z, Q).** DegBd-H10(Z[z]) is Σ⁰₁-complete (D = 0 is H10, DPRM). DegBd-H10(Q[z]) is Turing-equivalent to H10 over Q, hence Σ⁰₁-complete given Bhargava–Burungale (arXiv 2611.16130: Z is Diophantine in Q; this repository treats it as proved). A finite system over Q is one equation by sums of squares, so H10_sys(Q) = H10(Q). PROVED (Q part conditional on BB).

**Remark 2.6 (what the degree bound removes).** Without the degree bound, H10 over A[z] is undecidable for every integral domain A of characteristic 0 (Denef 1978) and for F_q[z] (Denef 1979). With it, the problem becomes exactly H10 over the constants. So for A = C the degree bound moves the problem from Σ⁰₁-complete to HN: NP-hard, in AM (from ERH), in CH.

## 3. Fixed shape

Fix F ∈ Z[a_1, …, a_k, z, x_1, …, x_m] and consider the parameter sets

S_D(A) = { a ∈ A^k : ∃ x ∈ A[z]^m, deg x_j ≤ D, F(a, z, x) = 0 }.

**Theorem 3.1 (PROVED).** For every fixed F and fixed D:
1. S_D(C) is a constructible subset of C^k defined over Q, and S_D(R) is a semialgebraic subset of R^k defined over Q.
2. Hence {a ∈ Z^k : a ∈ S_D(C)} and {a ∈ Z^k : a ∈ S_D(R)}, with a in binary, are decidable in polynomial time.
3. By contrast, for D = 0 there are fixed F with {a ∈ N : a ∈ S_0(Z)} undecidable (universal Diophantine equation, DPRM), with S_0(Q) ∩ Z undecidable given BB, and with {a ∈ N³ : a ∈ S_0(Z)} NP-complete with witnesses bounded in bit length (Manders–Adleman 1978: a x² + b y = c over N).

*Proof.* Apply the coefficient extraction of Theorem 1 with a kept as unknowns: S_D(A) is the projection to A^k of the A-points of an affine scheme W_D of finite type over Z. By quantifier elimination in ACF₀ (Chevalley) with parameters from Q, the projection of the Q-definable set W_D(C) is a Boolean combination of conditions g(a) = 0 with g ∈ Z[a]; by Tarski–Seidenberg the real projection is a Boolean combination of g(a) > 0, g(a) = 0, g ∈ Z[a]. For fixed F, D this is a fixed finite list of integer polynomials; evaluating them at a binary input a ∈ Z^k and comparing with 0 takes polynomial time. ∎

The algorithm is non-uniform in (F, D): the list of g's depends on them, and computing it takes time depending only on (F, D).

So over fields of characteristic 0 (C, R) fixed-shape bounded-degree problems are trivial, while over Z a fixed shape already carries NP-completeness with polynomial-size witnesses (NP = D: Yu, hexagon 2612.00279; quadratic case Manders–Adleman). The Diophantine structure of NP comes from the arithmetic of Z, not from the polynomial shape.

**Proposition 3.2 (fixed F, D in the input).** Let L_F = { (a, 1^D) : a ∈ S_D(C) ∩ Z^k }.
1. L_F ∈ PSPACE ∩ CH, and L_F ∈ AM from announced ExtendedRiemannHypothesis.Statement (Theorem 1 and Corollary 2.1). PROVED.
2. If k = 0, L_F is a tally set; if it were NP-hard under many-one reductions then P = NP (Berman 1978; for sparse sets Mahaney 1982). PROVED from KNOWN.
3. Every equation F(a, z, x) = 0 in C[z] holds iff it holds pointwise at every z ∈ C. So a solution of degree ≤ D is a polynomial map C → C^m of degree ≤ D whose value at each z lies in the fibre V_{a,z}; distinct points of the base interact only through the degree bound (interpolation). In particular, modulo a squarefree u of degree n, C[z]/(u) ≅ C^n and an equation modulo u splits into n independent equations.
4. Whether some fixed F with k ≥ 1 makes L_F NP-hard is **OPEN**. For k = 1 the sets S_D(C) are finite or cofinite, of cardinality at most exp(O(D)) when finite (Bezout on the extracted system), which does not rule out hardness.

## 4. Lower bounds for all function rings

**Proposition 4.1 (PROVED).** Let X be a non-empty set and R a ring of functions X → C (pointwise operations) containing the constants. Then for systems G over Z without z, G is solvable in R iff it is solvable in C. Hence H10 over R (in any language containing the constants 0, 1) is HN-hard, so NP-hard. The same with C replaced by R for rings of real-valued functions, giving ∃R-hardness.

*Proof.* A solution in C gives constant functions. Conversely evaluation at a point of X is a ring homomorphism R → C fixing Z. ∎

This applies to every ring of the chain C[z] ⊆ O(C) ⊆ C^ω(C) ⊆ C^∞(C) ⊆ C(C, C), including the three rings for which H10 is decidable (continuous, smooth with constant z, real-analytic with constant z), and to the real function rings on curves. So none of those decision procedures can run in polynomial time unless P = NP; the complex ones cannot run in NP unless HN ∈ NP.

## 5. The seed, checked

- "H10 over C[z] with polynomially bounded witness degree is HN in disguise": **correct**, and exactly so (Theorem 1), for any ring of constants.
- "NP_C-complete in BSS, AM for integer coefficients assuming GRH": **correct** (Corollaries 2.1, 2.2); the GRH needed is the announced statement (Section 2).
- "H10 over R[z] or C^ω(R) with degree-bounded witnesses is ∃R-complete": correct for R[z] (Corollary 2.3). For C^ω(R) "degree" only makes sense for polynomial witnesses, where it is the R[z] statement.

## 6. Open questions

1. Proposition 3.2.4: a fixed shape over C[z] with one integer parameter and unary degree bound that is NP-hard, or a proof that none exists.
2. Is HN (hence DegBd-H10(C[z])) in NP? Unknown; it is in NP if, for example, solvable systems always have a solution modulo a prime of polynomial bit length that can be certified to lift (no such result is known).
3. The positive-characteristic analogue of Koiran's AM result (HN over F̄_p in AM?) — known only to be in CH.
