# Random alternating matrix spaces are rigid exactly from dimension three: a linear-algebraic Erdős–Rényi–Wright theorem, and the sharp search barrier for class-two p-groups

## Headline

**Theorem A.** Fix any prime power q and let n ≥ 400, N = n(n−1)/2. A uniformly random m-dimensional subspace S of the space Λ(n,q) of n×n alternating matrices over F_q has automorphism group {P ∈ GL_n(q) : PᵗSP = S} equal to the scalars, with probability at least 1 − 3q^(−n/40), **if and only if 3 ≤ m ≤ N − 3**. For m ∈ {1, 2, N−2, N−1} no subspace at all has this property. Over that whole range, the number of congruence classes of m-dimensional subspaces is (1 + η)·[N choose m]_q / |PGL_n(q)| with 0 ≤ η ≤ 3q^(−n/40). Equivalently, for odd p, almost every p-group of class 2 and exponent p with |G/G'| = p^n and |G'| = p^m (3 ≤ m ≤ N−3) has |Aut(G)| = (p−1)·p^(nm), the least possible value.

This is the linear-algebraic analogue of Wright's theorem on unlabelled graphs, with a sharp lower threshold m = 3. It removes the restriction m = Θ(n) that Bläser–Li–Qiao–Rogovskyy (arXiv 2503.07299, remark after their Theorem 1.5) call "restrictive" and pose as "an interesting open problem to relax". It also proves, for all n ≥ 400, their expectation that a random matrix space has trivial automorphism group once n and m are reasonably large. It answers the question of Li–Qiao (arXiv 1708.04501, §8.3.2) in the whole range; the correct denominator is |PGL_n(p)| rather than |PSL_n(p)|. It closes the step marked missing in item C of the repository note IndividualizationBarrierForTensorIsomorphismSearch: that note's open question 2, "alternating rigidity", is answered yes for every m ≥ 3, and no for m ≤ 2.

**Theorem C** (a correction plus the sharp form). In the hidden-instance marked-query model of IndividualizationBarrierForTensorIsomorphismSearch, the lower bound holds with the *largest* side: about q^(max side − 1). That note's matching upper bound q^(n1−1) secretly reads the hidden tensor. Corrected, the query complexity of finding an isomorphism of a rigid instance is Θ̃(q^(n3−1)) for 3-tensors and Θ̃(q^(max(n,m)−1)) for alternating spaces and class-2 exponent-p groups. By Theorem A the alternating bound applies to almost every instance.

Status: informal write-up for review, not independently audited. The case m = Θ(n), and with it the group-counting consequence for Blackburn–Neumann–Venkataraman Question 22.8, is already in Bläser–Li–Qiao–Rogovskyy (with a better error term q^(−Ω(n²))); new here is the full range 3 ≤ m ≤ N − 3 with the sharp failure for m ≤ 2. Constants (n ≥ 400, error q^(−n/40)) are not optimised.

## Results

| # | Statement | Status |
|---|---|---|
| L1 | Unipotent Λ² bound: a unipotent u on F^N with c(u) the centraliser dimension and s(u) blocks has dim Fix(Λ²u) ≤ (c(u)+N)/2 − s(u), in every characteristic | PROVED |
| L2 | Eigenspaces of Λ²R: for R ∈ GL_n(F̄) and every μ, U0 − dim ker(Λ²R − μ) ≥ D(R)/2 − n, and ≥ D(R)/2 − ρ(R) when ρ(R) ≤ n/4 and n ≥ 16; hence ≥ D(R)(1/2 − 4/n) | PROVED |
| L3 | Fixed space of Λ²R⊗T: codim ≥ max(mδ, τU0), and ≥ τU0 + (m−2τ)δ when τ ≤ m/2 | PROVED |
| L4 | Class counting in GL_n(q) by ρ: at most q^(1+4ρ) classes, each of size ≤ q^(D+2+4ρ); D ≥ nρ and D ≤ ρ(2n−ρ) | PROVED (cites Macdonald's centraliser structure) |
| T1 | Tuple model: n ≥ 400, 3 ≤ m ≤ N/2, A uniform in Λ²F_q^n⊗F_q^m ⇒ Pr[PsAut(A) ≠ Z] ≤ 3q^(−n/40) | PROVED |
| A | Space model, full range 3 ≤ m ≤ N−3, the "only if" for m ≤ 2 and m ≥ N−2, enumeration (1+η)[N m]_q/\|PGL_n(q)\|, and \|Aut(G)\| = (p−1)p^(nm) for almost all class-2 exponent-p groups | PROVED |
| C | Marked search, hidden instance: lower bound with μ(SL of the largest side); Θ̃(q^(n3−1)) for rigid 3-tensors; Θ̃(q^(max(n,m)−1)) for almost all alternating spaces; corrects IndividualizationBarrierForTensorIsomorphismSearch Theorem A(b) | PROVED |

### Notation

Write F = F_q and F̄ for its algebraic closure. V = F^n, W = F^m, U = Λ²V, U0 = N = n(n−1)/2, Ω = Λ²V⊗W. The group G = GL(V)×GL(W) acts by (R,T)·(ω⊗w) = (Λ²R ω)⊗(Tw). For A ∈ Ω, PsAut(A) = Stab_G(A), and Z = {(aI, bI) : a²b = 1}, which has q−1 elements and lies in every PsAut(A).

A tensor A ∈ Ω is the same thing as an m-tuple of alternating matrices, or a linear map Â : W* → U. A is *injective* if Â is, which means the m slices are linearly independent. Every kernel dimension below is the same over F and over F̄, because it is the kernel of a matrix defined over F.

For an invertible matrix R over F̄ and an eigenvalue λ, let π_λ be the partition given by the Jordan block sizes at λ, π*_λ its conjugate (π*_{λ,k} = number of blocks of size ≥ k), n_λ = |π_λ| and s_λ = π*_{λ,1} = dim ker(R−λ). Put

- c(R) = Σ_λ Σ_k (π*_{λ,k})², the dimension of the centraliser of R;
- D(R) = n² − c(R), the dimension of the conjugacy class;
- s(R) = max_λ s_λ, the number of invariant factors, which is the least number of F[x]-generators of V_R;
- ρ(R) = n − s(R).

Then ρ(R) = 0 iff R is scalar. Two standard facts are used throughout:

- dim Hom_{F̄[x]}(M, M') = Σ_λ Σ_k π*_{λ,k}(M)·π*_{λ,k}(M') for finite-dimensional F̄[x]-modules.
- The fixed space of X⊗Y on U⊗W is isomorphic to Hom_{F̄[x]}((W*, Y^{−T}), (U, X)). Here Y^{−T} has eigenvalue ν^{−1} wherever Y has eigenvalue ν, with the same block sizes.

---

### L1. Unipotent Λ² bound (PROVED)

**Lemma 1.** Let u be unipotent on Y = F^N over any field, with Jordan partition π = (π_1, …, π_s), so that s = s(u). Let c = Σ_{i,j} min(π_i, π_j) = c(u). Then dim Fix(Λ²u) ≤ (c + N)/2 − s.

*Proof.* Λ²Y is the space of alternating bilinear forms on Y*, and Λ²u corresponds to ω ↦ ω(uᵀ·, uᵀ·). Put v = uᵀ, which is unipotent with the same partition, and y = v − 1. So Fix(Λ²u) is the space of alternating forms ω on Y* with ω(vx, vz) = ω(x, z).

Choose e_1, …, e_s with Y* = ⊕ F[y]e_i and y^{π_i}e_i = 0. For such an ω we have ω(x, yz) = ω(y'x, z) with y' = v^{−1} − 1 = −y(1+y)^{−1}, because ω(x, vz) = ω(v^{−1}x, z). Hence every value ω(y^a e_i, y^b e_j) equals ω(e_i, y'^a y^b e_j). So ω is determined by the coordinates

  z_{ij}(b) := ω(e_i, y^b e_j),  0 ≤ b < π_j.

Moreover z_{ij}(b) = ω(y'^b e_i, e_j), and y'^b = (−1)^b y^b(1+y)^{−b} kills e_i when b ≥ π_i. So z_{ij}(b) = 0 unless b < min(π_i, π_j).

Antisymmetry gives

  z_{ij}(b) = −ω(e_j, y'^b e_i) = −(−1)^b [z_{ji}(b) + Σ_{c>b} κ_{bc} z_{ji}(c)]

for constants κ_{bc}. So for i ≠ j the vector (z_{ij}(b))_b is determined by (z_{ji}(c))_c. For i = j we also have z_{ii}(0) = ω(e_i, e_i) = 0.

Therefore ω ↦ ((z_{ij}(b))_{i<j, b<min(π_i,π_j)}, (z_{ii}(b))_{1≤b<π_i}) is injective, and

  dim Fix(Λ²u) ≤ Σ_{i<j} min(π_i,π_j) + Σ_i (π_i − 1) = (c − N)/2 + N − s. ∎

The bound is attained by u = 1 and, in characteristic 0, by J_2^r; 3,095 tested cases attain it (see the enumeration data below).

### L2. Eigenspaces of Λ²R (PROVED)

**Lemma 2.** Let R ∈ GL_n(F̄), μ ∈ F̄^×, and K(μ) = dim ker(Λ²R − μ). Then

(a) K(μ) ≤ (c(R) + n)/2, that is, U0 − K(μ) ≥ D(R)/2 − n;

(b) if n ≥ 16 and ρ(R) ≤ n/4, then U0 − K(μ) ≥ D(R)/2 − ρ(R);

(c) consequently δ(R) := U0 − max_μ K(μ) ≥ D(R)(1/2 − 4/n).

*Proof.* Let V = ⊕ V_λ be the decomposition into generalized eigenspaces, with R|V_λ = λu_λ and u_λ unipotent. Then Λ²V = ⊕_λ Λ²V_λ ⊕ ⊕_{λ≠λ'} V_λ∧V_{λ'}. The summand V_λ∧V_{λ'} ≅ V_λ⊗V_{λ'} has Λ²R = λλ'·(u_λ⊗u_{λ'}), and Λ²V_λ has λ²Λ²u_λ. Hence

  K(μ) = Σ_{{λ,λ'}: λ≠λ', λλ'=μ} Σ_k π*_{λ,k}π*_{λ',k} + Σ_{λ: λ²=μ} dim Fix(Λ²u_λ).

Call classes of the first kind *paired* and of the second kind *self*. No class is both. By AM–GM,

  Σ_k π*_{λ,k}π*_{λ',k} = (c_λ + c_{λ'})/2 − Σ_k (π*_{λ,k} − π*_{λ',k})²/2, where c_λ = Σ_k (π*_{λ,k})².

By Lemma 1 the self terms are at most (c_λ + n_λ)/2 − s_λ. Summing, and using c(R) = Σ c_λ,

  K(μ) ≤ c(R)/2 + Σ_{self}(n_λ/2 − s_λ) − (AM–GM slack of paired classes) − (Σ_{uninvolved} c_λ)/2.   (∗)

(a) follows by dropping the nonpositive terms and using Σ_self n_λ ≤ n.

(b) Let λ0 satisfy s_{λ0} = s(R) = n − ρ, so n_{λ0} ≥ n − ρ ≥ 3n/4.

- If λ0 is self, then Σ_self(n_λ/2 − s_λ) ≤ n_{λ0}/2 − s + (n − n_{λ0})/2 = n/2 − s. Hence U0 − K ≥ (n² − n)/2 − c/2 − n/2 + s = D/2 − ρ.
- If λ0 is paired with λ0', then s_{λ0'} ≤ n_{λ0'} ≤ n − n_{λ0} ≤ ρ. The slack is at least (s − s_{λ0'})²/2 ≥ (n − 2ρ)²/2 ≥ n²/8 ≥ n, so U0 − K ≥ D/2.
- If λ0 is uninvolved, the last term of (∗) is at least s²/2 ≥ 9n²/32 ≥ n, so again U0 − K ≥ D/2.

(c) We have c(R) ≤ Σ_λ Σ_k π*_{λ,k}·s ≤ sn, so D(R) ≥ nρ.

- If ρ ≤ n/4, (b) gives δ ≥ D/2 − ρ ≥ D(1/2 − 1/n).
- If ρ > n/4, then D > n²/4, so n < 4D/n, and (a) gives δ ≥ D/2 − 4D/n. ∎

### L3. Fixed space of Λ²R ⊗ T (PROVED)

**Lemma 3.** For g = (R,T) ∈ G, let δ = δ(R) and τ = m − s(T). Then codim_Ω Fix(g) ≥ max(mδ, τU0). If τ ≤ m/2, also codim_Ω Fix(g) ≥ τU0 + (m − 2τ)δ.

*Proof.* Put X = Λ²R. By the Hom formula, dim Fix(X⊗T) = Σ_{(μ,k)} a_{μ,k}·b_{μ,k}, where a_{μ,k} = π*_{μ,k}(X) and b_{μ,k} = π*_{μ^{−1},k}(T).

- The a's are nonnegative with Σ a = U0, and max a = max_μ dim ker(X−μ) = U0 − δ.
- The b's are nonnegative with Σ b = m, and max b = s(T) = m − τ.

From this:

- dim Fix ≤ (U0 − δ)m, which gives codim ≥ mδ.
- dim Fix ≤ s(T)·U0, which gives codim ≥ τU0.
- Let b_{i0} = s(T) be a largest b. The other b's sum to τ, so dim Fix ≤ a_{i0}s(T) + τ(U0 − a_{i0}). When s(T) ≥ τ this is increasing in a_{i0} ≤ U0 − δ. Hence dim Fix ≤ (U0 − δ)(m − τ) + δτ, and codim ≥ τU0 + (m − 2τ)δ. ∎

### L4. Counting by ρ (PROVED, citing the centraliser structure)

**Lemma 4.** For 0 ≤ ρ < n:

(i) GL_n(q) has at most q^(1+4ρ) conjugacy classes with s(R) = n − ρ;

(ii) each such class has size at most q^(D(R)+2+4ρ);

(iii) D(R) ≥ nρ, and D(R) ≤ ρ(2n − ρ) ≤ 2nρ.

*Proof.* (iii) The lower bound is from Lemma 2(c). For the upper bound, c(R) ≥ s(R)².

(i) Classes correspond to invariant-factor chains d_1 | … | d_s of monic polynomials with Σ deg d_i = n.

- If deg d_1 = 1, then d_1 = x − λ divides every d_i. Write d_i = (x−λ)e_i. The chain (e_i) has total degree ρ and is determined by its nonconstant members, so there are at most q·2^ρ q^ρ such classes.
- Otherwise every deg d_i ≥ 2, so n ≤ 2ρ, and there are at most 2^n q^n ≤ q^(4ρ) chains.

(ii) The centraliser of R is the unit group of A = End_{F[x]}(V_R), with dim_F A = c(R). Also A/rad A ≅ Π_{(P,j)} M_{r_{P,j}}(F_{q^{deg P}}), the product over irreducible P and block sizes j with multiplicity r_{P,j} > 0 (Macdonald, *Symmetric Functions and Hall Polynomials*, Ch. IV §2). Since |GL_r(Q)| ≥ Q^{r²}Π_{i≥1}(1 − 2^{−i}) ≥ Q^{r²}/4, we get |A^×| ≥ q^{c(R)}4^{−f}, where f is the number of pairs (P,j).

- In the first case of (i), the pairs at x−λ number at most 1 + (n_λ − s) (the distinct block sizes of a partition with s parts), and the other pairs number at most n − n_λ. So f ≤ 1 + ρ.
- In the second case f ≤ n ≤ 2ρ.

So |class| ≤ q^{n²}4^{1+2ρ}q^{−c(R)} ≤ q^{D+2+4ρ}. ∎

---

### T1. Rigidity in the tuple model (PROVED)

**Theorem 1.** Let q be any prime power, n ≥ 400 and 3 ≤ m ≤ U0/2. For A uniform in Ω = Λ²F_q^n⊗F_q^m, Pr[PsAut(A) ≠ Z] ≤ 3q^(−n/40). Moreover E[[PsAut(A):Z] − 1 | A injective] ≤ 3q^(−n/40).

*Proof.*

**Step 1: non-injective A.** Pr[A not injective] ≤ ((q^m−1)/(q−1))·q^{−U0} ≤ 2q^{−U0/2} ≤ q^{−n/40}. For injective A,

  Pr[PsAut ≠ Z, A injective] ≤ Σ_{g∉Z} Pr[gA = A, A injective].

**Step 2: R scalar contributes nothing.** If R = aI and gA = A with A injective, then Â(a²Tᵀ) = Â, so T = a^{−2}I and g ∈ Z. So only g = (R,T) with ρ(R) ≥ 1 contribute, and for these we use Pr[gA = A] = q^{−codim Fix(g)}.

**Step 3: the excess needed.** Write D_R = D(R), D_T = D(T), ρ = ρ(R), τ = m − s(T), δ = δ(R), and E = codim Fix(g) − D_R − D_T. By Lemma 4 applied to GL_n and to GL_m, the contribution of all g with given (ρ, τ) is at most

  q^{1+4ρ}·q^{1+4τ}·q^{4+4ρ+4τ}·max q^{−E} = q^{6+8ρ+8τ−min E}.

So it suffices to show E ≥ 9ρ + 9τ + 6 + n/40 for every such g. Then the total is at most Σ_{ρ≥1, τ≥0} q^{−ρ−τ−n/40} ≤ 2q^{−n/40}.

**Step 4: the excess bound.** We use Lemma 2(c), which gives δ ≥ hD_R with h = 1/2 − 4/n ≥ 0.49; Lemma 3; D_T ≤ τ(2m − τ); D_R ≥ nρ ≥ n; and U0 ≥ 2m. There are four regimes.

1. *τ = 0.* codim ≥ mδ ≥ 3hD_R, so E ≥ 0.47D_R ≥ 0.47nρ ≥ 9ρ + 6 + n/40.
2. *1 ≤ τ ≤ (m−3)/2.* Then m − 2τ ≥ 3, so codim ≥ τU0 + 3δ. Hence E ≥ τ(U0 − 2m) + τ² + (3h − 1)D_R ≥ τ² + 0.47nρ. Since τ² − 9τ ≥ −21, this is at least 9ρ + 9τ + 6 + n/40.
3. *τ ≥ max(1, (m−2)/2) and m ≤ U0/12.* Take the convex combination codim ≥ 0.8mδ + 0.2τU0 ≥ 1.176D_R + 0.2τU0. Then E ≥ 0.176nρ + τ(0.2U0 − 2m) ≥ 0.176nρ + τU0/30, which is at least 9ρ + 9τ + 6 + n/40.
4. *τ ≥ (m−2)/2 and m > U0/12.* Then τ > U0/36 ≥ 5.5n. Using codim ≥ τU0 and D_R ≤ n², E ≥ τ(U0 − 2m + τ) − n² ≥ τ² − n². Since τ²/2 ≥ 9τ and τ²/2 ≥ (n(n−1)/72)²/2 ≥ n² + 9n + 6 + n/40 for n ≥ 400, the bound holds.

These regimes cover all τ.

**Step 5: the expectation.** E[[PsAut:Z] − 1 | inj] ≤ Σ_{g∉Z} Pr[gA = A, inj]/((q−1)Pr[inj]) ≤ 3q^{−n/40}. ∎

### A. Full range, sharpness, enumeration, groups (PROVED)

**Theorem A.** Let n ≥ 400 and N = U0.

(i) For 3 ≤ m ≤ N − 3, a uniformly random S ∈ Gr(m, Λ(n,q)) has Aut(S) = F_q^×·I with probability ≥ 1 − 3q^{−n/40}.

(ii) For m ∈ {1, 2, N−2, N−1} (and trivially for m ∈ {0, N}), every S has |Aut(S)| ≥ q^{n+3}/16 > q − 1.

(iii) For 3 ≤ m ≤ N − 3, the number g(n,m) of orbits of GL_n(q) on Gr(m, Λ(n,q)) is (1+η)[N m]_q/|PGL_n(q)| with 0 ≤ η ≤ 3q^{−n/40}. For m ∈ {1, 2, N−2, N−1}, g(n,m) ≥ (q^{n+2}/16)·[N m]_q/|PGL_n(q)|. So the Wright-type asymptotic holds exactly for 3 ≤ m ≤ N−3.

(iv) Let p be odd, and choose G uniformly from the p-groups of class 2 and exponent p with |G/G'| = p^n and |G'| = p^m, 3 ≤ m ≤ N−3. This holds whether G is chosen as a labelled object (random S) or as a uniformly random isomorphism class. Then |Aut(G)| = (p−1)p^{nm} with probability 1 − O(q^{−n/40}).

*Proof.*

*Spaces and tuples.* An injective A spans S, and R ↦ (R, T_R) is a bijection Aut(S) → PsAut(A), since T is determined by R when A is injective. Also PsAut(A) = Z iff Aut(S) = scalars. A uniform injective A spans a uniform S. Theorem 1 therefore gives (i) for 3 ≤ m ≤ N/2.

*Duality.* S ↦ S^⊥ ⊂ Λ²V* ≅ Λ(n,q) is a bijection Gr(m) → Gr(N−m). It is equivariant for the automorphism R ↦ R^{−T} of GL_n, so stabilisers correspond. This gives (i) for N/2 ≤ m ≤ N−3, and transfers (ii) from m ∈ {1,2} to {N−1, N−2}.

(ii) For m ≤ 2, orbit–stabiliser gives |Aut(S)| ≥ |GL_n(q)|/|Gr(m, N)| ≥ (q^{n²}/4)/(4q^{m(N−m)}) ≥ q^{n²−2N+4}/16 = q^{n+4}/16.

(iii) By Burnside, g(n,m) = (1/|GL_n|)Σ_S |Aut(S)| = ([N m]_q (q−1)/|GL_n|)·(1 + E[[Aut(S):F^×] − 1]). The expectation is bounded by Theorem 1, together with duality. The second claim follows from the same identity and (ii).

(iv) By Baer's correspondence (p odd), these groups correspond to the orbits of G on surjective alternating maps V×V → W, that is, to GL_n-orbits on Gr(m, Λ²V*). If PsAut(A) = Z, then A has no radical: a radical vector v would give the non-scalar pseudo-automorphism (I + v⊗f, I) with f(v) = 0. So Z(G) = G'. Then Aut(G) → PsAut(A) is surjective, and its kernel is {x ↦ xφ(xG') : φ ∈ Hom(G/G', G')}, of order p^{nm}. Hence |Aut(G)| = (p−1)p^{nm}.

For a uniformly random isomorphism class: the classes with nontrivial PGL-stabiliser number at most (2/|PGL_n|)·Σ_S(|Aut_{PGL}(S)| − 1) ≤ 2η·[N m]_p/|PGL_n(p)|, a fraction O(η) of all classes. ∎

### C. The search barrier, corrected and made sharp (PROVED)

The marked-oracle model of IndividualizationBarrierForTensorIsomorphismSearch is as follows. The algorithm knows A. It reaches B = g0A (g0 uniform) only through answers to "is there g ∈ Iso(A,B) with g·x = y?" for markings (X, x, y), and it must output h with hA = B.

**Observation.** That note's Theorem 1 (the general lower bound T ≥ (p − |Aut A|/|ZM|)·μ(M)/[Aut A : Z]) uses only that M is a *normal* subgroup of G and that Z is central and acts trivially. Each factor M_i = SL(V_i) is normal in G = Π GL(V_i). The note instead applied it to M = Π SL(V_i) and obtained μ(M) = min_i μ(SL(V_i)), with exponent n1 − 1. Applying it to M_3 gives exponent n3 − 1.

The note's upper bound (n1+1)(q^{n1}−1)/(q−1) (Theorem A(b)) finishes by solving g2A'_kg3ᵀ = B_k, which **reads B**. This step is not available in the model in which its lower bound is proved. In that model, B would let the algorithm find g by unbounded computation with zero queries. So the stated "sharp threshold Θ(q^(n1−1))" is not a theorem in a single model. The corrected statement:

**Theorem C.** (a) *3-tensors.* Let n1 ≤ n2 ≤ n3 with n3 ≥ 5 and q arbitrary. Every marked search algorithm with success probability p satisfies T ≥ (p − |Aut A|/|ZM_3|)·((q^{n3}−1)/(q−1))/[Aut A : Z]. Conversely, a deterministic algorithm always succeeds with at most Σ_i (n_i+1)(q^{n_i}−1)/(q−1) + q − 1 queries and polynomial computation. For rigid A, which by Lemma 3 of the note covers a fraction ≥ 1 − 9q^{−13} of A when n1n2 ≥ 2(n1+n2+n3) + 16, the complexity therefore lies between (p − o(1))q^{n3−1} and (n1+n2+n3+3)·2q^{n3−1}.

(b) *Alternating spaces and class-2 exponent-p groups (matrix model).* Let n ≥ 400 and 3 ≤ m ≤ N/2. For a fraction ≥ 1 − 3q^{−n/40} of A, T ≥ (p − o(1))·(q^{max(n,m)}−1)/(q−1). For every A, at most (n+1)(q^n−1)/(q−1) + (m+1)(q^m−1)/(q−1) + q − 1 queries suffice. Hence the complexity is Θ̃(q^{max(n,m)−1}). In Higman's dominant regime m ≈ n/2 this is Θ̃(p^{n−1}) for p-groups.

*Proof.* Lower bounds: apply the note's Theorem 1 with M = SL(V3) in (a), and with M = SL(V) or SL(W), whichever is larger, in (b). Lemma 2 of the note gives μ(SL_k(q)) = (q^k−1)/(q−1) for k ≥ 5. Also |Aut|/|ZM| ≤ 1/|PSL_k(q)| for rigid A, and Theorem 1 here supplies rigidity in (b).

Upper bound: individualise a projective frame in V1 (the note's stage procedure), then in V2 with the V1 frame carried inside the marking, then in V3. Each stage costs (n_i+1)(q^{n_i}−1)/(q−1) queries. The frames determine g up to (c1g1⁰, c2g2⁰, c3g3⁰), so B = κ·g⁰A for an unknown κ ∈ F_q^×. Each candidate κ' is tested with one query on the G-set (frames)×Ω with markings x = (frames_A, A) and y = (frames_B, κ'g⁰A). The answer is 1 iff κ'g⁰A = B. For alternating spaces use frames in V and in W, and test the scalar a²b the same way. ∎

## What is new relative to the sources

- L1: an elementary, characteristic-free bound on the fixed space of Λ² of a unipotent map; we have not seen it stated.
- L2: the bound D(R)/2 − ρ on the codimension of eigenspaces of Λ²R in terms of the class dimension, in every characteristic; new as stated.
- L3: the rearrangement bound for Λ²R⊗T; routine but new in this form.
- L4: standard (Macdonald), packaged by ρ.
- T1/A: new. Rigidity and the Wright-type enumeration for all 3 ≤ m ≤ N−3 with the sharp threshold at m = 3 (and N−3). Bläser–Li–Qiao–Rogovskyy (2503.07299, Theorem 1.1, Corollaries 1.5–1.6) prove the case m = Cn + R only, and pose the general range as open. Li–Qiao (1708.04501, Corollary 2) give |Aut| ≤ q^{O(n)} for m = cn, and in §8.3.2 ask the enumeration question with |PSL| (it should be |PGL|). Brooksbank–Li–Qiao–Wilson (as quoted in 2503.07299) give q^{O(n+m)}. The group statement |Aut(G)| = (p−1)p^{nm} for almost all such groups, for every 3 ≤ m ≤ N−3, is new outside m = Θ(n).
- C: new. It corrects the model inconsistency in Theorem A of IndividualizationBarrierForTensorIsomorphismSearch: the barrier exponent is that of the largest side, not the smallest. It also completes that note's item C (sharpness, previously PARTIAL).

## Enumeration-only data

`lemmacheck.cpp` (C++, g++ -O2 -std=c++17, under 10 s) tests the lemmas on random matrices conjugate to Jordan forms with eigenvalues in F_p, p ∈ {2,3,5}, so the F_p data equal the F̄ data.

| Check | Size of instances | Instances |
|---|---|---|
| L1 | N ≤ 7 | 4,500 |
| L2(a), and L2(b) with the n ≥ 16 hypothesis ignored | n ≤ 7, every μ ∈ F_p^× | 8,100 (pairs (R, μ)) |
| L3 (all three bounds) | n ≤ 5, m ≤ 4 | 1,800 |

That makes 16,800 tests with 0 failures; L1 holds with equality in 3,095 cases. Theorem 1 itself was not tested by enumeration: the smallest interesting case, n = 7, already has |GL_7(2)| ≈ 1.6·10^14.

## Open questions

1. **Error term.** For fixed m, is Pr[PsAut ≠ Z] = q^{−(m−2)(n−1)+O(1)}? The candidate witness is R = diag(a,…,a,b) with T scalar, which gives about q^{2n}·q^{−m(n−1)}. Our proof gives q^{−n/40}.
2. **Small n.** The dimension count suggests rigidity for m = 3 as soon as n ≥ 6 or 7 (dim G − 1 < dim Ω). What is the exact set of (n, m, q) for which random spaces are rigid with probability bounded away from 0?
3. **Symmetric and general bilinear maps.** The same method should give the full-range analogue for S²V⊗W and V⊗V⊗W (cube-zero commutative algebras), replacing L1 by its symmetric counterpart. The threshold there is presumably m = 2 for general bilinear maps.
4. **Counting in the hidden-instance model** (open question 3 of IndividualizationBarrierForTensorIsomorphismSearch). Since almost every instance is rigid, computing |Aut(A)| is trivial on average. Is the worst-case query complexity of |Aut(A)| given O_{A,A} also Θ̃(q^{max side − 1})? The obstacle is queries whose markings have small Stab-orbits (for example swapped pairs of lines). For these, the per-query detection probability of a hidden non-scalar automorphism is not obviously at most 1/μ(M).
5. **Mathon analogue.** Is |Aut(T)| ∈ FP^{TI} by non-gadget means? Theorem C shows gadget/marking reductions cost at least q^{max side − 1}.
