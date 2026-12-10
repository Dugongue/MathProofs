# Proofs

Conventions. Instances are finite systems of polynomial equations (or of the atomic relations of the format), coefficients in binary, degrees in unary, so a candidate solution of total bit length s is checked in time poly(|I| + s). ℓ(x) is bit length.

- **Bit box** BOX(I, 1^s): is there a solution with ℓ(x_i) ≤ s for all i?
- **Binary box** BBOX(I, l, u): is there a solution with l_i ≤ x_i ≤ u_i, endpoints in binary? The bit box is the special case l_i = −2^s, u_i = 2^s (up to one bit). Hardness is proved for whichever is stated; NP membership holds for both.
- **Value box** VBOX(I, N), N in unary: a solution in [−N, N]^{m(I)}.

All three are in NP: guess the coordinates (polynomially many bits) and check.

Compilers and (C1), (C2), (C3) are as in the README. B_φ is the Boolean system of a 3-CNF φ in variables x_1, …, x_n: x_i² − x_i = 0 for all i, and for each clause (ℓ_1 ∨ ℓ_2 ∨ ℓ_3) the equation (1 − ℓ_1)(1 − ℓ_2)(1 − ℓ_3) = 0, where a literal x_i is the polynomial x_i and ¬x_i is 1 − x_i. Its integer solutions are exactly the satisfying assignments, all in {0,1}^n.

## Theorem 1 (transfer)

*Statement.* Let C be a compiler from H10(ℤ) into shape k satisfying (C1) on all systems and (C2) on Boolean systems. Then BOX at shape k is NP-complete, and the shape-k problem is Σ⁰₁-complete (if it is c.e.).

*Proof.* Σ⁰₁-hardness: H10(ℤ) is Σ⁰₁-complete (DPRM), and C is a many-one reduction by (C1).
NP-hardness: map φ ↦ (C(B_φ), 1^{s(φ)}) with s(φ) = q(|B_φ| + 1). If φ is satisfiable, B_φ has a solution with all coordinates in {0,1}, of bit length ≤ 1, so by (C2) C(B_φ) has a solution of bit length ≤ s(φ). If C(B_φ) has any solution, in the box or not, then by (C1) B_φ has an integer solution, which is a satisfying assignment. The map is polynomial-time. Membership in NP was noted above. ∎

*Remark.* Nothing about NP = D is used. The same proof gives NP-hardness of every device Δ that contains a short solution of C(B_φ) for satisfiable φ: this is the gadget source (G) of BooleanGadgetTransferLaw, stated without reference to bilinear systems.

## Theorem 2 (fixed shape)

Some compilers in this repository accept only the slices of a fixed polynomial: for every F(a; w) ∈ ℤ[a_1..a_r; w_1..w_m] they produce a polynomial-time family a ↦ C_F(a) of shape-k instances (in the fixed-object packages, one fixed object with parameters a). Assume (C1) and (C2) for each slice F(a, ·), with q allowed to depend on F.

**Input from NP = D.** ShortProofNPEqualsD, Theorem 2: for a language L ⊆ ℕ accepted by a nondeterministic one-tape machine in polynomial time t, there is one polynomial F_L(x, w) with x ∈ L ⟺ F_L(x, ·) has an integer zero ⟺ it has one of Õ(t(ℓ(x))^{16}) bits. Write p(n) for this bound. The equivalence with an arbitrary integer zero is the "soundness over ℤ" of that package (informal there, using a height bound on one elliptic curve); the Lean-checked form is the budgeted one, sound for witnesses up to a polynomial budget fixed in advance.

*Statement.* Let L_0 be NP-complete. Then a ↦ (C_{F_{L_0}}(a), 1^{q(|a| + p(ℓ(a)))}) is a polynomial-time reduction from L_0 to BOX at shape k. Hence the bit-box slices of the single fixed object C_{F_{L_0}} are NP-complete.

*Proof.* If a ∈ L_0, F_{L_0}(a, ·) has a zero of ≤ p(ℓ(a)) bits, and (C2) gives a compiled solution within the box. If the compiled instance is solvable, (C1) gives a zero of F_{L_0}(a, ·), and soundness over ℤ gives a ∈ L_0. ∎

*Variant without soundness over ℤ.* If C also satisfies (C3), a box solution yields a zero of F_{L_0}(a, ·) of at most Q(ℓ(a)) = q′(|a| + q(|a| + p(ℓ(a)))) bits, so the budgeted form with budget Q suffices. The budgeted polynomial depends on Q through its guard constant, and p depends on the guard only polylogarithmically (ShortProofNPEqualsD, §2, guard (i)); the same fixed-point choice should go through with the extra fixed polynomials q, q′, but this has not been re-checked here.

*One object, both completeness statements.* Let U(e, x; w) be a universal Diophantine polynomial (x ∈ W_e ⟺ ∃ w U = 0) and put
 F♯(b, e, x; w, w′) = b·U(e, x; w) + (1 − b)·F_{L_0}(x; w′).
For b = 1 the slice is U(e, x; ·) (w′ free); for b = 0 it is F_{L_0}(x; ·) (w free). The compiled object C_{F♯} has unbounded slices realising every c.e. set (b = 1) and bit-box slices that are NP-complete (b = 0; the free unknowns are set to 0 in the box, and (C2) applies to the solution (w = 0, w′ short)). ∎

*Why NP = D is needed here and only here.* In Theorem 1 the hard instances B_φ have a growing number of unknowns. A fixed-shape source has a fixed number m of unknowns, and then the Boolean encodings are not available; NP = D says that a fixed shape still contains slices that are NP-complete with short witnesses. The universal polynomial U cannot replace F_{L_0}: DPRM witnesses are not polynomially bounded, and Theorem B of BoxShadowsAreNotInvariantsOfTheProblem shows that box shadows of representations of the same c.e. set can differ.

## Theorem 3 (arity law)

*Statement.* (a) If every shape-k instance has at most m unknowns, m fixed, then VBOX at shape k is in P. (b) VBOX with a growing number of unknowns is NP-complete for N = 1 and degree-3 systems (degree 2 if one encodes clauses with one auxiliary unknown each).

*Proof.* (a) There are (2N + 1)^m candidates, polynomially many in the input length (N is in unary); each is checked in time polynomial in |I| and m·log N, because degrees are unary. (b) φ ↦ (B_φ, 1). For degree 2, replace (1 − ℓ_1)(1 − ℓ_2)(1 − ℓ_3) = 0 by z = (1 − ℓ_1)(1 − ℓ_2), z(1 − ℓ_3) = 0, z² = z. ∎

So in the value-box convention a fixed-shape family never has an NP-hard shadow, and the shadow of an undecidability threshold in fixed shape must be measured in bits. This is why the feasible Manin theorem needs a box of constant size *and* why its counterparts for one fixed universal object need the bound in binary.

## Theorem 4 (W-lift)

*Statement.* If the shape-k problem is NP-hard and every solvable instance I has a solution of bit length ≤ r(|I|), r a polynomial, then BOX at shape k is NP-hard.

*Proof.* I ↦ (I, 1^{r(|I|)}) maps solvable instances to yes-instances and unsolvable ones to no-instances; compose with the NP-hardness reduction. ∎

## Theorem 5 (the threshold does not descend)

**(a) One unknown, binary box: P.** Given P_1, …, P_r ∈ ℤ[x] and an interval, compute g = gcd(P_1, …, P_r) in ℚ[x] (polynomial time, e.g. by subresultants or modular methods). If all P_i are 0, every x works. Otherwise the integer solutions are the integer roots of g; factor g over ℚ in polynomial time (Lenstra–Lenstra–Lovász, Math. Ann. 261, 1982) and read off the linear factors with integer roots; test the interval.

**(b) Two unknowns, binary box: NP-complete, one equation.** Manders and Adleman (J. Comput. System Sci. 16, 1978) proved that deciding, for natural a, b, c, whether a x² + b y = c has a solution in natural numbers is NP-complete. Any natural solution has 0 ≤ x, y ≤ c when a, b ≥ 1. So (a, b, c) ↦ (a x² + b y − c, box [0, c]²) is a reduction to BBOX for one equation in two unknowns, and BBOX is in NP. ∎

Over ℤ, solvability of one equation in two unknowns is not known to be undecidable; the smallest number of unknowns for which H10(ℤ) is known to be undecidable is 11 (Sun). So for the parameter "number of unknowns", the box threshold is 2 while the undecidability threshold lies in [2, 11], and equality would require two-unknown H10(ℤ) to be undecidable. (A related unbounded statement for Pell-type equations, via succinct certificates, is in the package TwoUnknownDiophantineEquationsAreNPComplete.)

**(c) Rank 1 of the rank law: the box problem is divisor-in-an-interval.** Let B(u, v) = uv on ℤ × ℤ. A *one-term system* is a set of equations u_i v_j = c_ij indexed by the edges of a bipartite graph G on unknowns u_1, …, u_p, v_1, …, v_q. BBOX asks for a solution with l_w ≤ w ≤ u_w for every unknown w. DII is the problem: given M ≥ 1 and 1 ≤ a ≤ b, does M have a divisor in [a, b]?

*Claim.* BBOX for rank-1 one-term systems ≡ DII under polynomial-time reductions (DII ≤_m BBOX; BBOX ≤ DII by a monotone truth-table reduction). The unboxed problem is in P.

*Proof of DII ≤_m BBOX.* (M, a, b) ↦ the single equation u v = M with boxes u ∈ [a, b], v ∈ [1, M]. A solution is a divisor u ∈ [a, b] with v = M/u ∈ [1, M]; conversely every divisor in [a, b] gives one.

*Proof of BBOX ≤ DII.* Call an unknown *forced nonzero* if its box excludes 0 or it lies on an edge with c_ij ≠ 0.
1. Zero edges. If some edge with c_ij = 0 joins two forced-nonzero unknowns, answer no. Otherwise set every unknown that is not forced nonzero to 0 (allowed, its box contains 0); every zero edge then has an endpoint equal to 0. Unknowns on no nonzero edge and forced nonzero by their box are set to any nonzero box element. What remains are the connected components of the graph of nonzero edges, which are independent.
2. A component H with root unknown u_{i_0} = t ≠ 0. Propagating along edges, every unknown w of H has the form w = ρ_w t^{σ_w} with σ_w = +1 on the u-side and −1 on the v-side, ρ_w ∈ ℚ^× computed in polynomial time; the component is consistent iff ρ_{u_i} ρ_{v_j} = c_ij for every edge (else answer no). Integrality: for ρ = n/d in lowest terms, ρt ∈ ℤ ⟺ d | t, and ρ/t ∈ ℤ ⟺ d t | n, which forces d = 1 and t | n. So the integral choices are t ∈ ℤ∖{0} with D | t and t | G, where D is the lcm of the denominators on the u-side and G the gcd of the numerators on the v-side (if some v-side denominator is not 1, answer no; if D ∤ G, answer no).
3. Boxes. For a fixed sign of t, each condition l_w ≤ ρ_w t^{±1} ≤ u_w is equivalent to t lying in an interval with rational endpoints (t ↦ ρt and t ↦ ρ/t are monotone on each sign); intersect to get [T_1, T_2]. Writing t = ±D t′, the component is solvable with that sign iff M = G/D has a divisor t′ in [⌈|T|_min/D⌉, ⌊|T|_max/D⌋]: one DII query.
The answer is the conjunction over components of the disjunction over the two signs of these queries; all other steps are polynomial. Without boxes, step 3 disappears and the answer is "D | G for every component": polynomial time. ∎

So the rank law's shadow is: rank 1, the factoring-type problem DII (in NP; NP-hardness not known to us); rank 2, NP-hard already without a box (rank-two completion over ℤ is NP-complete), and the bit box is NP-hard by Theorem 4 if its NP membership is by polynomial-size witnesses (not checked here); rank ≥ 3, NP-complete bit box by Theorem 2 applied to the fixed universal table (granted value-faithfulness of that compiler). The same holds verbatim for prescribed commutators in H₃(ℤ): by Proposition 6 of OneCommutatorSystemsInClassTwoGroups its CV-systems contain determinant systems in ℤ², whose bipartite part is rank-two completion for the determinant form, equivalent to the standard pairing by v ↦ Jv.

## Theorem 6 (downward criterion)

*Definition.* A *semilinear lift of rank ≤ d* for an instance I is a list, computable from I in polynomial time, of triples (A_j, b_j, P_j) with A_j ∈ ℤ^{m×d}, b_j ∈ ℤ^m, P_j ⊆ ℝ^d a rational polyhedron given by inequalities, such that Sol(I) = ⋃_j { A_j z + b_j : z ∈ ℤ^d ∩ P_j }.

*Statement.* If every shape-k instance has a semilinear lift of rank ≤ d_k, d_k fixed, then BBOX at shape k is in P.

*Proof.* For each j, the box condition l ≤ A_j z + b_j ≤ u is a list of linear inequalities in z. Together with P_j this is an integer feasibility problem in dimension d_k, solvable in polynomial time for fixed dimension (H. W. Lenstra Jr., Math. Oper. Res. 8, 1983). Take the disjunction over the polynomially many j. ∎

## Theorem 7 (hidden rank of the decidable-side hardness)

(a) *Knapsack.* Σ a_i x_i = b has solution set x_0 + Λ with Λ of rank n − 1, computed by Hermite normal form; the box {0,1}^n makes it NP-complete. Hidden rank n − 1, unbounded.

(b) *Quadratic congruence in an interval* (the core of Theorem 5(b)). Let b = p_1 ⋯ p_k be odd and squarefree, gcd(a, b) = 1, and let ±r_i be the square roots of a modulo p_i. With CRT idempotents E_i (E_i ≡ 1 mod p_i, ≡ 0 mod p_j for j ≠ i) and X_0 = Σ r_i E_i, the solutions of x² ≡ a (mod b) are exactly
 x = X_0 − 2 Σ_i δ_i r_i E_i + b z, δ ∈ {0,1}^k, z ∈ ℤ,
a semilinear lift of rank k + 1 with P = [0,1]^k × ℝ. The rank ω(b) + 1 is unbounded, and the lift needs the factorisation of b.

(c) *Divisor in an interval* (Theorem 5(c)). With M = ∏ p_i^{v_i}, divisors are t = ∏ p_i^{e_i}, 0 ≤ e_i ≤ v_i, and a ≤ t ≤ b is the linear condition log a ≤ Σ e_i log p_i ≤ log b: a log-linear lift of rank ω(M). For bounded ω(M) there are at most ∏(v_i + 1) ≤ (1 + log₂ M)^{ω(M)} divisors, so the problem is in P given the factorisation; this matches Theorem 6.

(d) *Binary quadratics* x² + 9^k y² = n and bounded integral tensor isomorphism (the NP-complete Kantor–Luks problems). The first is a sign-choice phenomenon over the split primes of n, as in (b); the second is source (L) of BooleanGadgetTransferLaw, a box on a lattice coset of unbounded dimension. (Heuristic description; the NP-completeness proofs are in the cited packages, not re-derived here.)

**Conjecture 7.** For a natural format whose unbounded problem is decidable at shape k, the box problem at shape k is NP-hard only if shape-k instances have unbounded hidden rank, and it is in P when they have polynomial-time computable lifts of bounded rank (the second half is Theorem 6). As stated, "natural" is not defined; the evidence is that every decidable-side hardness in (a)–(d) and in the table of BooleanGadgetTransferLaw has unbounded hidden rank.

## Theorem 8 (algebraic shadow)

Let Perm_n be the Boolean system in unknowns x_ij (1 ≤ i, j ≤ n): x_ij² = x_ij, Σ_j x_ij = 1 for each i, Σ_i x_ij = 1 for each j. Its integer solutions are exactly the permutation matrices.

*Hypothesis (exactness).* The compiler C, applied to Perm_n (or to a CNF encoding of it whose auxiliary variables are uniquely determined, e.g. Tseitin chains for the at-least-one clauses), has the following property for a fixed box: every solution x of Perm_n has exactly κ_n ≠ 0 box solutions of C(Perm_n) over it, κ_n independent of x, and C(Perm_n) has designated unknowns z_ij whose value in each such box solution equals x_ij.

*Statement.* Under exactness, the box enumerator E_n(Y) = Σ Π_{i,j} y_ij^{z_ij}, summed over box solutions of C(Perm_n), equals κ_n·perm_n(Y). Over a field of characteristic 0, the family (E_n) is not in VP; it is in VNP when box membership is decidable in polynomial time.

*Proof.* Group the box solutions by the Boolean solution x below them: each group has κ_n elements, all with monomial ∏ y_ij^{x_ij} = ∏_i y_{i,π(i)} for the permutation π of x. Summing gives κ_n perm_n(Y). If (E_n) were in VP, so would be perm_n = κ_n^{−1}E_n, and since the permanent is VNP-complete in characteristic ≠ 2 (Valiant), VP = VNP, contradicting VP ≠ VNP (Hexagon 2611.00954). The VNP upper bound is Valiant's criterion: the coefficient of a monomial is the number of box solutions with that 0/1 pattern on the designated unknowns, a #P function. ∎

Exactness holds for B = d·uv on the one-sided box [0,1] (FeasibleManinBilinearSystems, Theorem 3.3: the solutions in [0,1] are exactly the satisfying assignments), with designated unknowns the Boolean rails. For other B and for the other compilers in the corollary table it is not checked here; Theorem 3.1 of that package (box count = κ·#SAT, κ independent of the assignment) is the counting form of it.

*Bounded arity.* With m fixed unknowns and a value box, an enumerator has at most (2N + 1)^m monomials, so it is computed by a polynomial-size formula once N is polynomial in the family index.

*The point.* Theorem 9 shows that the Boolean shadow at a threshold is equivalent to P ≠ NP and therefore cannot be proved unconditionally without settling P vs NP. The algebraic shadow is unconditional, given VP ≠ VNP.

## Theorem 9

Under the hypotheses of Theorem 1 or 2 at the first undecidable shape k_U, BOX at shape k_U is NP-complete, so it is in P iff P = NP. ∎
