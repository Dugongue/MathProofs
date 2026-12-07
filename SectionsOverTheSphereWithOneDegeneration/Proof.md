# Continuous sections over P¹ with one degenerate fibre: a membership criterion

Informal written proof. Not independently audited. Date 2026-12-07.

This note continues the folder **ContinuousSectionsOverCurves** [CS], whose Theorem B reduces the existence of a continuous section of a complex algebraic family f : V → S over a compact curve to a splitting problem in π₁ of the total space over S minus the atypical values. There the case of a compact base with non-abelian fibre fundamental group was left open. Here we settle the simplest compact case completely: the base is P¹ and there is at most one atypical value.

## 0. Setting and statement

V is a quasi-projective variety over Q̄, f : V → P¹ a morphism, and B ⊂ P¹ the finite set of atypical values (f is a locally trivial fibration over P¹ ∖ B; [CS, (T1)]). Assume |B| ≤ 1, and let b be the atypical value, or any point if B = ∅. After a Möbius change of coordinate, b = ∞. Put E° := f^{-1}(C), x₀ ∈ C, F := V_{x₀}.

For each point p ∈ V_b and each Milnor-monodromy-fixed component κ of the Milnor fibre M_p (notation of [CS, §3]), let T_κ be the corresponding component of the Milnor tube over a small circle around b, transported into E° through the annulus as in [CS, Lemma 3.2], τ_κ ∈ π₁(T_κ) a loop of a section of T_κ over the circle, and

 H_κ := ι_*(π₁κ) ⊆ π₁(E°_κ),  t_κ := ι_*(τ_κ) ∈ π₁(E°_κ),

where E°_κ is the component of E° containing T_κ and ι is the inclusion (base points joined by a path; the pair (t_κ, H_κ) is well defined up to simultaneous conjugation).

**Theorem 1.** f has a continuous section over P¹ iff for some p (one per connected stratum of V_b suffices, by [CS, (T4′)]) and some fixed component κ,

 t_κ ∈ H_κ.

Moreover E° ≅ C × F, so π₁(E°_κ) = π₁(c) for the component c of F in E°_κ. The criterion is therefore a finite disjunction of generalised word problems in the fundamental groups of the components of the generic fibre, for finitely generated subgroups (κ is semialgebraic, so π₁κ is finitely generated).

**Corollary 2.** There is an algorithm that decides the existence of a continuous section for every family over P¹ with at most one atypical value whose generic fibre components have LERF fundamental groups. This covers in particular all families of relative dimension 1, whose generic fibre components are smooth curves with free or surface fundamental groups. It also covers fibres whose components have free, surface, finitely generated abelian or polycyclic fundamental groups (in higher relative dimension this is a promise, not checkable in general). It does not cover F₂ × F₂.

**Corollary 3 (where undecidability would have to come from).** For one degeneration over P¹, each instance of the section problem is equivalent to a finite disjunction of membership questions "t_κ ∈ H_κ". So a reduction from Mihailova's undecidable membership problem in F₂ × F₂ (fibre e.g. (C ∖ {0,1})²) would have to produce, computably from an instance, algebraic degenerations whose Milnor-fibre subgroups H_κ are the Mihailova subgroups and whose tube loops t_κ are the test elements. Conversely, any undecidability proof over P¹ with one degeneration must do this.

---

## 1. Proof of Theorem 1

*Base.* S ∖ B′ with B′ = {b} is C, so π₁(S ∖ B′, x₀) = 1, and the loop ℓ_b around b is null-homotopic in C (in the presentation of [CS, Theorem B] for genus 0 and |B′| = 1 the relation reads ℓ_b = 1).

*Product structure.* f restricted to E° is a locally trivial fibration over the contractible paracompact base C, hence trivial: E° ≅ C × F [CS, (F1)–(F2)]. So the path components of E° are C × c for the components c of F, each fibre-connected, and π₁(C × c) = π₁(c) = N.

*Theorem B with B′ = {b}.* By [CS, Theorem B], f has a section iff for some component c there is a homomorphism ψ: π₁(C) = 1 → Π_c with p∘ψ = id and ψ(ℓ_b) ∈ Λ_b. The only ψ is trivial, so the condition is

 1 ∈ Λ_b.

*Local set.* By [CS, Lemma 3.2 and (F3)] the sections of the tube component T_κ over the small circle have based classes τ_κ·π₁(κ) in π₁(T_κ) (all based loops over the generator starting in κ). Transport into E° and conjugation by lifts of the path β_b give [CS, definition of Λ_b and Lemma 3.3]

 Λ_b = ⋃_{(p,κ) with T_κ ⊂ C × c} ⋃_{g ∈ N} g·(t_κ H_κ)·g^{-1}.

Since g X g^{-1} ∋ 1 iff X ∋ 1, the condition 1 ∈ Λ_b holds iff 1 ∈ t_κ H_κ for some (p,κ), i.e. t_κ^{-1} ∈ H_κ, i.e. t_κ ∈ H_κ. The choice of c is absorbed by letting κ range over all fixed components (T_κ lies in exactly one component of E°). Changing the base-point path conjugates t_κ and H_κ simultaneously, which does not affect membership. By [CS, (T4′)] one sample point per connected stratum of V_b gives all classes. ∎

*Remark (B = ∅).* If f has no atypical value at all, it is a locally trivial bundle over P¹. At a regular point the tube is a product and κ a ball in a fibre, so H_κ = 1 and the criterion says that the clutching loop t_κ is trivial. This agrees with [CS, §8, observation 1].

## 2. Proof of Corollary 2

*Data.* As in [CS, Theorem C(ii)] and [CS, §5]: compute B, a Whitney stratification, sample points p, Milnor radii, the fixed components κ, and semialgebraic triangulations of F, of each component c, of each T_κ and of the transport paths. These give finite presentations of π₁(c) and words representing t_κ and the generators of H_κ. All of this uses effective semialgebraic triangulation and is the same input as [CS, Theorem C(ii)].

*Membership.* For a finitely presented group P = ⟨X | R⟩ that is LERF (every finitely generated subgroup is closed in the profinite topology), membership of a word w in the subgroup generated by words h_1, …, h_m is decidable, uniformly in the presentation. Run two searches in parallel. The first enumerates the consequences of R, looking for an equality w = (word in the h_i). The second enumerates homomorphisms P → Sym(k), k = 1, 2, …, looking for one in which the image of w is outside the subgroup generated by the images of the h_i. One search terminates: if w ∈ ⟨h_i⟩ the first does, and if w ∉ ⟨h_i⟩ the LERF property gives a finite quotient separating them, and some finite quotient of P embeds into Sym(k). This is McKinsey's algorithm.

*Which fibres.* Free groups and surface groups are LERF (M. Hall 1949; P. Scott 1978). So are finitely generated abelian and polycyclic groups (Mal'cev). F₂ × F₂ is not LERF and has undecidable membership (Mihailova). For relative dimension 1 the generic fibre is a smooth curve, so each component c is a smooth connected curve, compact or punctured. Its fundamental group is free, a surface group, or trivial. Here the promise holds automatically, and genus and punctures are computable, so the algorithm can also certify the group type.

*Finitely many questions.* Theorem 1 gives finitely many pairs (t_κ, H_κ) by (T4′). The answer is "yes" iff one membership holds. ∎

## 3. Two degenerate fibres, and what remains open

With |B′| = 2 on P¹, π₁(S ∖ B′) = Z = ⟨ℓ_1⟩ with ℓ_2 = ℓ_1^{-1}. Write Π_c = N ⋊_φ Z, with φ the monodromy automorphism of N = π₁(c) (assuming c is fixed by the monodromy). Theorem B asks for λ_1 ∈ Λ_1 with λ_1^{-1} ∈ Λ_2, i.e. Λ_1 ∩ Λ_2^{-1} ≠ ∅. Both sets are unions of N-conjugates of cosets: Λ_1 ⊇ {g λ h g^{-1} : g ∈ N, h ∈ H_1}, Λ_2^{-1} ⊇ {g′ μ k g′^{-1} : g′ ∈ N, k ∈ H_2′} for fixed λ, μ ∈ p^{-1}(ℓ_1) and finitely generated subgroups H_1, H_2′ of N. Writing g λ h g^{-1} = λ·φ(g) h g^{-1} with φ(g) := λ^{-1} g λ, and similarly for μ, the question becomes: do there exist g, g′ ∈ N, h ∈ H_1, k ∈ H_2′ with

 φ(g)·h·g^{-1} = w·φ(g′)·k·g′^{-1},  w := λ^{-1}μ ∈ N. This is a **twisted conjugacy problem between cosets**. For H_1 = K′ = 1 it is the twisted conjugacy problem, which is decidable in free groups (Bogopolski–Martino–Maslakova–Ventura, 2006). With subgroups we do not know the answer even for free N. The general compact case (genus g ≥ 1, or |B′| ≥ 3) adds commutator and product variables. These are twisted quadratic equations with rational constraints.

**Open.** (1) Decidability over P¹ with two degenerations for free or surface fibre groups (twisted coset conjugacy). (2) Whether algebraic degenerations can realise prescribed finitely generated subgroups of π₁ of the fibre as Milnor-fibre images H_κ. A positive answer for the Mihailova subgroups of π₁((C ∖ {0,1})²) would make the problem undecidable already over P¹ with one degenerate fibre (Corollary 3).

## 4. Relation to earlier work; what it rests on

* Everything is a specialisation of [CS, Theorem B] and inherits its inputs. These are the cited singularity theory (T1)–(T4) and (T4′) (Lê, Verdier, Briançon–Maisonobe–Merle) and effective semialgebraic topology (Collins; Basu–Pollack–Roy). (T4′) is used only for finiteness.
* LERF inputs: M. Hall (free groups), P. Scott (*Subgroups of surface groups are almost geometric*, J. London Math. Soc. 1978), Mal'cev (polycyclic groups); McKinsey's algorithm; K. A. Mihailova (1958) for F₂ × F₂.
* Bogopolski, Martino, Maslakova, Ventura, *The conjugacy problem is solvable in free-by-cyclic groups*, Bull. LMS 2006, for twisted conjugacy in free groups (remark only).
* Light searches (2026-12-07) found no treatment of the decidability of continuous sections of algebraic families over P¹. No priority is claimed beyond the specialisation above.

**Weakest steps.** (T4′), and the effective computation of the words t_κ and of the generators of H_κ from triangulations. Both are inherited from [CS].
