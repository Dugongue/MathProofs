# Proofs

Status: informal written proofs, not independently audited.

## 0. Encodings and conventions

An instance is a homogeneous F ∈ Z[x₀, …, x_N] of degree d. In the **dense** encoding, all C(N+d, N) coefficients are listed in binary. In the **sparse** encoding, the nonzero terms are listed as (coefficient in binary, exponent vector in unary). The unary exponents make d ≤ input length. I denotes the input length. LINE asks whether V(F) ⊂ P^N_ℂ contains a line. SMOOTH-LINE is the promise problem restricted to smooth V(F). By the Nullstellensatz, complex and Q̄-lines exist simultaneously, since F(V(F)) is a scheme of finite type over Q.

Charts. For 0 ≤ a < a′ ≤ N, the chart G_{a,a′} ≅ A^{2N−2} of Gr(2, N+1) consists of lines spanned by the rows u, v of a 2 × (N+1) matrix with columns a, a′ equal to the identity. The (N+1)N/2 charts cover the Grassmannian. A line ⟨u, v⟩ lies in V(F) iff the binary form F(su + tv) vanishes identically, iff F(u + τ_j v) = 0 for d + 1 distinct integers τ_j (together with the coefficient of t^d, F(v) = 0; we include τ = ∞ as the equation F(v) = 0). On a chart this is a system of d + 1 polynomials of degree ≤ d in 2N − 2 variables.

## 1. Row 1: low degree always contains lines

**Proposition 1.** If d ≤ 2N − 3, every V(F) ⊂ P^N_k of degree d over an algebraically closed field k contains a line. This includes F = 0, where V(F) = P^N.

*Proof.* Let Φ = {(L, [F]) : L ⊂ V(F)} ⊂ Gr(2, N+1) × P(Sym^d). Fibres over Gr are linear spaces of codimension d + 1, so Φ is irreducible of dimension 2N − 2 + dim P(Sym^d) − (d + 1), and the projection to P(Sym^d) is proper. For d ≤ 2N − 3 a general hypersurface of degree d contains a line (classical: Harris, *Algebraic Geometry: A First Course*, Lecture 12 on Fano varieties; Altman–Kleiman; Barth–Van de Ven), so the image is dense. Being closed, it is everything. F = 0 is trivial. ∎

## 2. Row 2: fixed N

**Proposition 2.** For fixed N, LINE is decidable in deterministic polynomial time, for dense and for sparse input.

*Proof.* If d ≤ 2N − 3 answer yes. Otherwise, for each of the O(N²) charts form the system above. Its d + 1 polynomials in n = 2N − 2 variables have degree ≤ d. Expanding F(u + τ_j v) densely gives at most C(n + d, n) = O(d^n) monomials per equation, with coefficients of polynomially bounded bit length. That is polynomial in I for fixed N, since d ≤ I. Consistency over ℂ of s polynomials of degree ≤ d in n variables is decidable deterministically in time polynomial in (s·d^{n²}) and the bit size (Chistov–Grigoriev 1984; see also Heintz 1983). For fixed n this is polynomial. ∎

## 3. Row 3: dense input is quasi-polynomial

**Proposition 3.** Dense LINE is decidable in deterministic time 2^{O(log³ I)}.

*Proof.* If d ≤ 2N − 3, answer yes. Otherwise d ≥ 2N − 2 ≥ N, so I ≥ C(N + d, N) ≥ C(2N, N) ≥ 2^N, i.e. N ≤ log₂ I. Also d < I. Run the algorithm of Proposition 2 on each chart. The expansion has at most (d+1)·C(n+d, n) ≤ (d+1)^{n+1} monomials, and the elimination costs (d·d^{n²})^{O(1)} times polynomial factors in the bit size. With n = 2N − 2 ≤ 2 log₂ I and log d ≤ log I this is 2^{O(N² log d)} = 2^{O(log³ I)}. ∎

*Remark.* Probabilistic elimination in time (s d^n)^{O(1)} (Giusti–Heintz; Lecerf) improves this to I^{O(log log I)} with randomisation. We do not need it.

**Corollary 3.1.** If dense LINE is NP-hard under polynomial-time many-one reductions, then NP ⊆ QP.

## 4. Row 4: the sparse universality construction

**Theorem 4.** There is a randomised algorithm with the following input and output.

- Input: integer forms g₁, …, g_s of degrees in {1, 2, 3} in m + 1 variables, given sparsely, defining W = V(g) ⊂ P^m, and a confidence parameter j.
- Output, in time poly(m, s, size(g), j): N = poly(m), d = 2N + 1, and a sparse integer form F of degree d in N + 1 variables with:
  - (A) always: V(F) ⊃ S, where S ≅ W × P¹ is embedded so that F(S) = W [2612.00619 §2.1]. In particular every point of W(ℂ) gives a line of V(F).
  - (B) with probability ≥ 1 − 2^{−j}: V(F) is smooth and every complex line of V(F) lies in S.

On the event (B), the lines of V(F) over any field k ⊇ Q are exactly F(S)(k) = W(k). In particular #{lines} = #W(ℂ), and the rational lines are W(ℚ).

*Construction.*

Step 1: S. Let y_{αβ} = x_α x_β (α ≤ β) be the degree-2 Veronese coordinates on P^m, and z_{αβ,i} = y_{αβ} u_i (i = 0, 1) the Segre coordinates of P^m × P¹ under O(2) ⊠ O(1). The ambient is P^M with M + 1 = 2·C(m+2, 2). The image Σ of P^m × P¹ is cut out by the binomial quadrics z_{αβ,i} z_{γδ,j} − z_{α′β′,i′} z_{γ′δ′,j′}, one for each equality of monomials x_α x_β u_i x_γ x_δ u_j = x_{α′} x_{β′} u_{i′} x_{γ′} x_{δ′} u_{j′}. There are O(M²) of them.

For each g_l of degree e_l and each monomial μ in x of degree 4 − e_l, the form g_l μ has degree 4. These forms generate the same ideal sheaf on P^m as the g_l, since a full set of monomials of a fixed degree generates the irrelevant ideal. Write g_l μ as a quadratic polynomial Q_{l,μ}(y). Choose one representation, replacing each degree-4 monomial by a product y·y. For i, j ∈ {0, 1} let q_{l,μ,i,j}(z) be the quadric obtained from Q_{l,μ}(y) u_i u_j by writing y_{αβ} y_{γδ} u_i u_j = z_{αβ,i} z_{γδ,j}. Together with the binomials these quadrics generate the ideal sheaf of S := W × P¹ ⊂ Σ, because the u_i u_j generate the irrelevant ideal of P¹. By [G, §2.1] with L = O(1) and a = 2, F(S) = W scheme-theoretically, with universal line W × P¹. Each q has at most as many terms as g_l, and their number is polynomial.

Step 2: ambient. Add r := m + 3 > dim S new coordinates w₁, …, w_r. Set N := M + r, which is ≥ 5. Let G be the list consisting of the binomials, the quadrics q and the linear forms w_k. G generates I_S ⊂ O_{P^N}. Write x₀, …, x_N for all coordinates of P^N. Put c := 2N − 1, d := c + 2 = 2N + 1, and c_γ := d − deg γ ≥ c for γ ∈ G.

Step 3: the linear system. Let Λ be the Q-span of the products

  γ · x_a^b x_{a′}^{c_γ − b},  γ ∈ G, 0 ≤ a ≠ a′ ≤ N, 0 ≤ b ≤ c_γ.

There are poly(m, s) of them, each sparse. Every element of Λ vanishes on S. Choose integers λ_k independently and uniformly from {0, …, 2^β − 1}, one for each listed product, with β := ⌈log₂ D⌉ + j and D given below. Output F_λ = Σ λ_k (product)_k.

(A) holds for every λ because Λ ⊂ H⁰(I_S(d)).

*Proof of (B).* We exhibit a nonzero polynomial Φ on the coefficient space A^{|Λ-list|} of degree ≤ D that vanishes at every λ failing (B). Schwartz–Zippel then bounds the failure probability by D/2^β ≤ 2^{−j}.

(B1) No lines outside S. Let L ⊄ S be a geometric line. Some γ ∈ G has γ|_L ≠ 0. The restrictions of the coordinates span H⁰(O_L(1)), so there are a ≠ a′ with ℓ_a = x_a|_L and ℓ_{a′} = x_{a′}|_L independent. The c_γ + 1 binary forms γ|_L · ℓ_a^b ℓ_{a′}^{c_γ − b} are linearly independent in H⁰(O_L(d)), because multiplication by the nonzero form γ|_L is injective and the ℓ_a^b ℓ_{a′}^{c_γ − b} form a basis of binary forms of degree c_γ. So the linear map λ ↦ F_λ|_L has rank ≥ c + 1 = 2N, and {λ : L ⊂ V(F_λ)} has codimension ≥ 2N. Lines not in S form a family of dimension ≤ 2N − 2. Hence, on each chart G_{a,a′}, the incidence

  Z = {(A, λ) : the line of A lies in V(F_λ)} ⊂ A^{2N−2} × A^{|Λ|}

has the property that every irreducible component not contained in (F(S) ∩ G_{a,a′}) × A^{|Λ|} has dimension ≤ (2N − 2) + |Λ| − 2N < |Λ|. (This is [G, §2.2] with the rank estimate supplied by the explicit products.) Z is the zero set of d + 1 polynomials of degree ≤ d + 1: degree ≤ d in A and 1 in λ. By Heintz's Bézout inequality, the degrees of all irreducible components of Z sum to at most (d+1)^{d+1}. Linear projection does not increase degree, and a proper closed subvariety of degree δ of affine space lies in a hypersurface of degree ≤ δ (both in Heintz 1983). So the projections to A^{|Λ|} of the bad components lie in a hypersurface of degree ≤ (d+1)^{d+1}. Multiplying over the N(N+1)/2 charts gives a nonzero Φ₁ of degree D₁ ≤ N²(d+1)^{d+1}.

(B2) Smoothness. Let R(λ) be the resultant of the N + 1 partial derivatives of F_λ. It has degree ≤ (N+1)(d − 1)^N in λ, and in characteristic 0 it vanishes iff V(F_λ) is singular (Euler's identity; [G, Cor 9.2], [Gelfand–Kapranov–Zelevinsky]). It is nonzero on Λ provided Λ has a smooth member, which we show by the usual incidence count ([G, §5.3, Prop 9.1]):
- At z ∉ S: some γ(z) ≠ 0 and some z_a ≠ 0. In the chart x_a = 1, the jets at z of γ·x_a^{c_γ} and of γ·x_a^{c_γ − 1}x_{a′} (a′ ≠ a) span all values and first derivatives. Indeed the jets of 1 and of the affine coordinates span the first-jet space, and multiplication by the unit γ near z acts invertibly on first jets. So singularity at z imposes N + 1 independent conditions. The incidence over P^N ∖ S has dimension ≤ N + |Λ| − (N + 1) < |Λ|.
- At z ∈ S: all members vanish at z. Choose z_a ≠ 0. The products w_k x_a^{d−1} have ∂/∂w_{k′} equal to δ_{kk′} z_a^{d−1} at z, so singularity imposes ≥ r independent conditions. Incidence dimension ≤ dim S + |Λ| − r < |Λ|.

So a smooth member exists and R ≢ 0 on Λ. Put Φ = Φ₁ · R, D = D₁ + (N+1)(d−1)^N. Then log₂ D = O(d log d + N log d), which is polynomial, so β is polynomial. ∎

*Consequence for lines.* On (B), every line of V(F_λ) over any extension of Q is a line in S, i.e. a point of F(S) = W over that field. Conversely S ⊂ V(F_λ) gives the reverse inclusion. ∎

## 5. Row 5: hardness

**Corollary 5.1.** Sparse SMOOTH-LINE is NP-hard under randomised polynomial-time reductions, and counting lines on smooth hypersurfaces with finitely many lines is #P-hard under randomised parsimonious reductions.

*Proof.* Given a 3-CNF φ in n variables, let W_φ ⊂ P^n, with coordinates [z : x₁ : … : x_n], be cut out by x_i² − z x_i and, for each clause, the product of z − x_i (positive literal) or x_i (negative literal) [G, Thm 10.1]. W_φ has no points with z = 0, and W_φ = ⊔_{satisfying assignments} Spec Q. Apply Theorem 4.
- If φ is satisfiable, V(F) contains a line for every coin flip, by (A).
- If φ is unsatisfiable, then with probability ≥ 1 − 2^{−j} V(F) is smooth with no line.
- On (B), the number of lines is the number of satisfying assignments, and all lines are rational. Counting needs only the set-theoretic statement; we do not claim that F(V(F)) is reduced.

So the reduction maps yes-instances to yes-instances always, and no-instances to promise-respecting no-instances with high probability. ∎

## 6. Row 6: the AM upper bound

**Proposition 6.** Sparse LINE is in AM assuming ERH (Alpöge et al., statement 1). Unconditionally it is in PSPACE.

*Proof.* V(F) contains a line iff for some chart (a, a′) the following system in the unknowns A (the chart entries) and auxiliary vectors w^{(j)} ∈ ℂ^{N+1} (j = 0, …, d) is solvable:

  w^{(j)} = u(A) + τ_j v(A)  (linear),  F(w^{(j)}) = 0,  F(v(A)) = 0.

Here τ_j = j. This system is sparse of polynomial size, because F is evaluated only at new variables. Merlin sends the chart, and then Arthur and Merlin run Koiran's AM protocol for Hilbert's Nullstellensatz (Koiran 1996, which needs GRH for Dedekind zeta functions of number fields, contained in statement 1). An NP prefix before an AM protocol stays in AM (MAM = AM). Without ERH, HN ∈ PSPACE (effective Nullstellensatz plus parallel linear algebra; see Koiran's introduction). ∎

## 7. Summary of the map

| Regime | Complexity |
|---|---|
| d ≤ 2N − 3 | always yes |
| N fixed | P |
| dense, N and d free | QP, so not NP-hard unless NP ⊆ QP |
| sparse, smooth promise | NP-hard (randomised), #P-hard to count; in AM under ERH |

The same table holds over Q̄. Over ℚ (rational lines) the problem is undecidable [G, Thm 26.1]; over ℝ see the companion package RealLinesOnRealHypersurfacesUniversalityAndExistentialRealsCompleteness.
