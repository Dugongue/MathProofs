# From VP ≠ VNP to varieties without easy equations

> **Status.** Informal written proofs, self-checked, for review. Everything rests on the border form of VP ≠ VNP announced in [hexagon 2611.00954](https://hexagonmath.org/pdf/2611.00954v1). Theorems 1 and 3 follow the method of Chatterjee, Kumar, Ramya, Saptharishi and Tengse (arXiv 2004.14147).

Everything is over C. log = log₂. A circuit has fan-in two and free constants; size = number of gates.

## 1. Input and definitions

**Border size.** `b(f)` is the least size of a circuit over C((ε)) computing f + εg with g ∈ C[[ε]][x]. Always b(f) ≤ size(f).

**Input (H)** (hexagon 2611.00954, Theorem 1.4; AI-written, with a Lean proof, no human review). There are c > 0 and m₀ with b(HC_m) > m^{c (log m)^{1/3}} for all m ≥ m₀. HC_m is the Hamiltonian cycle polynomial, multilinear of degree m in at most m² variables. No value of m₀ is known. The bound holds for all m ≥ m₀, so everything below holds for all large N, with an unknown threshold.

**Equation.** An equation of a closed set V ⊂ A^N is a nonzero polynomial vanishing on V.

**Parameters.** Fix a with 3/4 < a < 1. For N ≥ 2 put L = log N and

- m = ⌈2^{L^a}⌉, q = least prime ≥ m², t = m²q ≤ 2m⁴, so t = 2^{O(L^a)} = N^{o(1)};
- S = S(N) = 2^{(c/2) L^{4a/3}} = N^{(c/2)(log N)^{4a/3 − 1}}, which is superpolynomial in N.

**The generator** G = G_N : A^t → A^N. Seed variables y_{j,β}, j ∈ [m²], β ∈ F_q. Regard [m²] as a subset of F_q. Let κ = ⌈L/log q⌉ − 1 and let p_i (i < N) be the polynomial over F_q of degree ≤ κ whose coefficients are the base-q digits of i. Then

 G_i(y) = HC_m(y_{j, p_i(j)} : j ∈ [m²]).

The variable sets of G_i and G_k, i ≠ k, share at most κ elements, and κ ≤ L^{1−a}/2. Each G_i has degree m and 0/1 coefficients.

**The curve** γ = γ_N : A¹ → A^N. Put Δ = m⌈S⌉ + 1, number the seed variables 0, …, t−1, and set γ(τ) = G(τ^{Δ^0}, τ^{Δ^1}, …, τ^{Δ^{t−1}}). Its degree is at most mΔ^{t−1} = 2^{2^{O(L^a)}} = 2^{N^{o(1)}}, and its coefficients are integers between 0 and m!.

## 2. Results

**Theorem 1 (generator).** For all large N and every nonzero polynomial P in N variables, of any degree:
if b(P) ≤ S(N), then P∘G ≠ 0. If moreover deg P ≤ S(N), then P∘γ ≠ 0.

*Sharper seed.* For every fixed k there is K such that the same construction with m = ⌈2^{K L^{3/4}}⌉ hits every P with b(P) ≤ N^k. The seed then has length 2^{O_k((log N)^{3/4})}.

**Theorem 2 (no easy equations at all).** For all large N, the closure X_N of G(A^t) is an irreducible variety of dimension at most t = N^{o(1)} in A^N, and *every* nonzero polynomial in its ideal, of every degree, has b > S(N).

**Theorem 3 (an unconditional natural-proofs barrier).** Fix 3/4 < α < 1. For large n let N = 2^n and identify A^N with the multilinear polynomials in n variables. Let W_n be the Zariski closure of the multilinear polynomials perm_M(A(x)), where M = ⌈2^{n^α}⌉ and A is an M × M matrix with entries in {x_1,…,x_n} ∪ C. Then every equation of W_n, of any degree, has b > N^{(log N)^η} for some η = η(α) > 0.

Read: polynomial-size tests of any degree cannot separate "permanents of subexponential size" from all polynomials. The previous version assumed an exponential lower bound for the permanent, and has M = poly(n).

**Theorem 4 (win-win).** For all large N and every closed V ⊂ A^N at least one of these holds:

- **(Barrier)** every equation of V has degree > S(N) or border size > S(N);
- **(Explicit)** the curve γ_N is not contained in V. In that case:
  1. for y uniform in {1, …, Δ²}^t, which costs 2^{O((log N)^a)} random bits, Pr[G(y) ∈ V] ≤ 1/Δ;
  2. if V is defined over Q, let p be any prime > Δ^t + 1 and ζ a primitive p-th root of unity. Then the single point γ(ζ) ∈ Z[ζ]^N is outside V. One can take log p = N^{o(1)}.

The objects G, γ and γ(ζ) do not depend on V. Each coordinate of G at an integer seed is a #P function of the seed.

In words: a feasible lower-bound method, even one known only to exist, automatically applies to one fixed explicit object.

**Corollary 5 (instances).** In each case, for all large n, either every equation of degree ≤ S has border size > S, or the named explicit object is hard.

- *(a) Border rank.* N = n³, V = {border rank ≤ r}. Explicit object: the tensor γ(ζ) over a cyclotomic field of degree 2^{n^{o(1)}}, or a random integer tensor made from n^{o(1)} random bits. For r ≤ n²/6 equations of degree at most n⁶ exist (Kumar–Volk, as quoted in arXiv 2607.15848), so for such r the first branch is about circuit size only. For comparison, the field degrees obtained unconditionally there are 2^{Θ(n³ log n)}.
- *(b) Elusive curves.* V = closure of φ(A^s) for a degree-e map φ : A^s → A^N with s < N. Either γ, of degree 2^{N^{o(1)}}, eludes φ, or every annihilator of φ of degree ≤ S has border size > S. One curve serves all φ. Raz asks for an explicit curve of degree 2^{o(N)} eluding all quadratic φ; the unconditional curve of arXiv 2607.15848 has degree 2^{N−1}.
- *(c) Rigidity.* N = n², V = closure of {rank ≤ r plus at most s nonzero entries}.
- *(d) Asymptotic rank.* V = {T ∈ (Cⁿ)^{⊗3} : R̃(T) ≤ r}, which is Zariski closed (arXiv 2411.15789, Theorem 1.2). If Strassen's asymptotic rank conjecture fails in format n, then V is proper for r = n, and either the failure is invisible to every polynomial test of size and degree ≤ S, or γ(ζ) is a counterexample to the conjecture.

**Proposition 6 (structure for free).** Let T be an n × n × n tensor of border rank ρ. There are, with structure constants linear in T:

- a commutative local Gorenstein algebra of dimension 6n + 2 whose multiplication has border rank between ρ and 6ρ + 18n + 4;
- a Lie algebra of dimension 3n, nilpotent of class at most 2, whose bracket has border rank between ρ and 2ρ.

So the explicit tensors in Corollary 5(a) may be taken to be structure tensors of either kind.

## 3. Proofs

**Lemma A (roots, any degree, border).** Let x = (x_1,…,x_ℓ), let Q(x,z) ≠ 0 have b(Q) ≤ s, and let h ∈ C[x] have degree ≤ m, m ≥ 2, with Q(x,h(x)) = 0. Then b(h) ≤ C₀ s m² log m, with C₀ absolute. There is no dependence on deg Q.

This is a case of Bürgisser's theorem on approximate complexity of factors. Here is a direct proof.

*Proof.* Write Q = (z − h)^e R with e ≥ 1 and R(x,h(x)) ≠ 0, and choose a ∈ C^ℓ with R(a,h(a)) ≠ 0. Let a size-s circuit over C((ε)) compute Q + εE₀ with E₀ ∈ C[[ε]][x,z]. Substitute ε = δ^{e+1} in its constants. It now computes Q + δ^{e+1}E, with E over C[[δ]]. Subtract the constant δ^e:

 g = (z − h)^e R + δ^{e+1}E − δ^e, size s + 1, over k' = C((δ)).

Put z = h + δu. Then g(x, h + δu) = δ^e Φ(u), where

 Φ(u) = u^e R(x, h + δu) + δ E(x, h + δu) − 1.

Work in the complete local ring C[[δ, x − a]]. Modulo the maximal ideal, Φ(u) becomes u^e R(a,h(a)) − 1, which has a simple nonzero root u₀, because e ≠ 0 in C. By Hensel's lemma there is u ∈ C[[δ, x − a]] with Φ(u) = 0 and u ≡ u₀. Let w = h + δu. Then g(x,w) = 0 and w ≡ h mod δ. From δ·g_z(x, h + δu) = δ^e Φ_u(u) we get g_z(a, w(a)) = δ^{e−1}·(unit of C[[δ]]) ≠ 0.

So w is a simple root of g over k'[[x − a]]. Newton iteration from the constant w(a) ∈ k', namely w_{j+1} = w_j − g(x,w_j)/g_z(x,w_j), converges quadratically in the (x − a)-adic topology. After O(log m) steps it agrees with w modulo degree m + 1. Throughout, keep only the homogeneous parts of degree 0, …, m in x − a. Then every gate costs O(m²), the derivative g_z costs O(s) gates before truncation, and inverting a truncated series with nonzero constant term costs O(m²). The total is O(s m² log m) gates over k'. The output is the truncation of w. Its coefficients lie in C[[δ]], and at δ = 0 it is the truncation of h, which is h. ∎

**Proof of Theorem 1.** Let P ≠ 0, b(P) ≤ S, and suppose P∘G = 0. Put P_i = P(G_1,…,G_i, z_{i+1},…,z_N). Then P_0 ≠ 0 and P_N = 0, so for some i we have P_{i−1} ≠ 0 and P_i = 0. Fix z_{i+1},…,z_N, and all seed variables not occurring in G_i, to complex constants keeping P_{i−1} nonzero. Write x for the remaining seed variables (those of G_i) and h = HC_m(x). We get

 Q(x,z) = P(G_1|, …, G_{i−1}|, z, constants) ≠ 0 and Q(x, h(x)) = 0.

Each restricted G_k| is multilinear in at most κ variables, so it has size at most 2^{κ+2}. Substituting into a border circuit for P gives a border circuit for Q, since the substituted polynomials have no ε. Hence b(Q) ≤ S + N 2^{κ+2} ≤ S + N² ≤ 2S for large N, because 4a/3 > 1. By Lemma A,

 b(HC_m) ≤ 2C₀ S m² log m ≤ 2^{(c/2)L^{4a/3} + 3L^a + O(1)} < 2^{c L^{4a/3}} ≤ m^{c(log m)^{1/3}},

using 4a/3 > a. For large N we have m ≥ m₀, and this contradicts (H).

If also deg P ≤ S, then P∘G is a nonzero polynomial of degree ≤ mS < Δ in each variable. Distinct monomials then stay distinct under y_i ↦ τ^{Δ^i}, so P∘γ ≠ 0.

*Sharper seed.* With m = ⌈2^{K L^{3/4}}⌉ we have m^{c(log m)^{1/3}} ≥ N^{cK^{4/3}}, while the upper bound for P of border size N^k is N^{max(k,2) + o(1)}. Choose K with cK^{4/3} > max(k,2) + 1. ∎

**Proof of Theorem 2.** The closure of the image of A^t is irreducible of dimension ≤ t. If P vanishes on it then P∘G = 0, so b(P) > S by Theorem 1. ∎

**Proof of Theorem 3.** Choose a with 3/4 < a < α, and let m, t, G be as above for N = 2^n (so L = n). Index coordinates by e ∈ {0,1}^n and consider

 F(y,x) = Σ_e x^e G_e(y) = Σ_e x^e HC_m(y_{j, p_e(j)}).

F is multilinear in x. The x-part of a monomial determines e. Given e, the y-part occurs, with coefficient 1, exactly when it is the monomial of a Hamiltonian cycle in the variables y_{j,p_e(j)}. So the coefficient of a given monomial is 0 or 1 and is computable in time poly(t + n). By Valiant's criterion the family F, indexed by (m,n), is in VNP. By completeness of the permanent in characteristic 0, F is a projection of perm_{M'} with M' ≤ (m + n)^{O(1)} = 2^{O(n^a)} ≤ M for large n; pad with ones on the diagonal to reach M. Fixing y ∈ C^t shows that the coefficient vector G(y) lies in W_n for all y. So every equation P of W_n satisfies P∘G = 0, and b(P) > S(N) = N^{(c/2)(log N)^{4a/3−1}} by Theorem 1. Take 0 < η < 4a/3 − 1. ∎

**Proof of Theorem 4.** Suppose (Barrier) fails. Then V has an equation P with deg P ≤ S and b(P) ≤ S. By Theorem 1, P∘γ ≠ 0, hence γ ⊄ V.

(1) P∘G is nonzero of degree ≤ mS < Δ, so by the Schwartz–Zippel lemma it vanishes at a uniform point of {1,…,Δ²}^t with probability at most Δ/Δ² = 1/Δ. Where it does not vanish, G(y) ∉ V. The number of random bits is about 2t log Δ = 2^{O(L^a)}·polylog N = 2^{O(L^a)}.

(2) Let V be defined over Q. Then the space of polynomials of degree ≤ S in I(V) is spanned by polynomials with rational coefficients. Since P∘γ ≠ 0, one of these, P', has P'∘γ ≠ 0. This is a polynomial in Q[τ] of degree at most S·mΔ^{t−1} < Δ^t. The number ζ has degree p − 1 > Δ^t over Q, so P'(γ(ζ)) ≠ 0. By Bertrand's postulate there is such a p with log p = O(t log Δ) = N^{o(1)}. ∎

**Proof of Corollary 5.** Apply Theorem 4 with the stated N and V. The sets in (a) and (c) are closures of finite unions of images of polynomial maps over Q. In (d), V is closed by the cited theorem, and it is stable under Aut(C), because a field automorphism preserves ranks of all tensor powers. A closed set stable under Aut(C) is defined over Q. In (b), φ may have complex coefficients; only the conclusion γ ⊄ V is used. ∎

**Proof of Proposition 6.** Write T(a,b,c) = Σ T_{ijk} a_i b_j c_k. Let U = C^{3n} with coordinates (a,b,c), and let f be the symmetric trilinear form on U obtained by summing T over the six orders of its arguments. Put A = C·1 ⊕ U ⊕ U* ⊕ C·ω, with unit 1, with U × U → U* given by f, with U × U* → C·ω the pairing (in both orders), and all other products of non-unit summands zero. It is commutative. It is associative, because the only nonzero triple product of non-unit elements is u·v·w = f(u,v,w)ω, which is symmetric. It is local with socle C·ω: an element of U killed by U* is zero, an element of U* killed by U is zero, and in the same way no combination of them with a nonzero U or U* part is killed by everything. So it is Gorenstein. Its dimension is 6n + 2. Restricting the multiplication to U × U, projecting to U* and then restricting to the a, b, c parts gives T, so the border rank is at least ρ. For the upper bound, f costs 6ρ, the two unit products cost 2(6n + 2), and the pairings cost 2·3n.

For the Lie algebra take C^n ⊕ C^n ⊕ C^n with [a_i, b_j] = Σ_k T_{ijk} c_k and c central. The Jacobi identity is trivial, the bracket restricts to T, and antisymmetry costs a factor of two. ∎

## 4. What is cited

- (H): hexagon 2611.00954, Theorem 1.4.
- Valiant's criterion, VNP-completeness of the permanent, Schwartz–Zippel.
- Corollary 5 only: arXiv 2411.15789 (closedness of asymptotic rank sublevel sets); Kumar–Volk degree bound, as quoted in arXiv 2607.15848.

## 5. Prior art

- **Closest: Chatterjee, Kumar, Ramya, Saptharishi, Tengse, arXiv 2004.14147 (and 2012.07056).** They prove that if the permanent needs exponential size, VNP has no efficient equations. In the approximative version the equations may have any degree. Theorems 1 and 3 follow their method. New here: the hypothesis is replaced by the proved bound (H), and the parameters are worked out for a bound that is only slightly superpolynomial. The price is M = 2^{n^α} in place of poly(n).
- Kabanets–Impagliazzo (the generator), Nisan–Wigderson (the design), Bürgisser (Lemma A). Forbes–Shpilka–Volk and Grochow–Kumar–Saks–Saraf (natural proofs versus hitting sets).
- arXiv 2607.15848 and Kumar–Lokam–Patankar–Sarma: unconditional, but with exponential-degree curves or fields. arXiv 2610.08504: explicit border rank 3n − o(n).
- I did not find the win-win of Theorem 4 or its cyclotomic form. The search covered arXiv and the web, title and abstract search on hexagonmath.org, and the repository index. It was not exhaustive.

## 6. Not proved, and weakest step

- **Weakest step: the alternative in Theorem 4 is not decided for any interesting V.** Both branches may hold at once. Where small equations are known the explicit branch gives nothing new: flattenings stop near 2n for border rank, and products of disjoint minors give rigidity only of order n²/r².
- Everything rests on (H), which has not been reviewed by humans, and inherits its unknown threshold.
- In Theorem 4 the equations must have degree ≤ S. Theorems 1–3 have no degree limit.
- "Explicit" here means few random bits, or a field of degree 2^{N^{o(1)}}. It does not mean polynomial time. Restricting scalars from Q(ζ) to Q multiplies the side of the tensor by 2^{N^{o(1)}}, so no useful integer tensor of polynomial size follows.
- For ω itself the method gives nothing: if ω > 2, the matrix multiplication tensor is already an explicit tensor of large asymptotic rank.
- Characteristic p: Lemma A uses e ≠ 0 in the field, so only characteristic 0 is treated.
