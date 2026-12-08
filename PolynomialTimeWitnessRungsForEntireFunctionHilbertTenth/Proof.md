# Feasible and bounded-description rungs of the witness ladder for entire functions

Written proof, not independently audited.

## 0. Setting

R = O(C²), the entire functions of two complex variables, with the language L = {z₁, z₂, q₁, q₂}, q_j = e^{2πi z_j}. A *system* is a finite list of polynomials with integer coefficients in L and unknowns X₁, …, X_k. For a set W ⊆ R, H10(W) is the set of systems that have a solution with every unknown in W.

Known rungs (repository packages, cited):

| Witnesses | H10 | Source |
|---|---|---|
| exponential polynomials of bounded size (size in unary) | NP-hard; in PSPACE; in AM from announced ERH | BoundedSizeWitnessesForEntireFunctionHilbertTenth |
| exponential type | Σ⁰₂-complete | GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo, cited as [G] |
| computable | Σ⁰₃-complete | WitnessEffectivityLadderForAnalyticHilbertTenth, cited as [W] |
| all | Σ¹₁-complete | HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete, cited as [A] |

This note adds four rungs: all exponential polynomials (Σ⁰₁), polynomial-time computable witnesses (Σ⁰₂), and two *bounded-description* rungs (Π⁰₁ and Π⁰₂).

**Names.** As in [W]: a name of F ∈ R is a sequence (p_k) of polynomials with Gaussian-rational coefficients with sup_{‖z‖_∞ ≤ k} |F − p_k| ≤ 2^{−k}. A sequence is a name of some entire function iff the Π⁰₁ condition (∗) sup_{‖z‖_∞ ≤ min(j,k)} |p_j − p_k| ≤ 2^{−j} + 2^{−k} holds for all j, k.

**Definitions.**
- F is *polynomial-time computable* if some machine, on input k in unary, outputs p_k (a list of Gaussian-rational coefficients) in time polynomial in k, and (p_k) is a name of F. R_P denotes this set.
- More generally, for a uniformly computably enumerable list 𝔐 = (M_i) of machines that are total on unary inputs (for example: all machines with a clock n^c, c ∈ N; with a clock 2^{n^c}; all primitive recursive programs; all programs together with a Peano-arithmetic proof of totality), R_𝔐 is the set of F having a name computed by some M_i. Call such an 𝔐 a *total class*.
- *Bounded description, polynomial time.* BD-P is the problem: given a system Φ and numbers s, c in unary, is there a solution in which each unknown has a name computed by a machine of description length ≤ s that, on input k, is stopped after (k + s)^c steps (output: whatever is on the output tape then, read as a polynomial)?
- *Bounded description, computable.* BD-C: given Φ and s in unary, is there a solution in which each unknown has a name computed by a total machine of description length ≤ s?

## 1. Results

**Theorem 1 (exponential polynomials, Σ⁰₁).** Let E₂ be the ring of exponential polynomials Σ p_t(z) e^{λ_t·z} in two variables. H10(E₂) with language L is Σ⁰₁-complete. The same holds for E (one variable) with language {z}.

**Theorem 2 (polynomial-time witnesses, Σ⁰₂).** H10(R_P) is Σ⁰₂-complete. More generally, for every total class 𝔐 with R_P ⊆ R_𝔐, H10(R_𝔐) is Σ⁰₂-complete. In particular witnesses computable in exponential time, elementary, primitive recursive, or provably total in Peano arithmetic all give Σ⁰₂-complete problems, while computable witnesses give Σ⁰₃ [W].

**Theorem 3 (bounded description).**
(a) BD-P is Π⁰₁-complete.
(b) BD-C is Π⁰₂-complete.

So bounding the description of the witness removes exactly the leading existential number quantifier: Σ⁰₂ → Π⁰₁ for polynomial time, Σ⁰₃ → Π⁰₂ for computable witnesses.

Combined table, one language L, entire functions on C²:

| Witness restriction | Complexity of H10 |
|---|---|
| exponential polynomials of size given in unary | NP-hard; PSPACE; AM from announced ERH (known) |
| all exponential polynomials | Σ⁰₁-complete (Thm 1) |
| polynomial-time names, description length and exponent given | Π⁰₁-complete (Thm 3a) |
| polynomial-time names / any total class containing them | Σ⁰₂-complete (Thm 2) |
| exponential type, finite order (growth rings) | Σ⁰₂-complete (known, [G]) |
| computable names, description length given | Π⁰₂-complete (Thm 3b) |
| computable names | Σ⁰₃-complete (known, [W]) |
| all | Σ¹₁-complete (known, [A]) |

## 2. Proof of Theorem 1

*Upper bound.* A system is solvable in E₂ iff for some size bound (T, D) it has a solution with at most T exponential terms and coefficient polynomials of degree ≤ D in each unknown. For each (T, D) this is decidable: BoundedSizeWitnessesForEntireFunctionHilbertTenth, Proposition 2.3, reduces it to a one-parameter Nullstellensatz problem (the parameter is 2πi, which is transcendental), decidable by elimination. Every system in that reduction must first be quadratised; quadratisation over E₂ is a solution-preserving rewriting (new unknowns for products), so solvability in E₂ is unchanged. Hence H10(E₂) = ∃(T, D)[decidable], which is Σ⁰₁.

*Hardness.* Denef's system in the variable z₁ only: for P ∈ Z[n₁, …, n_r] let Π_P be a_i² − (z₁² − 1) b_i² = 1 (i ≤ r), (z₁ − 1) h = P(b₁, …, b_r). If P has an integer zero n, the Chebyshev pairs a_i = X_{n_i}(z₁), b_i = Y_{n_i}(z₁) and the polynomial h solve Π_P in C[z₁] ⊆ E₂. Conversely let a solution in E₂ be given and restrict it to the line z₂ = 0: restriction is a ring homomorphism E₂ → E that fixes z₁ and the integers, and q₁ does not occur in Π_P. In E the Pell solutions are exactly ±(X_n, ±Y_n) (BoundedSizeWitnessesForEntireFunctionHilbertTenth, Proposition 3.1; undecidability over E is due to Chompitaki, Garcia-Fritz, Pasten, Pheidas and Vidaux). So b_i(1) = n_i ∈ Z and P(n) = (z₁ − 1)h evaluated at z₁ = 1 is 0. By DPRM, P ↦ Π_P is a many-one reduction from a Σ⁰₁-complete set. The one-variable case is the same proof without the restriction step. ∎

## 3. A polynomial-time version of the Σ⁰₂-hard family

We use the system Ψ_e of [G, §2] and its notation: a deterministic counter machine M such that A = {e : ∃k, M(e, k) never halts} is Σ⁰₂-complete; horizontal unknowns X = (Q, R₁, …, R_ℓ), U, T, V (four each), vertical unknowns Y; the formulas ζ^h, ζ^v forcing integer constants on horizontal / vertical lines; the ideals (s₂, z₁ − z₂), (s₂, z₁ − z₂ − 1) with s₂ = q₂ − 1; the start conditions in (z₁, z₂). Soundness of Ψ_e holds for arbitrary entire solutions [G], so it holds in every subset of R. What has to be shown is completeness with polynomial-time computable witnesses.

**3.1 Gaussian gluing.** For a sequence (c_n)_{n∈Z} of complex numbers put

 L_n(w) = (e^{2πiw} − 1)/(2πi(w − n)),  Glue_{z₂}(c)(z) = Σ_n c_n L_n(z₂) e^{−(z₂ − n)²}.

Since L_n(m) = δ_{nm} for integers m and e^{0} = 1, Glue(c) equals c_m on the line z₂ = m. Estimates: |L_n(w)| ≤ C₀ e^{2π|Im w|} for all n (directly for |w − n| ≥ 1, by the maximum principle on |w − n| = 1 otherwise), and |e^{−(w−n)²}| = e^{−(Re w − n)² + (Im w)²}. If |c_n| ≤ A(1 + |n|)^a, then for ‖z‖_∞ ≤ k the terms with |n| ≥ N contribute at most

 Σ_{|n| ≥ N} A(1+|n|)^a C₀ e^{2πk + k²} e^{−(|n| − k)²},

which is ≤ 2^{−k−2} once N ≥ 3k + C₁(a, A). So Glue(c) is entire, of order 2, with |Glue(c)(z)| ≤ C₂ e^{3(1 + ‖z‖)²}, and its value on ‖z‖_∞ ≤ k is a finite sum over |n| < 3k + C₁ up to error 2^{−k−2}. The same with z₁ in place of z₂ for vertical unknowns. (The original gluing of [G] used the factor (z₂/n)³, whose tail decays only polynomially and would need exponentially many terms; that is the only change.)

**3.2 From evaluation to names.** *Lemma.* Let F ∈ R satisfy |F(z)| ≤ e^{B(1+‖z‖_∞)²} and suppose that F(z) can be computed to within 2^{−p}, for Gaussian-rational z with ‖z‖_∞ ≤ r, in time polynomial in r + p. Then F ∈ R_P.

*Proof.* Write F = Σ a_α z^α and put ρ = 2k. Cauchy's estimate on the torus of radius r gives |a_α| ≤ e^{B(1+r)²} r^{−|α|}.
- *Truncation.* With r = ρ, the terms of total degree > N contribute on ‖z‖_∞ ≤ k at most e^{B(1+2k)²} Σ_{|α| > N} 2^{−|α|} ≤ (N + 2) e^{B(1+2k)²} 2^{−N}, which is ≤ 2^{−k−3} for some N = O(k²).
- *Coefficients.* For |α| ≤ N approximate a_α by the trapezoidal rule for the Cauchy integral on the torus of radius ρ with M nodes per variable. The rule returns exactly ã_α = Σ_β a_β ρ^{|β|−|α|}, the sum over β ≥ 0 with β ≡ α componentwise mod M. For β ≠ α some coordinate exceeds α by ≥ M, and with r = 2ρ: |a_β| ρ^{|β|−|α|} ≤ e^{B(1+4k)²} 2^{−|β|} ρ^{−|α|}. Multiplied by the monomial bound k^{|α|} ≤ ρ^{|α|} on ‖z‖_∞ ≤ k and summed over |α| ≤ N and the aliases, the total aliasing error is ≤ (N+1)² e^{B(1+4k)²} Σ_{|β| ≥ M} 2^{−|β|} ≤ 2^{−k−3} for some M = O(k²).
- *Rounding.* The O(M²) node values are computed to precision 2^{−p} with p = O(k²), in time polynomial in k, and rounded to Gaussian rationals; the resulting error is ≤ 2^{−k−2}.
So p_k := Σ_{|α| ≤ N} (computed ã_α) z^α is within 2^{−k} of F on ‖z‖_∞ ≤ k and is produced in time polynomial in k. ∎

**3.3 Witnesses.** Fix e ∈ A and k₀ with M(e, k₀) non-halting. The integer data of [G, §2] are:
- x_n (n ≥ 0): the configuration after n steps, entries ≤ e + k₀ + n; x_n = 0 for n < 0;
- u_n: four squares with Σ u_{i,n}² = r_i − 1 for the register being decremented (zero otherwise);
- t_n = 0 for n ≥ 0, and Σ t_{i,n}² = −n − 1 for n < 0; v₀ with Σ v_{i,0}² = k₀.

All are O(1 + |n|) in absolute value and computable from n in time polynomial in |n|: simulate n steps; find four-square representations of numbers ≤ e + k₀ + |n| by exhaustive search over quadruples, which takes time polynomial in |n| because |n| itself (not its bit length) is the running parameter — the evaluation in 3.1 only needs lines |n| < 3k + C₁. (A deterministic polynomial-time-in-bit-length four-square algorithm is not needed.)

Each horizontal unknown is Glue_{z₂}(c) for its integer data c; vertical unknowns Glue_{z₁}. The remaining witnesses of [G, §2]:
- κ (inverse constants 1/c, 1/(c − 1) or 0): bounded data, glued the same way.
- ζ^h: on line n the witness is Q_{c_n}(z₁) = (e^{2πiz₁} − 1)/(z₁ − c_n), with |Q_c(z₁)| ≤ e^{2π(|z₁|+1)} + 1 uniformly in c ∈ Z; glued as Σ_n Q_{c_n}(z₁) L_n(z₂) e^{−(z₂−n)²}. Q_c(z₁) is evaluated directly when |z₁ − c| ≥ 1/2 and by its convergent power series around c otherwise.
- Divisions by s₂: if P is one of the functions built so far and vanishes on all lines z₂ ∈ Z, P/s₂ is evaluated as P(z)/s₂(z₂) when dist(z₂, Z) ≥ 1/4 (there |s₂| ≥ δ > 0), and otherwise by Cauchy's formula in z₂ on the circle of radius 1/4 around the nearest integer, discretised by the trapezoidal rule (the integrand is analytic in an annulus, so the error decays geometrically in the number of nodes; polynomially many nodes give precision 2^{−p}).
- Point-ideal quotients ((R3) of [A]): B = ∫₀¹ ∂₁Q(λ + t(z₁ − λ), z₂) dt and C = Q(λ(z₂), z₂)/s₂, with λ(z₂) = z₂ or z₂ + 1; ∂₁Q by Cauchy's formula, the t-integral by Gauss–Legendre quadrature (analytic integrand on a neighbourhood of [0, 1], geometric convergence). The start conditions in (z₁, z₂) use Q = z₁B₁ + z₂B₂ with the analogous integrals.

Each of these functions has growth ≤ e^{B(1+‖z‖)²} (Cauchy estimates and the bounds above; each operation enlarges B by a constant) and is evaluable on ‖z‖_∞ ≤ r to precision 2^{−p} in time polynomial in r + p. By Lemma 3.2 all lie in R_P. The equations of Ψ_e hold by the identities of [G, §2] (which do not depend on the gluing factor, only on the values on the integer lines and on the divisibility relations). So e ∈ A ⇒ Ψ_e ∈ H10(R_P).

**Uniformity.** The machine computing the name of any one unknown is a fixed program, the same for all e and k₀, into which e and k₀ are written as constants. Its description length is C + O(log(e + k₀ + 2)) and its running time on input k is at most (k + log(e + k₀ + 2) + C)^{c₀} for a constant c₀ independent of e and k₀ (the arithmetic is on numbers of O(log(e + k₀ + k)) bits).

## 4. Proof of Theorem 2

*Upper bound.* Φ ∈ H10(R_𝔐) iff there are indices i₁, …, i_k such that the sequences computed by M_{i₁}, …, M_{i_k} satisfy (∗) and their limits satisfy Φ. Each M_i is total, so for fixed indices the conjunction "(∗) for each sequence, and each equation of Φ evaluated on the limits vanishes identically" is Π⁰₁ (as in [W, Thm 1(c)]: a name of P(z, X) is computable from names of X and of the constants of L, and a function with name (r_k) is 0 iff sup_{‖z‖ ≤ k} |r_k| ≤ 2^{−k} for all k). Enumerating 𝔐 is c.e., so the whole condition is Σ⁰₂. For R_P use the list of all machines with clocks n^c.

*Hardness.* e ↦ Ψ_e. If e ∈ A, Section 3 gives a solution in R_P ⊆ R_𝔐. If Ψ_e has any entire solution, e ∈ A [G]. ∎

## 5. Proof of Theorem 3

**(a) Upper bound.** For given s, c there are finitely many machines of description length ≤ s. Each clocked machine is total. So BD-P(Φ, s, c) is a finite disjunction, over k-tuples of such machines, of the Π⁰₁ condition of Section 4. A finite disjunction of Π⁰₁ conditions, uniformly in (Φ, s, c), is Π⁰₁.

**(a) Hardness.** Take M universal: M(⟨i, x⟩, k) runs the i-th counter machine on (x, k). Then A is Σ⁰₂-complete as required in [G], and B = {e : M(e, 0) never halts} is Π⁰₁-complete (every Π⁰₁ set is {x : machine i on (x, 0) never halts} for some i). Let Ψ⁰_e be Ψ_e with the start condition R₂ − ΣV_i² ∈ (z₁, z₂) replaced by R₂ ∈ (z₁, z₂) (start with second register 0) and the V_i deleted. Soundness of [G] gives: Ψ⁰_e solvable in R ⇒ M(e, 0) never halts. Conversely, if M(e, 0) never halts, Section 3 (with k₀ = 0) gives witnesses whose names are computed by machines of description length ≤ s(e) := C + O(log(e + 2)) in time ≤ (k + s(e))^{c₀}. Map e ↦ (Ψ⁰_e, s(e), c₀), with s(e) in unary (polynomial in the length of e). Then e ∈ B ⇔ the image is in BD-P. ∎

**(b) Upper bound.** For fixed machines N₁, …, N_k of length ≤ s, the condition "each N_j is total, the sequences satisfy (∗), and the limits satisfy Φ" is Π⁰₂: totality is Π⁰₂, and the other two conditions can be written "for all j, k, t: if the relevant computations have halted within t steps then the computed polynomials satisfy the inequality", which is Π⁰₁. A finite disjunction (over tuples of machines of length ≤ s) of Π⁰₂ conditions is Π⁰₂, uniformly in (Φ, s).

**(b) Hardness.** Tot = {e : φ_e is total} is Π⁰₂-complete. Let T_e ⊆ N^{<N} be the tree of finite sequences σ such that for every x < |σ| the computation φ_e(x) halts at exactly step σ(x). T_e is computable, uniformly in e. If φ_e is total, [T_e] has exactly one element, the halting-time function h_e; otherwise [T_e] = ∅. Let Φ_{T} be the system of [A, §6]. By [A], Φ_T is solvable in R iff T has a path. By [W, Theorem 1(b)], a solution of Φ_T is computable from any path α, uniformly: there is one Turing functional Γ, independent of T, mapping (index of T, α) to names of all witnesses. Since h_e is computed by a program of length C + O(log e) that runs φ_e, the names of the witnesses are computed by total programs of length ≤ s(e) := C′ + O(log(e + 2)). Hence e ∈ Tot ⇔ (Φ_{T_e}, s(e)) ∈ BD-C, and if φ_e is not total, Φ_{T_e} has no entire solution at all. ∎

## 6. Self-check

1. *Soundness is inherited, not re-proved.* All lower bounds use the soundness halves of [G] and [A], which hold for arbitrary entire witnesses. Only the completeness halves are re-done, and only for Theorem 2 / 3(a), where the gluing factor was changed. The identities of [G, §2] use the values of the unknowns on the integer lines and the divisibility relations; replacing (z₂/n)³ by e^{−(z₂−n)²} keeps both (value 1 at z₂ = n, entire, no zeros needed).
2. *Four squares.* The data on line n are polynomially bounded in |n|, and only |n| = O(k) lines are needed at precision index k, so brute force is polynomial in k. No randomness, no GRH.
3. *Clocked output.* In BD-P the output after the clock is read as a polynomial whatever it is; the Π⁰₁ condition then checks (∗) and the equations. So no promise about the machine is needed, and the upper bound is honest.
4. *Theorem 3(b) and the description length of Γ.* The functional of [W, Theorem 1(b)] is fixed; composing it with the program for h_e adds a constant to the length. The witnesses of [A] include searches (least DPRM witnesses, four-square paddings) that terminate because the path is a genuine path; for total φ_e this holds.
5. *Weakest step.* Lemma 3.2 and the polynomial-time evaluation of the division and point-ideal quotients in 3.3 (quadrature error bounds written briefly). Theorem 3(b) relies on the uniformity statement of [W, Theorem 1(b)], cited.

## 7. Open

1. Is H10(R_P) restricted to systems over Z[z₁] (one variable, language {z}) still Σ⁰₂-hard? (For growth rings in one variable [G] leaves the level open.)
2. Bounded description in the exponential-type rung: given Φ and a type bound σ in unary, is solvability with witnesses of type ≤ σ and constant ≤ 2^s Π⁰₁-complete? (The upper bound Π⁰₁ follows from [G, Theorem 1]; the hardness needs the data on line n to be bounded by e^{σ|n|}, which the counter-machine construction satisfies, so this is likely and was not written out.)
3. Counting versions: for the bounded-size rung, the number of witness components (finite for zero-dimensional coefficient varieties) is #P-hard by the Nullstellensatz reduction; its exact class is not determined here.
