# Cap sets: a partially symmetric barrier at the Ellenberg–Gijswijt constant

**Status of the ProofAtlas problem (exact growth constant of maximal cap sets in F_3^n): open.** We do not determine c. We prove a sharp obstruction: every upper-bound method that only needs a cap to give a restriction of the form (A, A, C) of the cap-set tensor is stuck at the Ellenberg–Gijswijt constant Γ = 2.7551…. In characteristic 3, only methods that use the full three-leg symmetry can get below Γ. We also isolate the characteristic-3 mechanism that makes full symmetry different.

## Results

| # | Statement | Status | Inputs |
|---|---|---|---|
| 1 | For all n ≥ 1, Q_{(2,1)}(T_{n+1}) ≥ M(n). Here Q_{(2,1)} is the largest unit tensor reachable by maps (A, A, C), and M(n) is the largest tricolored sum-free family in F_3^n. | PROVED | elementary |
| 2 | The asymptotic (2,1)-symmetric subrank of the cap-set tensor equals Γ. Hence any function that is monotone under (A, A, C) restrictions and normalized on unit tensors cannot prove c < Γ. | PROVED | Item 1; Kleinberg–Sawin–Speyer with Norin and Pebody; slice-rank bound (all KNOWN) |
| 3 | Combinatorial (A, A, C) restrictions of T_n to unit tensors are exactly caps. So the gain in Item 1 comes entirely from linear maps. | PROVED | elementary |
| 4 | Characteristic-3 cubic lemma. For a symmetric 3-tensor f in characteristic 3, f(v,v,v) = Σ_a f_{aaa} v_a^3 in every basis. Consequently the diagonal of any fully symmetric restriction comes only from diagonal entries. If all f_{aaa} = 0 then Q_s(f^{⊗n}) = 0 for every n, while Q(f) ≥ 1 whenever f ≠ 0. The characteristic hypothesis in the Christandl–Fawzi–Ta–Zuiddam equality Q̃_s = Q̃ cannot be dropped for order 3 in characteristic 3. | PROVED | elementary |
| 5 | Structure of fully symmetric restrictions of T_n: T_n(u,v,w) = τ(uvw) in F_3[F_3^n]; T_n(u,u,u) = ε(u); the unit group of augmentation 1 acts on T_n and is transitive on {ε = 1}; Q_s(f) ≤ SR(f restricted to K_f) + 2 for every symmetric f in characteristic 3, where K_f = {v : f(v,v,v)=0}. | PROVED | elementary |
| 6 | r(n) ≤ Q_s(T_n) ≤ Q_{(2,1)}(T_n) ≤ Q(T_n) ≤ SR(T_n) ≤ 3·Γ^n. Hence c ≤ Q̃_s(T) ≤ Γ. | PROVED (assembled from KNOWN parts) | Tao's slice-rank formulation of Ellenberg–Gijswijt |
| 7 | Q_s(T_1) = 2 = r(1) and Q_s(T_2) = 4 = r(2). | enumeration only | C++ exhaustive search |
| 8 | Is Q_s(T_n) = r(n) for all n? Equivalently, can linear fully symmetric restrictions ever beat caps? | OPEN | |

## 0. Definitions

Write G_n = F_3^n. The **cap-set tensor** is

T_n = Σ_{p+q+s=0} e_p ⊗ e_q ⊗ e_s ∈ (F_3^{G_n})^{⊗3}, so that T_n(u,v,w) = Σ_{p+q+s=0} u(p) v(q) w(s)

for functions u, v, w : G_n → F_3. Here T_n = T_1^{⊗n}. We write T = T_1.

The **unit tensor** is ⟨k⟩ = Σ_{i=1}^k e_i⊗e_i⊗e_i. For a 3-tensor f in V⊗V⊗V and linear maps A, B, C : V → F^k, write (A⊗B⊗C)f for the image. We use the following invariants:

* **Subrank** Q(f): the largest k with (A⊗B⊗C)f = ⟨k⟩ for some A, B, C.
* **(2,1)-symmetric subrank** Q_{(2,1)}(f): the same with A = B.
* **Symmetric subrank** Q_s(f): the same with A = B = C. This is Definition 2.2 of Christandl, Fawzi, Ta, Zuiddam, *Symmetric subrank of tensors and applications*, arXiv:2104.01130.

Dually, (A⊗B⊗C)f = ⟨k⟩ means there are vectors a_i, b_i, c_i (i ≤ k) in the dual space with f(a_i, b_j, c_l) = [i=j=l]. Here a_i is the i-th row of A, and similarly for b_i and c_i. In the (A, A, C) case b_i = a_i. In the fully symmetric case all three families coincide.

A restriction is **combinatorial** if every row is a standard basis vector e_p.

Asymptotic versions are Q̃(f) = lim Q(f^{⊗n})^{1/n}, and similarly for Q̃_{(2,1)} and Q̃_s. These are supermultiplicative, so the limits exist by Fekete's lemma and equal the suprema.

**Further notation.**

* SR denotes slice rank.
* r(n) is the largest size of a cap in G_n, that is, a set with no three distinct elements summing to 0.
* c = lim r(n)^{1/n}.
* A **tricolored sum-free family** is a family (x_i, y_i, z_i)_{i≤k} in G_n^3 with x_i+y_j+z_l = 0 if and only if i=j=l. M(n) is its largest size.
* Γ = min_{t>0} (1+t+t^2) t^{-2/3} = 2.7551046….

A cap A gives the combinatorial fully symmetric restriction with a_p = e_p (p ∈ A). For p, q, s ∈ A, p+q+s=0 forces p=q=s, and p+p+p=0 always. Hence r(n) ≤ Q_s(T_n).

## 1. Theorem 1 (two-leg symmetric restrictions reach every tricolored family). PROVED

**Statement.** For every n ≥ 1, Q_{(2,1)}(T_{n+1}) ≥ M(n). The same holds over any field of characteristic different from 2, with T_n read as a 0/1 tensor.

**Proof.** Let (x_i, y_i, z_i)_{i≤k} be tricolored sum-free in G_n, with k = M(n). Write points of G_{n+1} as (v, t) with v ∈ G_n and t ∈ F_3. Define

a_i = e_{(x_i,0)} + e_{(y_i,1)},  c_i = 2·e_{(z_i,2)}.

For any i, j, l,

T_{n+1}(a_i, a_j, c_l) = 2 Σ_{P ∈ {(x_i,0),(y_i,1)}} Σ_{Q ∈ {(x_j,0),(y_j,1)}} [P + Q + (z_l,2) = 0].

Look at the last coordinate.

* The choice (x_i, x_j) gives 0+0+2 = 2 ≠ 0.
* The choice (y_i, y_j) gives 1+1+2 = 1 ≠ 0.
* The two mixed choices give 0+1+2 = 0 and 1+0+2 = 0.

Hence

T_{n+1}(a_i,a_j,c_l) = 2([x_i+y_j+z_l=0] + [y_i+x_j+z_l=0]) = 2(δ_{ijl} + δ_{jil}) = 4δ_{ijl} = δ_{ijl}

in F_3. In characteristic ≠ 2, replace the factor 2 in c_i by 1/2. Let A and C be the maps with rows a_i and c_i. Then (A⊗A⊗C)T_{n+1} = ⟨k⟩. ∎

The only arithmetic used is that the two mixed orderings contribute 2δ, and 2 is invertible. The fully symmetric analogue puts three tagged points in one vector. It fails because the six orderings contribute 6δ = 0 (Lemma 4).

## 2. Theorem 2 (Q̃_{(2,1)}(T) = Γ, and the obstruction). PROVED

**Statement.** lim_n Q_{(2,1)}(T_n)^{1/n} = Γ.

Let F be any function from 3-tensors over F_3 to the reals that satisfies:

* F(g) ≤ F(f) whenever g = (A⊗A⊗C)f;
* F(⟨k⟩) ≥ k.

Then liminf_n F(T_n)^{1/n} ≥ Γ. In particular no such F proves c < Γ through r(n) ≤ F(T_n).

**Proof.** *Lower bound.* We use the theorem of Kleinberg, Sawin and Speyer, *The growth rate of tri-colored sum-free sets*, Discrete Analysis 2018:12, arXiv:1607.00047. It shows M(n) ≥ Γ^{n-o(n)}, conditional on a conjecture about a maximum-entropy distribution on triples. That conjecture was proved by S. Norin, arXiv:1608.01732, and by L. Pebody, *Proof of a conjecture of Kleinberg–Sawin–Speyer*, Discrete Analysis 2018:13, arXiv:1608.05740. (KNOWN.) By Theorem 1, Q_{(2,1)}(T_{n+1}) ≥ Γ^{n-o(n)}.

*Upper bound.* Q_{(2,1)} ≤ Q ≤ SR, and slice rank does not increase under (A⊗B⊗C). We use Tao's symmetric formulation of the Ellenberg–Gijswijt argument (T. Tao, blog post of 18 May 2016; Blasiak, Church, Cohn, Grochow, Naslund, Sawin, Umans, *On cap sets and the group-theoretic approach to matrix multiplication*, Discrete Analysis 2017:3, Section 4). It gives SR(T_n) ≤ 3·#{m ∈ {0,1,2}^n : Σ m_t ≤ 2n/3} ≤ 3Γ^n. (KNOWN.) Hence Q_{(2,1)}(T_n)^{1/n} → Γ.

*Obstruction.* Theorem 1 gives (A⊗A⊗C)T_{n+1} = ⟨M(n)⟩. Hence F(T_{n+1}) ≥ F(⟨M(n)⟩) ≥ M(n) ≥ Γ^{n-o(n)}. ∎

**Interpretation.** A cap gives a fully symmetric restriction. Slice rank, partition rank and every point of the asymptotic spectrum are monotone under arbitrary (A, B, C) restrictions. It was already KNOWN that such methods cannot beat Γ, because of tricolored families (Blasiak et al., loc. cit.). Theorem 2 strengthens this. Even a method that is monotone only under (A, A, C) restrictions, and so sees that two legs of the cap restriction coincide, still cannot beat Γ. Any proof of c < Γ through tensor restrictions must use the coincidence of all three legs.

## 3. Proposition 3 (combinatorial two-leg restrictions are caps). PROVED

**Statement.** Suppose rows e_{p_i} and e_{s_i} (i ≤ k) give (A⊗A⊗C)T_n = ⟨k⟩. Then s_i = p_i for all i, and {p_i} is a cap of size k. Conversely every cap arises this way.

**Proof.** The diagonal condition gives p_i + p_i + s_i = 0, so s_i = -2p_i = p_i. Distinct i give distinct p_i: if p_i = p_j with i ≠ j, then T(e_{p_i}, e_{p_j}, e_{s_i}) = [3p_i = 0] = 1 ≠ 0. Now take p_i, p_j, p_l summing to 0 with indices not all equal. Then T(a_i, a_j, c_l) = [p_i+p_j+p_l=0] = 1, a contradiction. So {p_i} is a cap. The converse is the remark at the end of Section 0. ∎

Thus, combinatorially, two-leg symmetry already forces caps. The jump from caps to Γ in Theorem 1 is entirely due to linear (non-combinatorial) rows.

## 4. Lemma 4 (the characteristic-3 cubic lemma). PROVED

**Statement.** Let F have characteristic 3 and let f ∈ V^{⊗3} be symmetric. Then:

* (a) In every basis, f(v,v,v) = Σ_a f_{aaa} v_a^3. Hence v ↦ f(v,v,v) is additive, and K_f = {v : f(v,v,v) = 0} is a subspace.
* (b) In any symmetric restriction (u_i)_{i≤k} with f(u_i,u_j,u_l) = δ_{ijl}, we have f(u_i,u_i,u_i) = Σ_a f_{aaa} u_i(a)^3 = 1. The u_i are linearly independent.
* (c) If f_{aaa} = 0 for all a in some basis, then Q_s(f^{⊗n}) = 0 for every n.

In particular, take h = Σ_{π∈S_3} e_{π(1)}⊗e_{π(2)}⊗e_{π(3)} over any field of characteristic 3. Then Q̃_s(h) = 0 < 1 ≤ Q̃(h).

**Proof.** (a) Expand f(v,v,v) = Σ_{a,b,c} f_{abc} v_a v_b v_c and group by the multiset {a,b,c}.

* Three distinct indices occur in 6 orderings. These are equal by symmetry, so they contribute 6(…) = 0.
* Exactly two equal indices occur in 3 orderings, contributing 3(…) = 0.
* Only a = b = c remains.

Additivity follows from (x+y)^3 = x^3 + y^3. Also f(λv,λv,λv) = λ^3 f(v,v,v), so K_f is closed under scalars.

(b) The first claim is (a) applied to the diagonal condition. For independence, suppose Σ λ_i u_i = 0. Then for each j, 0 = f(u_j, u_j, Σ λ_i u_i) = λ_j.

(c) The tensor power f^{⊗n} is symmetric. Its diagonal entries in the product basis are products of diagonal entries of f, hence all 0. By (a), f^{⊗n}(v,v,v) = 0 for every v, so by (b) no symmetric restriction to ⟨1⟩ exists.

For h, the diagonal entries are 0 and h ≠ 0. So Q(h^{⊗n}) ≥ 1 for every n, while Q_s(h^{⊗n}) = 0. ∎

**Consequence.** Theorem 3.4 of Christandl–Fawzi–Ta–Zuiddam proves Q̃_s(f) = Q̃(f) for symmetric f. As we read it, it is stated over algebraically closed fields of characteristic at least k+1, where k is the order. The tensor h shows that this hypothesis cannot be removed for k = 3 in characteristic 3. Their method combines a gadget of the form h with a block-diagonal map and gains a factor k! = 6, which is 0 here.

For the cap-set tensor, Lemma 4 means the following. The diagonal value of a fully symmetric restriction is forced to come from the diagonal entries T_n(e_p,e_p,e_p) = [3p=0] = 1. The "rainbow" contributions that build ⟨k⟩ out of a tricolored family in Theorem 1 always cancel in groups of six.

## 5. Proposition 5 (structure of fully symmetric restrictions of T_n). PROVED

Let R = F_3[G_n] be the group algebra, with basis g^p (p ∈ G_n). Identify a function u with Σ_p u(p) g^p. Let ε(u) = Σ_p u(p) be the augmentation and τ(u) = u(0) the identity coefficient.

**Statement.**

* (a) T_n(u,v,w) = τ(uvw).
* (b) u^3 = ε(u)·1 for every u ∈ R. Hence u is a unit if and only if ε(u) ≠ 0, and T_n(u,u,u) = ε(u).
* (c) For every h ∈ R with ε(h) = 1, the map u ↦ hu satisfies T_n(hu, hv, hw) = T_n(u,v,w). These maps act simply transitively on {u : ε(u) = 1}.
* (d) In every symmetric restriction (u_i) of T_n, all u_i are units. After multiplying every u_i by u_1^{-1}, and by -1 where needed, we may assume u_1 = 1 and ε(u_i) = 1 for all i.
* (e) For any symmetric f in characteristic 3, Q_s(f) ≤ SR(f restricted to K_f) + 2. For f = T_n, K_f is the augmentation ideal I = ker ε.

**Proof.**

(a) The coefficient of g^0 in uvw is Σ_{p+q+s=0} u(p)v(q)w(s).

(b) The Frobenius map is a ring endomorphism in characteristic 3. Hence u^3 = Σ u(p)^3 g^{3p} = Σ u(p) g^0 = ε(u). If ε(u) ≠ 0, then u·(u^2/ε(u)) = 1. If ε(u) = 0, then u is nilpotent. The last claim follows from (a) with u^3 = ε(u).

(c) T_n(hu,hv,hw) = τ(h^3 uvw) = τ(uvw) by (b). Transitivity: the element u itself sends 1 to u.

(d) This follows from (b), (c) and Lemma 4(b). Scaling by -1 multiplies every value by -1 and keeps the zero pattern.

(e) Normalize f(u_i,u_i,u_i) = 1. Over F_3, scale u_i by its diagonal value. Over a general field of characteristic 3, scale by the inverse cube root when it exists; F_3 is the case needed here. Put w_i = u_i - u_1 for 2 ≤ i ≤ k. By Lemma 4(a), f(w_i,w_i,w_i) = 1 - 1 = 0, so w_i ∈ K_f.

Expand f(w_a, w_b, w_c) multilinearly. Every term that mixes the index 1 with an index different from 1 vanishes. If (a,b,c) are not all equal, the result is 0 - 0 + 0 - f(u_1,u_1,u_1) = -1. If a = b = c, the result is 1 - 1 = 0. Thus the restriction of f to the span of w_2, …, w_k is D - J. Here D = ⟨k-1⟩, and J = (Σ e_a)^{⊗3} has slice rank 1. The w_i are independent by Lemma 4(b).

Slice rank is subadditive, and SR(⟨k-1⟩) = k-1 (Tao, loc. cit.). Hence SR(f restricted to K_f) ≥ SR(D - J) ≥ k - 2. For T_n, K_f = ker ε by (b). ∎

Part (e) does not improve the exponent for T_n. In the monomial basis t^m of R, where t_j = g_j - 1, we have τ(t^m) = (-1)^{|m|} for m ∈ {0,1,2}^n. The degree argument of Ellenberg–Gijswijt applies unchanged to monomials of positive degree.

## 6. Proposition 6 (the sandwich). PROVED from KNOWN parts

r(n) ≤ Q_s(T_n) ≤ Q_{(2,1)}(T_n) ≤ Q(T_n) ≤ SR(T_n) ≤ 3Γ^n. The inequalities follow from Section 0, the definitions, and Section 2. Hence c ≤ Q̃_s(T) ≤ Q̃_{(2,1)}(T) = Q̃(T) = Γ.

The barrier relevant to fully symmetric tensor methods is therefore exactly Q̃_s(T), and Q̃_s(T) ∈ [c, Γ]. A proof that Q̃_s(T) < Γ would prove c < Γ. A proof that Q̃_s(T) = Γ would show that no method monotone under symmetric linear restrictions can improve the Ellenberg–Gijswijt bound.

## Enumeration-only data

None of the following is a proof of a general statement.

* **Exhaustive computation of Q_s(T_1) = 2 and Q_s(T_2) = 4** (program `qs_small.cpp`). Using Proposition 5(d), the search fixes u_1 = 1 and ε(u_i) = 1. For n = 2, 756 candidate vectors satisfy τ(u) = τ(u^2) = 0. Branch and bound over families satisfying all pair and triple conditions gives a maximum of 4. This equals r(2). The program prints an optimal family, which is a cap.
* **Exhaustive computation of M(1) = 2 and M(2) = 4, and check of Theorem 1** (program `partial_sym_check.cpp`). The vectors of Theorem 1 were built for the maximal tricolored families. Direct computation verifies T_{n+1}(a_i,a_j,c_l) = δ_{ijl} for all index triples, with zero violations for n = 1 and n = 2.
* **Randomized greedy search for n = 3** (program `qs_sparse3.cpp`). The search runs over vectors with support at most 3 and ε = 1, for 60 seconds with seed 1. It found families of size 8 only, below r(3) = 9. This reflects the weakness of the heuristic, not a bound.

All programs compile with `g++ -O2 -std=c++17` and run in well under two minutes.

## Open questions

1. Is Q_s(T_n) = r(n) for every n? This is true for n ≤ 2 by the enumeration above. If it holds, the cap-set constant c equals the asymptotic symmetric subrank of the 3×3×3 tensor T over F_3. Comparing with Theorem 2, it would give a symmetric tensor in characteristic 3 whose asymptotic symmetric subrank is strictly smaller than its asymptotic subrank if and only if c < Γ.
2. Determine Q̃_s(T) in [c, Γ]. Is there a fully symmetric linear construction with Q_s(T_n) > r(n) for some n? Such a construction would have to produce its diagonal from the augmentation alone (Lemma 4 and Proposition 5(b)).
3. Is there an intermediate class of operations, between (A, A, C) and (A, A, A), whose barrier lies strictly between c and Γ? One candidate is symmetric restrictions followed by symmetric degenerations.

## Relation to earlier work

The tricolored barrier is due to Blasiak, Church, Cohn, Grochow, Naslund, Sawin and Umans (Discrete Analysis 2017:3). Its sharpness at Γ is due to Kleinberg–Sawin–Speyer together with Norin and Pebody. It shows that methods monotone under arbitrary restrictions cannot beat Γ. Christandl–Vrana–Zuiddam (*Universal points in the asymptotic spectrum of tensors*, arXiv:1709.07851) place this in the asymptotic spectrum.

Symmetric subrank and the equality Q̃_s = Q̃ outside small characteristic are due to Christandl–Fawzi–Ta–Zuiddam (arXiv:2104.01130). The present note adds two things for the cap-set tensor in characteristic 3, where that equality is not available:

* the two-leg version of the barrier (Theorems 1 and 2);
* the characteristic-3 mechanism (Lemma 4, Proposition 5) that separates the fully symmetric problem.

On the lower-bound side, the current constructive records are 2.2297226729 in an earlier note of ours and 2.230431461 in ZeHua Lu, *A Constructive Lower Bound for the Growth Constant of Ternary Cap Sets*, arXiv:2611.30110v2 (December 2026). We did not check either here. The upper bound remains Γ = 2.7551046… from Ellenberg–Gijswijt (*On large subsets of F_q^n with no three-term arithmetic progression*, Annals of Mathematics 185 (2017)).
