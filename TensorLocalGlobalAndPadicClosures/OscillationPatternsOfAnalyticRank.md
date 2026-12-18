# Every oscillation pattern of analytic rank along field extensions, up to translation

## Headline

**Theorem (classification of analytic-rank profiles).** For a 3-tensor T over F_q, the sequence AR_{F_{q^m}}(T) is always asymptotically m ↦ g(gcd(m, N)), with N ≥ 1 and g an integer-valued function on the divisors of N that is antitone for divisibility and has g(N) = GR(T). Conversely, every such antitone pattern occurs after adding a constant. Explicitly, any antitone g with g(N) ≥ (2σ(N) − 1)(g(1) − g(N)) is the profile of a tensor over every F_q, and the same holds in every order d ≥ 3.

This settles the question raised by Tanaka's refutation of the Chen–Ye limit theorem: which oscillation sets analytic rank can have. It subsumes the oscillation results of the repository note AnalyticRankOfBilinearMaps. It also answers that note's open question on the intermediate gcd classes of its family T_k, with the limit 2k − (k/d)⌊d/2⌋ along gcd(m, k) = d.

## Results

| # | Statement | Status |
|---|---|---|
| A | Structure: for every 3-tensor (indeed every affine variety) over F_q there are N and an antitone integer g on Div(N), with g(N) = GR, such that AR_{F_{q^m}}(T) = g(gcd(m, N)) + O(1/m) | PROVED |
| B | Atom: for every finite set I with a permutation π, a tensor T_π over F_q of format n² × 2n × 2n (n = \|I\|) with GR = 2n − 1 and AR_{F_{q^m}} = 2n − 1 + [no cycle length of π divides m] + O(1/m) | PROVED |
| C | Realization: every antitone g: Div(N) → Z with g(N) ≥ (2σ(N) − 1)(g(1) − g(N)) is the profile of a 3-tensor over every F_q. Hence every antitone pattern occurs up to translation, and every finite set of integers is, up to translation, the set of limit points of some AR sequence | PROVED |
| D | The family T_k of AnalyticRankOfBilinearMaps: exact #Z(F_{q^m}) in every gcd class, and AR → 2k − (k/d)⌊d/2⌋ along gcd(m, k) = d | PROVED |
| E | Order d ≥ 4: Theorems A and C hold verbatim for d-tensors | PROVED |
| F | Exact realizable set: is every antitone g with g(N) ≥ 3 and g(1) ≤ 2g(N) a profile? | OPEN |

## 0. Conventions

F = F_q, F̄ is an algebraic closure, and e = q^m. A 3-tensor is an F-bilinear map B: F^a × F^b → F^c, B(x, y) = M(x)y. Its zero set is Z = {(x, y) : B(x, y) = 0} ⊆ A^{a+b}.

- AR_{F_{q^m}}(T) = a + b − log_e #Z(F_{q^m}).
- GR(T) = a + b − dim Z_{F̄} (Kopparty–Moshkovitz–Zuiddam).
- Following the repository note AnalyticRankOfBilinearMaps (Theorem 1), for irreducible closed Y ⊆ A^a let r(Y) be the generic rank of M on Y and K(Y) the closure of {(x, y) : x ∈ Y generic, M(x)y = 0}. Then dim K(Y) = dim Y + b − r(Y), GR = min_Y (codim Y + r(Y)), and the top components of Z are exactly the K(Y) with Y a minimiser. The map Y ↦ K(Y) is injective and equivariant for any semilinear Frobenius that commutes with B. That note proves this statement directly and I use it as stated; I checked its proof.
- Two point-count inputs, both standard:
  - (LW) Lang–Weil: a geometrically irreducible closed W ⊆ A^M of dimension δ defined over F_{q^m} has #W(F_{q^m}) ≥ q^{mδ} − C q^{m(δ−1/2)}, with C depending only on M and deg W.
  - (B) #(W ∩ F_{q^m}^M) ≤ deg(W) q^{m dim W} for every closed W ⊆ A^M_{F̄}.

The *profile* of T is the function m ↦ AR_{F_{q^m}}(T) up to o(1). A function g on the divisor lattice Div(N) is *antitone* if d | d′ implies g(d) ≥ g(d′). σ(N) denotes the sum of the divisors of N.

## 1. Theorem A: the structure of every profile

**Theorem A.** Let X ⊆ A^M be an affine variety over F_q, possibly reducible. There are an integer N ≥ 1, a function h: Div(N) → Z_{≥0} that is isotone for divisibility, and constants 0 < c ≤ C, such that for all m ≥ 1

  c·q^{m h(gcd(m,N))} ≤ #X(F_{q^m}) ≤ C·q^{m h(gcd(m,N))}, and h(N) = dim X.

Consequently, for a 3-tensor T, AR_{F_{q^m}}(T) = g(gcd(m, N)) + O(1/m) with g = a + b − h antitone and g(N) = GR(T).

*Proof.*

1. **A finite family 𝒮.** Let 𝒮 be the smallest family of irreducible closed subsets of X_{F̄} that contains the irreducible components and contains every irreducible component of W₁ ∩ W₂ whenever W₁, W₂ ∈ 𝒮.
   - 𝒮 is finite. If W₁ ⊄ W₂, every component of W₁ ∩ W₂ is a proper closed subset of W₁. A new member V of dimension k therefore arises only from two members of dimension > k: if dim W₂ = k, then V ⊆ W₂ forces V = W₂, which is not new. Build 𝒮 top-down by dimension. At each dimension only finitely many members arise from the finitely many members above.
   - Let φ be the q-power Frobenius on coordinates. Then φ maps components to components and commutes with intersection, so φ permutes 𝒮. Let N be the order of this permutation.

2. **Each rational point lies in a stable member.** Let P ∈ X(F_{q^m}).
   - The members of 𝒮 containing P are closed under the following step: if W₁, W₂ contain P, some component V of W₁ ∩ W₂ contains P, and V ∈ 𝒮. So there is a unique smallest member W_P containing P. Indeed, if W ∋ P is a member, the component of W ∩ W_P through P lies in W_P and has dimension ≤ dim W_P, so by minimality it equals W_P and W_P ⊆ W.
   - Since φ^m P = P, φ^m(W_P) is a member containing P of the same dimension. It contains W_P, and both are irreducible, so φ^m(W_P) = W_P.

3. **The count.** Put h(m) = max{dim W : W ∈ 𝒮, φ^m W = W}. The φ-orbit of W has length ℓ(W) dividing N, and φ^m W = W iff ℓ(W) | m iff ℓ(W) | gcd(m, N). So h(m) depends only on gcd(m, N), and it is isotone for divisibility.
   - Upper bound: by step 2 and (B), #X(F_{q^m}) ≤ Σ_{W∈𝒮} deg(W) q^{m h(m)}.
   - Lower bound: a φ^m-stable W ∈ 𝒮 of dimension h(m) is a closed subset of A^M_{F̄} stable under Gal(F̄/F_{q^m}). So it is defined over F_{q^m}, and it is geometrically irreducible. By (LW) with the finitely many degrees in 𝒮, #W(F_{q^m}) ≥ q^{m h(m)}/2 for m ≥ m₀. Small m are absorbed into c, since every X contains a rational point (for tensors, the origin; in general replace c by 0 for the finitely many m with X(F_{q^m}) = ∅, which does not affect the asymptotics).
   - h(N) = dim X because every component is φ^N-stable.

For a tensor, take X = Z. Then log_e of the constants is O(1/m). ∎

**Necessary conditions.** Every profile is therefore an integer-valued, divisibility-antitone function of gcd(m, N), with value GR on N. Two further constraints come from the literature:
- g(d) ≤ 2g(N), since AR_E ≤ 2·GR over every field E (Baily–Lampert, as cited in AnalyticRankOfBilinearMaps, Theorem 5).
- g is constant unless GR ≥ 3 and all sides are ≥ 4 (AnalyticRankOfBilinearMaps, Theorems 6–7).

## 2. Theorem B: an atom for every Frobenius permutation

**Construction.** Let I be a finite set with |I| = n, and π a permutation of I. Over F̄ use coordinates

  x = (λ_i)_{i∈I}, (γ_{ij})_{i≠j};  y = (u_i, v_i)_{i∈I};  B(x, y) = (P_i, Q_i)_{i∈I},
  P_i = λ_i v_i,  Q_i = λ_i u_i + Σ_{j≠i} γ_{ij} v_j.

So a = n², b = c = 2n. On each of the three spaces let φ act semilinearly by permuting indices with π and raising to the q-th power:

  (φλ)_i = λ_{π⁻¹i}^q,  (φγ)_{ij} = γ_{π⁻¹i, π⁻¹j}^q,

and similarly for the other variables. The index set {j ≠ i} is carried to {j ≠ π⁻¹i}, so B(φx, φy) = φB(x, y).

*Descent (field traces).* The fixed points of φ on F̄^I form the étale algebra K_π = ∏_{cycles} F_{q^ℓ}: on a cycle i₀ ↦ π i₀ ↦ …, a fixed vector is (c, c^q, c^{q²}, …) with c ∈ F_{q^ℓ}. The map K_π ⊗ F̄ → F̄^I is the tuple of conjugate embeddings. It is an isomorphism, which is the finite-field form of the embedding picture in "Arithmetic Tensor Geometry Done Right", Definition 11.1.

Choose F_q-bases of the fixed spaces. B carries fixed vectors to fixed vectors, so in these bases it has coefficients in F_q. Call the resulting tensor T_π.

In algebra form, with x = (λ, γ) ∈ K_π × (1 − e_Δ)(K_π ⊗ K_π), where e_Δ is the separability idempotent, and y = (u, v) ∈ K_π², we have

  T_π = (λv, λu + (id ⊗ Tr_{K_π/F_q})(γ·(1 ⊗ v))).

The coupling term is a field trace. When π is an n-cycle, K_π = F_{q^n} and this reads

  A_n : B((λ, γ₁, …, γ_{n−1}), (u, v)) = (λv, λu + Σ_{j=1}^{n−1} γ_j σ^j(v)),  σ(v) = v^q.

A_2 is the 4 × 4 × 4 tensor of AnalyticRankOfBilinearMaps, Theorem 3.

The F_{q^m}-points of the zero set of T_π correspond to the φ^m-fixed points of the split zero set Z.

**Lemma B1 (kernel).** Let S = {i : λ_i = 0} and let Γ_S be the S × S matrix (γ_{ij}) with zero diagonal. Then dim ker M(x) = |S| + nullity(Γ_S).

*Proof.*
- For i ∉ S: P_i = 0 gives v_i = 0, and Q_i = 0 determines u_i.
- For i ∈ S: u_i is free, and Q_i = 0 reads Σ_{j∈S, j≠i} γ_{ij} v_j = 0 (since v_j = 0 for j ∉ S), that is, Γ_S v_S = 0. ∎

**Lemma B2 (zero-diagonal determinantal loci).** Let Δ⁰_s be the space of s × s matrices with zero diagonal, of dimension s(s − 1), and Z_{s,η} = {Γ ∈ Δ⁰_s : nullity Γ ≥ η}. For s ≥ 2 and 1 ≤ η ≤ s, codim_{Δ⁰_s} Z_{s,η} ≥ η.

*Proof.*
1. If η = s, then Z_{s,s} = {0} and its codimension is s(s − 1) ≥ s.
2. Let η ≤ s − 1, and consider the incidence 𝒥 = {(Γ, L) : L ∈ Gr(η, s), Γ ∈ Δ⁰_s, ΓL = 0}. It surjects onto Z_{s,η}.
3. Let c(L) = #{i : e_i ∈ L}. The locus c(L) = c lies in a finite union of copies of Gr(η − c, s − c), of dimension (η − c)(s − η).
4. Row i of Γ ranges over {r : r_i = 0, r ⊥ L} = (L + ⟨e_i⟩)^⊥. This space has dimension s − η − 1 if e_i ∉ L and s − η if e_i ∈ L. So the fibre over L has dimension s(s − η − 1) + c(L).
5. Hence codim Z_{s,η} ≥ s(s − 1) − max_c [(η − c)(s − η) + s(s − η − 1) + c] = min_{0≤c≤η} [η² + c(s − η − 1)] = η² ≥ η. ∎

**Theorem B.** GR(T_π) = 2n − 1. The top components of Z are exactly C_i = K(H_i), H_i = {λ_i = 0}, for i ∈ I, and φ(C_i) = C_{π(i)}. Moreover

  AR_{F_{q^m}}(T_π) = 2n − 1 + O(1/m) if some cycle length of π divides m, and = 2n + O(1/m) otherwise.

*Proof.*

1. **The value of a stratum.** Let Y ⊆ A^a be irreducible, S the set of i with λ_i ≡ 0 on Y, s = |S|, and η the generic (that is, minimal) nullity of Γ_S on Y. By Lemma B1, r(Y) = 2n − s − η. The λ_S-coordinates and the Γ_S-coordinates are disjoint. So codim Y ≥ s + codim W̄, where W̄ ⊆ Z_{s,η} is the closure of the projection of Y to Δ⁰_s. Therefore

   codim Y + r(Y) ≥ 2n + (codim W̄ − η).

2. **The three cases.**
   - s = 0: then η = 0, and the value is ≥ 2n.
   - s = 1: then Γ_S = (0) and η = 1, so the value is ≥ 2n − 1. Equality holds iff codim Y = 1, i.e. Y = H_i.
   - s ≥ 2: if η = 0 the value is ≥ 2n. If η ≥ 1, then codim W̄ ≥ η by Lemma B2, and the value is again ≥ 2n.

   By Theorem 1 of AnalyticRankOfBilinearMaps, GR = 2n − 1 and the top components are the n distinct sets C_i. Since φ(H_i) = H_{π(i)}, equivariance gives φ(C_i) = C_{π(i)}. Put D = a + b − GR = n² + 1.

3. **Lower bound, always.** {(x, 0)} is an F_q-rational linear subspace of Z of dimension n² = D − 1. So #Z(F_{q^m}) ≥ e^{D−1}, and AR ≤ 2n.

4. **Some C_i is φ^m-stable**, i.e. π^m(i) = i, i.e. the cycle length of i divides m. Then C_i is defined over F_{q^m} and is geometrically irreducible. (LW) gives #Z ≥ e^D(1 − o(1)), and (B) gives #Z ≤ deg(Z)·e^D. So AR = 2n − 1 + O(1/m).

5. **No C_i is φ^m-stable.** A point P ∈ C_i(F_{q^m}) satisfies P = φ^m P ∈ C_i ∩ C_{π^m(i)}, with π^m(i) ≠ i. So Z(F_{q^m}) lies in the fixed finite union of the non-top components and the sets C_i ∩ C_j (i ≠ j), all of dimension ≤ D − 1. By (B), #Z ≤ C e^{D−1}. With step 3, AR = 2n + O(1/m). ∎

## 3. Theorem C: realization

**Theorem C.** Let N ≥ 1 and let g: Div(N) → Z be antitone with

  g(N) ≥ (2σ(N) − 1)(g(1) − g(N)).

Then for every prime power q there is a 3-tensor T over F_q with AR_{F_{q^m}}(T) = g(gcd(m, N)) + O(1/m).

*Proof.*

1. **Layer-cake decomposition.** Let H = g(1) − g(N). For 1 ≤ j ≤ H let D_j = {d | N : g(d) − g(N) ≥ j}. By antitonicity each D_j is closed under taking divisors, and N ∉ D_j. Then

   g(d) = g(N) + Σ_j 1_{D_j}(d).

2. **One atom per layer.** The complement U_j = Div(N) ∖ D_j is closed under taking multiples. Let L_j be its set of minimal elements, and let π_j be a permutation with exactly one cycle of each length ℓ ∈ L_j, on n_j = Σ_{ℓ∈L_j} ℓ ≤ σ(N) points.
   - Since every ℓ ∈ L_j divides N, ℓ | m iff ℓ | gcd(m, N).
   - Hence some cycle length of π_j divides m iff gcd(m, N) ∈ U_j.
   - By Theorem B, AR(T_{π_j}) = 2n_j − 1 + 1_{D_j}(gcd(m, N)) + O(1/m).

3. **Direct sum.** For a direct sum, the zero set is the product of the zero sets, so AR(T ⊕ T′) = AR(T) + AR(T′) exactly, over every field. The unit tensor 1 (format 1 × 1 × 1) has #Z = 2e − 1, so AR(1) = 1 + O(1/m).
   - Put c₀ = g(N) − Σ_j (2n_j − 1). This is ≥ g(N) − H(2σ(N) − 1) ≥ 0.
   - Take T = ⊕_j T_{π_j} ⊕ 1^{⊕c₀}.
   - Then AR(T) = c₀ + Σ_j(2n_j − 1) + Σ_j 1_{D_j}(gcd(m, N)) + O(1/m) = g(gcd(m, N)) + O(1/m). ∎

**Corollary C1 (classification up to translation).** A function m ↦ g(gcd(m, N)) with g integer-valued is the profile of a 3-tensor plus a constant iff g is antitone for divisibility.

**Corollary C2 (limit sets).** For a 3-tensor, the set Λ(T) of limit points of AR_{F_{q^m}}(T) is a finite set of integers with min Λ = GR(T). For every finite nonempty S ⊂ Z there is c₀ such that S + c = Λ(T) for some T, for every c ≥ c₀.

*Proof of C2.* Write S = {s₀ < … < s_r}, take N = 2^r and g(2^j) = s_{r−j} + c, and apply Theorem C. Every divisor of N arises as gcd(m, N). ∎

**Corollary C3 (exact period).** For every N ≥ 2, the tensor A_N (format N² × 2N × 2N) has AR → 2N − 1 along N | m and AR → 2N along N ∤ m. So every exact oscillation period occurs. For N = 2 this is Theorem 3 of AnalyticRankOfBilinearMaps.

## 4. Theorem D: the family T_k in every gcd class

T_k is the tensor B((λ, γ), (u, v)) = (λv, λu + γσ(v)) over K = F_{q^k}, of format 2k × 2k × 2k, from AnalyticRankOfBilinearMaps, Section 4. That note determines the limits only for gcd(m, k) ∈ {1, k} and leaves the intermediate classes open (its question 4).

**Theorem D.** Let d = gcd(m, k), e = q^m and Q = e^{k/d}. For S ⊆ Z/k let g(S) = #{i : i, i+1 ∈ S}. Then

  #Z(F_{q^m}) = Σ_{S ⊆ Z/k, S + d = S} (Q − 1)^{(k−|S|)d/k} · Q^d · e^{2(|S| − g(S))} · (2Q − 1)^{g(S)d/k},

and AR_{F_{q^m}}(T_k) → 2k − (k/d)⌊d/2⌋ along gcd(m, k) = d.

*Proof.*

1. **The rational points.** In the split model (coordinates indexed by Z/k, σ acting as the shift), the equations are λ_i v_i = 0 and λ_i u_i + γ_i v_{i+1} = 0, and φ^m acts by w_i ↦ w_{i−m}^{q^m}. A φ^m-fixed vector is determined by its values on representatives of the orbits of i ↦ i + m, which are the cosets of dZ/k. Each value ranges over F_Q, Q = q^{mk/d}. So:
   - the zero set S of λ at a rational point is a union of cosets, i.e. d-periodic;
   - there are (Q − 1)^{(k−|S|)d/k} such λ.

2. **The kernels.** By (∗∗) of AnalyticRankOfBilinearMaps, Theorem 4, dim ker M(x) = 2|S| − #{i ∈ G(S) : γ_i ≠ 0}, where G(S) = {i : i, i+1 ∈ S}. The kernel is a φ^m-stable subspace, so it has e^{dim} rational points. Now sum over the d orbits of γ:
   - an orbit outside G(S) contributes a factor Q;
   - an orbit inside G(S) contributes 1 + (Q − 1)Q^{−1} = (2Q − 1)/Q.

   Multiplying gives the formula.

3. **The leading term.** The S-term has leading exponent (k − |S|) + k + 2(|S| − g) + g = 2k + |S| − g(S), with positive coefficient.
   - For S = ∅ and S = Z/k this is 2k.
   - For proper nonempty S, |S| − g(S) is the number of maximal cyclic runs. For d-periodic S it equals (k/d) times the number of runs of S mod d in Z/d. The maximum over proper nonempty subsets of Z/d is ⌊d/2⌋ (for d = 1 there are none).

   Since a + b = 4k, the limit is 4k − 2k − (k/d)⌊d/2⌋. ∎

For d = 1 and d = k this recovers Theorem 4(a), (b) of that note. For example, T_6 has limits 12, 9, 10, 9 along d = 1, 2, 3, 6. This is antitone, as Theorem A requires.

## 5. Theorem E: all orders

For a d-tensor T: F^{n₁} × ⋯ × F^{n_{d−1}} → F^{n_d}, AR is defined by the same formula from the zero set in the first d − 1 slots, and GR is the codimension of that zero set.

- Theorem A applies verbatim, with X the zero set.
- For realization, given a 3-tensor T with profile g, put T^{(d)} = T(x, y) ⊗ w₁ ⊗ ⋯ ⊗ w_{d−3} with w_j ∈ F^r and r = g(1) + 1. This construction was used for one profile in AnalyticRankOfBilinearMaps, Theorem 11.
  - The zero set is {B = 0} × A^{r(d−3)} ∪ ⋃_j {w_j = 0}.
  - So e^{−AR(T^{(d)})} = e^{−AR(T)} + (1 − P)(1 − e^{−AR(T)}), where 1 − P ≤ (d − 3)e^{−r}.
  - Since e^{−AR(T)} ≥ c·e^{−g(1)}, this gives AR(T^{(d)}) = AR(T) + O(1/m).

So Theorem C and its corollaries hold in every order d ≥ 3. ∎

## What is new relative to the sources

- A: not new in substance. It is the Frobenius-orbit/Lang–Weil argument of AnalyticRankOfBilinearMaps, Theorem 2, made complete through the finite intersection-closed family 𝒮. It gives the exact form "antitone function of gcd(m, N)".
- B: new. It gives one tensor for an arbitrary Frobenius permutation, through the étale algebra K_π and the trace coupling. The key inputs are Lemma B2 (zero-diagonal determinantal codimension) and the "first zero costs two, later zeros cost nothing" stratification.
- C: new. Every antitone pattern is realized up to translation, every finite limit set occurs, and every exact period occurs. The previous sources had only the patterns "parity of m" and "gcd(m, k) ∈ {1, k}".
- D: new. It closes open question 4 of AnalyticRankOfBilinearMaps with an exact count in every gcd class.
- E: the order-d version, using the padding of AnalyticRankOfBilinearMaps, Theorem 11.
- Use of the textbook: Chapter 11 (field traces, conjugate embeddings) supplies the descent and the trace coupling in B. The direct-sum additivity used in C is the analytic-rank analogue of the spectral-point additivity of Chapter 5. Chapters 2, 4 and 12 were not needed. The slice-rank results of ArithmeticTensorGeometrySharpConstantsAndDecidability are not repeated.

## Enumeration-only data

Two C++ programs are kept beside this report. arcount.cpp writes A_n and T_k as explicit F_2-structure tensors through a polynomial basis of F_{2^n}, and computes #Z(F_{2^m}) = Σ_x e^{b − rank M(x)} by brute force. predict.cpp evaluates the closed forms of Theorems B and D. All values agreed:

| tensor | m | gcd | brute force | closed form |
|---|---|---|---|---|
| A_3 | 1 | 1 | 1408 | Q²(3Q − 2), Q = 8: 1408 |
| A_3 | 2 | 1 | 778240 | 778240 |
| A_4 | 1 | 1 | 188416 | 188416 |
| A_2 = T_2 | 1, 2, 3, 4 | 1, 2, 1, 2 | 40, 2464, 12160, 2269696 | Theorem D: same |
| T_4 | 1, 2, 3 | 1, 2, 1 | 736, 2269696, 50323456 | Theorem D: same |

The split count of A_2 at m = 2 (the formula Σ_s C(n,s)(e−1)^{n−s} e^{n(n−1)−s(s−1)+s} N_s(e), where N_s is the zero-diagonal kernel sum) also gives 2464.

## Open questions

1. **Exact realizable set (F).** Theorem A and Baily–Lampert give the necessary conditions: g antitone, g(N) = GR, g ≤ 2g(N), and g constant unless g(N) ≥ 3. Is every such g a profile? Theorem C needs g(N) ≥ (2σ(N) − 1)(g(1) − g(N)). Even the single-jump case with the minimal GR, i.e. the least GR at which the profile "c along N | m, c + 1 otherwise" occurs, is open for N ≥ 3. A_N gives GR = 2N − 1.
2. The largest ratio (g(1) − g(N))/g(N) over all profiles. It is at most C_3 − 1 ≤ 1. The family T_k gives 1/3 in the limit.
