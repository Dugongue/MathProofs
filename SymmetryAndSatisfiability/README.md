# What symmetry and multiplicities can see of satisfiability

> **Status.** Informal written proofs, self-checked, for review. Not formalized. The novelty search was light.

Three answers.

1. **The symmetry of the right SAT polynomial is exactly a linear-programming-plus-integer-affine relaxation.** The uniform-width master polynomial E is VNP-complete, polystable, and characterised by its symmetries. A formula φ gives a point y^φ, and φ gives a numerical semigroup R(φ): φ is satisfiable iff 1 ∈ R; the symmetry group of E accepts y^φ iff gcd R = 1 (the BLP+AIP algorithm at level k); y^φ is semistable iff R ≠ {0} (the Sherali–Adams-type LP).
2. **Modulo p.** The stabiliser statement survives in every characteristic. Over F_q, the rational points of the stabiliser characterise E iff (q−1) does not divide deg E. Refutations by p-torsion disappear in characteristic p.
3. **No-go for multiplicities.** Sums of only M+1 powers of linear forms in M variables (or tensors of rank n+1 in format n×n×n) already attain the largest multiplicity that any orbit closure can have, in an explicit cone around the rectangular weights. There, no multiplicity obstruction can prove anything.

Notation: K is an algebraically closed field unless said otherwise.

## 1. The master polynomial

Let 2 ≤ k < N and N ≥ 4. Take a variable y_{S,a} for each k-set S ⊂ [N] and each a ∈ {0,1}^S, and put

E = E_{N,k} = Σ_{b∈{0,1}^N} m_b,  m_b = ∏_{|S|=k} y_{S,b|S}.

The degree is D = C(N,k), the number of variables M = 2^k·D, and the 2^N monomials are distinct. For a CNF φ of width ≤ k let y^φ_{S,a} = 0 if a falsifies a clause of φ contained in S, and 1 otherwise. Then E(y^φ) = #φ.

**Proposition 1.1 (PROVED).** For fixed k ≥ 3 the family E_{N,k} is VNP-complete over every field under projections.

*Proof.* It is a Boolean sum of a product of small polynomials, so in VNP. Choose distinct k-sets S_i ∋ i (cyclic intervals). Set y_{S,a} = y^φ_{S,a}, except that when S = S_i, a_i = 1 and the pattern is allowed, set it to z_i. The result is Σ_{b⊨φ} ∏_{b_i=1} z_i. Parsimonious 3-CNFs for "the selected edges form one directed Hamiltonian cycle" (one assignment per cycle) give the Hamiltonian cycle polynomial, VNP-complete over every field. ∎

**Lattice lemma 1.2.** Let L ⊂ Z^M be the lattice spanned by the exponent vectors m_b. Then L is the set of all *consistent* integer vectors e: for T ⊂ S∩S' the marginals of e_{S,·} and e_{S',·} on T agree (T = ∅: all S have the same total, the *mass*). In particular L is saturated, of rank Σ_{j≤k} C(N,j).

*Proof.* A consistent e is determined by μ_T = the mass of the patterns equal to 1 on T, |T| ≤ k (inclusion–exclusion), and the μ_T are integers. For m_b, μ_T = [T ⊂ supp b]. The b of weight ≤ k give a unitriangular matrix, hence a Z-basis of all possible μ. Consistency is a set of linear equations, so L is saturated. ∎

Let T_0 be the diagonal torus {t : ∏_S t_{S,b|S} = 1 for all b}. Its character group is Z^M/L, so it is connected, of dimension 2^k C(N,k) − Σ_{j≤k}C(N,j). Since (1,…,1) ∈ L, T_0 ⊂ SL_M. Let B_N = Z_2 ≀ S_N, acting by automorphisms of the cube.

**Theorem 1.3 (PROVED; every characteristic).** Stab_{GL_M}(E) = T_0 ⋊ B_N, and the stabiliser is smooth.

*Proof.* *Lie algebra.* Let X = Σ x_{αβ} y_α ∂_β annihilate E. If b ≠ b', then m_b − m_{b'} has a +1 and a −1 at every S meeting {i : b_i ≠ b'_i}, hence at least C(N−1,k−1) ≥ N−1 ≥ 3 entries +1. A vector e_β − e_α − e_{β'} + e_{α'} has at most two. So the monomials m_b y_α/y_β (α ≠ β, y_β | m_b) are pairwise distinct and differ from all m_{b'}. Hence x_{αβ} = 0 for α ≠ β. The diagonal part satisfies Σ_{α∈m_b} x_α = 0 for all b. As L is saturated, these equations have the same rank in every characteristic, so the solution space is Lie T_0. Thus the stabiliser is smooth with identity component T_0.

*Components.* The stabiliser normalises T_0. The T_0-weights of the variables are distinct: e_α − e_β ∈ L⊗Q with α = (S,a), β = (S',a') forces S = S' (compare masses with another set), and then comparison with other k-sets containing S∖{i} (they exist, N > k) gives that a, a' agree off i for every i, so a = a' as k ≥ 2. So elements of the normaliser are monomial matrices. The permutation part permutes the 2^N monomials. Variables correspond to codimension-k subcubes (the b with y_{S,a} | m_b), and the number of these containing both b and b' is C(N−dist(b,b'),k), which takes the value C(N−1,k) only at distance 1. So the permutation is an automorphism of the cube graph, i.e. in B_N, and it determines the permutation of the variables. B_N fixes E. What remains is a diagonal matrix fixing E, i.e. in T_0. ∎

**Theorem 1.4 (PROVED).** (i) E is characterised by its symmetries: a form of degree D fixed by T_0 and by the sign changes Z_2^N ⊂ B_N is a multiple of E. (ii) E is polystable: its SL_M-orbit is closed. Both hold in every characteristic.

*Proof.* (i) T_0-invariant monomials have exponents in L ∩ N^M. Degree D means mass 1, so each S carries one pattern a_S. Consistency on singletons shows that all a_S are restrictions of one b. So only the m_b occur, and Z_2^N permutes them transitively. (ii) If not closed, Kempf's theorem (Cor. 4.5 of *Instability in invariant theory*, as used in Bürgisser–Ikenmeyer, Prop. "stab-crit-forms") gives a one-parameter subgroup commuting with the reductive group T_0 ⊂ SL_M ∩ Stab that drives E out of its orbit. The centraliser of T_0 is the diagonal torus (distinct weights). But Σ_b m_b is a multiple of (1,…,1), so 0 is in the relative interior of the weights of E under the diagonal torus of SL_M, and that torus orbit is closed. ∎

### The clause-switch polynomial F_N is not as good

Let F_N(q,z) = Σ_b ∏_{b_i=1} z_i ∏_c (1 − q_c v_c(b)), over all clauses c on ≤ 3 distinct variables, with v_c(b) = 1 iff b falsifies c. Put u_{S,a} = 1 − q_c for the clause c on S falsified exactly by a. Then F_N = Σ_b ∏_{b_i=1} z_i ∏_{1≤|S|≤3} u_{S,b|S}.

**Theorem 1.5 (PROVED; N ≥ 3, every characteristic).** In the affine group of all variables, Stab(F_N) = T ⋊ (Z_2 ≀ S_N), where T is a torus of dimension 2N − 1 + 3C(N,2) + 7C(N,3) (diagonal in the coordinates u, z). S_N permutes the Boolean variables, and the i-th Z_2 is the hidden swap z_i ↔ 1 − q_{¬x_i}. F_N is **not** characterised by its symmetries: the invariant polynomials of degree ≤ deg F_N form a space of dimension N+2, spanned by 1 and the parts F_N^{(j)} = Σ_{|b|=j}. F_N lies in the null cone of SL(u,z). So does its usual homogenisation H_N = Σ_b ∏ Z_{i,b_i} ∏_c (Q_{c,0} + (1−v_c(b)) Q_{c,1}) under SL of its variables.

*Proof.* The exponent lattice consists of the vectors with consistent u and z_i = u_{i,1}. It is saturated of rank Σ_{j≤3}C(N,j), as in 1.2, and there are 3N + 4C(N,2) + 8C(N,3) variables. If b ≠ b' the exponents differ in at least 1 + (N−1) + C(N−1,2) ≥ 4 sets S. So the argument of 1.3, with the terms m_b/y_β of the translations added, shows that the Lie algebra of the affine stabiliser is diagonal. All T-weights of variables are distinct and nonzero, so 0 is the unique fixed point of T, elements of the stabiliser are linear and monomial. Permutations preserving the monomials permute the subcubes of codimension 1, where {b_i=1} occurs twice (z_i and u_{i,1}) and {b_i=0} once. So they come from S_N, times the swaps of the two variables attached to the same subcube. Invariant monomials of mass 1 are the m_b, with orbits given by |b|. Mass 2 has degree ≥ 2w > w+N, w = N + C(N,2) + C(N,3), and mass 0 gives constants. Null cone: by Farkas it suffices that no nonnegative combination of exponents is c(1,…,1), c > 0. For F_N the sets {i} would force mass 2c and the pairs mass 4c. For H_N put R_c = Q_{c,0}, P_c = Q_{c,0}+Q_{c,1}: each clause gives mass R_c + P_c = 2c, while the four R_c of a pair sum to the mass, 4c. ∎

So the mixture of clause widths and the one-sided weights are what destroys the two properties that permanent and determinant have. Uniform width k restores them.

## 2. The symmetry group of E is the BLP+AIP algorithm

Let φ have width ≤ k, and A = {(S,a) : y^φ_{S,a} = 1}. Define

R(φ) = { r ≥ 0 : there is a consistent vector e ∈ N^M of mass r supported on A }.

R(φ) is a numerical semigroup: the set of r such that some T_0-invariant form of degree rD is nonzero at y^φ. Let T_1 ⊃ T_0 be the torus of those t for which χ(t) := ∏_S t_{S,b|S} does not depend on b. So E(ty) = χ(t)E(y).

**Theorem 2.1 (PROVED).** Let g = gcd R(φ) (g = 0 if R = {0}).

1. φ is satisfiable iff 1 ∈ R(φ).
2. y^φ is T_0-semistable (0 ∉ closure of T_0 y^φ) iff R(φ) ≠ {0}, iff the k-set local-consistency LP (nonnegative rational pseudo-marginals on all k-sets, supported on patterns permitted by φ) is feasible. A destabilising one-parameter subgroup is exactly a Farkas certificate: integers f_{S,a} with Σ_S f_{S,b|S} = 0 for all b, and f > 0 on A.
3. If semistable, let y° be a point of the unique closed T_0-orbit in the closure of T_0 y^φ. Then χ(Stab_{T_1}(y°)) = μ_g(K). In characteristic 0 this is trivial iff g = 1, iff the LP-refined integer affine relaxation is feasible: there is a consistent **integer** vector of mass 1 supported on the patterns that are positive in some LP solution. That is the BLP+AIP algorithm of Brakensiek–Guruswami–Wrochna–Živný, run on k-sets.

Each failure is a proof that #φ = 0. In (2), E(y^φ) = E(λ(t)y^φ) → 0. In (3), E(y^φ) = E(y°) = χ(t)E(y°) with χ(t) ≠ 1.

*Proof.* (1) is the proof of 1.4(i). (2) For a torus, 0 is outside the orbit closure iff some nonconstant invariant monomial is nonzero at the point. Invariant monomials have exponents L ∩ N^M. The rest is LP duality. (3) The closed orbit is obtained by setting to 0 the coordinates outside A° = {α ∈ A : e_α > 0 for some consistent e ≥ 0 supported on A}, the standard description by the lineality face of the cone of weights. Let L_0 ⊂ L be the vectors of mass 0. The character group of T_1 is Z^M/L_0 and that of Stab_{T_1}(y°) is Q = Z^M/(L_0 + Z^{A°}). In Q, χ is the class of any m_b, and rχ = 0 iff r m_b ∈ L_0 + Z^{A°}, iff some consistent integer vector of mass r is supported on A°. Such r form gZ: if e is one, add a large multiple of an integral consistent vector, positive on all of A°, whose mass lies in R; the sum is in N^M, so r is a difference of elements of R; the converse is clear. So χ has order g in Q. As K* is divisible, its values on Hom(Q,K*) are μ_g(K). ∎

By Theorem 1.3 no linear symmetry of E is omitted: the only others are scalars, which lie in T_1, and the finitely many cube automorphisms. The latter add no refutation: take y° to be the indicator of A°. If tσy° = y° with t ∈ T_1 and σ ∈ B_N, then σy° is an indicator with the same support, so σy° = y° and t fixes y°. So *vanishing at y^φ for reasons of symmetry* is decided in polynomial time for fixed k, with both its strength and its limits known:

- **gcd R = 1 does not give satisfiability, unconditionally.** Lichter–Pago (arXiv 2407.09097, theorem statements read) exhibit a fixed 7-element template with unsatisfiable instances accepted by level-k BLP+AIP for every sublinear k. Coding elements by 3 bits and taking marginals of pseudo-marginals transfers them to width-O(1) CNFs.
- The distance between the symmetric test and SAT is the distance between gcd R = 1 and 1 ∈ R. In geometric terms: degree-rD T_0-invariants exist at y^φ for all large r, but not for r = 1.

**Example 2.2 (a refutation by a cube root of unity).** Let k = 3, N = 5, and let φ say that no three of the five bits are equal (10 not-all-equal constraints). It is unsatisfiable. For any b with j ones the number of constant triples is C(j,3) + C(5−j,3) ∈ {10, 4, 1}, always ≡ 1 mod 3. So t = ω (a primitive cube root of 1) on constant patterns and 1 on the others lies in T_1, fixes y^φ, and has χ(t) = ω. Mass 1 on each of the three weight-one patterns of each triple is consistent, so 3 ∈ R, and R ⊂ 3Z by the same count. The LP accepts and g = 3. This proof exists in characteristic ≠ 3 only.

## 3. Modulo p

**Theorem 3.1 (PROVED).** Let q be any prime power, 2 ≤ k < N, N ≥ 4. The F_q-rational points of Stab(E) are T_0(F_q) ⋊ B_N. They characterise E up to scalars among forms of degree D = C(N,k) over F_q **if and only if (q−1) ∤ C(N,k)**.

*Proof.* T_0 is a split torus with character group Z^M/L free, so a monomial y^e is T_0(F_q)-invariant iff e ∈ L + (q−1)Z^M, i.e. iff e is consistent modulo q−1. If (q−1) | D, then Σ_α y_α^D is invariant and not a multiple of E. Conversely let (q−1) ∤ D (so q ≥ 3), and let e ≥ 0 have degree D and be consistent mod q−1. The masses of the D sets S are all ≡ m, 0 ≤ m < q−1, so each is ≥ m and D ≥ mD: m ∈ {0,1}. If m = 0, then (q−1) | D, excluded. If m = 1, all masses are exactly 1, each S has one pattern, and the marginals are 0/1 vectors congruent modulo q−1 ≥ 2, hence equal. So e = m_b, and transitivity finishes. ∎

Over F_2 nothing is left: T_0(F_2) = 1 and the symmetry of E is the cube group alone. Over the algebraic closure everything in Section 1 survives. The genuine loss is torsion:

**Corollary 3.2 (PROVED).** In 2.1(3), in characteristic p the group χ(Stab(y°)) is μ_{g'} with g' the prime-to-p part of g: the points see the affine relaxation over Z[1/p]. Over F_q, if A = A°, the group Stab_{T_1(F_q)}(y^φ) has χ ≡ 1 iff there is a consistent vector over Z/(q−1), of mass 1 and supported on A: the affine relaxation over Z/(q−1). The semigroup R, parts 1 and 2, and the group *scheme* version of 3 do not depend on the characteristic.

*Proof.* The first statement is μ_g(K) in characteristic p. For the second, χ vanishes on Hom(Q, F_q^*) ≅ Hom(Q, Z/(q−1)) iff χ ∈ (q−1)Q. The rest is combinatorial. ∎

In Example 2.2 the refutation is invisible to rational points over F_q unless q ≡ 1 mod 3. Orbit closures add nothing over F_q: GL(F_q)-orbits are finite, hence closed. So the remaining content of "GCT mod p" is arithmetic of q−1.

## 4. Multiplicities: one summand more than the number of variables blinds them

Work over C. For a closed GL-stable cone X let mult_λ(X) be the multiplicity of the (dual of the) irreducible V_λ in C[X]. A *multiplicity obstruction* to t ∈ X is a λ with mult_λ(closure Gt) > mult_λ(X). Occurrence obstructions are the case mult_λ(X) = 0.

Let V = Sym^D C^M, G = GL_M, D ≥ 3, M ≥ 4. Let ℓ_1,…,ℓ_M be a basis of linear forms, ℓ_0 = −Σℓ_i, and s = Σ_{i=0}^M ρ_i ℓ_i^D with generic ρ_i.

**Lemma 4.1 (PROVED).** Stab_G(s) = μ_D (scalars), and SL_M·s is closed.

*Proof.* By Kruskal's theorem the expression of s as a sum of M+1 powers is unique. Group the D factors as 1+1+(D−2): the Kruskal ranks are M, M, and M if D = 3, M+1 if D ≥ 4 (M+1 points in general position impose independent conditions on forms of degree D−2 ≥ 2), and 3M ≥ 2(M+1)+2. So g ∈ Stab(s) maps ℓ_i to c_i ℓ_{π(i)}. The only linear relation among the ℓ_i makes all c_i equal to one c, and ρ_i c^D = ρ_{π(i)}; for generic ρ this forces π = 1, c^D = 1. At ρ = (1,…,1) the stabiliser is finite and contains S_{M+1} acting irreducibly on C^M, so the SL-orbit is closed by Kempf; hence this point is stable. Stability is open. ∎

Let β be a degree such that C[Sym^D C^M ⊕ ⊕_{0<j<M} Λ^j C^M]^{SL_M} is generated in degrees ≤ β (any identification of Λ^j with Λ^{M−j}; finite by Hilbert, and bounded by Derksen's inequality β ≤ max(2, (3/8) r σ²), r the Krull dimension and σ the null-cone degree).

**Theorem 4.2 (PROVED).** Let X ⊂ Sym^D C^M be any closed GL_M-stable cone containing s: for example forms of border Waring rank ≤ M+1, or any class of forms closed under linear substitutions and limits that contains sums of M+1 powers. Let λ = (λ_1 ≥ … ≥ λ_M ≥ 0) be a partition of dD with

  **d ≥ β(λ_1 − λ_M) + β².**

Then mult_λ(X) ≥ dim V_λ ≥ mult_λ(closure Gt) for **every** form t ∈ Sym^D C^M. So no λ in this cone is a multiplicity obstruction against X, for any t whatever.

*Proof.* Upper bound: C[closure Gt] ⊂ C[Gt] = C[G]^{Stab t}, where V_λ occurs dim (V_λ)^{Stab t} ≤ dim V_λ times.

Lower bound. Highest weight vectors in C[V] are U-invariants. Put μ = λ − λ_M(1^M). C[V]^U = (C[V] ⊗ C[SL_M/U])^{SL_M}, and C[SL_M/U] is a quotient of C[⊕_{j<M}Λ^j]. By complete reducibility C[V]^U is generated by weight vectors of degree ≤ β in V. Since SL_M s is closed, C[V]^U → C[SL_M s]^U is surjective. SL_M s ≅ SL_M/(μ_D ∩ SL_M), and as Dd = |μ| + Mλ_M the group μ_D ∩ SL_M = μ_{gcd(D,M)} acts trivially on V_μ; so the weight-μ part of C[SL_M s]^U has dimension dim V_μ = dim V_λ. Each function h in it is a linear combination of products of generators. The SL_M-invariant ones are constants on SL_M s and can be dropped. The others have nonzero dominant weights summing to μ, each with first entry at least 1, so there are at most μ_1 = λ_1−λ_M. Hence h is a combination of restrictions of highest weight polynomials of weight μ modulo (1^M) and degrees d' ≤ β(λ_1−λ_M).

Adjust degrees. D(d−d') ≡ 0 mod M, so d−d' is a nonnegative multiple of γ = M/gcd(M,D). Let N_s be the set of degrees of SL_M-invariants nonzero at s; it is a semigroup generated by elements ≤ β. If ζs = hs with h ∈ SL_M, write ζ = η^D; then h/η ∈ μ_D is scalar, so h is a scalar of order dividing M and ζ ∈ μ_γ, and conversely. Invariants separate closed orbits, so the stabiliser in C* of the image of s in V//SL_M is μ_γ, and N_s generates γZ. Hence N_s contains all multiples of γ that are ≥ β². Multiply each product by an invariant of degree d−d' ≥ β² taking the value 1 at s. We obtain dim V_λ highest weight polynomials of degree d and weight λ, linearly independent on SL_M s ⊂ X. ∎

The same proof gives:

**Theorem 4.3 (PROVED).** Let n ≥ 4 and let σ_{n+1} be the variety of n×n×n tensors of border rank ≤ n+1. For a suitable β = β(n), every triple λ = (λ¹,λ²,λ³) of partitions of d with at most n rows and d ≥ β Σ_k (λ^k_1 − λ^k_n) + β² satisfies mult_λ(σ_{n+1}) ≥ dim V_λ ≥ mult_λ(closure Gt) for every tensor t.

*Proof.* Take s = Σ_{i=0}^n ρ_i a_i⊗b_i⊗c_i, with each of (a_i), (b_i), (c_i) spanning C^n and summing to 0. By Kruskal (3n ≥ 2(n+1)+2) and generic ρ, its stabiliser in GL_n³ is the kernel {(α,β,γ) : αβγ = 1} of the action. At ρ = 1 the group S_{n+1} acts irreducibly on each factor, so the orbit is closed and s is stable. The rest is as before, with weights of SL_n³ and the degree group nZ. ∎

A concise tensor has border rank ≥ n for trivial reasons. So inside the cone, multiplicities cannot improve the trivial bound by more than one, for a SAT tensor or any other. This is independent of the stabiliser of t; small stabilisers of t are not the cause. The cause is that the *easy* class contains one stable point without symmetry. For comparison, unit tensors and power sums with exactly n terms have large stabilisers, and it is precisely such stabilisers that the positive results exploit (Ikenmeyer–Kandasamy separate orbit closures of x_1^m+…+x_m^m and x_1⋯x_m by multiplicities). One further summand removes that leverage in the cone.

**Asymptotic occurrence, with a polynomial radius.** Call λ *asymptotically occurring* in X if some positive multiple of λ occurs.

**Theorem 4.4 (PROVED).** Let n ≥ 4. Every triple λ of partitions of d with at most n rows with

  ( Σ_{k=1}^3 Σ_{j=1}^n (λ^k_j/d − 1/n)² )^{1/2} ≤ 1/(9n(n−1))

occurs asymptotically in σ_{n+1}.

*Proof.* By Ness–Mumford and Brion, it suffices to find a point in X whose normalised marginals have spectra λ^k/d. Let a_0,…,a_n be unit vectors in R^n with a_i·a_j = −1/n, s = Σ a_i^{⊗3}, ψ = s/|s|. Put θ = (n+1)²/n³. The marginals of s are (n−1)θ·I. For triples X = (X_1,X_2,X_3) of traceless real symmetric matrices let 𝒳 = X_1⊗1⊗1 + 1⊗X_2⊗1 + 1⊗1⊗X_3, and for a unit vector φ let Q_φ(X) = |(𝒳−⟨𝒳⟩_φ)φ|².

*Claim: Q_ψ(X) ≥ q|X|², q = 1/(n(n−1))* (Frobenius norm). We have |𝒳s|² = (n−1)θ Σ|X_k|² + 2Σ_{k<l} B(X_k,X_l), where, with x_i = a_i^T X a_i, y_i = a_i^T Y a_i, B(X,Y) = Σ_{i,j}(a_i·a_j)(a_i^TXa_j)(a_i^TYa_j) = ((n+1)/n) Σ_i x_i y_i − θ⟨X,Y⟩, using Σ_i a_i a_i^T = ((n+1)/n) I. The map X ↦ (x_i) has X ↦ Σ x_i(a_ia_i^T − I/n) as composite with its adjoint, with eigenvalue 1−1/n² on an n-dimensional space and 0 on its complement. So B has eigenvalues (n−2)θ and −θ, and |𝒳s|² has on the corresponding triples the eigenvalues (n−1)θ+2·, (n−1)θ−·: namely (3n−5)θ, θ, (n−3)θ, nθ. All are ≥ θ. Divide by |s|² = n(n−1)θ. Also ⟨𝒳⟩_ψ = 0.

*Path.* Let v = (v_1,v_2,v_3) with v_k = diag(λ^k/d) − I/n, |v| ≤ q/9. Solve φ' = (𝒳−⟨𝒳⟩)φ from φ(0) = ψ, with X = X(φ) determined by 2Q_φ(X,Y) = ⟨v,Y⟩ for all Y. This moves in the cone over the orbit of s, the derivative of the marginals is v, and |φ'| = Q_φ(X)^{1/2} ≤ |v|/√(2q) as long as Q_φ ≥ q/2. Since ‖𝒳−c‖ ≤ 2√3|X| for c in the spectral range of 𝒳, Q_φ(X)^{1/2} ≥ Q_ψ(X)^{1/2} − 2√3|X||φ−ψ|. So Q_φ ≥ q/2 persists while 2√3|φ−ψ| ≤ (1−1/√2)√q, i.e. |φ−ψ| ≤ 0.0845√q. Up to time 1 the distance is at most q/(9√(2q)) < 0.079√q. At time 1 the marginals are diag(λ^k/d). ∎

For forms the analogous statement is already known and total: Σ_{i≤M} √p_i x_i^D has one-body spectrum p, so *every* λ occurs asymptotically in the power sum with M terms; this is an ingredient of "no occurrence obstructions" (Bürgisser–Ikenmeyer–Panova). For tensors it cannot be total for the unit tensor of each size without further work: moment polytopes of specific tensors (matrix multiplication) are known not to be maximal (arXiv 2503.22633).

**What survives.** A multiplicity obstruction against any class as in 4.2 must satisfy λ_1 − λ_M > (d−β²)/β: it must use functions on the orbit of s that do not extend to the closure, i.e. the boundary. Padded polynomials, whose weights have a very long first row, do live there. Applied to E_{N,k}: polystability of E, the property that makes rectangular weights informative, concerns exactly the weights where Theorem 4.2 makes every comparison void.

## Literature read

Bürgisser–Ikenmeyer, *Fundamental invariants of orbit closures* (polystability criterion with part of its proof, localisation proposition: statements); Bürgisser–Ikenmeyer–Panova (introduction and the conjecture refuted); Ikenmeyer–Kandasamy (main theorems: statements); Bürgisser–Ikenmeyer, *Explicit lower bounds via GCT* (introduction); Landsberg's survey (definitions of occurrence obstruction and "characterised by symmetries"); the moment polytope paper 2503.22633 (introduction); Brakensiek–Guruswami–Wrochna–Živný (the algorithm); Lichter–Pago (abstract, statements); Derksen's inequality as quoted by Derksen–Makam. Kempf is used through its quotation by Bürgisser–Ikenmeyer. One web search for Sherali–Adams together with null cones and reparametrisation found no statement like Theorem 2.1; T_0 itself is the classical reparametrisation group of graphical models. No novelty is claimed beyond that search.

## ESTABLISHED / KILLED / SURVIVES / NEXT

- **ESTABLISHED.** 1.1–1.5, 2.1, 3.1, 3.2, 4.1–4.4, all unconditional (the remark on Lichter–Pago relies on their theorem).
- **KILLED.** "Small stabiliser of the SAT tensor is the obstacle": irrelevant, 4.2–4.3 hold for every t. "F_N is the SAT analogue of the permanent": no, it is unstable and not characterised by symmetries; E is the analogue. "GCT over F_q": reduces to consistency modulo q−1.
- **SURVIVES.** Boundary multiplicities (λ outside the cone), and tests at y^φ using more than the linear symmetries of E.
- **NEXT.** A polynomial bound for β at a well-chosen s; whether σ_{O(n)} has the full Kronecker polytope as moment polytope; which algorithm corresponds to the symmetries of the *degree-r* invariant Σ over mass-r consistent points.

**Weakest steps.** 4.2 relies on β, finite and in principle explicit but not small; the cone is non-empty but thin. The components step in 1.3 uses the precise distance count. The transfer of Lichter–Pago to bits is sketched, not written out. The use of Kempf in positive characteristic in 1.4(ii) is for a torus centraliser, where an optimal one-parameter subgroup can be chosen to commute with T_0.
