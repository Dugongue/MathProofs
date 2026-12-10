# Proofs

E_c(z) = exp(cz), c ∈ ℂ^×. L_c: ℂ^n × (ℂ^×)^n → itself, (z, w) ↦ (cz, w). L_c is a ℂ-linear automorphism and maps the graph Γ_c = {(z, E_c(z))} onto Γ_1 = {(z, e^z)}.

## Theorem A

If e^c = α is algebraic, take n = 1 and z = 1. Then 1 is ℚ-linearly independent and trdeg ℚ(1, α) = 0 < 1, so SC_c fails.

Now assume SC and let z be ℚ-linearly independent. Then cz is ℚ-linearly independent, so trdeg ℚ(cz, e^{cz}) ≥ n. Since ℚ(z, e^{cz}, c) ⊇ ℚ(cz, e^{cz}), we get trdeg ℚ(z, e^{cz}) ≥ n − 1, and ≥ n if c is algebraic.

*Honesty check.* Nothing new is claimed about any specific number. The counterexamples are trivial, and they are the point: the statement SC_c is not stable under the twist.

## Theorem B

(1) **Ax's theorem.** Ax: if f_1, …, f_n ∈ ℂ[[t_1, …, t_m]] have no ℚ-linear combination in ℂ, then trdeg_ℂ ℂ(f, e^f) ≥ n + rank(∂f_i/∂t_j). Applied to cf the hypothesis is unchanged, since Σ q_i c f_i ∈ ℂ ⇔ Σ q_i f_i ∈ ℂ. ℂ(cf, e^{cf}) = ℂ(f, E_c(f)) and rank(∂(cf)) = rank(∂f). So the functional statement for E_c is literally Ax's theorem.

(2) **Ax–Schanuel.** For W ⊂ ℂ^n × (ℂ^×)^n algebraic and U a component of W ∩ Γ_c, L_c(U) is a component of L_c(W) ∩ Γ_1 of the same dimension, and L_c(W) is algebraic of the same dimension. The weakly special subvarieties {Mz = b, w^M = β} (M an integer matrix) are mapped to {Mz = cb, w^M = β}, which are again weakly special. So the dimension inequality and its exceptional set correspond exactly.

(3) **EAC.** EAC for an exponential E: every irreducible V ⊂ ℂ^n × (ℂ^×)^n that is free and rotund has a point (z, E(z)). Rotundity requires dim (M·V) ≥ rank M for integer matrices M acting by (z, w) ↦ (Mz, w^M). Freeness forbids V lying in a set Mz = b or w^M = β with M ≠ 0. L_c commutes with the M-action up to replacing b by cb, preserves dimensions, and preserves irreducibility. Moreover (z, E_c(z)) ∈ V ⇔ L_c(z, E_c(z)) = (cz, e^{cz}) ∈ L_c(V). So EAC for E_c ⇔ EAC for exp.

(4) **Interdefinability.** ℂ_exp defines E_c with the parameter c, and (ℂ, E_c) defines exp with the parameter c, since exp(z) = E_c(z/c). Hence the two structures have the same definable sets with parameters. Every property depending only on these is shared, including quasiminimality (every definable subset of ℂ countable or co-countable), stability-theoretic properties, the definability of ℤ, and the Turing degree of the theory with parameters.

(5) **Real c.** In (ℝ, E_c) the number c = E_c′(0) is ∅-definable: the derivative is defined by an ε–δ formula in any expansion of an ordered field. Since exp(x) = E_c(x/c), the structures (ℝ, E_c) and ℝ_exp are interdefinable over ∅. There are recursive translations of formulas in both directions, so Th(ℝ, E_c) ≡_T Th(ℝ_exp). O-minimality and model completeness transfer, and so do Khovanskii's bounds on the number of connected components of the zero set of an exponential-polynomial system, since such a system for E_c is one for exp after the linear substitution x ↦ cx.

(6) **Ignition.** ker E_c = (2πi/c)ℤ is ∅-definable in (ℂ, E_c), infinite and finitely generated as an additive group. Theorem A of the DiscreteTrapLaw (86ecd8f) applies to every c, so all twists ignite. Every (ℝ, E_c) is o-minimal and so does not ignite. Ignition status is thus constant on the twist family.

## Corollary B′

Let 𝒫 be a conjunction of properties among (1)–(6) and Zilber–Pink for tori (a statement about subvarieties of 𝔾_m^n, independent of the exponential). Suppose "𝒫(E) ⇒ SC_E" held for every exponential E = E_c. 𝒫(exp) ⇔ 𝒫(E_{log 3}) by Theorem B. If 𝒫(exp) holds, then SC_{log 3} holds, contradicting Theorem A. If 𝒫(exp) fails, the principle says nothing about exp. So no such uniform principle can prove SC.

For o-minimality the statement is unconditional, because (ℝ, 3^x) is o-minimal and real SC_{log 3} fails at x = 1. For decidability, if Th(ℝ_exp) is decidable, then Th(ℝ, 3^x) is decidable while real SC_{log 3} fails. By Macintyre–Wilkie, real SC implies that Th(ℝ_exp) is decidable. So the principle "decidable ⇒ real SC" is refuted under real SC, and cannot be proved without refuting decidability of ℝ_exp.

The positive content: a proof of SC must use an input that distinguishes exp from E_{log 3}. The known one is arithmetic: d/dz maps ℚ̄[z, e^z] to itself, as Schneider–Lang and Baker's auxiliary functions require. For E_c with c transcendental, d/dz E_c = c E_c, and the ring is not stable over ℚ̄.

## Theorem C

*Definition of ℚ.* Suppose E_c(y) = 1 and y ≠ 0. Then y = (2πi/c)k with k ∈ ℤ ∖ {0}. E_c(xy) = 1 ⇔ c·x·(2πi/c)k ∈ 2πiℤ ⇔ xk ∈ ℤ, which forces x ∈ ℚ. Conversely, for x = p/k take y = 2πik/c. So x ∈ ℚ ⇔ ∃y ∃t (E_c(y) = 1 ∧ yt = 1 ∧ E_c(xy) = 1). This is an existential formula without parameters.

*Reduction.* A polynomial P ∈ ℤ[x_1, …, x_m] has a zero in ℚ^m iff (ℂ, E_c) ⊨ ∃x ∃y ∃t (⋀_j [E_c(y_j) = 1 ∧ y_j t_j = 1 ∧ E_c(x_j y_j) = 1] ∧ P(x) = 0). So H10(ℚ) ≤_m ∃Th(ℂ, E_c). Bhargava–Burungale (arXiv 2611.16130) show that ℤ is Diophantine over ℚ, so H10(ℤ) ≤_m H10(ℚ), and H10(ℤ) is Σ⁰₁-complete (Matiyasevich). Hence ∃Th(ℂ, E_c) is Σ⁰₁-hard. (Priority: for ℂ_exp this hardness is due to Laczkovich (2003), see Kirby, arXiv 1407.1068, by a direct existential definition of ℤ; the route through ℚ is an alternative.)

*Upper bound.* Replace each inequation s ≠ 0 by ∃u (su = 1). An existential sentence then asserts that the common zero set Z of finitely many computable entire functions on ℂ^N is nonempty. This holds iff ∃R ∈ ℕ with Z ∩ B̄_R ≠ ∅, and nonemptiness of the compact effectively closed set Z ∩ B̄_R is Π⁰₁. So ∃Th is Σ⁰₂.

*Relation to SC.* The decision problem "does (z, e^z) ∈ V, with extra polynomial unknowns, have a solution" is undecidable whatever the truth of SC, and equally so for every twist. So no decision procedure for exponential-algebraic solvability over ℂ exists that could be used to settle SC.

*Honesty check.* Theorem C is a logical statement about solvability. It asserts no transcendence or independence of any number.
