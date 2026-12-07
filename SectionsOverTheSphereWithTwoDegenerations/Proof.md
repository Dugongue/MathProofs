# Continuous sections over P¹ with two degenerate fibres: decidability in relative dimension one

Informal written proof. Not independently audited. Date 2026-12-07. No computation is used.

This note continues the folders **ContinuousSectionsOverCurves** [CS] and **SectionsOverTheSphereWithOneDegeneration** [S1]. In [CS, Theorem B], a compact base with non-abelian fibre fundamental group was left open. [S1] settled P¹ with one atypical value. Its §3 reduced two atypical values to a *twisted conjugacy problem between cosets* and asked whether this is decidable for free or surface fibre groups. Here we answer this for all families of relative dimension one. The point is geometric: such a family over C* is isotrivial, so the monodromy has finite order. Twisted coset conjugacy for a periodic automorphism reduces to a problem about quasiconvex subgroups of a hyperbolic group, and that problem is decidable.

## 0. Statements

V is a quasi-projective variety over Q̄ and f : V → P¹ a morphism. B ⊂ P¹ is the finite set of atypical values [CS, (T1)].

**Theorem 1.** Assume f has relative dimension one, its generic fibre is smooth (e.g. V a normal surface), and |B| ≤ 2. Then it is decidable whether f has a continuous section P¹ → V.

The case |B| ≤ 1 is [S1, Corollary 2]. The new case is |B| = 2, say B = {0, ∞} after a Möbius change of coordinate. Two results go into the proof.

**Proposition 2 (isotriviality).** Let c be a connected component of the generic fibre that is fixed by the monodromy around 0, and assume π₁(c) is non-abelian. Let φ ∈ Out(π₁ c) be the monodromy of the family of c-components over C* = P¹ ∖ {0, ∞}. Then φ has finite order.

**Theorem 3 (degree-one conjugacy for periodic monodromy).** Let N be a finitely generated free group or a closed surface group, non-abelian. Let λ act on N by an automorphism whose outer class has finite order, G = N ⋊ ⟨λ⟩, and p : G → Z the projection with p(λ) = 1. There is an algorithm with the following input and output.
- Input: G (a finite presentation) and finite generating sets of two subgroups P, P' ≤ G.
- Output: whether some element a ∈ P with p(a) = 1 is conjugate in G to some a' ∈ P' with p(a') = 1.

The algorithm is uniform in this data, once the order of φ is known to be finite.

With trivial subgroups P ∩ N, P' ∩ N this contains the twisted conjugacy problem for periodic automorphisms. In the coset formulation of [S1, §3] it is the twisted coset conjugacy problem for periodic φ.

---

## 1. Reduction to degree-one conjugacy

Let B′ = {0, ∞}, x₀ ∈ C*, and F = V_{x₀}. By [CS, Theorem B] with π₁(P¹ ∖ B′) = ⟨ℓ⟩ ≅ Z (ℓ around 0; the boundary loop around ∞ is ℓ^{-1}), f has a section iff for some component E°_c of E° = f^{-1}(C*) there is λ₁ ∈ Π_c := π₁(E°_c) with

 p(λ₁) = ℓ, λ₁ ∈ Λ₀, λ₁^{-1} ∈ Λ_∞.

*Only monodromy-fixed components matter.* If the fibres of E°_c → C* are disconnected, Stein factorisation gives a connected r-fold cover C̃ → C* (r ≥ 2) through which E°_c → C* factors. A section would give a section of C̃ → C*, which is impossible. So c is fixed by the monodromy and E°_c → C* has connected fibre c. Then Π_c = N ⋊_φ Z with N = π₁(c).

*Local sets as tube groups.* By [S1, §1] (the description of Λ_b from [CS, Lemma 3.2, Lemma 3.3]), Λ₀ is the union over monodromy-fixed Milnor-fibre components κ at points of V₀ of the N-conjugates of t_κ H_κ. Here H_κ = ι_*π₁(κ) and t_κ is the transported tube loop. The tube T_κ is the mapping torus of the Milnor monodromy on κ. So P_κ := ι_*π₁(T_κ) = H_κ ⟨t_κ⟩, with t_κ normalising H_κ, and

 {a ∈ P_κ : p(a) = 1} = t_κ H_κ.

Since t_κ ∈ P_κ and G = N⟨t_κ⟩, the N-conjugates of this set are its G-conjugates. At ∞ the same holds with p = −1. Inverting, Λ_∞^{-1} is the union of the G-conjugates of {a′ ∈ P′_{κ′} : p(a′) = 1}.

So f has a section iff, for some fixed component c and some pair (κ, κ′) of tube components inside E°_c, some degree-one element of P_κ is G-conjugate to a degree-one element of P′_{κ′}. There are finitely many pairs, by [CS, (T4′)]. Finite presentations of Π_c and words for the generators of P_κ, P′_{κ′} are computed from semialgebraic triangulations exactly as in [S1, §2] and [CS, Theorem C(ii)].

*Abelian fibre groups.* If π₁(c) is trivial or abelian (c of type (0,0), (0,1), (0,2) or (1,0)), the condition for E°_c is decided by the homological criterion of [CS, Theorem C(iii)]. That argument is component by component. In particular this covers the trivial-group case, where the condition is the π₀ criterion.

Hence Theorem 1 follows from Proposition 2 and Theorem 3, applied to each fixed component with non-abelian π₁ (free or a surface group, since c is a smooth curve).

---

## 2. Proof of Proposition 2 (isotriviality)

c is a smooth connected curve of finite type (g, s). Its π₁ is non-abelian, so 2g − 2 + s > 0. By generic smoothness and constructibility there is a Zariski-open U ⊂ C* with the following property: the family of c-components over U is a holomorphic family of Riemann surfaces of type (g, s), i.e. a smooth proper family of genus-g curves with an étale divisor of s marked points. Over all of C* the family E°_c → C* is a topologically locally trivial fibration [CS, (T1)]. So its monodromy representation π₁(U) → Mod_{g,s} factors through π₁(U) → π₁(C*) = ⟨ℓ⟩, and the generator maps to φ.

Let exp : C → C* and Û := exp^{-1}(U) = C ∖ D, with D discrete. The composite π₁(Û) → π₁(U) → π₁(C*) is trivial, because it factors through π₁(C) = 1. So the pulled-back family over Û has trivial monodromy and admits a global marking. By the universal property of the Teichmüller family, it has a holomorphic classifying map Φ : Û → T_{g,s}. By the Bers embedding T_{g,s} is biholomorphic to a bounded domain in C^{3g−3+s}. Each coordinate of Φ is a bounded holomorphic function on C ∖ D, so by Riemann's removable singularity theorem it extends holomorphically to C. By Liouville it is constant. Hence Φ ≡ [X, μ] is constant.

The deck transformation w ↦ w + 2πi of Û covers the loop ℓ and changes the marking by φ. So Φ(w + 2πi) = φ·Φ(w), and φ fixes the point [X, μ] of T_{g,s}. Stabilisers of points of Teichmüller space in Mod_{g,s} are finite: they are the automorphism groups of the marked surfaces. So φ has finite order in Mod_{g,s}, and therefore finite order in Out(π₁ c). ∎

*Remark.* For compact fibres this is the familiar fact that non-isotrivial families of curves over P¹ need at least three singular fibres. The argument above is the standard Teichmüller-theoretic proof, written so that it also covers non-compact fibres and topological (Verdier) atypical values.

---

## 3. Proof of Theorem 3

Let φ be the automorphism n ↦ λnλ^{-1}. Let m ≥ 1 and c ∈ N satisfy φ^m = Ad(c). They exist because φ has finite order in Out(N), and they are found by search, since the word problem in N is solvable.

**Step 1: a central element.** Put z := λ^m c^{-1}.
- For n ∈ N: z n z^{-1} = φ^m(c^{-1} n c) = n.
- From Ad(φ(c))∘φ = φ∘Ad(c) = φ^{m+1} = Ad(c)∘φ we get Ad(φ(c)) = Ad(c). N is centreless, so φ(c) = c, and λ commutes with z.

So z is central, p(z) = m, and ⟨z⟩ ∩ N = 1. Put Γ := G/⟨z⟩ and π : G → Γ. Then π|_N is injective and π(N) has index m in Γ. So Γ is virtually free or virtually a closed surface group. Hence Γ is hyperbolic, and every finitely generated subgroup of Γ is quasiconvex: a subgroup is quasiconvex iff its intersection with the finite-index subgroup π(N) is, and finitely generated subgroups of free groups and of closed surface groups are quasiconvex. A finite presentation of Γ is that of G plus the relator z. A hyperbolicity constant δ is computable (Papasoglu's algorithm halts on hyperbolic groups).

**Step 2: degree-one elements of a subgroup.** For a finitely generated P ≤ G with 1 ∈ p(P), put Q := π(P) and A_P := {a ∈ P : p(a) = 1}.
- π|_{A_P} is injective. If π(a) = π(a′) with a, a′ ∈ A_P, then a′ = a z^j, and p gives jm = 0.
- P ∩ ⟨z⟩ = ⟨z^k⟩ for some k ≥ 0. Then p̄_P : Q → Z/mkZ, π(a) ↦ p(a) mod mk, is a well-defined homomorphism, and π(A_P) = p̄_P^{-1}(1).
- Indeed, if q = π(a) with a ∈ P and p(a) ≡ 1 mod mk, then a z^{-(p(a)−1)/m} ∈ P has degree 1 and image q. Here (p(a) − 1)/m is a multiple of k, so z to that power lies in P.

*Computing k.* Q is quasiconvex, hence finitely presented. A presentation on the generators π(a_i) (a_i the given generators of P) is computable: a quasiconvexity constant is found by Kapovich's semi-algorithm, which halts on quasiconvex subgroups, and the Stallings-type graph of Kharlampovich–Miasnikov–Weil then gives the presentation. Each relator r, read as a word in the a_i, is an element of P ∩ ⟨z⟩, namely z^{p(r)/m}. Since ker(P → Q) = P ∩ ⟨z⟩ is central, it is generated by these elements, so k = gcd of the p(r)/m.

**Step 3: conjugacy passes to Γ.** For a ∈ A_P and a′ ∈ A_{P′}: a and a′ are conjugate in G iff π(a), π(a′) are conjugate in Γ. If γ̄π(a)γ̄^{-1} = π(a′), then for any lift γ, γaγ^{-1} = a′z^j, and comparing p gives j = 0. So the question is:

 (★) are there q ∈ Q, q′ ∈ Q′, conjugate in Γ, with p̄(q) = 1 and p̄′(q′) = 1?

Here p̄ = p̄_P and p̄′ = p̄_{P′} take values in abelian groups. So p̄ is constant on Q-conjugacy classes and p̄′ on Q′-classes.

**Step 4: infinite-order solutions.** Let ε be a common quasiconvexity constant for Q and Q′ in the word metric of Γ, and R := 2δ + 2ε.

*Lemma.* Let γ be of minimal length in its double coset Q′γQ, and suppose Q′ ∩ γQγ^{-1} contains an element c of infinite order. Then |γ| ≤ R.

*Proof.* The powers c^n lie in the intersection and their lengths tend to infinity. Fix one, c′, with |c′| > 2|γ| + 4δ + 2. Consider the geodesic quadrilateral 1, c′, c′γ, γ. It is 2δ-thin. Let x be the midpoint of [1, c′]. Its distance to [1, γ] and to [c′, c′γ] exceeds 2δ, so x lies within 2δ of a point y ∈ [γ, c′γ] = γ·[1, γ^{-1}c′γ]. Since c′ ∈ Q′ and γ^{-1}c′γ ∈ Q, there are q′ ∈ Q′ and q ∈ Q with d(x, q′) ≤ ε and d(y, γq) ≤ ε. Then |q′^{-1}γq| ≤ 2ε + 2δ = R, and q′^{-1}γq ∈ Q′γQ, so the minimal length is at most R. ∎

Suppose (★) has a solution q′ = γqγ^{-1} with q of infinite order. Write γ = q′₁γ₀q₁ with γ₀ of minimal length in Q′γQ. The intersection Q′ ∩ γ₀Qγ₀^{-1} = q′₁^{-1}(Q′ ∩ γQγ^{-1})q′₁ contains q′₁^{-1}q′q′₁, which has infinite order, so |γ₀| ≤ R by the Lemma. Put c := q′₁^{-1}q′q′₁. Then:
- c ∈ Q′ and p̄′(c) = 1;
- γ₀^{-1}cγ₀ = q₁qq₁^{-1} ∈ Q and p̄(γ₀^{-1}cγ₀) = 1.

So c ∈ I_{γ₀} := Q′ ∩ γ₀Qγ₀^{-1} and χ_{γ₀}(c) = (1, 1), where

 χ_γ := (p̄′, p̄∘Ad(γ^{-1})) : I_γ → Z/mk′ × Z/mk.

Conversely, any c ∈ I_γ with χ_γ(c) = (1, 1) solves (★), with q = γ^{-1}cγ.

*Procedure.* For each γ in the ball of radius R:
1. compute a finite generating set of I_γ (intersections of quasiconvex subgroups, and of a quasiconvex subgroup with a conjugate of another, are quasiconvex and computable; see Kharlampovich–Miasnikov–Weil and arXiv 1609.07924);
2. compute the images of the generators under χ_γ (word problem and p);
3. decide whether (1, 1) lies in the subgroup of the finitely generated abelian group Z/mk′ × Z/mk that they generate. This is integer linear algebra.

**Step 5: finite-order solutions.** Q is hyperbolic, so it has finitely many Q-conjugacy classes of elements of finite order. A complete list of representatives is computable: every finite-order element of a δ_Q-hyperbolic group is conjugate to one of length ≤ 4δ_Q + 2, and δ_Q is computable from the presentation of Q. The same holds for Q′. For each pair of representatives (r, r′) with p̄(r) = 1 and p̄′(r′) = 1, decide whether r and r′ are conjugate in Γ, using the conjugacy problem in hyperbolic groups. Since p̄ and p̄′ are class functions, this decides (★) restricted to finite-order q.

(★) holds iff Step 4 or Step 5 finds a solution. ∎

---

## 4. What it rests on; weakest steps

* [CS, Theorem B] and [S1, §1] for the reduction, with everything they inherit: the singularity-theory inputs (T1)–(T4), (T4′) and effective semialgebraic triangulation.
* Teichmüller theory: the Bers embedding, the universal Teichmüller family, and finiteness of stabilisers (Proposition 2).
* Hyperbolic-group algorithmics, cited:
  * Papasoglu (computing δ);
  * I. Kapovich, *Detecting quasiconvexity: algorithmic aspects* (1996);
  * Kharlampovich–Miasnikov–Weil, *Stallings graphs for quasi-convex subgroups*, J. Algebra 2017 (arXiv 1408.1917): presentations and intersections;
  * arXiv 1609.07924: intersections with conjugates;
  * the conjugacy problem and finiteness of torsion classes (Bridson–Haefliger, Part III.Γ).
* The thin-quadrilateral Lemma of Step 4 is proved here.

Weakest steps:
1. The precise form of the cited intersection algorithms: we need a generating set of Q′ ∩ γQγ^{-1} for given γ, which both cited sources state for quasiconvex subgroups of hyperbolic groups.
2. The abelian-fibre case, which we take from [CS, Theorem C(iii)] applied component by component.

## 5. Open

* Genus ≥ 1 bases with degenerate fibres, and P¹ with ≥ 3 degenerate fibres. Non-isotrivial families exist there, the monodromy group can contain pseudo-Anosov elements, and the problem becomes a system of twisted equations with coset constraints in N.
* Higher relative dimension with free fibre groups. The monodromy need not be periodic, and the twisted coset conjugacy problem for a general automorphism of a free group is open. With trivial subgroups it is decidable (Bogopolski–Martino–Maslakova–Ventura 2006).
* Undecidability via Mihailova subgroups [S1, Corollary 3] is untouched.
