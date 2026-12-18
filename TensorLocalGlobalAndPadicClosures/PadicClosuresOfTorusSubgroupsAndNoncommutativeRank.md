# p-adic closures of subgroups of tori: the sharp factor 2 and noncommutative rank

## Headline

**Theorem 4 (unconditional).** Let T be a torus over Q and Γ a finitely generated subgroup of T(Q) lying in the union of the compact subgroups of T(Q_p). Let Γ̄ be the closure of Γ in T(Q_p) and d(Γ) Poonen's predicted dimension. Then

  ⌈d(Γ)/2⌉ ≤ dim Γ̄ ≤ d(Γ),

and the constant 1/2 is optimal. The same holds for tori over number fields at a single place v | p, for a predicted dimension d_v that we define. This answers Poonen's Question 6.3.

Along the way, d equals the noncommutative rank of an explicit rational matrix space. That makes d computable, answering Question 6.1 for all commutative linear groups, and Question 6.2 also has a positive answer for them. Assuming the weak p-adic Schanuel theorem of [LG], dim Γ̄ equals the commutative rank of the same space. So Question 3.3 holds exactly when the commutative and noncommutative ranks agree, and deciding it is polynomial-time equivalent to symbolic determinant identity testing.


## Results

| # | Statement | Status |
|---|---|---|
| 1 | Descent: Poonen's d is unchanged by base change to Q̄, for every commutative algebraic group over Q | PROVED |
| 2 | For a commutative linear group over Q, d(G,Γ) = ncr(𝒜_Γ), the noncommutative rank of an explicit rational matrix space. Hence d is computable (answers Q6.1), in deterministic polynomial time for split tori with rational generators | PROVED |
| 3 | The log matrix of Γ is a specialisation of 𝒜_Γ: dim Γ̄ = rank of Σ λ_k A_k ≤ cr(𝒜_Γ) | PROVED |
| 4 | Tori over Q: ⌈d/2⌉ ≤ dim Γ̄ ≤ d, with 1/2 optimal; Leopoldt half-rank for every number field as a corollary | PROVED (classical p-adic Waldschmidt–Masser theorem and the Cohn / Fortin–Reutenauer free-field rank theorem as inputs) |
| 5 | Question 6.2 has a positive answer for every commutative linear group over Q | PROVED |
| 6 | Number fields (Q6.3): definition of d_v. For every commutative G, dim ≤ d_v; d_v = d when k = Q; for tori, d_v = ncr and ⌈d_v/2⌉ ≤ dim | PROVED |
| 7 | dim Γ̄ = cr(𝒜_Γ). So Q3.3 holds for (G,Γ) iff cr = ncr; every rational matrix space occurs; sup d/dim = 2 | CONDITIONAL on [LG] Thm 1.1 (weak p-adic Schanuel) |
| 8 | Complexity: deciding dim Γ̄ ≥ k is polynomial-time equivalent to Edmonds' problem, and deciding dim Γ̄ = d(Γ) is equivalent to SDIT, while d is in P | CONDITIONAL on [LG] Thm 1.1 |

Sources used throughout:
- B. Poonen, *The p-adic closure of a subgroup of rational points on a commutative algebraic group* (2007). The axioms and Corollary 3.2 (dim Γ̄ ≤ d), Propositions 4.1 and 5.2, and Questions 3.3, 6.1–6.3.
- The repository note ExteriorPowersRefutePoonenQuestionThreeThree (§§1–3). I use its §2 family, whose dimensions I rechecked as unconditional, and I generalise its §3. I found no error in it. The "kernel cancels" step in its §3 is correct for rational generators because the kernel is torsion.
- "Arithmetic Tensor Geometry Done Right", Ch. 14, Cited result 14.1 (= [LG] Thm 1.1).
- S. Dasgupta, *Ranks of matrices of logarithms of algebraic numbers I*, arXiv 2303.02037: Thm 5.1, the p-adic Waldschmidt–Masser theorem, originally M. Waldschmidt, Invent. Math. 63 (1981) together with Masser's zero estimate.

---

### Notation

- p is a fixed prime. C_p is the completed algebraic closure of Q_p. Fix an embedding ι: Q̄ → C_p.
- log_p is Iwasawa's logarithm on C_p^×. It is a homomorphism with log_p(p) = 0, and its kernel is p^Q·μ_∞.
- For a finitely generated abelian group Γ, write Γ_Q = Γ ⊗ Q.

**Matrix spaces.** Let 𝒜 ⊆ Hom_Q(Y, Z) be a space of linear maps between finite-dimensional Q-vector spaces.
- The commutative rank is cr(𝒜) = max_{A∈𝒜} rank A. It equals the rank of Σ x_k A_k over Q(x), for any basis A_k of 𝒜.
- The noncommutative rank is ncr(𝒜) = min over subspaces U ⊆ Y of (dim Y − dim U + dim 𝒜U), where 𝒜U = Σ_{A∈𝒜} A(U).
- Always cr ≤ ncr. Also ncr ≤ 2 cr (Fortin–Reutenauer). A self-contained proof is in the repository note above, §3, and is repeated as Lemma 7.1.

**Free-field fact (F).** ncr(𝒜) equals the rank of the linear matrix Σ x_k A_k over the free skew field Q⟨(x)⟩. This is due to Cohn (*Skew Fields*, Ch. 4) and is stated as Theorem 1 of Fortin–Reutenauer, *Commutative/noncommutative rank of linear matrices and subspaces of matrices of low rank*, Sém. Lothar. Combin. 52 (2004).

Over a division ring, a matrix of rank s has an s×s invertible submatrix. Hence:

> (F′) If ncr(𝒜) = s, then after choosing bases there are s coordinate rows and s coordinate columns such that the induced s×s space 𝒜_s has ncr(𝒜_s) = s. Equivalently, for no rational P, Q in GL_s(Q) do all elements of P𝒜_sQ share a zero block of size m′×n′ with m′+n′ > s.

The equivalence in (F′) is the shrunk-subspace formula. A common zero block of size m′×n′ in P𝒜_sQ is exactly a subspace U of dimension n′ with dim 𝒜_sU ≤ s − m′.

**The tensor of Γ.** First the split case over Q̄. Take G = G_m^N × G_a^n over Q̄ and Γ ⊆ G(Q̄) finitely generated, with γ = (γ_1, …, γ_N; u(γ)). Put:
- V := the Q-span in Q̄^× ⊗ Q of all multiplicative coordinates γ_a, for γ in Γ.
- φ(γ) := Σ_a e_a ⊗ (γ_a ⊗ 1) + u(γ) ⊗ e_0, an element of (Q^N ⊕ Q̄^n) ⊗ (V ⊕ Q e_0).

For a torus T over Q, choose a Z-basis χ_1, …, χ_N of the character group X(T). This gives T_{Q̄} ≅ G_m^N, γ ↦ (χ_a(γ))_a. For a linear group G = T × U over Q, the unipotent part U ≅ G_a^n is defined over Q, so u(γ) ∈ Q^n.

When all additive coordinates are rational, choose a Q-basis v_1, …, v_s of V and let A_k ∈ Hom(Γ_Q, Q^{N+n}) be the coefficient of v_k in φ, with A_0 the coefficient of e_0. Set 𝒜_Γ := span(A_0, A_1, …, A_s). This is the matrix space of Γ.

---

### 1. Descent of Poonen's d (PROVED)

**Theorem 1.** Let G be a commutative group scheme of finite type over Q and Γ ⊆ G(Q) finitely generated. Then

  d_Q(G,Γ) = d_{Q̄}(G_{Q̄},Γ).

Here d_K is Poonen's infimum of dim H + rk Γ − rk(Γ∩H) over algebraic subgroups H defined over K.

*Proof.*
- Replacing H by its identity component H° changes neither dim H nor rk(Γ∩H), since Γ∩H° has finite index in Γ∩H. So both infima may be taken over connected subgroups.
- Set F(H) = dim H − rk(Γ∩H). Connected subgroups are closed under H_1 + H_2 (the image of H_1×H_2) and under (H_1∩H_2)°.
- Dimension is modular: dim(H_1+H_2) + dim(H_1∩H_2) = dim H_1 + dim H_2, because the kernel of H_1×H_2 → H_1+H_2 is isomorphic to H_1∩H_2.
- Rank is supermodular: Γ∩(H_1+H_2) ⊇ (Γ∩H_1) + (Γ∩H_2), and rk(A+B) = rk A + rk B − rk(A∩B). Together with Γ∩H_1∩H_2 = (Γ∩H_1)∩(Γ∩H_2), this gives rk(Γ∩(H_1+H_2)) + rk(Γ∩(H_1∩H_2)°) ≥ rk(Γ∩H_1) + rk(Γ∩H_2).
- Hence F(H_1+H_2) + F((H_1∩H_2)°) ≤ F(H_1) + F(H_2).
- If H_1 and H_2 both attain the minimum m of F over G_{Q̄}, then both terms on the left are ≥ m and their sum is ≤ 2m, so (H_1∩H_2)° is again a minimiser.
- Let H* be a connected minimiser of least dimension. For any minimiser H, the group (H*∩H)° is a minimiser of dimension ≤ dim H*, so it equals H*. Thus H* ⊆ H, and H* is the unique smallest minimiser.
- For σ ∈ Gal(Q̄/Q), σ fixes Γ pointwise and preserves dimension, so σH* is a minimiser of the same dimension. Then σH* ⊇ H*, and equal dimension with connectedness forces σH* = H*.
- By Galois descent (characteristic 0), H* is defined over Q. So d_Q ≤ rk Γ + F(H*) = d_{Q̄}. The reverse inequality holds because every Q-subgroup gives a Q̄-subgroup. ∎

### 2. d is a noncommutative rank (PROVED)

**Theorem 2.** Let G be a commutative linear algebraic group over Q and Γ ⊆ G(Q)_f finitely generated. Then d(G,Γ) = ncr(𝒜_Γ′), where Γ′ = Γ ∩ G°(Q) and 𝒜_{Γ′} is built from G° = T × U as above. In particular d is computable from G and generators of Γ, which answers Poonen's Question 6.1 for linear G.

If G is a split torus G_m^N and Γ is given by rational generators, d is computable in deterministic polynomial time.

*Proof.*

*Reduction to G° and to Q̄.* Γ′ has finite index in Γ, so d(G,Γ) = d(G,Γ′) by Poonen Prop. 4.1(iv), and d(G,Γ′) = d(G°,Γ′) by his axiom (1). Then pass to Q̄ by Theorem 1. Over Q̄ we have G° ≅ G_m^N × G_a^n, and every connected algebraic subgroup has the form S × W_a: it is the product of its semisimple and unipotent parts, which lie in the two factors.

*Subtori.* Here S is a subtorus whose rational cocharacter space is a Q-subspace W_T ⊆ Q^N, and W_a ⊆ Q̄^n is a subspace. S equals the intersection of the kernels of the characters χ ∈ W_T^⊥ ∩ Z^N. That intersection is diagonalisable with character group Z^N/(W_T^⊥∩Z^N), which is torsion-free, so the intersection is connected and equals S.

*Membership test.* Let x ∈ Γ_Q and write x = γ/n with γ ∈ Γ. Then γ^{n′} ∈ S × W_a for some n′ ≥ 1 iff two conditions hold:
- χ(γ) is a root of unity for every χ ∈ W_T^⊥, i.e. φ(γ)'s multiplicative part lies in W_T ⊗ V;
- u(γ) ∈ W_a.

So the rational span of Γ∩(S×W_a) in Γ_Q is

  U_W := { x : φ(x) ∈ (W_T ⊕ W_a) ⊗ (V ⊕ Q e_0) },

and rk(Γ∩H) = dim U_W.

*The two formulas agree.*
- Every subspace W ⊆ Q^N ⊕ Q^n satisfies U_W = U_{W″}, where W″ = (W∩Q^N) ⊕ (W∩Q^n). This is because φ(x) lies in (Q^N⊗V) ⊕ (Q^n⊗e_0), and W⊗(V⊕Qe_0) meets that block subspace in (W∩Q^N)⊗V ⊕ (W∩Q^n)⊗e_0.
- So minimising dim W + dim Γ_Q − dim U_W over direct sums W_T ⊕ W_a gives the same value as minimising over all W. Since Γ′ ⊆ G(Q), the additive data is rational and W_a may be taken rational.
- By the shrunk-subspace identity, min_W (dim W + dim Γ_Q − dim U_W) = ncr(𝒜_{Γ′}). Given U, take W = 𝒜U, so U ⊆ U_W. Given W, 𝒜U_W ⊆ W, because φ(x) ∈ W⊗Z iff (id⊗f)φ(x) ∈ W for all f ∈ Z^*.

*Algorithms.*
- Computing V and the matrices A_k means computing multiplicative relations among finitely many algebraic numbers, which is effective (Masser's bound on relation lattices). ncr over Q is computable in deterministic polynomial time: Ivanyos–Qiao–Subrahmanyam, Comput. Complexity 27 (2018), arXiv 1512.03531; Garg–Gurvits–Oliveira–Wigderson, FOCS 2016.
- For rational generators of a split torus, Bach–Driscoll–Shallit factor refinement (J. Algorithms 15, 1993) computes in polynomial time a pairwise coprime base b_1, …, b_s > 1 of all numerators and denominators, with every coordinate equal to ± Π b_i^{e_i}.
- Pairwise coprime integers > 1 are multiplicatively independent, so the classes of the b_i form a basis of V. The exponent matrices are then the A_k. ∎

**Remark.** Galois structure disappears entirely: d depends only on the Q-linear multiplicative relations among the coordinates χ_a(γ). This recovers and generalises §3 of the repository note ExteriorPowersRefutePoonenQuestionThreeThree, which treats split tori and rational points.

### 3. The closure dimension is a specialisation of 𝒜_Γ (PROVED)

**Proposition 3.** In the setting of Theorem 2, let λ: V → C_p be the Q-linear extension of x ↦ log_p ι(x). Then:
- λ is injective;
- dim Γ̄ = rank_{C_p}(A_0 + Σ_k λ(v_k) A_k);
- in particular dim Γ̄ ≤ cr(𝒜_Γ).

*Proof.*

*Reduction.* By Poonen Prop. 4.1(iv) and axiom (1), we may replace Γ by Γ′ and G by G° = T × U.

*Choice of field.* Let L be a finite Galois splitting field of T, and F ⊂ C_p a finite extension of Q_p containing ι(L). Then T(Q_p) ⊆ T(F), and the characters χ_a are homomorphisms of Q_p-Lie groups T(F) → F^×. Poonen's log is functorial (his §1.2).

*Agreement of logarithms.* On O_F^× = (F^×)_f, Poonen's log agrees with log_p. Both are homomorphisms that agree on a small open subgroup, and every element has a power in that subgroup.

*Log coordinates.* Hence for γ ∈ Γ the coordinates of log γ are as follows:
- in the basis of Lie T(Q_p) ⊗_{Q_p} F given by the dχ_a, the coordinates are log_p ι(χ_a(γ));
- on Lie U = Q_p^n, log is the identity, so the coordinates are u(γ).

*Dimension as a rank.* dim Γ̄ is the Z_p-rank of the Z_p-span of log Γ (Poonen §1.3). That equals the Q_p-dimension of its Q_p-span, which equals the C_p-rank of the coordinate vectors, since linear independence is preserved by field extension. That rank is the rank of A_0 + Σ λ(v_k)A_k.

*Injectivity of λ.* Since γ ∈ T(Q_p)_f, every |ι χ_a(γ)|_p = 1, so every element m of the group generated by the coordinates is an ι-unit. If λ(m) = 0, then ι(m)^n = ζ p^k with |·|_p = 1, which forces k = 0. So m is torsion and vanishes in V.

*Upper bound.* The evaluated matrix is a member of 𝒜_Γ ⊗ C_p, so its rank is at most cr(𝒜_Γ). ∎

### 4. The factor-two theorem (PROVED)

**Theorem 4.** Let T be a torus over Q and Γ ⊆ T(Q)_f finitely generated. Then

  ⌈d(T,Γ)/2⌉ ≤ dim Γ̄ ≤ d(T,Γ).

The constant 1/2 is optimal: for every ε > 0 there are (T,Γ), with T split and Γ generated by rational points, such that dim Γ̄ < (1/2 + ε) d(T,Γ). Moreover the bound is valid for every p simultaneously outside a finite set.

*Proof.*

*Upper bound.* dim Γ̄ ≤ d is Poonen's Corollary 3.2.

*Lower bound.*
- Put s = d = ncr(𝒜_Γ) (Theorem 2). For a torus there is no additive part, so A_0 = 0, and M := Σ λ(v_k)A_k has entries in L_p, the Q-span of p-adic logarithms of algebraic numbers.
- By (F′), choose s rows and s columns, after a rational change of bases, so that the induced s×s space 𝒜_s has ncr = s. Let M_s be the corresponding s×s submatrix of M. It is the λ-evaluation of 𝒜_s, so rank M ≥ rank M_s.
- Suppose rank M_s < s/2 = s·s/(s+s). By the p-adic Waldschmidt–Masser theorem (Dasgupta, arXiv 2303.02037, Thm 5.1, for matrices over L_p), there are P, Q ∈ GL_s(Q) such that PM_sQ has a zero block of size m′×n′ with m′/s + n′/s > 1, i.e. m′ + n′ > s.
- Each entry of PM_sQ is Σ_k λ(v_k)(PA_k^{(s)}Q)_{ij} with rational coefficients. The λ(v_k) are Q-linearly independent because λ is injective (Proposition 3). So every PA_k^{(s)}Q vanishes on the same block.
- That gives U of dimension n′ with dim 𝒜_sU ≤ s − m′ < n′. Hence ncr(𝒜_s) ≤ s − n′ + (s − m′) < s, a contradiction.
- So rank M ≥ rank M_s ≥ s/2, and Proposition 3 gives dim Γ̄ ≥ ⌈s/2⌉.

*Sharpness.* The family in §2 of the repository note ExteriorPowersRefutePoonenQuestionThreeThree is:
- T = G_m^m with m = binom(2k+1,k);
- Γ generated by points whose valuation matrices are the exterior multiplications e_i∧− : Λ^kQ^{2k+1} → Λ^{k+1}Q^{2k+1}, at distinct primes q_i ≠ p.

For it, d = m (proved there by the Frobenius-norm argument, unconditionally). The log matrix is exterior multiplication by the nonzero vector Σ log_p(q_i)e_i, which has rank binom(2k,k) for any nonzero vector. So dim Γ̄ = binom(2k,k) unconditionally, and dim Γ̄/d = (k+1)/(2k+1) → 1/2. ∎

**Corollary 4.1 (Leopoldt at half strength, every number field).** Let K be any number field and E ⊆ O_K^× of rank r. Then the p-adic rank of E (the rank of the C_p-matrix (log_p ι σ(u))_{σ,u}) is ≥ ⌈r/2⌉.

More generally this holds for any subgroup of T(Z) for any torus T over Z, and for any p. The proof applies Theorem 4 to T = Res_{K/Q}G_m and uses Poonen Prop. 5.2(c), which gives d = rk Γ for subgroups of T(Z). The equality of p-adic rank with dim Γ̄ is Proposition 3. This recovers, in general form, Waldschmidt's half-rank bound (Dasgupta, Cor. 5.3); no priority is claimed for it.

**Corollary 4.2.** For tori, the inequality d/dim Γ̄ ≤ 2 (when dim Γ̄ > 0) cannot be improved to any constant below 2, and it holds unconditionally. So the answer to Question 3.3 for tori is: "no, but never by more than a factor of two, and two is the sharp factor."

### 5. Question 6.2 (PROVED)

**Theorem 5.** For every commutative linear group G over Q, there is an algorithm that, on input G, generators of Γ ⊆ G(Q)_f and p, halts if and only if dim Γ̄ = d(Γ), and then certifies the equality.

*Proof.*
- Compute d by Theorem 2.
- Enumerate the d×d minors of the matrix of Proposition 3 and compute them to increasing p-adic precision. Logarithms of algebraic numbers are computable to any precision, from the series after raising to a power that lands in 1 + p·(integers).
- A nonzero p-adic number is certified nonzero at finite precision. So if dim Γ̄ ≥ d, some minor is eventually certified nonzero.
- Then dim Γ̄ ≥ d, and Poonen's Corollary 3.2 gives equality. ∎

*Remark.* The complementary failure is certified unconditionally whenever cr(𝒜_Γ) < d, by Proposition 3. So, unconditionally, the instances not yet decided are exactly those with cr = ncr = d and dim Γ̄ < cr. These instances violate the p-adic structural rank conjecture (Dasgupta, Conj. 4.4).

### 6. Question 6.3: the single-place guess (PROVED)

**Definition.** Let k be a number field, v | p a place, G a commutative group scheme of finite type over k, and Γ ⊆ G(k) ∩ G(k_v)_f finitely generated. Let E_v be the set of embeddings τ: k → Q̄ such that ι∘τ induces v; it has [k_v:Q_p] elements. Put G_v := Π_{τ∈E_v} G^τ over Q̄, where G^τ is the base change along τ, and embed Γ diagonally by γ ↦ (τγ)_τ. Define

  d_v(G,Γ) := inf over algebraic subgroups H ⊆ G_v of ( dim H + rk Γ − rk(Γ∩H) ).

**Theorem 6.**
- (a) dim Γ̄ ≤ d_v(G,Γ) for every such G, where Γ̄ is the closure in G(k_v), viewed as a Q_p-Lie group.
- (b) For k = Q, d_v = d, Poonen's invariant.
- (c) If G is a torus, d_v = ncr(𝒜_{Γ,v}), with rows indexed by (τ, χ_a) and entries ι τ̃(χ_a(γ)). Moreover ⌈d_v/2⌉ ≤ dim Γ̄ ≤ cr(𝒜_{Γ,v}), and d_v is computable.

*Proof.*

(a)
- Fix H and a finite extension F ⊂ C_p of Q_p over which H, all G^τ and all τ(k_v) are defined. Then G(k_v) maps into Π_τ G^τ(F), and Lie G(k_v) ⊗_{Q_p} F ≅ ⊕_τ Lie G^τ_F via the dτ.
- For γ ∈ Γ∩H, functoriality of log on the F-Lie group H(F) puts log γ in Lie H_F. So the Q_p-dimension of the Q_p-span of log(Γ∩H), which equals the F-dimension of its F-span, is ≤ dim H.
- dim Γ̄ is the dimension of the span of log Γ. That span is at most the span of log(Γ∩H) plus rk(Γ/(Γ∩H)) further vectors, up to finite index.
- Hence dim Γ̄ ≤ dim H + rk Γ − rk(Γ∩H) for every H.

(b) Here E_v = {id} and G_v = G_{Q̄}, so d_v = d by Theorem 1.

(c) Over Q̄, G_v is a split torus with coordinates τ̃χ_a, where τ̃ extends τ to a splitting field. The proofs of Theorem 2 (split case over Q̄), Proposition 3 (with V_v spanned by the entries only, all of which are ι-units) and Theorem 4 apply verbatim. ∎

This answers Poonen's Remark 6.4 directly. Restriction of scalars uses all embeddings above p; d_v uses exactly those inducing v.

### 7. Under weak p-adic Schanuel (CONDITIONAL on [LG] Thm 1.1)

**Lemma 7.1 (PROVED).** ncr(𝒜) ≤ 2 cr(𝒜).

*Proof.*
- Let r = cr(𝒜) and choose a rational B ∈ 𝒜 of rank r. Normalise B = diag(I_r, 0).
- For A ∈ 𝒜 and t ∈ Q, the (r+1)-minor of B + tA on rows {1..r, r+a} and columns {1..r, r+b} is tA_{r+a,r+b} + O(t²), and it vanishes identically. So A maps ker B into im B.
- Taking U = ker B in the shrunk-subspace formula gives ncr ≤ (m − (m−r)) + r = 2r. ∎

**Theorem 7 (CONDITIONAL on [LG] Thm 1.1).** For every commutative linear G over Q and Γ ⊆ G(Q)_f, dim Γ̄ = cr(𝒜_Γ). Consequently:
- (i) Question 3.3 holds for (G,Γ) iff cr(𝒜_Γ) = ncr(𝒜_Γ).
- (ii) Every rational matrix space, up to the equivalence that preserves cr and ncr, is 𝒜_Γ for some Γ ⊂ G_m^n(Q) with generators products of primes ≠ p.
- (iii) sup d/dim Γ̄ = 2 over all linear G, where the supremum is taken over Γ with dim Γ̄ > 0.

*Proof.*
- The λ(v_k) are p-adic logarithms of algebraic numbers that are Q-linearly independent (Proposition 3), so by [LG] Thm 1.1 (textbook Cited result 14.1) they are algebraically independent over Q̄.
- Therefore rank(A_0 + Σ λ(v_k)A_k) equals the generic rank of A_0 + Σ x_kA_k. That equals the generic rank of x_0A_0 + Σ x_kA_k, since rank is invariant under scaling by x_0 ≠ 0. This is cr(𝒜_Γ). So dim Γ̄ = cr by Proposition 3.
- (i) follows from Theorem 2.
- (ii) Given integer matrices A_0, …, A_s, take primes q_0, …, q_s ≠ p and the generators (g_j)_a = Π_i q_i^{(A_i)_{aj}}. The q_i form a basis of V, and the resulting 𝒜_Γ is the span of the A_i acting on Γ_Q. The rank of Γ may drop if the columns are dependent; that changes neither cr nor ncr. If the A_i have common kernel K, then 𝒜 factors through Q^m/K, and both ranks are unchanged.
- (iii) follows from Lemma 7.1 together with the family in Theorem 4. ∎

### 8. Complexity (CONDITIONAL on [LG] Thm 1.1)

**Problems.**
- CLOSURE-DIM: given p, k, and generators of Γ ⊆ (Q^×)^n consisting of p-adic units, with coordinates written as power products of integers (exponents in binary), decide whether dim Γ̄ ≥ k.
- POONEN-EQ: decide whether dim Γ̄ = d(Γ).
- EDMONDS: given integer matrices and k, decide whether the generic rank is ≥ k.
- SDIT: decide whether a square symbolic matrix Σ x_iA_i is nonsingular.

**Theorem 8.** Assuming [LG] Thm 1.1:
- (a) CLOSURE-DIM ≡_p EDMONDS.
- (b) POONEN-EQ ≡_p SDIT.
- (c) Both lie in RP.
- (d) d(Γ) is computable in deterministic polynomial time.

So deterministically deciding whether Poonen's guess is correct for a given Γ is exactly as hard as derandomising symbolic determinant identity testing. By Kabanets–Impagliazzo (Comput. Complexity 13, 2004), that would imply new circuit lower bounds. Without plain-integer encoding, EDMONDS restricted to entries of unary size reduces to the plain-integer version of CLOSURE-DIM.

*Proof.*
- (d) is Theorem 2.
- (a), CLOSURE-DIM → EDMONDS: Theorem 2's coprime base gives the A_k, and Theorem 7 gives dim Γ̄ = cr.
- (a), EDMONDS → CLOSURE-DIM: Theorem 7(ii), with x_0 homogenising.
- (c): rank ≥ k is in RP by Schwartz–Zippel. POONEN-EQ is "cr ≥ d" with d computed deterministically.
- (b), SDIT → POONEN-EQ: compute ncr deterministically. If ncr < n the matrix is singular. Otherwise nonsingularity is equivalent to cr = ncr, which is POONEN-EQ on the instance from Theorem 7(ii).
- (b), POONEN-EQ → SDIT: cr ≥ d iff some d×d minor of the symbolic matrix is nonzero. This reduces to one SDIT instance by the standard reduction of "rank ≥ d" to nonsingularity (multiply by symbolic d×m and n×d matrices of fresh variables). ∎

---

## What is new relative to the sources

1. Theorem 1: Galois descent of Poonen's optimal subgroup via submodularity. Not in Poonen's paper or the textbook.
2. Theorem 2: d = noncommutative rank for all commutative linear groups over Q, including non-split tori and additive parts. The repository note had this only for split tori with rational points.
3. Proposition 3: an exact formula for dim Γ̄ as a specialisation of the same space, for non-split tori.
4. Theorem 4: the sharp unconditional constant 1/2. It is new as a statement about Poonen's d. The inputs are the classical Waldschmidt–Masser theorem and the free-field rank theorem; the bridge is the full-subspace reduction (F′).
5. Theorem 5: a positive answer to Question 6.2 for linear groups.
6. Theorem 6: an answer to Question 6.3 (the definition of d_v, the bound, and computability).
7. Theorem 7: the exact conditional characterisation of when Question 3.3 holds.
8. Theorem 8: the complexity classification of POONEN-EQ.

Not addressed: consequences for the repository note SignedRayGenerators (a Leopoldt-defect application). Corollary 4.1 only bounds the defect there by half the rank.

## Enumeration-only data

These are not proofs. The program is check.cpp beside this file, built with `g++ -O2 -std=c++17`; it runs in under one second.
- Exterior family e_i∧− for k = 1, 2, 3, 4: generic rank by random substitution modulo 2^61−1 is 2, 6, 20, 70, matching binom(2k,k).
- The 3×3 skew example (a,b,c) = (2,3,5), p = 7, computed with 7-adic logarithms to precision 7^16:
  - v_7(log_7 q) = 1 for q = 2, 3, 5;
  - a 2×2 minor has valuation 2, so it is nonzero and the rank is ≥ 2;
  - the determinant vanishes to full precision, as it must for a skew matrix.

## Open questions

1. **Attainment.** Is there a torus and Γ with dim Γ̄ = d/2 exactly? Equivalently, under [LG]: is there a rational matrix space with ncr = 2·cr ≥ 2? Spaces of commutative rank 1 or 2 have ncr ≤ 2r − 1, by the classification of bounded-rank spaces.
2. **Exact profile.** Determine f(r) = max{ncr(𝒜) : cr(𝒜) = r}. Under [LG] this is the largest possible d for tori with dim Γ̄ = r. The exterior family gives f(binom(2k,k)) ≥ binom(2k+1,k).
3. **Additive factors.** Does ⌈d/2⌉ ≤ dim Γ̄ hold unconditionally for G = T × G_a^n? This needs a Waldschmidt–Masser theorem over L_p + Q.
4. **Abelian varieties.** Does d ≤ 2·dim Γ̄ hold for abelian varieties over Q? Theorem 1 and Theorem 6(a) hold there, but no analogue of Theorem 2 or of Waldschmidt–Masser is available.
5. **Unconditional decidability.** Is dim Γ̄ computable without [LG]? It is computable from below unconditionally (Theorem 5's search). Under [LG] it is computable.
