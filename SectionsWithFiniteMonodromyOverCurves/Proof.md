# Continuous sections of curve families with finite monodromy: decidable over every base curve

Informal written proof. Not independently audited. No computation is used.

This note continues the folders **ContinuousSectionsOverCurves** [CS], **SectionsOverTheSphereWithOneDegeneration**
[S1] and **SectionsOverTheSphereWithTwoDegenerations** [S2]. [S2] decided relative dimension one over P¹ with at
most two atypical values, using that the monodromy is then periodic. Here the number of atypical values and the
genus of the base are arbitrary. The new ingredient replaces the twisted-conjugacy argument of [S2] by a single
equation with rational constraints in a hyperbolic group, which is decidable by Dahmani–Guirardel.

## 0. Statements

V is a quasi-projective variety over Q̄, S a smooth projective curve over Q̄ (or an affine curve), f : V → S a
morphism of relative dimension one with smooth generic fibre, B ⊂ S the finite set of atypical values [CS, (T1)],
S′ = S ∖ B. For a connected component E°_c of f^{-1}(S′) whose fibre c over the base point is connected, let
N = π₁(c) and let

 ρ_c : π₁(S′) → Out(N)

be the monodromy. Call c **of finite monodromy** if ρ_c has finite image.

**Theorem 1.** There is an algorithm that decides, for every such f all of whose fibre components with non-abelian
π₁ have finite monodromy, whether f has a continuous section S → V. Finiteness of the monodromy is itself decidable
(Lemma 4), so the algorithm can be run on every f and either answers or reports a component of infinite monodromy.

**Corollary 2.** Existence of a continuous section is decidable in relative dimension one whenever the universal
cover of S′ is C, i.e. (a) S = P¹ and |B| ≤ 2 (this is [S2, Theorem 1]), or (b) S is an elliptic curve and B = ∅.
More generally it is decidable whenever every non-abelian component is isotrivial.

**Proposition 3 (isotriviality when the universal cover is C).** If the universal cover of S′ is C, every
component c with non-abelian π₁ has finite monodromy.

## 1. The section problem as one equation

By [CS, Theorem B] (with [S2, §1] for the description of the local sets), f has a section iff for some connected
component E°_c of f^{-1}(S′) and some choice, for each b ∈ B, of a tube component κ_b at b, the following holds.
Let G = π₁(E°_c), p : G → π₁(S′) the projection, and fix standard generators α_j, β_j (j ≤ g), γ_b (b ∈ B) of
π₁(S′) with ∏[α_j, β_j]∏γ_b = 1 (for affine S the relation is absent and one γ_b is free; the argument is the
same). Then there are x_j, y_j, λ_b ∈ G with

 (E) ∏_j [x_j, y_j] · ∏_b λ_b = 1, p(x_j) = α_j, p(y_j) = β_j, p(λ_b) = γ_b, λ_b ∈ Λ_b,

where Λ_b is the union of the N-conjugates of A_b := t_b H_b, H_b = ι_*π₁(κ_b) ≤ N finitely generated and t_b the
transported tube loop, p(t_b) = γ_b. There are finitely many choices [CS, (T4′)], and presentations of G, words for
t_b and generators of H_b are computable [CS, Theorem C(ii)], [S1, §2].

*Disconnected fibres.* If the fibre of E°_c is disconnected, E°_c → S′ factors through a connected finite cover
S̃′ → S′ of degree ≥ 2 (Stein factorisation), and a section would split it. So only components with connected
fibre c matter, and then 1 → N → G → π₁(S′) → 1 is exact.

*Abelian fibre groups* (c of type (0,0), (0,1), (0,2), (1,0)) are decided by [CS, Theorem C(iii)], component by
component. From now on N is a non-abelian free group or a closed surface group of genus ≥ 2; in both cases N has
trivial centre.

## 2. Passing to the automorphism group of the fibre

Let K := C_G(N) be the centraliser of N in G and Ĝ := G/K, with quotient map π. Since N is centreless,
K ∩ N = Z(N) = 1, and conjugation identifies Ĝ with a subgroup of Aut(N) containing Inn(N) = π(N) ≅ N, with
Ĝ/π(N) = ρ_c(π₁(S′)) =: Φ.

**Lemma A.** π is injective on every coset N·s (s ∈ G).

*Proof.* If π(ns) = π(n′s) then n′^{-1}n ∈ K ∩ N = 1. □

**Lemma B.** (E) holds in G iff the following holds in Ĝ: there are x̂_j ∈ π(N)σ_j, ŷ_j ∈ π(N)τ_j, m̂_b ∈ π(N),
â_b ∈ π(A_b) with

 (Ê) ∏_j [x̂_j, ŷ_j] · ∏_b m̂_b â_b m̂_b^{-1} = 1,

where σ_j, τ_j are the images of fixed lifts of α_j, β_j.

*Proof.* (⇒) Apply π. (⇐) Lift x̂_j to the unique x_j ∈ N s_j with image x̂_j (Lemma A; s_j the fixed lift), and
likewise y_j; lift m̂_b to m_b ∈ N and â_b to the unique a_b ∈ A_b ⊂ N t_b with that image; put λ_b = m_b a_b m_b^{-1}.
All projections are as required, and λ_b ∈ Λ_b. The left side w of (E) lies in N·(∏[s_j, s′_j]∏t_b), and that
product of lifts projects to ∏[α_j, β_j]∏γ_b = 1, so w ∈ N. Since π(w) = 1 and π is injective on N, w = 1. □

So the section problem for c is one equation over Ĝ in the unknowns x̂_j, ŷ_j, m̂_b, â_b, each confined to a coset
of π(N) or to π(A_b) = π(t_b)·π(H_b).

**Lemma C.** If Φ is finite, then Ĝ is a finite extension of N, hence virtually free or virtually a closed surface
group, hence hyperbolic; π(N) has finite index; π(H_b) is quasiconvex. A finite presentation of Ĝ and words for all
constants are computable.

*Proof.* Index [Ĝ : π(N)] = |Φ|. Finitely generated subgroups of free groups and of closed surface groups are
quasiconvex, and quasiconvexity passes to and from finite-index subgroups. Presentation: compute the finite group Φ
with its multiplication table (Lemma 4 below), a finite presentation ⟨σ_1, …, σ_r | w_1, …, w_q⟩ of Φ with the σ_i
the images of generators of π₁(S′), and for each relator a c_i ∈ N with φ_{w_i} = Ad(c_i) (search; the equality of
two automorphisms of N on generators is a word-problem check). Then
⟨N, σ_1, …, σ_r | σ_i n σ_i^{-1} = φ_i(n) for n among the generators of N, w_i = c_i⟩ presents the extension of N by
Φ with the given outer action; since N is centreless such an extension is unique and equals Ĝ. The generators of
G map to the generators of N and to the σ_i. □

## 3. Decidability

*Proof of Theorem 1.* For each fixed component c with non-abelian π₁ and each choice of tube components:
by Lemma C, Ĝ is hyperbolic with computable presentation and computable hyperbolicity constant (Papasoglu). The
constraint sets in (Ê) are cosets of π(N) (finite index) and the coset π(t_b)π(H_b) of a quasiconvex subgroup.
Cosets of quasiconvex subgroups are quasi-isometrically embeddable rational subsets. Dahmani–Guirardel
(*Foliations for solving equations in groups: free, virtually free, and hyperbolic groups*, J. Topology 2010,
arXiv 0901.1830) give an algorithm deciding whether a system of equations with quasi-isometrically embeddable
rational constraints has a solution in a hyperbolic group (QUOTED; for virtually free Ĝ, i.e. non-compact fibres,
their virtually-free theorem with arbitrary rational constraints suffices). Apply it to (Ê). Lemma B transfers the
answer to (E), and [CS, Theorem B] to the section problem. □

**Lemma 4 (finiteness of the monodromy is decidable).** Given the images φ_1, …, φ_r ∈ Out(N) of generators of
π₁(S′), it is decidable whether they generate a finite group, and if so its multiplication table is computable.

*Proof.* Equality in Out(N) is decidable: φ = ψ in Out iff φψ^{-1} is inner, i.e. iff the tuple (φψ^{-1}(e_i))_i is
simultaneously conjugate to (e_i)_i; simultaneous conjugacy of finite tuples is decidable in free and surface
groups. Finite subgroups of Out(N) have order bounded by a computable M(N) (for free groups of rank n, 2^n n!; for
Mod of a surface of genus g with s punctures, the Hurwitz-type bound of automorphism groups of hyperbolic Riemann
surfaces, finite subgroups being realised by Nielsen realisation / Kerckhoff; for Out(F_n), Culler and Zimmermann).
Enumerate the words of length ≤ M(N) in the φ_i and sort them by equality. The group is finite iff the words of
length ≤ M(N) already represent every word of length M(N) + 1, i.e. the ball stops growing; then the distinct
elements form the group. □

*Proof of Proposition 3.* This is the argument of [S2, Proposition 2] with C* replaced by S′. Let U ⊂ S′ be
Zariski-open over which the c-components form a holomorphic family of Riemann surfaces of type (g, s). The universal
covering u : C → S′ restricts to Û = u^{-1}(U) = C ∖ D with D discrete. The composite π₁(Û) → π₁(S′) is trivial
because it factors through π₁(C) = 1, so the pulled-back family over Û carries a global marking and a holomorphic
classifying map Û → T_{g,s}. The Bers embedding makes this map bounded; by Riemann's extension theorem it extends to
C, and by Liouville it is constant. Each deck transformation moves the marking by the corresponding monodromy element
and fixes the point of T_{g,s}, so the whole monodromy group lies in the stabiliser of a point of Teichmüller space,
which is finite. □

The only base curves with universal cover C are C, C*, and elliptic curves; this gives Corollary 2.

## 4. Remarks

1. **The base factor is invisible.** When Φ is finite, G contains a finite-index subgroup N × K₀ with K₀ ≤ K a
finite-index subgroup of π₁(S′), often free of rank ≥ 2. So G contains F₂ × F₂, where Mihailova subgroups have
undecidable membership. Lemma B shows the section problem never sees K: the projections of all unknowns are fixed,
and π is injective on fixed cosets. So a Mihailova encoding cannot come from the base directions of a relative
dimension one family with finite monodromy. (KILLED as a route.)
2. **What is left in relative dimension one** is infinite monodromy: P¹ with ≥ 3 atypical values or genus ≥ 1 with
B ≠ ∅, or genus ≥ 2 base (Kodaira fibrations). Lemma B still holds and gives one equation in Ĝ = N ⋊̂ Φ (an extension
of N by an infinite subgroup Φ ≤ Out(N)), but now the constraint "x̂ ∈ π(N)s" is a coset of an infinite-index normal
subgroup, which is not quasi-isometrically embedded, so neither Dahmani–Guirardel nor the double-coset argument of
[S2] applies. When Φ is a convex cocompact purely pseudo-Anosov subgroup, Ĝ is hyperbolic (Farb–Mosher), so the
remaining question is precisely: equations in a hyperbolic group with constraints in a normal subgroup with free or
surface quotient.
3. Higher relative dimension, where N can be F₂ × F₂, is untouched.

## 5. What it rests on

- [CS, Theorem B, (T1)–(T4′)] and effective semialgebraic triangulation, as in [S1], [S2].
- Dahmani–Guirardel, arXiv 0901.1830 (equations with rational constraints in virtually free groups, and with
  quasi-isometrically embeddable rational constraints in hyperbolic groups): QUOTED from the abstract and the
  statements reported in Ciobanu–Elder (arXiv 1902.07349).
- Papasoglu (computing δ); local quasiconvexity of free and surface groups; bounds on finite subgroups of Out(F_n)
  and of mapping class groups (Culler, Zimmermann, Kerckhoff, Hurwitz): QUOTED.
- Teichmüller theory as in [S2, Proposition 2].

Weakest steps: the exact hypotheses of the Dahmani–Guirardel theorem for constants and for constraints that are
cosets (rather than subgroups) of quasiconvex subgroups; a coset t·H is the image of H under left translation and
is quasi-isometrically embedded with the same constants up to |t|, so this should be harmless, but it was not
checked against the paper's definitions.
