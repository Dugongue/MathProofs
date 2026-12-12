# Two-left-unknown bilinear systems are decidable over every ring of S-integers when the unit-orbit targets are torsion-free: proofs

Status: written proof, not independently audited. PARTIAL for class groups of order ≥ 3: the torsion-entangled sub-branch with two or more primes is not decided.

## 0. Setting, inputs, notation

We continue [C2] = TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersOfClassNumberAtMostTwo, [KO] = TheUnitOrbitBranchOfTwoLeftUnknownBilinearSystemsHasAKummerObstructionBeyondTheNormClassTest and [U] = TwoLeftUnknownBilinearSystemsOverEveryRingOfSIntegersAreDecidableOffTheUnitOrbitBranch, and use their notation. R = O_{K,S}, h = |Cl(R)|, H = H_R the class field of R.

An instance of the unit-orbit branch (UO) ([U] §4, [KO] §0) consists of: a coset z_jΓ₀ with Γ₀ ⊆ K^× finitely generated of positive rank, consisting of (Σ₁′ ∪ S)-units, with fixed capped types; a binary form G₂ and the dehomogenised g(z) = G₂(x(z)) on the coset, with roots θ_1, …, θ_m (in extensions K′_i = K(θ_i)); and a target class t. (UO) asks for z in the coset, outside a computable finite set, and an integral ideal 𝔟 | 𝔅′(P(z)) with [𝔟] = t.

**Inputs.**
- (ERH) Riemann hypothesis for all Dedekind zeta functions: Alpöge et al. (Dec 2026, confirmed), statement 1.
- (Le) Lenstra, Invent. Math. 42 (1977), (2.5) and (4.6), exactly as recorded in [C2] §0: for K′, a finite Galois F/K′, a conjugation-stable C ⊆ Gal(F/K′), W ⊆ K′^× finitely generated of positive rank and k ≥ 1, the set M(K′, F, C, W, k) of primes 𝔮 with (𝔮, F/K′) ⊆ C, W ⊆ O_𝔮^× and index [k_𝔮^× : W mod 𝔮] dividing k is infinite of positive density (under ERH) as soon as some σ ∈ Gal(F(ζ_h)/K′) has σ|_F ∈ C and σ|_{L_l} ≠ id for every prime l with L_l ⊆ F(ζ_h). Here q(l) is the least power of l not dividing k, L_l = K′(ζ_{q(l)}, W^{1/q(l)}), and h is the product of the l with W ⊆ K′^{× q(l)}.
- (OI) Open image for Kummer theory of 𝔾_m (Bashmakov; Ribet 1979; explicit and computable form: Perucca–Sgobba–Tronto). For W ⊆ K′^× free abelian of rank ρ ≥ 1 and a prime l, put Φ_W = K′(ζ_{l^∞}, W^{1/l^∞}) and Φ_W(E) = K′(ζ_{l^E}, W^{1/l^E}). Then Gal(Φ_W/K′) embeds in Hom(W, ℤ_l(1)) ⋊ ℤ_l^× as an open subgroup, and one can compute c = c_l(W) ≥ 1 (c ≥ 2 if l = 2) such that it contains
  G(l^c) := { (v, u) : v ∈ l^c·Hom(W, ℤ_l(1)), u ∈ 1 + l^cℤ_l }.
  For E ≥ c, Gal(Φ_W/Φ_W(E)) = G(l^E).

**The set P.** Fix a non-torsion γ* ∈ Γ₀ and B₀ as in [C2] §2, computed for every K′_i. Let P be the smallest set of rational primes that contains: every l ≤ B₀; the residue characteristics of the primes in S ∪ Σ₁, of the primes dividing 2, disc(g), the generators of Γ₀ and the elements a_{i} below, and of the primes ramified in H K′_i / K; the primes dividing disc(K′_i/ℚ) for all i; and that is closed under l ↦ prime divisors of l − 1. P is finite and computable. Every conclusion of [C2] Lemma 2.1 holds for l ∉ P.

**The exceptional set.** 𝔈₀ is the finite set of primes q ∉ S ∪ Σ₁′ of K lying above P. Put 𝔈 = 𝔈₀ ∪ Σ₁′ ∪ S.

## 1. Step 0: the exceptional primes, shortening, and the joint problem

**Lemma 1.1 (exceptional part).** For q ∈ 𝔈₀ and 0 ≤ m ≤ h − 1, the set of γ ∈ Γ₀ with β_q(P(z_jγ)) ≥ m is a computable finite union of cosets of the kernel Γ₀(q^N) of Γ₀ → (R/q^N)^× for a computable N.

*Proof.* Γ₀ consists of q-units, and v_q(G₂(x(z))) − m·v_q(𝔵) ≥ m is decided by z modulo a bounded power of q (Hensel; the bound depends only on v_q(disc g) and m). ∎

So, after a finite case split, the 𝔈₀-part of 𝔟 is a fixed ideal 𝔟₀ = ∏_{q∈𝔈₀} q^{m_q}, the coset is replaced by a coset of a finite-index subgroup of Γ₀ (again of positive rank, again written z_jΓ₀), and the target becomes t′ = t − [𝔟₀]. Exponents beyond h − 1 never matter, because m[q] depends on m only modulo the order of [q].

For q ∉ 𝔈 we have q | g(z) iff z ≡ θ_i mod 𝔮 for a prime 𝔮 of K′_i of residue degree 1 over q (Hensel; disc g is a unit at q). Two different roots cannot meet the same q. Put a_i = z_j^{-1}θ_i ∈ K′_i^×.

**Lemma 1.2 (shortening).** If an integral 𝔟 prime to 𝔈 with [𝔟] = t′ ≠ 0 divides 𝔅′(P(z)), then there are s ≤ h − 1 primes q_1, …, q_s (repetitions allowed), each dividing 𝔅′(P(z)), with Σ[q_i] = t′.

*Proof.* Write 𝔟 as a list of primes with multiplicity. If its length is ≥ h, two partial sums of classes coincide and the block between them sums to 0; delete it. Repeat. ∎

**The joint problem.** For s ≥ 1, classes c_1, …, c_s with Σc_i = t′ and root indices r(1), …, r(s), JFTA asks: is there γ ∈ Γ₀ and primes 𝔮_i of K′_{r(i)}, of residue degree 1 over q_i = 𝔮_i ∩ K, q_i ∉ 𝔈, with [q_i] = c_i and γ ≡ a_{r(i)} mod 𝔮_i for all i? The *distinct* version requires q_1, …, q_s pairwise distinct.

**Lemma 1.3.** (UO) on the coset with target t holds iff, for one of the finitely many choices of Lemma 1.1, either t′ = 0, or the distinct version of JFTA holds for some s ≤ h − 1 and some data. Moreover, if the version with repetitions holds, (UO) holds as soon as the distinct version holds for the same data (proved in Theorem 4.1).

*Proof.* (⇐) For a distinct JFTA witness, z = z_jγ makes each q_i divide 𝔅′(P(z)), so 𝔟 = 𝔟₀q_1⋯q_s works. The witnesses γ form a coset of the kernel of Γ₀ → ∏_i (R/q_i)^×, a subgroup of finite index, hence infinite, so z can avoid the finite exceptional set of [U] Lemma 1.1. (⇒) Lemma 1.2 gives a JFTA witness with repetitions, of length ≤ h − 1. ∎

## 2. Torsion splitting and the hypothesis (TF)

Write Γ₀ = μ_Γ × Γ_f with Γ_f free (computable complement). For each ζ ∈ μ_Γ, the condition γ = ζγ_f ≡ a_i mod 𝔮_i reads γ_f ≡ b_i := a_iζ^{-1}. Put W_i^{ζ} = ⟨Γ_f, b_i⟩ ⊆ K′_i^×.

**(TF) for (data, ζ):** each W_{r(i)}^{ζ} is torsion-free (hence free of rank rk Γ_f or rk Γ_f + 1).

(TF) holds for every ζ when every a_i is multiplicatively independent of Γ₀ modulo torsion (no a_i^m ∈ μ·Γ₀ with m ≥ 1). It fails exactly when a relation a_i^m = ξγ′ with ξ a root of unity forces a nontrivial root of unity into W_i^ζ; this is decidable. Example 3.1 of [KO] (a = −1) is the basic torsion-entangled case.

## 3. Level data and the joint P-condition

Let 𝔮 be a prime of K′ = K′_i of residue degree 1 over q ∉ 𝔈, and l ∈ P. Put ν = ν_l(𝔮) = v_l(Nq − 1). Let σ = Frob_𝔮 in Gal(Ω/K′) for any finite Galois Ω ⊇ K′(ζ_{l^{ν+1}}, W^{1/l^ν}) unramified at 𝔮. σ fixes μ_{l^ν} and moves ζ_{l^{ν+1}}. The Kummer character

  κ_σ: W → μ_{l^ν},  κ_σ(x) = σ(x^{1/l^ν}) / x^{1/l^ν},

is a homomorphism independent of the choice of roots. Reducing mod a prime above 𝔮, κ_σ(x) ≡ x^{(Nq−1)/l^ν}, i.e. κ_σ(x) is the l-component of x mod 𝔮 in the cyclic group k_q^× (Frob(y) ≡ y^{Nq}). Replacing σ by a conjugate τστ^{-1} replaces κ_σ by κ_σ^{u} with u = χ_cyc(τ) a unit; this does not change any kernel.

Call σ *of exact level ν at l* if it fixes ζ_{l^ν} and moves ζ_{l^{ν+1}}.

**(JP_l).** For data σ_1, …, σ_s (σ_i acting on fields over K′_{r(i)} with exact levels ν_{i,l}), JP_l says: there is γ_f ∈ Γ_f with κ_{σ_i}(b_{r(i)}γ_f^{-1}) = 1 for all i. It is a finite check (only γ_f mod Γ_f^{l^{max ν}} matters).

**Lemma 3.1 (CRT).** Let q_1, …, q_s be primes (repetitions allowed) outside 𝔈 with chosen 𝔮_i. A γ_f ∈ Γ_f with γ_f ≡ b_{r(i)} mod 𝔮_i for all i exists iff for every rational prime l the l-components satisfy: (b_{r(i)})_i lies in the image of Γ_f in ∏_i (k_{q_i}^×)_l. For l ∈ P this is JP_l for the Frobenius elements. For l ∉ P it holds automatically if at most one distinct q_i has l | Nq_i − 1 and the index of Γ_f mod q_i is prime to l.

*Proof.* The image of Γ_f in the finite abelian group G = ∏_{distinct q}k_q^× is the direct sum of its l-primary parts, which are its projections to the G_l. For l ∉ P under the stated hypothesis, G_l is (k_q^×)_l for a single q onto which Γ_f surjects. ∎

## 4. Realisation (ERH) and level reduction

For each i and level vector ν_i = (ν_{i,l})_{l∈P} put

  Ω_i(ν_i) = H K′_i · ∏_{l∈P} K′_i(ζ_{l^{ν_{i,l}+1}}, W_i^{1/l^{ν_{i,l}+1}}),  W_i = W^ζ_{r(i)}.

A *configuration* is a tuple (σ_i ∈ Gal(Ω_i(ν_i)/K′_i))_{i≤s} with σ_i|_H = c_i, σ_i of exact level ν_{i,l} at every l ∈ P, and JP_l for every l ∈ P.

**Proposition 4.1 (realisation).** Assume (ERH). If a configuration exists, the distinct version of JFTA holds (for the given ζ, data and classes).

*Proof.* Choose 𝔮_1, …, 𝔮_s in turn. Suppose 𝔮_1, …, 𝔮_{i−1} are chosen. Let A_i be the closure, under l ↦ prime divisors of l − 1 outside P, of the set of primes l ∉ P dividing some Nq_j − 1, j < i. A_i is finite and disjoint from P. Let e_l (l ∈ P) be the l-exponent of the index of Γ_f determined by σ_i: κ_{σ_i}(Γ_f) = μ_{l^{ν−e_l}} with ν = ν_{i,l}. Put k = ∏_{l∈P} l^{e_l}, F = Ω_i(ν_i)·∏_{l∈A_i}K′_i(ζ_l), and apply (Le) to (K′_i, F, C, Γ_f, k), where C is the conjugacy class of σ′ = (σ_i, nontrivial on every K′_i(ζ_l), l ∈ A_i).

*σ′ exists.* For l ∈ A_i, l ∉ P, so l ∤ disc(K′_i) and l is odd. Hence K′_i(ζ_l)/K′_i is totally ramified of degree l − 1 above l, while Ω_i(ν_i) and the K′_i(ζ_{l′}), l′ ≠ l, are unramified above l (their ramification lies above P ∪ {l′}). So Gal(F/K′_i) = Gal(Ω_i/K′_i) × ∏_{l∈A_i}(ℤ/l)^×.

*Lenstra's condition.* h is P-supported ([C2] Lemma 2.1(a), valid for l ∉ P), so ζ_h ∈ Ω_i and F(ζ_h) = F. (i) l ∈ P: q(l) = l^{e_l+1} and L_l ⊆ Ω_i. If e_l < ν and σ_i fixed Γ_f^{1/l^{e_l+1}}, then raising κ to the power l^{ν−e_l−1} gives κ_{σ_i}(Γ_f) ⊆ μ_{l^{ν−e_l−1}}, a contradiction; if e_l = ν, σ_i moves ζ_{l^{ν+1}} ∈ L_l. (ii) l ∉ P with L_l ⊆ F: then K′_i(ζ_l) ⊆ F is ramified above l, so l ∈ A_i, and σ′ moves ζ_l.

So by (Le) and (ERH) there are infinitely many 𝔮 with Frobenius class C and index dividing k. Take 𝔮_i among them of absolute residue degree 1, with q_i ∉ 𝔈 distinct from q_1, …, q_{i−1}. Its Frobenius on Ω_i(ν_i) is conjugate to σ_i, so it has class c_i, exact levels ν_{i,l}, and Kummer characters κ_{σ_i}^{u_i}. Also Nq_i − 1 is prime to every l ∈ A_i, and the index of Γ_f mod q_i is P-supported.

After all s steps: for l ∉ P, if l | Nq_i − 1 and l | Nq_j − 1 with j > i, then l ∈ A_j, contradicting the choice of q_j. So Lemma 3.1 applies at every l ∉ P; at l ∈ P, JP_l holds for the κ_{σ_i}^{u_i}, since kernels are unchanged. Lemma 3.1 gives γ_f, and γ = ζγ_f is a distinct JFTA witness. ∎

**Proposition 4.2 (level reduction).** Assume (TF). For l ∈ P put β_l = v_l(h) + Σ_{l′∈P∖{l}} v_l(l′ − 1) + max_i v_l([K′_i:K]·[H K′_i:K′_i]) and E_l = max_i c_l(W_i) + β_l. If a JFTA witness with repetitions exists, a configuration exists with ν_{i,l} ≤ E_l for all i, l.

*Proof.* Let (γ, 𝔮_1, …, 𝔮_s) be a witness. The 𝔮_i are unramified in the Ω_i(ν_i) at their own levels ν_{i,l} = v_l(Nq_i − 1), because q_i ∉ 𝔈. Their Frobenius elements σ_i form a configuration: class c_i, exact levels, and JP_l with γ_f = ζ^{-1}γ (Lemma 3.1, ⇒ direction). A repeated prime gives a repeated equation.

Now fix (i, l) with ν = ν_{i,l} > E := E_l. Write W = W_i, Φ = Φ_W and Φ(E) = Φ_W(E) over K′ = K′_i, and let N₀ be the compositum of H K′ and the factors of Ω_i(ν_i) at the primes l′ ∈ P ∖ {l}. Then v_l([N₀:K′]) ≤ β_l, as in [C2] Lemma 3.1: [K′(ζ_{l′^m}):K′] divides l′^{m−1}(l′ − 1), the Kummer degrees are powers of l′, and [HK′:K′] divides h.

*Claim: ζ_{l^{E+1}} ∉ Φ(E)·N₀.* By (OI) and (TF), Gal(Φ/K′) ⊇ G(l^c) with c = c_l(W). The image of the pro-l group G(l^c) in Gal((Φ∩N₀)/K′) has order dividing l^{β_l}, so it is killed by l^{β_l}-th powers. Now (v, u)^l = (v(1 + u + ⋯ + u^{l−1}), u^l), and for u ∈ 1 + l^cℤ_l one has 1 + u + ⋯ + u^{l−1} ∈ lℤ_l^× and u ↦ u^l maps 1 + l^cℤ_l onto 1 + l^{c+1}ℤ_l. So the l-th powers of G(l^c) are exactly G(l^{c+1}), and the l^{β_l}-th powers are G(l^{c+β_l}). Hence G(l^E) ⊆ Gal(Φ/Φ∩N₀), i.e. Φ ∩ N₀ ⊆ Φ(E). By Dedekind's modular law in Gal(ΦN₀/K′), Φ ∩ Φ(E)N₀ = Φ(E)(Φ ∩ N₀) = Φ(E). The element (0, 1 + l^E) ∈ G(l^E) = Gal(Φ/Φ(E)) moves ζ_{l^{E+1}} ∈ Φ. So ζ_{l^{E+1}} ∉ Φ(E), hence ∉ Φ(E)N₀.

Choose ρ in the Galois group of a large compositum Ω̃ ⊇ Ω_i(ν_i)·Φ(E+1) over Φ(E)N₀ with ρ(ζ_{l^{E+1}}) ≠ ζ_{l^{E+1}}, and put σ_i′ = σ_iρ. Then:
- σ_i′ = σ_i on N₀: same class c_i and same data at l′ ≠ l.
- σ_i′ fixes ζ_{l^E} and moves ζ_{l^{E+1}} (σ_i fixes it, since ν ≥ E + 1): exact level E at l.
- For x ∈ W, σ_i′(x^{1/l^E}) = σ_i(x^{1/l^E}) = κ_{σ_i}(x)^{l^{ν−E}}·x^{1/l^E}. So the new character is κ_{σ_i} followed by μ_{l^ν} → μ_{l^E}, y ↦ y^{l^{ν−E}}. Its kernel contains the old kernel, so JP_l still holds with the same γ_f. The other σ_j are unchanged.

Restrict σ_i′ to Ω_i with ν_{i,l} replaced by E. Repeating over all (i, l) gives the required configuration. ∎

(TF) is used only in the Claim: if W contained a root of unity ξ of order l^j, then ζ_{l^{E+j}} ∈ Φ(E), and the torsion Kummer symbol at the new level would be forced to be nontrivial, so the old γ_f need not solve the new system.

## 5. The decision procedure

**Theorem 5.1.** Assume (ERH) (Alpöge statement 1, confirmed). Fix R = O_{K,S} with any class group and an instance of (UO). For the case data (Lemma 1.1 choice, s ≤ h − 1, classes, roots, ζ ∈ μ_Γ) satisfying (TF), JFTA (distinct or with repetitions; they are equivalent) is decidable uniformly: it holds iff a configuration with ν_{i,l} ≤ E_l exists.

*Proof.* Distinct ⇒ with repetitions is trivial. With repetitions ⇒ bounded configuration: Proposition 4.2. Configuration ⇒ distinct: Proposition 4.1. Bounded configurations range over finitely many elements of the computable finite Galois groups Gal(Ω_i(ν_i)/K′_i) with ν_{i,l} ≤ E_l; class, level and JP_l are finite checks. ∎

**Corollary 5.2.** For every ring of S-integers R of every number field, BLIN_2(R) is decidable on every instance whose unit-orbit data satisfy (TF) for every ζ ∈ μ_Γ. In particular this holds when every root target a_i = z_j^{-1}θ_i is multiplicatively independent of Γ₀ modulo roots of unity. That condition is automatic for a root θ_i none of whose positive powers lies in K^×·μ(K′_i) (since a_i^m ∈ μΓ₀ ⊆ μK^× would force θ_i^m ∈ μK^×); for example, a root of an irreducible factor of G₂ of degree ≥ 2 whose roots are not, up to roots of unity, radicals over K.

*Proof.* By Lemma 1.3 and Theorem 5.1, (UO) is a finite disjunction of decidable JFTA instances. All other branches are decidable by [U]. ∎

**Corollary 5.3 (what is decided in the torsion-entangled case).** If (TF) fails for some case data, then:
- with s = 1 the case is decided by [C2] Theorem 4.1 (FTA with torsion a), for every class group;
- if |Cl(R)| ≤ 2 then s ≤ 1, and [C2] Corollary 4.2 decides everything.
So the only undecided part of BLIN_2 over any ring of S-integers is: |Cl(R)| ≥ 3, s ≥ 2 primes, and some target torsion-entangled with Γ₀.

## 6. What is not proved

- The torsion-entangled sub-branch with s ≥ 2. The level reduction changes torsion Kummer symbols; a correct reduction would have to move the torsion component ζ ∈ μ_Γ along with the level, and we did not find a bound.
- NP membership: Lenstra's theorem gives infinitude, not a least witness.
- The ERH input is essential in the realisation step.

## References

[C2], [KO], [U], TwoLeftUnknownBilinearSystemsAreDecidableOverEveryPrincipalRingOfSIntegers. L. Alpöge et al. (Dec 2026, confirmed), statement 1. M. Bhargava, A. Burungale, arXiv 2612.08971. H. W. Lenstra Jr., Invent. Math. 42 (1977) 201–224. M. Bashmakov; K. Ribet, Kummer theory on extensions of abelian varieties by tori, Duke Math. J. 46 (1979); A. Perucca, P. Sgobba, S. Tronto (explicit Kummer theory for the multiplicative group of a number field). E. Dobrowolski; P. Voutier.
