# Proofs: the restricted-multiplication ladder over S-integers

**Status: informal, not independently audited.**

Label: given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 13 (`EffectiveSubspace.lean`, through Theorem A of the earlier package LinearHeightUnitEquationsAndTheSubspaceComplexityMap) and 16 (`EffectiveMordellSharp.lean`, conjunct `AllDegrees.Siegel`). Theorem 1 uses only 13, and is unconditional when the unit rank is ≤ 1. Theorem 3 is unconditional. The derivations are proved.

## 0. Structures

K is a number field of degree d, S a finite set of finite primes of K, O = O_{K,S} the ring of S-integers, U = O^× the S-units. Constants are elements of O given in a fixed integral basis. We use four structures with universe O:

- M_U = (O; +, U, ×_{UU}, constants), where ×_{UU} = {(x, y, z) ∈ U³ : xy = z};
- M_{UO} = (O; +, U, ×_{UO}, constants), where ×_{UO} = {(u, b, c) : u ∈ U, b ∈ O, ub = c};
- M_{OO} = (O; +, ×, constants), the ring;
- for f ∈ O[x, y], the gate Γ_f = {(x, y) ∈ O² : f(x, y) = 0}.

Th_∃+(M) is the set of positive existential sentences true in M (existential quantifiers over conjunctions and disjunctions of atoms). Since ×_{UU} is definable in M_{UO} and ×_{UO} in M_{OO}, the three structures form a ladder.

Call f **hyperbolic** if every irreducible component over K̄ of {f = 0} that is defined over K has geometric genus g and n places at infinity with 2g − 2 + n > 0. Components not defined over K have finitely many K-points, computable as intersections with conjugates.

## 1. Inputs

**(LH) Linear height theorem (Theorem A of LinearHeightUnitEquationsAndTheSubspaceComplexityMap, proved there from statement 13).** For a_1, …, a_m ∈ K^× with max h(a_i) ≤ H, every solution x ∈ U^m of a_1x_1 + ⋯ + a_mx_m = 0 with no vanishing proper subsum satisfies h(x_1 : ⋯ : x_m) ≤ U_m(d)(1 + H + log|D_K| + Σ_{v∈S} log Nv), with U_m(d) explicit.

**(Si) Statement 16, `AllDegrees.Siegel`.** If G ∈ K[x, y] has total degree ≤ δ, coefficients of height ≤ H, is irreducible over K̄ with type (g, n) and 2g + n > 2, then every zero (a, b) ∈ O² satisfies h(a), h(b) ≤ δ^{2^{420}}(H + Σ_{v∈S} log Nv/[K:ℚ] + log|D_K|/[K:ℚ] + (1 + log[K:ℚ])^{2^{55}}).

**(Units) Classical and unconditional.** A basis of U modulo torsion, and the torsion group μ_K, are computable (S-unit algorithms; cited by name). Write u = ζ ∏_{i=1}^s η_i^{e_i}, e ∈ ℤ^s. For B ≥ 0 the set {u ∈ U : h(u) ≤ B} is finite and computable: for an S-unit, Σ_v |log|u|_v| = 2d·h(u) over the places in S and the archimedean places, the logarithmic embedding of the η_i is injective, and a lower bound for it on integer vectors is computable.

## 2. Theorem 1: M_U is decidable given 13

**Theorem 1.** Given statement 13, Th_∃+(M_U) is decidable, uniformly in (K, S). If rank U ≤ 1 it is decidable unconditionally.

*Proof.* Put a positive existential sentence in disjunctive normal form and treat one conjunction Φ of atoms at a time. Its variables split into the *unit variables* u_1, …, u_m (those occurring in a U-atom or a ×_{UU}-atom) and the *free variables* b_1, …, b_n. Atoms involving only constants are evaluated directly; whether a constant is a unit is decidable.

*Step 1 (shape).* The ×_{UU}-atoms are multiplicative relations u_i u_j = u_l, possibly with unit constants in some positions. In coordinates (ζ, e) they are equations in μ_K together with linear equations over ℤ in the exponent vectors. The +-atoms are linear equations with coefficients 0, ±1 in all variables and constants. So Φ is equivalent to

 ∃u ∈ U^m ∃b ∈ O^n : A b + B u = c, and R(u),

with integer matrices A (k × n) and B (k × m), c ∈ O^k, and R a conjunction of multiplicative relations.

*Step 2 (eliminating the free variables).* Compute the Smith normal form P A Q = diag(d_1, …, d_ρ, 0, …, 0) with P ∈ GL_k(ℤ), Q ∈ GL_n(ℤ), d_i ≠ 0. The substitution b = Q b' is a bijection of O^n. So A b = w is solvable in O^n iff, for v = P w, we have v_i ∈ d_i O for i ≤ ρ and v_i = 0 for i > ρ. With w = c − B u, the rows of P(c − Bu) give:
 (L) linear equations Σ_j β_{ij} u_j = γ_i (i > ρ), with β_{ij} ∈ ℤ and γ_i ∈ O;
 (C) congruences Σ_j β_{ij} u_j ≡ γ_i mod d_i O (i ≤ ρ).

*Step 3 (congruences).* Let N = lcm(d_i). O/NO is a finite ring, and reduction U → (O/NO)^× is a homomorphism. (C) depends only on the residues ū_j, so it is equivalent to (ū_1, …, ū_m) ∈ Ω for a computable finite set Ω. In coordinates, each element of Ω prescribes the torsion part modulo a finite subgroup and the exponent vector modulo a computable full-rank sublattice. So (C) is a finite disjunction of congruence conditions on (ζ_j, e_j).

*Step 4 (linear unit equations).* Take one equation of (L), Σ_{j∈J} β_j u_j = γ with β_j ≠ 0 (drop zero coefficients). If γ ≠ 0, introduce u_0 = 1 and write it as Σ_{j∈J∪{0}} a_j u_j = 0 with a_0 = −γ. If γ = 0, J ≠ ∅ is needed. For every solution, J ∪ {0} (or J) splits into blocks J_1, …, J_t with Σ_{j∈J_l} a_j u_j = 0 and no vanishing proper subsum inside any block. (Split off a vanishing proper subsum while one exists; the complement then also vanishes.) Each block has at least two elements, because a_j u_j ≠ 0. Fix j_l ∈ J_l. By (LH), the ratios r_j = u_j/u_{j_l}, j ∈ J_l, are S-units of height ≤ U_{|J_l|}(d)(1 + H + log|D_K| + Σ log Nv). So they lie in a finite computable set F_l, and Σ_{j∈J_l} a_j r_j = 0. Conversely, any u with u_j = r_j u_{j_l} for such data solves the equation. Hence the solution set of the equation is the finite union, over block decompositions and admissible ratio tuples, of the sets {u : u_j = r_j u_{j_l} for all blocks}. In the block containing 0, the condition reads u_j = r_j u_0 = r_j. Each such set is cut out by multiplicative relations with constants.

*Step 5.* Distributing over the finite unions of Steps 3 and 4, Φ is equivalent to a finite disjunction of systems, each consisting of equations in μ_K, linear equations over ℤ and congruences in the exponent vectors. Each system is decidable: case-split the finitely many torsion values, then solve the integer linear system with congruences by Hermite normal form.

*Unconditional case.* If rank U ≤ 1, write U = μ_K × ⟨η⟩. In Step 4 a non-degenerate block reads Σ_{j∈J_l} a_j ζ_j η^{e_j} = 0. Choose a place v with λ = |η|_v > 1 (replace η by η⁻¹ if needed; such v exists since η is not a root of unity). Let e^{(1)} > ⋯ > e^{(r)} be the distinct exponents occurring in the block. For i < r put T_i = Σ_{e_j ≥ e^{(i)}} a_j ζ_j η^{e_j − e^{(i)}} and B_i = the sum of the remaining terms divided by η^{e^{(i)}}. Then T_i = −B_i, and T_i ≠ 0 by non-degeneracy. T_i ∈ K has height at most h_i = Σ_j h(a_j) + log|J_l| + (e^{(1)} − e^{(i)})h(η), so by the product formula (Liouville) |T_i|_v ≥ exp(−d·h_i). On the other hand |B_i|_v ≤ |J_l|·max_j|a_j|_v·λ^{−(e^{(i)} − e^{(i+1)})}. Hence e^{(i)} − e^{(i+1)} ≤ G_i := (d·h_i + log(|J_l| max_j|a_j|_v))/log λ, which depends only on e^{(1)} − e^{(i)}. By induction on i the total span e^{(1)} − e^{(r)} is bounded by a computable number. So the ratios u_j/u_{j_l} have bounded exponents, hence bounded height, effectively and without 13. ∎

## 3. Theorem 2: hyperbolic curve gates (13 + 16 jointly)

**Theorem 2.** Given statements 13 and 16: for every finite list of hyperbolic f_1, …, f_q ∈ O[x, y], Th_∃+(M_U, Γ_{f_1}, …, Γ_{f_q}) is decidable, uniformly in (K, S, f_1, …, f_q).

*Proof.* For each f_i, decompose {f_i = 0} into components over K̄ and compute them. Components not defined over K contribute finitely many K-points, computed as intersections with conjugates. For a component defined over K and irreducible over K̄, choose a defining polynomial G ∈ K[x, y]. Since 2g + n > 2, (Si) bounds the heights of all its zeros in O², which are therefore computable. So Γ_{f_i} is a finite, explicitly computable set E_i ⊆ O². Replace every atom Γ_{f_i}(s, t) by the disjunction over (α, β) ∈ E_i of the atoms s = α ∧ t = β, which are +-atoms with constants. The result is a positive existential sentence of M_U, and Theorem 1 decides it. ∎

**Why both statements.** Theorem 2 contains two fragments.
- The fragment without gates is Theorem 1. For rank U ≥ 2 it contains the existence problem for a_1u_1 + a_2u_2 + a_3u_3 = a_0 in S-units, for which no unconditional decision method is known. Baker's method handles two terms; three or more terms need an effective Subspace theorem (13) or an effective semiabelian Vojta theorem (statement 21; we did not check that its Lean form gives the needed listing).
- The fragment (O; +, Γ_f) for a single hyperbolic f of genus ≥ 2 contains, uniformly in f, questions such as "∃ x, y, z : Γ_f(x, y) ∧ x = 2z + 1" (an S-integral point with x odd). Deciding these uniformly needs the integral points of genus ≥ 2 curves, i.e. effective Siegel, which is open unconditionally (14/16, or 20 through Jacobians).
No single one of the 41 statements is known to give both fragments.

## 4. Theorem 3: the ladder (unconditional)

**Theorem 3.**
(a) For K = ℚ and every finite S, Th_∃+(M_{OO}) is undecidable (Σ⁰₁-complete).
(b) For every (K, S), the Diophantine problem of the affine group Aff(O) many-one reduces to Th_∃+(M_{UO}). For K = ℚ and S = {p}, the Diophantine problem of the Baumslag–Solitar group BS(1, p) reduces to Th_∃+(M_{UO}).
(c) For K = ℚ and S cofinite with all non-inverted primes ≥ 7, Th_∃+(M_U) is undecidable.

*Proof.* (a) Th_∃+(M_{OO}) is H10(ℤ[S⁻¹]). By DiophantineSetsOverSubringsOfQ, H10(ℤ[S⁻¹]) ≡ K_S, the enumeration jump of S. For finite S this is Σ⁰₁-complete. (Alternatively: ℤ is Diophantine in ℤ[S⁻¹], which follows from the Diophantine definition of ℤ in ℚ by Bhargava–Burungale.)
(b) Elements of Aff(O) are pairs (b, u) ∈ O × U with (b, u)(b', u') = (b + u b', u u') and (b, u)⁻¹ = (−u⁻¹ b, u⁻¹). A word equation w(X_1, …, X_r, constants) = (β, ν) in unknowns X_i = (b_i, u_i) evaluates to (Σ_t ε_t m_t(u)·b_{i(t)} + Σ_t c_t m'_t(u), M(u)), with signs ε_t, Laurent monomials m_t, m'_t, M in the u_i and constants c_t. Introduce a unit variable for each monomial, defined by ×_{UU}-atoms (inverses by w·u = 1). Express each product m_t(u)·b by a ×_{UO}-atom and the sums by +-atoms. This is a pe sentence of M_{UO}, computable from the system. For BS(1, p) ≅ ℤ[1/p] ⋊ ⟨p⟩ ⊆ Aff(ℤ[1/p]), add for each unknown the pe condition u_i ∈ ⟨p⟩: ∃ w ∈ U with u_i = w² or u_i = p w², which says u_i = p^k (positive sign). The unit group of ℤ[1/p] is ±p^ℤ, and p^ℤ is exactly the set of positive units, which is the union of the two square classes w² and p·w².
(c) ScaleSetsAndTheMasterFlipLaw, Theorem 2.2, gives H10(R_U) ≤_m UGATE(R_U), and UGATE is a fragment of Th_∃+(M_U) (its atoms x = 1, xy = z, x + y = z over units are atoms of M_U together with U-atoms). H10(R_U) is Σ⁰₁-hard there. ∎

So, given 13, the ladder reads: multiplication on units only is decidable for every finite S; multiplication of units by arbitrary elements is at least as hard as the open Diophantine problem of BS(1, p); full multiplication is undecidable.

## 5. Self-check

- Step 2 uses only that A has integer entries. Smith normal form over ℤ transfers to any ring containing ℤ, because P and Q are invertible over ℤ.
- Step 3: units of O map to units of O/NO. Primes of S dividing N are invertible in O, so O/NO only sees primes outside S.
- Step 4: the decomposition into minimal vanishing blocks exists for every solution, and the union over all decompositions describes the whole solution set (not a disjoint union; that is harmless).
- The unconditional rank-one argument: the dominance step is the standard gap argument. The explicit E is not optimised.
- Theorem 3(b) needs the negative-sign units: in ℤ[1/p], −1 is a unit, and BS(1, p) uses only positive powers of p. The square-class description is exact because ±p^ℤ/(squares) = {±1, ±p}.
- Not claimed: any complexity bound (the companion work on systems of unit equations treats complexity); decidability of M_{UO}; Pell-type (non-hyperbolic) gates.
