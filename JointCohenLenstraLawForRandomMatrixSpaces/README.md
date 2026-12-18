# Joint Cohen–Lenstra law for random matrix spaces, and the analytic rank of random tensors

New domain: probabilistic algebra (Cohen–Lenstra distributions, coranks of random matrices over F_q, moment methods, random linear spaces of matrices). Our results used: the repository note AnalyticRankOfBilinearMaps (oscillation of analytic rank along extensions; Theorems 1, 2, 3 there), and, for the open questions, IntegralRankAdditivity and IntegralZerosOfRandomPlaneCurves.

## Headline

**Over a fixed F_q, take k independent uniform n×n matrices A_1, …, A_k and let n → ∞. The coranks of all the members Σ v_i A_i, one for each point of P^{k−1}(F_q), become independent, each with the Cohen–Lenstra corank law (Theorem 3).** The proof rests on an exact moment formula valid for every n. It follows that the rank profile of a random k-dimensional rank-metric code is asymptotically multinomial, and that the analytic rank of a random k×n×n tensor has an explicit compound Cohen–Lenstra deficit law (Theorem 4).

On the oscillation phenomenon of AnalyticRankOfBilinearMaps, Theorem 6 shows it is non-generic in a quantitative sense. For a random a×b×c tensor over F_q, analytic rank fails to converge along extensions with probability at most s·2^{s−1}/q, where s = min(a,b,c).

Honest ranking: these are clean, complete, and as far as we can tell new in the stated generality. They are not of top-20 strength, and we would place Theorem 3 around 35–45 of the current top 50. The k = 2 case was known: for a pencil it is the asymptotic independence of eigenspaces (Fulman). The joint-moment lemma that removes the restriction to pencils is short.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Moment duality: for uniform T over F_q, E[bias(T)^k] = P(x_1⊗y_1⊗z_1 + … + x_k⊗y_k⊗z_k = 0). Same for every order d, and over extensions with a trace condition | PROVED |
| 2 | Exact mean 1 − Π(1 − q^{−a_i}) and exact variance (q−1)^{d−1} q^{−Σa_i} Π(1 − q^{−a_i}) of the bias. AR of a random tensor concentrates at −log_q(1 − Π(1 − q^{−a_i})), with relative error O(q^{(min − Σ/2)}) in probability. No Cohen–Lenstra fluctuations in the balanced regime | PROVED |
| 3 | Joint Cohen–Lenstra law: for a random k-dimensional space of n×n matrices over F_q (k, q fixed, n → ∞), the coranks at the [k]_q projective points are asymptotically independent, each with law π_r = q^{−r²}η_∞/η_r². There is an exact finite-n moment formula with error O(q^{−n}). Corollaries: multinomial rank profile; P(all nonzero members invertible) → η_∞(q)^{(q^k−1)/(q−1)}; law of the minimum rank | PROVED |
| 4 | Second-order law of analytic rank for k×n×n tensors: q^n·(k − AR(T))·ln q → (q−1) Σ_{P∈P^{k−1}(F_q)} q^{X_P}, with X_P iid Cohen–Lenstra | PROVED |
| 5 | Poisson law: if a, b → ∞ and c = a+b−2+t, the number of projective rank-one zeros of a random bilinear map F_q^a × F_q^b → F_q^c converges to Poisson(q^{2−t}/(q−1)²). So P(map is nonsingular over F_q) → exp(−q^{2−t}/(q−1)²), a sharp threshold at c = a+b+O(1) | PROVED |
| 6 | Oscillation is non-generic: for uniform T ∈ F_q^{a×b×c}, P(GR(T) < s) ≤ s·2^{s−1}/q with s = min(a,b,c). Outside that event AR_{F_{q^m}}(T) → s. The truncated polynomial-multiplication tensor witnesses GR = s in every characteristic | PROVED |
| 7 | Fixed q, cube n×n×n: the codimension-one obstruction to GR = n (every member of the slice space singular over the algebraic closure) has probability ≤ (q−1)(1−γ_n)/((q^n−1)γ_n) | PROVED (a PARTIAL step toward Question 1) |

Notation throughout: η_r = η_r(q) = Π_{i=1}^r (1 − q^{−i}), η_∞ = lim η_r, γ_n = η_n = P(uniform n×n matrix over F_q is invertible), [k]_q = (q^k − 1)/(q − 1).

---

## 0. Definitions

A d-tensor over F = F_q is T ∈ F^{a_1} ⊗ … ⊗ F^{a_d}, viewed as a multilinear form T(x^1, …, x^d). Fix a nontrivial additive character ψ of F. The **bias** is bias(T) = E_{x^1,…,x^d} ψ(T(x^1,…,x^d)), and the **analytic rank** is AR(T) = −log_q bias(T).

For d = 3 we write B(x,y) ∈ F^c for the bilinear map with ⟨B(x,y), z⟩ = T(x,y,z), and B(x,y) = M(x)y with M(x) a c×b matrix. Then

bias(T) = q^{−(a+b)} #Z(F_q) = q^{−a} Σ_x q^{−rank M(x)},  where Z = {(x,y) : B(x,y) = 0}.

Over F_{q^m} the same definitions are used with ψ∘Tr. GR denotes geometric rank, a + b − dim Z_{F̄} (Kopparty–Moshkovitz–Zuiddam). "Uniform T" means all entries are iid uniform in F_q.

The Cohen–Lenstra corank law on {0,1,2,…} is π_r = q^{−r²} η_∞ / η_r². It is the limiting law of the corank of a uniform n×n matrix over F_q (Fulman, "Random matrix theory over finite fields", Bull. AMS 2002; equivalently the p-rank law of the Friedman–Washington/Cohen–Lenstra distribution).

## 1. Moment duality

**Theorem 1.** Let T be uniform in F_q^{a_1}⊗…⊗F_q^{a_d}. For every k ≥ 1,

E_T[bias(T)^k] = P( Σ_{l=1}^k x^1_l ⊗ … ⊗ x^d_l = 0 ),

where all x^i_l are independent and uniform.

Over F_{q^m}, with T still uniform over F_q and χ = ψ∘Tr, we have E_T[bias_{F_{q^m}}(T)^k] = P(every coordinate of Σ_l x^1_l⊗…⊗x^d_l has trace 0), now with x^i_l uniform over F_{q^m}.

*Proof.* bias(T)^k = E ψ(Σ_l T(x^1_l,…,x^d_l)) = E ψ(⟨T, Σ_l x^1_l⊗…⊗x^d_l⟩), where the expectation runs over k independent tuples. For fixed w, E_T ψ(⟨T, w⟩) = 1 if w = 0 and 0 otherwise, because ⟨T, w⟩ is then uniform. Exchange the two expectations.

Over F_{q^m}, Tr⟨T, w⟩ = Σ_{I} T_I Tr(w_I). This is uniform over F_q unless every Tr(w_I) = 0. ∎

## 2. Mean, variance, concentration

**Theorem 2.** Let T be uniform of format a_1×…×a_d, let Σ = Σ a_i and s = min a_i, and put β = 1 − Π_i (1 − q^{−a_i}). Then:

(a) E bias(T) = β, which is the probability that some x^i is zero.

(b) Var bias(T) = (q−1)^{d−1} q^{−Σ} Π_i (1 − q^{−a_i}).

(c) For every ε ∈ (0,1), P(|bias(T)/β − 1| > ε) ≤ (q−1)^{d−1} q^{2s−Σ}/ε². Hence |AR(T) − (−log_q β)| ≤ log_q(1/(1−ε)) except on an event of that probability. For d = 3 the exponent 2s − Σ is at most −max a_i. For n×n×n tensors this says AR(T) = n − log_q(3 − 3q^{−n} + q^{−2n}) + O_P(q^{−n/2}).

(d) For d = 3, #Z(F_q) = q^a + q^b − 1 + (q−1)² N, where N is the number of projective rank-one points [x⊗y] (x, y ≠ 0) with B(x,y) = 0. The events {B(p) = 0}, p ranging over these points, are pairwise independent, each of probability q^{−c}.

*Proof.* (a) is Theorem 1 with k = 1. A rank-one tensor is zero iff some factor is zero, and the factors are independent.

(b) By Theorem 1 with k = 2, E bias² = P(x^1⊗…⊗x^d = y^1⊗…⊗y^d). The probability that both sides are zero is β². A nonzero rank-one tensor t arises from exactly (q−1)^{d−1} tuples, so P(x^1⊗…⊗x^d = t) = (q−1)^{d−1} q^{−Σ}. There are Π(q^{a_i} − 1)/(q−1)^{d−1} such t, so summing P(·=t)² over them gives (q−1)^{d−1} q^{−Σ} Π(1 − q^{−a_i}). Subtract β².

(c) Chebyshev, together with β ≥ q^{−s}.

(d) Points with x = 0 or y = 0 contribute q^a + q^b − 1. Every other zero (x, y) lies in a class of (q−1)² pairs (αx, βy) with the same projective point [x⊗y]. Distinct such points are linearly independent vectors of F^a⊗F^b, so the values B(p) = T(p,·) are independent and uniform in F^c. ∎

So in every format with max a_i → ∞, the analytic rank of a random tensor concentrates. Its typical value is exactly −log_q P(some factor of a random rank-one tensor vanishes). The Cohen–Lenstra fluctuations of the individual slice ranks average out. Theorem 4 shows where they survive.

## 3. Joint Cohen–Lenstra law for random linear spaces of matrices

Fix q and k ≥ 1. Let A_1, …, A_k be iid uniform in M_n(F_q), and for v ∈ F_q^k put M(v) = Σ v_i A_i. Equivalently, T is a uniform k×n×n tensor. Let S ⊂ F_q^k ∖ {0} be a set of pairwise non-proportional vectors; S may be a full set of representatives of P^{k−1}(F_q). For v ∈ S let X_v = corank M(v) = dim ker M(v).

**Theorem 3.** (a) *Exact moments.* For m = (m_v)_{v∈S} ∈ N^S, let μ = Σ m_v and let I_m = Π_{v∈S} #Inj(F_q^{m_v}, ker M(v)). Then for every n,

E I_m = Σ_{K∈𝒦} [Π_{i=0}^{D(K)−1} (q^n − q^i)] · q^{−nρ(K)},

where 𝒦 is the set of subspaces K ⊆ F^μ = ⊕_v F^{m_v} with K ∩ F^{m_v} = 0 for every v, D(K) = μ − dim K, and ρ(K) is defined in the proof. Moreover ρ(K) ≥ D(K), with equality iff K = 0. Hence E I_m = Π_{i<μ}(1 − q^{i−n}) + O_{μ,q}(q^{−n}) → 1.

(b) *Limit law.* As n → ∞, (X_v)_{v∈S} converges in distribution to independent random variables, each with law π.

*Proof of (a).* I_m counts families Y = (y_{v,j})_{v∈S, j≤m_v} with y_{v,j} ∈ ker M(v) and, for each v, the vectors y_{v,1}, …, y_{v,m_v} linearly independent. Now M(v)y = 𝒜(v⊗y), where 𝒜 : F^k⊗F^n → F^n is defined by 𝒜(e_i⊗y) = A_i y. The map 𝒜 is a uniformly random linear map. So

P(M(v)y_{v,j} = 0 for all v, j) = q^{−n·dim span{v⊗y_{v,j}}}.

View Y as a linear map F^μ → F^n with kernel K. The blockwise independence condition says exactly that K ∈ 𝒦. Let J : F^μ → F^k⊗F^μ be the map e_{v,j} ↦ v⊗e_{v,j}. The space of relations among the v⊗y_{v,j} is J^{−1}(F^k⊗K), so its dimension depends only on K. Set ρ(K) = μ − dim J^{−1}(F^k⊗K). The number of Y with kernel K is #Inj(F^μ/K, F^n) = Π_{i<D}(q^n − q^i). This proves the formula.

For the inequality, let W = F^μ/K and let w_{v,j} be the images of the e_{v,j}. Then ρ(K) = dim span{v⊗w_{v,j}} ⊆ F^k⊗W. Choose a basis b_1, …, b_D of W from among the w's, with b_l = w_{v(l), j(l)}. The tensors v(l)⊗b_l are independent: contracting Σ c_l v(l)⊗b_l = 0 with the dual basis gives c_l v(l) = 0. So ρ ≥ D.

Suppose ρ = D. Then the span equals span{v(l)⊗b_l}. Take any w_{v,j} = Σ c_l b_l. From v⊗w_{v,j} = Σ d_l v(l)⊗b_l, contraction with b_l^* gives c_l v = d_l v(l). So c_l ≠ 0 forces v(l) to be proportional to v, hence equal to v by the choice of S. Thus W_v := span_j w_{v,j} ⊆ B_v := span{b_l : v(l) = v} ⊆ W_v, so W = ⊕_v W_v. Each W_v has dimension m_v because K ∩ F^{m_v} = 0. Hence D = μ and K = 0.

Conversely, K = 0 gives ρ = μ by the same contraction argument. Every K ≠ 0 term is at most q^{n(D−ρ)} ≤ q^{−n}, and 𝒦 is finite and independent of n.

*Proof of (b).* For an F_q-space of dimension X, write f_m(X) = #Inj(F^m, F^X).

*Tightness.* On {X_v ≥ r}, f_r(X_v) ≥ |GL_r(q)|. So P(X_v ≥ r) ≤ E f_r(X_v)/|GL_r(q)|, which by (a) is bounded uniformly in n.

*Uniform integrability.* For X ≥ 2m+2, f_{2m+1}(X) ≥ c_m q^{(2m+1)X} ≥ c_m q^{2mX}. Hence f_m(X)² ≤ q^{2mX} ≤ C_m(1 + f_{2m+1}(X)). Expanding the product over v, the second moments of Π_v f_{m_v}(X_v) are bounded by finite sums of quantities E I_{m′}, which are bounded by (a).

So every subsequential limit law μ̃ on N^S satisfies E_{μ̃} Π_v f_{m_v}(X_v) = 1 for every m.

*Uniqueness.* Let G_m(X) = f_m(X)/|GL_m(q)|, the number of m-dimensional subspaces. Gaussian inversion gives, for integers r and X ≥ 0,

1[X = r] = Σ_{m≥r} (−1)^{m−r} q^{(m−r)(m−r−1)/2} [m choose r]_q G_m(X),

and the sum is finite for each X. Take the product over v ∈ S and integrate against μ̃. Fubini applies because E_{μ̃} Π G_{m_v} = Π 1/|GL_{m_v}(q)| and

Σ_m q^{(m−r)(m−r−1)/2} [m choose r]_q / |GL_m(q)| ≤ C_r Σ_m q^{−m²/2 + O_r(m)} < ∞.

Hence μ̃(r) = Π_v φ(r_v), where φ(r) = Σ_{m≥r} (−1)^{m−r} q^{(m−r)(m−r−1)/2}[m choose r]_q/|GL_m(q)| does not depend on v. So μ̃ is the product of copies of one law on N. The case |S| = 1 is a single uniform matrix, whose limit is π (Fulman). Therefore φ = π, and the full sequence converges. ∎

**Corollary 3.1.** Let k and q be fixed, n → ∞, and L = span(A_1, …, A_k); L has dimension k with probability 1 − O(q^{k−n²}). Then:

(i) The rank profile (N_r)_{r≥0}, with N_r = #{P ∈ P(L)(F_q) : corank = r}, converges to Multinomial([k]_q; π_0, π_1, …).

(ii) P(every nonzero element of L is invertible) → η_∞(q)^{[k]_q}. For k = 2 this is η_∞^{q+1}, which recovers the known probability that a random matrix has no F_q-eigenvalue (η_∞^q) times P(A_2 invertible).

(iii) P(min_{0≠A∈L} rank A ≥ n − r) → (π_0 + … + π_r)^{[k]_q}.

In coding language, L is a random F_q-linear rank-metric code in F_q^{n×n}. Item (i) is the limiting rank-weight distribution, and (iii) is the law of its minimum rank distance.

*Proof.* Theorem 3(b) with S = P^{k−1}(F_q), applying the continuous mapping theorem to finitely many coordinates. Linear independence fails with probability ≤ Σ_{v≠0} P(M(v) = 0) ≤ q^k q^{−n²}. ∎

*Rectangular variant.* For (n+u)×n members the same proof applies with P = q^{−(n+u)ρ}. The limiting moments become q^{−uμ}, and the limit is the independent product of the u-shifted Cohen–Lenstra corank law. We do not write out the details.

## 4. Second-order law of analytic rank in the unbalanced regime

**Theorem 4.** Let T be uniform of format k×n×n over F_q, with k and q fixed and n → ∞. Then

q^n (q^{k−AR(T)} − 1) → Ξ := (q−1) Σ_{P∈P^{k−1}(F_q)} q^{X_P} in distribution, X_P iid ~ π,

and consequently q^n (k − AR(T)) · ln q → Ξ in distribution. The limit Ξ is non-degenerate. Its mean is 2(q^k − 1), since E q^{X} = 2 for X ~ π.

*Proof.* Use the k-slot as x. Then q^{k}·bias = Σ_{v∈F^k} q^{−rank M(v)} = 1 + q^{−n} Σ_{v≠0} q^{X_v}, and Σ_{v≠0} q^{X_v} = (q−1) Σ_P q^{X_P}. Apply Theorem 3(b) and the continuous mapping theorem. Then k − AR = log_q(1 + q^{−n}Ξ_n) = q^{−n}Ξ_n/ln q · (1 + o_P(1)). ∎

Together with Theorem 2, this answers question (A) in both regimes. Balanced formats concentrate with no Cohen–Lenstra trace. When one side is bounded, the deficit k − AR is of order q^{−n} and its rescaled law is a compound of independent Cohen–Lenstra variables over the rational points of P^{k−1}.

## 5. Poisson law for rank-one zeros; the nonsingularity threshold

**Theorem 5.** Fix q and t ∈ Z. Let a, b → ∞ with c = a + b − 2 + t, and let T : F_q^a ⊗ F_q^b → F_q^c be a uniform linear map. Let N be the number of points [x⊗y] of the Segre set Σ ⊂ P(F^a⊗F^b) with T(x⊗y) = 0. Then N → Poisson(λ) with λ = q^{2−t}/(q−1)². Consequently:

P(B(x,y) ≠ 0 for all nonzero x ∈ F_q^a, y ∈ F_q^b) → exp(−q^{2−t}/(q−1)²).

So c − (a+b) → +∞ gives a nonsingular bilinear map over F_q with probability → 1, and c − (a+b) → −∞ gives probability → 0. In code language, a random subspace of F_q^{a×b} of codimension c has minimum rank distance ≥ 2 with this limiting probability.

*Proof.* The k-th factorial moment is

E(N)_k = Σ_{(p_1,…,p_k) distinct in Σ} q^{−c·dim span(p_1,…,p_k)}.

Since |Σ| q^{−c} = (q^a−1)(q^b−1)/((q−1)² q^{a+b−2+t}) → λ, it suffices to show that the tuples with span of dimension r < k contribute o(1). Their total weight is at least the deficit between |Σ|^k q^{−ck} and the count of independent tuples.

Take such a tuple, reorder it so that p_1, …, p_r (with p_i = [x_i⊗y_i]) are independent, and note that p_{r+1}, …, p_k lie in their span. If the x_1..x_r and the y_1..y_r are both independent, then Σ c_i x_i⊗y_i has rank #{i : c_i ≠ 0}. So the only rank-one points of the span are p_1, …, p_r, and the tuple could not have k > r distinct points.

Hence dim span(x_i) ≤ r−1 or dim span(y_i) ≤ r−1. In the first case the number of choices is at most C_k q^{(r−1)a + rb + O(k²)}: choose an (r−1)-dimensional X, r points in P(X), r points y_i, and at most q^{r} choices for each of the k−r extra points in a span of dimension r. Multiplying by q^{−cr} gives

C_k q^{−a + 2r − rt + O(k²)} → 0.

The second case is symmetric, with b → ∞. Since the factorial moments converge to λ^k, the method of moments gives Poisson(λ). The consequence is P(N = 0). ∎

By Theorem 2(d), #Z_T(F_q) = q^a + q^b − 1 + (q−1)²N, so N is exactly the nontrivial part of the analytic-rank count.

## 6. Oscillation along extensions is non-generic

The repository note AnalyticRankOfBilinearMaps (Theorem 2 there) shows the following. AR_{F_{q^m}}(T) converges (to GR) iff some top-dimensional component of Z_{F̄} is defined over F_q. Its Theorem 3 gives a 4×4×4 tensor over every F_q without such a component.

**Theorem 6.** Let T be uniform in F_q^{a×b×c} and s = min(a,b,c). Then

P(AR_{F_{q^m}}(T) has no limit as m → ∞) ≤ P(GR(T) < s) ≤ s·2^{s−1}/q.

If GR(T) = s, then AR_{F_{q^m}}(T) → s. For 4×4×4 the oscillation probability lies in (0, 32/q]; it is positive by the cited Theorem 3, since T itself has probability q^{−64}.

*Proof.* AR and GR are slot-symmetric (cited note, §0), so we may assume a ≤ b ≤ c with (x,y) as inputs.

*Convergence when GR = a.* The component {0}×A^b has dimension b = a + b − GR, so it is a top component, and it is rational. Theorem 2(a) of the cited note gives convergence to GR = a.

*Reduction to boundary-format restrictions.* Let X_T = {([x],[y]) : B(x,y) = 0} ⊂ P^{a−1}×P^{b−1}. Then Z = ({0}×A^b) ∪ (A^a×{0}) ∪ (cone over X_T), so dim Z = max(b, dim X_T + 2). Thus GR < a iff dim X_T ≥ b − 1.

In that case, cut a component of X_T by general divisors to obtain a nonzero effective cycle X″ ⊆ X_T of pure dimension b − 1. Its class in the Chow group of P^{a−1}×P^{b−1} is Σ d_{αβ}[P^{α}×P^{β}] over α + β = b − 1, 0 ≤ α ≤ a−1, 0 ≤ β ≤ b−1. Since [P^α×P^β]·h_1^{α'}h_2^{β'} = δ_{αα'}δ_{ββ'} for α'+β' = b−1 (h_i the hyperplane classes), the coefficient is d_{αβ} = X″·h_1^{α}h_2^{β} ≥ 0. This is the intersection number with α hyperplanes in x and β hyperplanes in y. Not all d_{αβ} are zero, because X″ has positive degree.

Fix such (α, β) with d_{αβ} > 0. Then X″ meets P(U)×P(V) for every U ⊆ F̄^a of codimension α and every V ⊆ F̄^b of codimension β. If it missed one, the product of those Cartier divisors on X″ would be supported on the empty set (Fulton, Intersection Theory, Prop. 2.3 and Ch. 6).

Now fix, for each α ∈ {0, …, a−1}, rational subspaces U_α (codimension α) and V_α (codimension β = b−1−α, so dim V_α = α+1), and a rational projection π : F^c → F^a. Write a′ = a−α and b′ = α+1, so a′ + b′ − 1 = a. If GR(T) < a, then for some α the tensor T_α := π∘T|_{U_α×V_α}, of format a′×b′×a, has a zero (x,y) with x, y ≠ 0 over F̄. Each T_α is uniform in its format.

*The degenerate locus.* Let Deg ⊂ A^N (N = a′b′a) be the set of a′×b′×(a′+b′−1) tensors with a nontrivial zero over F̄. Deg is the image of the irreducible incidence variety I = {(T′,[x],[y]) : B_{T′}(x,y) = 0}, which is a vector bundle of corank a′+b′−1 over P^{a′−1}×P^{b′−1}. So Deg is closed and irreducible, of dimension ≤ N − 1. It is defined over F_p.

Deg ≠ A^N in every characteristic. The polynomial-multiplication tensor (x(t), y(t)) ↦ x(t)y(t) (degrees < a′, < b′, product of degree < a′+b′−1) has no nontrivial zero, because F̄[t] is a domain.

dim Deg = N − 1 in every characteristic. Drop the top coefficient of x(t)y(t). The resulting tensor has exactly one projective zero, (t^{a′−1}, t^{b′−1}): the condition v(x) + v(y) ≥ a′+b′−2 forces v(x) = a′−1 and v(y) = b′−1. So I → Deg has a finite fibre and is generically finite.

Degree bound. A general line {T_0 + τT_1} meets Deg only at points with finite fibres. Those points are solutions in P^1×P^{a′−1}×P^{b′−1} of a′+b′−1 equations of multidegree (1,1,1), in a space of the same dimension. By the multihomogeneous Bézout theorem (Shafarevich, Basic Algebraic Geometry 1, Ch. IV §2) there are at most δ_α := (a′+b′−1)!/((a′−1)!(b′−1)!) of them.

So Deg is a hypersurface of degree ≤ δ_α. It is Frobenius-stable, so its reduced equation can be taken over F_q. By the Schwartz–Zippel bound, P(T_α ∈ Deg) ≤ δ_α/q.

With a′ + b′ − 1 = a, δ_α = a!/((a−α−1)! α!) = a·C(a−1, α). Summing over α gives P(GR < a) ≤ a·2^{a−1}/q. ∎

**Proposition 7 (fixed q, the codimension-one stratum).** Let T be uniform n×n×n over F_q, and let 𝒮 be the event that det M(x) ≡ 0 as a polynomial, i.e. every element of the slice space is singular over F̄. Then

P(𝒮) ≤ (q−1)(1 − γ_n)/((q^n − 1)γ_n) → 0.

The event 𝒮 is exactly the stratum s = 1 of {GR < n}: in the notation of the cited note's Theorem 1, a minimiser with r(Y) = n − 1 and codim Y = 0.

*Proof.* 𝒮 implies N := #{v ∈ F_q^n∖0 : M(v) invertible} = 0. M(v) is uniform for v ≠ 0, so E N = (q^n − 1)γ_n. Non-proportional v, v′ give independent M(v), M(v′), and proportional ones give identical events. Hence Var N = (q^n−1)(q−1)γ_n(1−γ_n). Apply Chebyshev. ∎

## What is new relative to the sources

1. Theorem 1: a direct Fourier identity. The k = 1 case is folklore in the analytic-rank literature (Gowers–Wolf; Lovett, "The analytic rank of tensors and its applications"). We did not find the k-th moment identity stated as a tool for random tensors.
2. Theorem 2: the exact variance and the exact concentration value are, to our knowledge, not stated before. That random tensors have AR ≈ n is folklore (e.g. Lovett; Kazhdan–Ziegler).
3. Theorem 3: the closest known results are Fulman (k = 2, via the eigenspaces of B^{−1}A); Cheong–Huang (arXiv 1812.11728) and Cheong–Kaplan (joint cokernels of P_j(A) for one matrix A); and Wood, Nguyen–Wood (universality of single cokernels). Ours is the k-parameter linear-space version with independent generators, with an exact finite-n formula.
4. Theorem 4: new as far as we know. It is the first exact second-order law for the analytic rank of random tensors.
5. Theorem 5: closest is Loidreau ("Properties of codes in rank metric", arXiv cs/0610057) on minimum rank distance of random codes, and the Gaborit–Zémor style Gilbert–Varshamov analysis. Those concern the rate regime, not the Poisson window at codimension a+b−2+t. We found no Poisson statement.
6. Theorem 6: genericity of GR = min in characteristic 0 is known (Kopparty–Moshkovitz–Zuiddam). New here are the characteristic-free witness, the explicit bound s·2^{s−1}/q, and the link to non-convergence from the AnalyticRankOfBilinearMaps note.
7. Proposition 7: elementary second-moment argument; partial.

## Enumeration-only data

These come from a C++ program kept beside this report (checks.cpp, output in checks_output.txt). They are sanity checks only, not proofs.

- Exhaustive enumeration over F_2 of every 1×2×2, 2×2×2 and 2×2×3 tensor. The bias mean and variance match Theorem 2(a), (b) exactly; for example, 2×2×3 gives mean 0.5078125 and variance 0.003845214844, both equal to the formulas.
- Random pencils, q = 2, n = 14, 40000 samples: number of singular members among the 3 projective points, against Binomial(3, 1 − η_∞):
  - 0: 0.0250 vs 0.0241
  - 1: 0.1767 vs 0.1779
  - 2: 0.4371 vs 0.4382
  - 3: 0.3613 vs 0.3597
- k = 3, n = 14, 20000 samples: all eight cells match Binomial(7, 1 − η_∞) to within 0.004.
- Rank-one zeros, q = 2, a = b = 8, c = 14, 15, 16 (t = 0, 1, 2), 4000 samples each:
  - P(N = 0) = 0.0175, 0.1383, 0.3575, against Poisson with the exact finite mean: 0.0189, 0.1375, 0.3708.
  - The limits exp(−4·2^{−t}) are 0.018, 0.135, 0.368.

## Open questions

1. **Fixed-q genericity.** For fixed q and uniform T ∈ F_q^{n×n×n}, does P(GR(T) < n) → 0 as n → ∞? Equivalently, does P(no rational top component) → 0? Theorem 6 needs q ≫ n·2^n, and Proposition 7 handles only the stratum s = 1. The obstacle is that the strata s ≥ 2 are conditions over F̄, and the certificate in Theorem 6 is a single boundary hyperdeterminant per split.
2. **Boundary hyperdeterminant over a fixed field.** For uniform T of boundary format a′×b′×(a′+b′−1) over F_q, with a′, b′ → ∞, what is lim P(T has no nontrivial zero over F̄)? Theorem 5 at t = 1 gives the upper bound exp(−q/(q−1)²). A heuristic summing over closed points of each degree d, with weight ≈ q^{−d}/d, suggests a zeta-type product, perhaps (1 − q^{−1}) times explicit correction factors. Proving it requires the extension-field version of the counting in Theorem 3, where the span of the products x_i y_j over F_q plays the role of ρ.
3. **Z_p version of Theorem 3.** For A_1..A_k iid Haar in M_n(Z_p) and v ranging over vectors that are pairwise distinct mod p, are the cokernels of Σ v_i A_i asymptotically independent Cohen–Lenstra groups? The moment computation reduces this to showing that, for a subdirect subgroup Γ ⊆ ⊕_v G_v, the span of {(⟨v,w⟩γ_v)_v} has order ≥ |Γ|, with equality only for Γ = ⊕G_v. The basis argument of Theorem 3(a) proves this for elementary abelian G_v only.
4. **Random integral tensors (question C).** For uniform integer tensors of height ≤ H in a fixed format, does P(R_Z(T) > R_Q(T)) → 0? Here R_Z is integral rank in the sense of IntegralRankAdditivity. When c ≥ ab, R_Z = R_Q = ab whenever the third flattening has full rank, which is trivial. Already for 2×2×2 the question is open to us. Generic Q-rank is 3, because Cayley's hyperdeterminant is a nonzero square with probability o(1) by a height-counting argument of the kind used in IntegralZerosOfRandomPlaneCurves, but we have no proof that the Z-rank is then 3.
5. **Amplitude law.** Among the tensors that do oscillate, what is the conditional law of lim sup − lim inf of AR_{F_{q^m}} as q → ∞? By the cited Theorem 2(b) it is ≥ 1.

## Credits

- Fourier/bias framework: Gowers–Wolf; Lovett; Kazhdan–Ziegler.
- Geometric rank: Kopparty–Moshkovitz–Zuiddam. Partition rank versus analytic rank: Cohen–Moshkovitz; Moshkovitz–Zhu.
- Analytic-rank limit theorem being tested: Chen–Ye (Discrete Analysis 2025:27).
- Order-d oscillation: Tanaka (Hexagon 2612.03043).
- Corank law of random matrices over F_q: Fulman (Bull. AMS 2002); Friedman–Washington; Cohen–Lenstra.
- Cokernels of random matrices: Wood (Amer. J. Math. 2019); Nguyen–Wood; Cheong–Huang (arXiv 1812.11728).
- Moment problem: Wood; Sawin–Wood. Here it is replaced by the explicit Gaussian inversion.
- Rank-metric codes: Loidreau (arXiv cs/0610057); Gaborit–Zémor.
- Intersection theory: Fulton, Intersection Theory. Multihomogeneous Bézout: Shafarevich, Basic Algebraic Geometry 1.
- Schwartz–Zippel bound: Schwartz; Zippel; Ore.
- Oscillation results used: the repository note AnalyticRankOfBilinearMaps (Theorems 1, 2, 3).
