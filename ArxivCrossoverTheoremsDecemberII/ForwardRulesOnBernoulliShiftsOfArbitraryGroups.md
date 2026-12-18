# Forward rules on Bernoulli shifts of arbitrary groups

## Headline

**Theorem 1.** Fix a countable group Γ, elements s_1,…,s_d of Γ, and a non-Dirac standard base. If some nonempty positive word in the s_i equals the identity, the Bernoulli shift carries a nonconstant deterministic forward rule, and it can even be a finite block code. If no such word exists, every forward rule is almost surely constant provided either ⟨s_1,…,s_d⟩ is amenable or every s_i is a positive word in some free basis of a free subgroup. So the answer is exact for every amenable group and for every d = 1. It is also exact for every tuple lying in the positive cone of a free basis, which covers the repository theorem FreeGroupForwardRules (#20). Whether the ambient group is sofic plays no role. In particular the theorem holds for the non-sofic hyperbolic groups with property (T) of Lee–Miasnikov.

**Where it ranks.** Honestly about #18–25. It turns #20 from one example into a sharp dichotomy: the obstruction is exactly "the identity is a positive word", proved in the amenable and free-positive regimes. It also gives a universal converse. It is not a new hard theorem at the level of the top 10. The general non-amenable case is left as a precise conjecture (Conjecture 5.1).

**Lee–Miasnikov (arXiv 2612.27504).** The property (T) argument checks out line by line: transfer lemma, both local certificates, the sum-of-squares identity, the several-components extension, and the letter-walk bound with condition (E) for the odd model. Non-soficity is **not proved in that paper**; it is imported from Part I (arXiv 2612.02155, Theorem C(2)). I checked the algebraic certificate there and the deduction "not directly finite ⇒ not sofic ⇒ not residually finite"; both are correct. What carries the weight is Part I's probabilistic Theorem A and its extension to bounded perturbations (hyperbolicity plus root separation), which I did not re-derive. Gromov's question was already answered by earlier announced constructions (OpenAI's direct-finiteness counterexample with the hyperbolicity proof of Mghirbi–Douglas, Sandhu–Thom, Jaikin-Zapirain), so the new content of 2612.27504 is property (T) and (FA) for such groups, not the first non-sofic hyperbolic group.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Restriction lemma: a forward rule over s_1,…,s_d on a Bernoulli Γ-shift is a forward rule on a Bernoulli shift of Λ = ⟨s_1,…,s_d⟩ | PROVED |
| 2 | Universal converse: if some nonempty positive word in the s_i is trivial, a nonconstant forward rule exists, as a finite block code holding everywhere, on every non-Dirac Bernoulli shift of every group | PROVED |
| 3 | Amenable rigidity: if Λ is amenable and no nonempty positive word is trivial, every forward rule is a.s. constant | PROVED (cites CPE of amenable Bernoulli shifts and two-sided Følner sets) |
| 4 | Recoding lemma: if every s_i is a nonempty positive word in t_1,…,t_k and the t-tuple is rigid, so is the s-tuple. With #20: every s-tuple inside the positive cone of a free basis of a free subgroup is rigid | PROVED (uses the repository theorem FreeGroupForwardRules) |
| 5 | Theorem 1, combining 1–4; exact for amenable Λ, for d = 1, and for free-positive tuples; independent of soficity of Γ | PROVED |
| 6 | Verification report on Lee–Miasnikov II, arXiv 2612.27504 | (T)/(FA) part checked; non-soficity imported, partially checked |
| 7 | Conjecture: rigid if and only if no nonempty positive word in the s_i is trivial, for every group | OPEN |
| 8 | Connection of Kegel's Khovanov torsion or the Bodirsky–Hubička–Konečný Ramsey counterexample to the repository results on mapping degrees (#26, #27) | OPEN (no sharp result found; see §6) |

---

## 1. Setting and definitions

Let Γ be a countable group and (Ω, μ) a standard probability space with μ not a point mass. The Bernoulli shift is (Ω^Γ, μ^Γ) with action (g·ω)(h) = ω(hg), the convention of the repository note FreeGroupForwardRules. Fix a tuple S = (s_1,…,s_d) of elements of Γ with d ≥ 1, a finite set A and a function F: A^d → A.

A *forward rule solution* is a measurable Z: Ω^Γ → A with

  (1) Z(ω) = F(Z(s_1·ω), …, Z(s_d·ω)) for μ^Γ-a.e. ω.

Write Z_g(ω) = Z(g·ω). Since s·(g·ω) = (sg)·ω, applying (1) at g·ω and intersecting countably many conull sets gives, on one conull set, Z_g = F(Z_{s_1 g}, …, Z_{s_d g}) for every g ∈ Γ.

The tuple S is **rigid** on Γ if, for every base, every A and every F, every solution of (1) is a.s. constant. The **positive semigroup** P⁺(S) is the set of products s_{i_1}⋯s_{i_m} with m ≥ 1. S is **acyclic** if e ∉ P⁺(S). Equivalently, the digraph on Γ with arcs g → s_i g has no directed cycle, since a directed cycle through g reads w g = g for some w ∈ P⁺(S).

The repository theorem FreeGroupForwardRules says: if Γ = F_d and S is a free basis, S is rigid, for every standard base.

## 2. Item 1: restriction to the generated subgroup (PROVED)

Let Λ = ⟨s_1,…,s_d⟩. The orbits of right multiplication by Λ on Γ are the left cosets hΛ. Choose a transversal R and send ω ↦ (ω_λ)_{λ∈Λ} with ω_λ = (ω(rλ))_{r∈R} ∈ Ω^R. Then (λ'·ω)_λ = (ω(rλλ'))_r = ω_{λλ'}. So, as a Λ-system, (Ω^Γ, μ^Γ) is isomorphic to the Bernoulli Λ-shift with base (Ω^R, μ^R), in the same convention. That base is standard and not a point mass. Equation (1) involves only the action of the s_i ∈ Λ. Hence S is rigid on Γ for a given base if S is rigid on Λ for the base Ω^R. Conversely, every construction on Λ with a general base transfers to Γ. ∎

In particular rigidity is a property of the marked group (Λ, S). Soficity, residual finiteness or property (T) of the ambient Γ is irrelevant.

## 3. Item 2: the universal converse (PROVED)

**Proposition 2.** Suppose s_{i_1}s_{i_2}⋯s_{i_m} = e for some m ≥ 1. There are an alphabet A, a map F and a measurable nonconstant Z satisfying (1) **for every** ω. Moreover Z depends on finitely many coordinates.

*Proof.* Put p_0 = e and p_k = s_{i_1}⋯s_{i_k} for 1 ≤ k ≤ m−1, and let W = {p_0,…,p_{m−1}} ⊂ Γ (as a set). Every w ∈ W has the form w = w's_j with w' ∈ W:
- p_k = p_{k−1}s_{i_k} for 1 ≤ k ≤ m−1;
- p_0 = e = p_{m−1}s_{i_m}.

For each w ∈ W fix such a pair (j(w), w'(w)). Choose a measurable B ⊂ Ω with 0 < μ(B) < 1. Let A = {0,1}^W and define Z(ω) = (1_B(ω(w)))_{w∈W}.

Then Z(s_j·ω) = (1_B((s_j·ω)(v)))_{v∈W} = (1_B(ω(vs_j)))_{v∈W}. Define F(a_1,…,a_d) := ((a_{j(w)})_{w'(w)})_{w∈W}. For every ω, the w-coordinate of F(Z(s_1ω),…,Z(s_dω)) is 1_B(ω(w'(w)s_{j(w)})) = 1_B(ω(w)), so (1) holds identically. The coordinate w = e of Z is 1_B(ω(e)), which is nonconstant. ∎

*Examples.* s_1 of order m gives a cyclic shift of phases; for m = 2 this is the rule Z_e = NOT Z_{s_1}. A tuple that is symmetric (s_2 = s_1^{-1}) is non-rigid. So is (1,0), (0,1), (−1,−1) in ℤ², which is torsion-free and has no inverse pair in the tuple.

## 4. Item 3: amenable rigidity (PROVED)

**Proposition 3.** If Λ = ⟨S⟩ is amenable and S is acyclic, S is rigid.

*Inputs.*
- (I1) Every countable amenable group Λ has a sequence of finite sets F_n that is simultaneously left- and right-Følner: |λF_n Δ F_n|/|F_n| → 0 and |F_nλ Δ F_n|/|F_n| → 0 for every λ. *Proof.* Λ×Λ is amenable and acts on Λ by (a,b)·g = agb^{-1}. Pushing an invariant mean of Λ×Λ forward along an orbit map gives a mean on ℓ^∞(Λ) invariant under this action. By Følner's theorem for amenable actions (Rosenblatt 1974; e.g. Ceccherini-Silberstein–Coornaert, *Cellular automata and groups*, Ch. 4, Namioka's argument), for every finite K ⊂ Λ×Λ and ε > 0 there is a finite F with |kF Δ F| < ε|F| for all k ∈ K. A diagonal choice gives the sequence.
- (I2) Ornstein–Weiss entropy for Λ ↷ (A^Λ, ν) with action (λ·x)(g) = x(gλ). The coordinate partition {x(e) = a} generates. By invariance, H_ν(x|_{Fλ}) = H_ν(x|_F). The Kolmogorov–Sinai entropy is h(ν) = lim H_ν(x|_{F_n})/|F_n| along any right-Følner sequence.
- (I3) Bernoulli actions of countable amenable groups, with any standard base, have completely positive entropy: every factor with zero entropy is trivial (Rudolph–Weiss, Ann. of Math. 151 (2000); Kerr, "Bernoulli actions of sofic groups have completely positive entropy", Israel J. Math. 202 (2014), Theorem 1.1, which covers the amenable case).

*Proof.* By Item 1, work on Λ with a Bernoulli base. Let Z solve (1) and put π(ω) = (Z_λ(ω))_{λ∈Λ} ∈ A^Λ. Then π(λ'·ω)(λ) = Z(λλ'·ω) = (λ'·π(ω))(λ), so π is a factor map. Its image measure ν is invariant and carried by

  X = {x ∈ A^Λ : x(g) = F(x(s_1g),…,x(s_dg)) for all g}.

*Determination.* Let F ⊂ Λ be finite and x ∈ X. Because S is acyclic, the arcs g → s_ig restricted to F form a finite acyclic digraph, so every g ∈ F has a finite height (the longest directed path inside F starting at g). By induction on height, x(g) is a function of x on SF∖F: at height 0 all s_ig lie outside F, and at height k each s_ig is either outside F or of smaller height. Hence at most |A|^{|SF∖F|} patterns x|_F occur. That gives H_ν(x|_F) ≤ |SF∖F| log|A|, where SF = {s_ig : i ≤ d, g ∈ F}.

Take F_n from (I1). Left-Følner gives |SF_n∖F_n| ≤ Σ_i |s_iF_n Δ F_n| = o(|F_n|). Right-Følner lets (I2) apply, so h(ν) = 0. The factor σ-algebra generated by π has zero entropy, so by (I3) it is trivial. Thus Z = Z_e is a.s. constant. ∎

*Remark.* The determination step needs left invariance and the entropy formula needs right invariance. This mismatch is forced: the rule multiplies on the opposite side from the shift. That is why (I1) is needed in nonabelian amenable groups.

## 5. Item 4: recoding (PROVED) and the free-positive case

**Lemma 4.** Let T = (t_1,…,t_k) be a tuple in Γ, and let S = (s_1,…,s_d) with every s_i a nonempty positive word in T. Fix such words, and suppose they are such that distinct positive T-words of length below the maximum m represent distinct elements (automatic when T is a free basis of a free subgroup). If T is rigid, then S is rigid.

*Proof.* Let P_{<m} be the positive T-words of length ≤ m−1, including the empty word. Given a solution Z of (1), put W(ω) = (Z(u·ω))_{u∈P_{<m}}, a finite-valued measurable map. Then W(t_j·ω) = (Z_{ut_j}(ω))_u. Each coordinate of W(ω) can be read from the W(t_j·ω):
- if u ≠ e, write u = u't_j with |u'| ≤ m−2, and read Z_{u't_j} from W(t_j·ω);
- if u = e, write each s_i = u_it_{j(i)} with |u_i| ≤ m−1. Then Z(ω) = F((Z_{u_it_{j(i)}}(ω))_i), each read from W(t_{j(i)}·ω).

So W(ω) = G(W(t_1·ω),…,W(t_k·ω)) a.s. for a fixed function G. The distinctness assumption only makes the coordinates well defined. By rigidity of T, W is a.s. constant, and hence so is Z = W_e. ∎

**Corollary 4'.** If some free subgroup of Γ has a free basis T with every s_i a nonempty positive word in T, then S is rigid.

*Proof.* T is rigid on ⟨T⟩ ≅ F_k by the repository theorem FreeGroupForwardRules, which allows any standard base. By Item 1 it is rigid on Γ. Lemma 4 then applies. ∎

*Example.* S = (a, b, ab) or S = (a, b, ab^{-1}) in F_2 is rigid: the first lies in P⁺(a,b), the second in P⁺(ab^{-1}, b). Neither tuple is a free basis, so the repository theorem alone does not cover them.

## 6. Item 5: Theorem 1 (PROVED)

**Theorem 1.** Let Γ be a countable group, S = (s_1,…,s_d) a tuple with d ≥ 1, and Λ = ⟨S⟩.
1. If e ∈ P⁺(S), S is not rigid. Indeed, on every non-Dirac Bernoulli shift there is a nonconstant solution of (1) that is a finite block code holding everywhere (Proposition 2).
2. If e ∉ P⁺(S), S is rigid provided Λ is amenable (Proposition 3) or S lies in the positive cone of a free basis of a free subgroup (Corollary 4').

Consequently:
- For amenable Λ (all abelian, nilpotent, solvable and elementary amenable groups), S is rigid if and only if e ∉ P⁺(S).
- For d = 1 and every Γ, the single rule Z = f(Z∘s) is rigid if and only if s has infinite order.
- For every non-elementary hyperbolic group Γ, sofic or not, both behaviours occur. Ping-pong gives free bases {g^N, h^N}, whose positive tuples are rigid; symmetric tuples are not. This applies in particular to the non-sofic, non-residually-finite torsion-free hyperbolic groups with property (T) of Lee–Miasnikov (arXiv 2612.27504, main corollary in odd characteristic, conditional on Part I as described in §7).

*Proof.* Parts 1 and 2 are Proposition 2, Proposition 3 and Corollary 4' combined with Item 1. For d = 1, Λ is cyclic, hence amenable, and e ∈ P⁺(s) exactly when s has finite order. ∎

**Conjecture 5.1 (Item 7, OPEN).** For every countable group and every tuple, S is rigid if and only if e ∉ P⁺(S).

By Lemma 4, it is enough to prove rigidity for acyclic tuples that are "maximal" in the sense of positive cones. The first open case is a non-amenable Λ with acyclic S whose positive cone lies in the positive cone of no free basis. Candidates are acyclic generating tuples of F_2 × ℤ, or of a surface group. The method of the repository note FreeGroupForwardRules needs a random-permutation model of Λ in which the directed star of S is tree-like. That is exactly what fails once Λ has relations among positive words.

## 7. Item 6: verification of Lee–Miasnikov, arXiv 2612.27504

**What the paper proves itself.** Its main theorem (and its several-parts extension) asserts that, under condition (E), the Cayley graph of the random group has a spectral gap, independent of n, in every unitary representation, so the group has property (T). A further theorem asserts property (FA) and a Menger curve boundary. I checked the (T) chain:
- the letter-walk lemma, including part (b), where J is an orthogonal involution and K is self-adjoint and positive semidefinite.
- the vertex-letter expander lemma, gap(I_n) ≥ 1 − √λ₂(V_n), using RR̃ = K_{V_n}.
- the mean-walk, small-set and large-set lemmas and the expansion proposition (mean walk via Sylvester's identity; small sets by a first-moment count with d_min > 4; large sets by Hoeffding without replacement and transfer to the girth-conditioned measure at cost e^{o(n)}).
- the transfer lemma ( a positive semidefinite quadratic form gives a sum of squares).
- the two local certificates ( I re-derived φ(x) − φ(a) = a g_{x·a}(M − g_{x·a}^{-1}), the identity for the mean of φ, which is 1 − Δ/(2 vol), and the rewriting of the right-hand side).
- the sum-of-squares proposition; I re-derived both coefficients of its combination identity: 4 vol − c = μ₀, and the coefficient of F equals −μ₀.
- the Cayley-graph proposition (spectral gap from the spectral mapping theorem).
- The several-components changes (the several-components proposition), and the bipartite case of the mean walk, where the extra eigenvalue −1 is harmless because only upper bounds on eigenvalues enter.
- the letter-walk bound λ₂(π_DF,odd) ≤ (2p+8)/(q+1). I checked Steps 1–3, including the incidence identity Σ_ℓ S_ℓ² = q Σf² + (Σf)².
- the verification of condition (E) for the odd model (: ε(p_min)² < 0.006 against ψ > 0.28).

I found no error in this part.

**What is imported.** That these groups are non-sofic, non-residually-finite, torsion-free and hyperbolic is cited from Part I (Lee–Miasnikov, arXiv 2612.02155, Theorem C(2), Corollary on direct finiteness). The argument there has three parts:
- (i) An algebraic certificate (Part I, Proposition "direct finiteness counterexample criterion"). It gives α, β, γ ∈ F_p[G] with αβ = 1, αγ = 0, γ ≠ 0 from intersection congruences of the links and root separation. I re-checked it: the handshake congruence on the product multigraph Λ_Y, the bipartite signs for odd p, and the coefficient of 1 in γ. It is correct for any group in which root separation holds.
- (ii) Elek–Szabó (J. Algebra 280 (2004), Corollary 4.7): group algebras of sofic groups over fields are directly finite. Residually finite groups are sofic. Correctly applied.
- (iii) Part I Theorem A extended to bounded perturbations: hyperbolicity, asphericity and root separation, all with probability tending to one. This is a long probabilistic small-cancellation argument (local isoperimetric inequality plus the Papasoglu–Ollivier local-to-global principle). I did not re-derive it.

Part I reports that Mghirbi–Douglas independently prove hyperbolicity of the characteristic-2 groups of OpenAI's direct-finiteness construction. Sandhu–Thom and Jaikin-Zapirain give independent non-sofic hyperbolic constructions. All are cited in Part I and announced in 2026.

**Verdict.** The main new argument of 2612.27504, property (T) through a Garland/Ozawa certificate, holds as far as checked. The non-soficity "settling Gromov's question" is not established in this paper. It rests on Part I step (iii) and on earlier independent announcements, and Gromov's question was already claimed answered before this preprint. The precise dependency is: non-sofic ⇐ certificate (i) + Elek–Szabó (ii) + root separation from (iii); hyperbolic ⇐ (iii).

**Consequence for our results.** None of Theorem 1 depends on soficity. A non-sofic hyperbolic group yields no new rigid or non-rigid forward rule: by Item 1, only the subgroup generated by the rule's elements matters. Every such group contains free subgroups, so Corollary 4' applies inside it, and it contains torsion-free cyclic subgroups, so Proposition 3 does too.

## 8. Item 8: Kegel and the Ramsey counterexample versus #26/#27 (OPEN)

I looked for a sharp result linking Kegel (arXiv 2612.28927: every finitely presented abelian group is a summand of integral Khovanov homology in any bidegree) or Bodirsky–Hubička–Konečný (arXiv 2612.28215: a finitely bounded strong amalgamation class with no precompact Ramsey expansion) to the repository results OneAsphericalNineManifoldRealizesAllMappingDegreeSets and SimplyConnectedStronglyInflexibleManifolds. I found nothing that is more than a restatement. Mapping-degree sets are governed by rational or integral (co)homology of closed manifolds and Sullivan models. Khovanov torsion of links in S³ does not enter either construction. The Ramsey counterexample concerns topological dynamics of automorphism groups of countable structures, which has no interface with degree sets. Precise question left open: is there a closed aspherical manifold N with D(M, N) computable for every M, but with π₁(N) non-sofic? The Davis reflection trick applied to the finite two-dimensional K(G,1) of Lee–Miasnikov gives closed aspherical manifolds whose fundamental group retracts onto G, hence is non-sofic. Their degree sets were not analysed.

## What is new relative to the sources

1. Restriction lemma: standard, recorded here to make soficity of the ambient group visibly irrelevant.
2. Universal converse: new. It shows #20's hypothesis "free basis" cannot be weakened to "torsion-free" or "no inverse pairs".
3. Amenable rigidity: new as a statement; the proof combines known CPE and two-sided Følner inputs with the acyclic-determination argument.
4. Recoding lemma and Corollary 4': new. They extend #20 from free bases to all tuples in the positive cone of a free basis.
5. Theorem 1: new exact characterisation for amenable groups, for d = 1, and for free-positive tuples.
6. Verification: precise dependency map for the non-soficity in 2612.27504; no error found in its (T) argument.

## Enumeration-only data

None. No computation was needed. All statements are proved by hand or cited.

## Open questions

1. (Conjecture 5.1) For every group: is S rigid if and only if e ∉ P⁺(S)? Test cases: acyclic generating tuples of F_2 × ℤ, of a closed surface group, and of a Lee–Miasnikov group.
2. In a free group, is every finitely generated acyclic subsemigroup contained in the positive cone of a free basis of some free subgroup? A yes would settle Conjecture 5.1 for all subgroups of free groups via Corollary 4'.
3. Uniform error gap: for acyclic S in an amenable group, is there δ(S, F) > 0 bounding below the violation probability of every measurable attempt at a nonconstant solution, as the repository note proves for NOR on free groups?
