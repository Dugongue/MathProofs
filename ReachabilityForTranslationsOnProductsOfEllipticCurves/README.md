# Reachability for translations and multiplication maps on real elliptic curves and their products

**Status: informal, not independently audited.** Full proofs in [Proof.md](Proof.md). Theorems A(1), B, C and E are unconditional. Theorem A(2) is proved modulo Masser's and Wüstholz's linear independence theorems for elliptic logarithms (cited by name, not opened). Theorem D identifies an open hinge, of four-exponentials type, and is unconditional as an equivalence.

## Setting

Let K ⊂ ℝ be a real number field and A = E_1 × ⋯ × E_g a product of elliptic curves over K, embedded in ℝ^{2g} by Weierstrass coordinates. A *translation system* is x_n = S + nR with S, R ∈ A(K). Targets T, T_1, …, T_m ⊆ ℝ^{2g} are semialgebraic with algebraic data. As in D. Goel (Hexagon 2612.00955) and our index MultipleReachabilityManinCrossoverIndex:
- OMR_m asks for ordered visits n_1 < ⋯ < n_m with x_{n_k} ∈ T_k;
- MR_m asks for at least m visits to T;
- MR_∞ asks for infinitely many visits.

Translation by R is a birational automorphism of A defined over K, so these are reachability problems for a nonlinear algebraic map. On A(ℝ)° ≅ (ℝ/ℤ)^g it is the rotation by θ(R) = (u_i(R)/ω_i)_i, where u_i is the real elliptic logarithm and ω_i the real period.

## Results

| # | Statement | Status |
|---|---|---|
| Thm A | **Closure law.** Let L(R) = {a ∈ ℤ^g : a·θ(R) ∈ ℤ}, the real relation lattice that determines the closure of the orbit (Kronecker). (1) If all E_i are isogenous over ℝ, every real relation is induced by an algebraic one (Σ a_i(D/d_i)ψ_i(R_i) = O for fixed real isogenies ψ_i), so L(R) is computable. (2) If all E_i are isogenous over ℂ to one CM curve, L(R) is computable. (3) In general, L(R) equals its algebraic part for all R iff the hinge EFH of Theorem D holds for all pairs of points on non-isogenous classes | (1) PROVED; (2) PROVED modulo Masser/Wüstholz; (3) PROVED (equivalence) |
| Thm B | **Infinitely many visits.** Whenever L(R) is computable (so unconditionally in cases A(1), A(2)), MR_∞ is decidable: the answer is yes iff T has nonempty interior relative to one of the finitely many orbit-closure components. Otherwise the visits are finite, by Faltings | PROVED |
| Thm C | **Finite visits = elliptic Skolem.** In cases A(1), A(2), MR_1, MR_m and OMR_m are Turing-equivalent to ESk-Loc, computing {n : nR ∈ V − S} for real subvarieties V (package EllipticSkolemProblemMeetsEllipticSchanuel). Hence they are decidable when the orbit dimension is ≤ 1, under height dominance, and in general under CAML + PELI. Instances whose targets have nonempty relative interior are always decidable | PROVED |
| Thm D | **The four-exponentials hinge.** Let E_1, E_2 be non-isogenous over ℝ (and not both ℂ-isogenous to one CM curve, which is case A(2)), and Q_c ∈ E_c(K)∩E_c(ℝ)° non-torsion. Every MR_∞ instance on E_1 × E_2 with R = (Q_1, Q_2) and an open semialgebraic target is positive **iff** EFH(Q_1, Q_2) holds: there is no (a, b, c) ∈ ℤ³ with ab ≠ 0 and a·u_1ω_2 + b·u_2ω_1 = c·ω_1ω_2. EFH is implied by the Grothendieck–André period conjecture (dimension count in Proof.md) and is open in general. It is the cyclic case of Waldschmidt's density question after Mazur | PROVED (equivalence); EFH OPEN |
| Thm E | **Doubling is the binary shift.** For P ∈ E(K) ∩ E(ℝ)° non-torsion and θ = θ(P), [2]ⁿP lies in the arc between the real 2^k-torsion points with θ-values j/2^k and (j+1)/2^k iff the binary digits of θ in positions n+1, …, n+k spell j. So MR_1, MR_m and MR_∞ for the multiplication map [2] with arc targets are exactly the occurrence, multiplicity and recurrence of blocks in the binary expansion of u(P)/ω. They are decidable if θ is disjunctive (every block occurs), and in general MR_1 is semi-decidable | PROVED (the conjugacy is classical); decidability of the uniform problem OPEN |

## Corollaries

1. **No Jordan blocks, no universality.** For linear maps, quasi-unipotent orbits make OMR as hard as integer points on semialgebraic sets (our package UnipotentMultipleReachabilityIsIntegerPointsOnSemialgebraicSets). Translations on abelian varieties never do this: the visit set to any target is (infinite progressions) ∪ (finite set) by Faltings. Within one real isogeny class, the undecidable residue is exactly the elliptic Skolem exceptional set.
2. **Where rank stratification changes.** For linear maps, the transcendence wall depends on the modulus rank and the argument rank (Goel; our packages). For translations, the wall depends only on the number of **real isogeny classes** of factors that the orbit actually uses:
   - one class: unconditional, any Mordell–Weil rank;
   - one CM class over ℂ: unconditional, by Masser/Wüstholz;
   - two classes: the EFH hinge, which mixes two periods with two logarithms. This is the elliptic counterpart of our ComplexRankTwoBoxInstancesEncodeFourExponentials.
3. **The multiplication map is chaotic.** [2] is a degree-4 rational self-map of a plane cubic over ℚ. Reachability to arcs with algebraic endpoints encodes the binary digits of an elliptic-logarithm ratio. No algorithm is known that answers "no" correctly on any instance, since such an answer would prove that a specific block is missing from the expansion. To our knowledge, no normality or non-normality statement is known for any such ratio.

## Prior art and credits

D. Goel, Hexagon 2612.00955 (multiple reachability for linear maps; this package transfers its problem to algebraic groups). Waldschmidt, *Densité des points rationnels sur un groupe algébrique*, Experimental Math. 3 (1994) (abstract and errata summary seen, theorems not opened): Mazur's density question for subgroups of A(ℝ)°, of which Theorem A is the cyclic case. Masser (elliptic functions and transcendence, CM linear independence); Wüstholz (analytic subgroup theorem); Bertolin (elliptic period conjectures); André (Grothendieck period conjecture for 1-motives); Faltings (Mordell–Lang); Kronecker and Weyl (closures of rotations). Our packages MultipleReachabilityManinCrossoverIndex, ComplexRankTwoBoxInstancesEncodeFourExponentials, UnipotentMultipleReachabilityIsIntegerPointsOnSemialgebraicSets, InfinitelyManyVisitsAreDecidableForArgumentRankOne and EllipticSkolemProblemMeetsEllipticSchanuel. The conjugacy of [m] on E(ℝ)° with x ↦ mx on ℝ/ℤ is classical.

## Open questions

1. EFH for one explicit pair, e.g. the curves 37a1 and 389a1 with their generators.
2. Is MR_∞ decidable on E_1 × E_2 without EFH? Theorem D shows that a decision procedure must at least decide, for each instance, whether a real relation exists.
3. Is the uniform MR_1 problem for [2]-orbits decidable? Is it plausibly Σ⁰₁-complete?
