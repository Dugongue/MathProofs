# The complexity of Hilbert's tenth problem for continuous functions of one complex variable

Written proof, not independently audited.

## 0. Setting

C(C, C) is the ring of continuous functions C → C with the constant z. A system P₁, …, P_s ∈ Z[z, u₁, …, u_m] (integer coefficients in binary, degrees in unary, input length L) is solvable in C(C, C) iff the projection f : V → C, V = {(z, u) : P_j(z, u) = 0}, has a continuous section. The package ContinuousComplexFunctionsOneVariable (cited as [C]) proves decidability (its Theorem 1) by a criterion (Theorem 2 there) and an algorithm (§5 there), without a complexity bound. This package bounds that algorithm, and gives a new lower-bound reduction.

Known lower bound: the problem is at least as hard as Hilbert's Nullstellensatz problem HN (a system without z is solvable in C(C, C) iff it is solvable in C: evaluate at a point, or use constants; package DegreeBoundedHilbertTenthOverPolynomialRings, Prop. 4.1). In particular it is NP-hard, and not in NP unless HN ∈ NP.

## 1. Upper bound

**Theorem 1 (PROVED, given the correctness of [C]).** H10 over C(C, C) for systems over Z[z] is decidable in deterministic time 2^{2^{O(L^c)}} for a constant c; that is, it lies in 2-EXPTIME. More precisely, the running time is (s·d·2^{τ})^{2^{O(m)}}, where d bounds the degrees and τ the coefficient bit-lengths.

*Proof.* We go through the steps of [C, §5] and bound each. Write n = m + 1 (complex dimension of the ambient space) and N = 2n + O(1) for the number of real variables used in any semialgebraic step. Call a family of polynomials *of size Λ* if the number of polynomials, their degrees and their coefficient bit-lengths are ≤ Λ. The input has size Λ₀ ≤ s·d·2^τ.

1. *Compactification and atypical values.* Embed V in P^m × C by homogenising the u-variables and take the Zariski closure V̄ (saturation by the hyperplane at infinity). Gröbner basis computations in n + 1 variables produce generators of degree and number ≤ Λ₀^{2^{O(n)}} in time Λ₀^{2^{O(n)}} (doubly exponential degree bounds for Gröbner bases, Mayr–Meyer upper bound / Dubé). Compute a Whitney stratification of V̄ in which V and V̄ ∖ V are unions of strata, in each affine chart, by the algorithm of T. Mostowski and E. Rannou (*Complexity of the computation of the canonical Whitney stratification of an algebraic set in Cⁿ*, AAECC-9, LNCS 539, 1991), whose running time is doubly exponential in the number of variables and polynomial in the input size raised to that power; the strata are described by polynomials of size Λ₁ = Λ₀^{2^{O(n)}}. The set B of critical values of f restricted to the strata (algebraic Sard; the set is finite and computed by elimination) is the zero set of a univariate polynomial of size Λ₁^{2^{O(n)}} = Λ₀^{2^{O(n)}}.
2. *Arcs and base point.* Polygonal arcs with rational vertices avoiding B: B's points are isolated by root isolation of a univariate polynomial of size Λ₁ in time polynomial in Λ₁.
3–6. *Sample points, Milnor radii, Milnor fibres, transport, components.* Every remaining object is a semialgebraic subset of R^{N'} with N' = O(n) (the points p, radii r, base points q, and the fibre coordinates), defined by polynomials of size Λ₁. Each step is one of: quantifier elimination (for the sets of non-transversal radii and of bad base points); computing sample points of the connected components of a semialgebraic set; deciding whether two given points lie in the same connected component; and comparing the finitely many components obtained. Collins's cylindrical algebraic decomposition, with adjacency information (Schwartz–Sharir), performs all of these in time Λ^{2^{O(N')}} on inputs of size Λ. The number of sample points (one per connected component of each stratum of each V_b) is at most Λ₁^{2^{O(N')}}, and each is processed by a bounded number of such calls on inputs of size Λ₁^{2^{O(N')}}.
7. *Final check.* A search over the ≤ Λ₁^{2^{O(N')}} components c of V_{x₀} and the points of B.

A bounded number of stages, each raising the size to a power 2^{O(n)}, gives total time Λ₀^{2^{O(n)}}, which is 2^{2^{O(L^c)}}. ∎

*What is used from [C].* Only that its algorithm is correct; its weakest steps ((T3) collar retraction, (T4) constancy of Milnor data along strata) carry over. The bound does not depend on them except through the number of sample points.

*Remark.* The same bookkeeping applies to the algorithm for continuous sections over a smooth affine curve or a semialgebraic open set ([C], Remark after §5), with the same 2-EXPTIME bound.

## 2. Lower bounds

**Theorem 2 (PROVED).** Two-point connectivity reduces to H10 over C(C, C): given G over Z in unknowns u ∈ C^m and integer points a, b ∈ Z^m with G(a) = G(b) = 0, the system

 G(u) = 0,  u − a = z·h₁,  u − b = (z − 1)·h₂

(componentwise, unknowns u, h₁, h₂) is solvable in C(C, C) iff a and b lie in the same connected component of X = Z(G) ⊆ C^m (Euclidean topology).

*Proof.* (⇒) A solution gives a continuous u with u(0) = a, u(1) = b and u(z) ∈ X for all z; restricted to the segment [0, 1] it is a path in X. (⇐) Complex algebraic sets are locally path-connected, so components are path components; let γ : [0, 1] → X be a path from a to b. Let φ : C → [0, 1] be continuous with φ ≡ 0 on |z| ≤ 1/3 and φ ≡ 1 on |z − 1| ≤ 1/3. Put u = γ∘φ. Then u − a vanishes on |z| ≤ 1/3, so h₁ := (u − a)/z (and 0 on |z| ≤ 1/3) is continuous; similarly h₂. ∎

**Proposition 3 (PROVED).** Two-point connectivity is NP-hard even for points a, b with integer coordinates: for a 3-CNF φ in y₁, …, y_n with clause-violation indicators κ_j(y) ∈ Z[y] (κ_j = ∏_{ℓ ∈ C_j}(1 − ℓ), equal to 1 iff the clause is violated at a 0/1 point), let

 X = Z(s(s − 1)) ∪ Z(y₁² − y₁, …, y_n² − y_n, Σ_j κ_j) ⊆ C^{1+n},

defined by the products s(s − 1)·g for the generators g of the second ideal. Then (0, 0) and (1, 0) are in the same component of X iff φ is satisfiable.

*Proof.* The first part consists of the two hyperplanes s = 0 and s = 1, each connected. The second part is the union of the lines {(s, y*) : s ∈ C} over the 0/1 points y* with Σ_j κ_j(y*) = 0, i.e. over satisfying assignments (each κ_j(y*) ∈ {0, 1}). Each such line meets both hyperplanes; without such a line the two hyperplanes are disjoint closed sets covering X. ∎

Together: H10 over C(C, C) is NP-hard by a second, topological route, and it is PSPACE-hard **if** two-point connectivity of complex varieties given by integer polynomials is PSPACE-hard. P. Scheiblechner (*On the complexity of deciding connectedness and computing Betti numbers of a complex algebraic variety*, J. Complexity 23, 2007) proves that deciding whether such a variety is connected is PSPACE-hard, already for subspace arrangements; whether his construction also gives hardness for two given points was not checked. Status of PSPACE-hardness: CONDITIONAL / OPEN.

## 3. Smooth and real-analytic functions

For C^∞(C) with the constant z (decidable, package SmoothSolutionsAllFibreDimensions) and C^ω(C) (decidable, package RealAnalyticSolutionsOneComplexVariableDecidable) the lower bounds above apply verbatim: HN-hardness (constants), and Theorem 2 with φ chosen smooth (a smooth path γ exists between points of one component of a complex algebraic set, by triangulability and semialgebraic smoothing; for C^ω one needs a real-analytic path, which exists by the same argument with Nash approximation — not written out, so only HN-hardness is claimed for C^ω). Upper bounds: the decision procedures of those packages use a search for algebraic germs with a prescribed jet (Artin approximation), for which no complexity bound is derived here. Status: elementary-recursive bound OPEN for C^∞ and C^ω.

## 4. Summary table

| Ring (constant z) | Decidable | Lower bound | Upper bound |
|---|---|---|---|
| C(C, C) | yes ([C]) | HN-hard; two-point connectivity ≤ it; PSPACE-hard if two-point connectivity is | 2-EXPTIME (Thm 1) |
| C^∞(C) | yes | HN-hard; two-point connectivity ≤ it | no bound |
| C^ω(C) | yes | HN-hard | no bound |
| C[z], generic fibre dimension 0 | yes | HN-hard | EXPSPACE (earlier package) |

## 5. Self-check

- Theorem 1 is only as good as the algorithm of [C]; we do not re-prove its correctness. The complexity claims are the standard doubly exponential bounds for Gröbner bases, Whitney stratification (Mostowski–Rannou) and cylindrical algebraic decomposition, composed a bounded number of times in O(m) variables. The composition is doubly exponential because each stage raises the size to a power 2^{O(m)} and there are O(1) stages: (Λ^{2^{O(m)}})^{2^{O(m)}} = Λ^{2^{O(m)}}.
- Theorem 2 uses integer points a, b so that the system has integer coefficients. The reduction is many-one and polynomial-time.
- Proposition 3: points of the second part with s arbitrary and y a satisfying assignment; the product ideal defines the union. Correct.
- Weakest step: the Mostowski–Rannou bound as applied to the closure V̄ with V a union of strata (we stratify V̄ with the extra closed set V̄ ∖ V; standard but not re-derived), and the reliance on [C].

## 6. Open

1. Is H10 over C(C, C) in EXPSPACE, EXPTIME or PSPACE? Is it PSPACE-hard (two-point connectivity)? coNP-hard?
2. Complexity bounds for the C^∞ and C^ω procedures (effective Artin approximation for the local germ step).
3. Continuous germs at points of local dimension ≤ 2: the decision procedure is again semialgebraic; a 2-EXPTIME bound is expected by the same bookkeeping, not written out.
