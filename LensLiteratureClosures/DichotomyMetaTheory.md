# Dichotomy meta-theory: metaproblems and the phase of counting problems

**Summary.** This file has two parts.
- **Part 1** gives a lower bound for a metaquestion of Chen and Larose. Deciding whether a finite structure has any polymorphism other than a projection is NP-hard, already for structures whose relations have arity at most 2.
- **Part 2** joins two descriptions of counting dichotomies:
  - phase diagrams over a parameter space;
  - the description of the tractable problems as a face of a cone in the coordinates given by homomorphism counts.

  The face gives one non-negative linear formula that decides the phase on every family of finite type. On the classes of all digraphs and of all π-finite spaces, no function of finitely many homomorphism counts decides the phase.

**Status:** Written proofs, not independently audited.

## Part 1. Non-trivial polymorphisms

**Source.** H. Chen and B. Larose, *Asking the metaquestions in constraint tractability*, ACM ToCT 2017, arXiv:1604.00932, Section 8: "What is the complexity of deciding if a given structure has a non-trivial polymorphism?" (non-trivial meaning not a projection). The paper proves only decidability (Lemma 8.1).

**Status check.** Two literature searches and a reading of the most recent paper on metaproblems (Bodirsky–Weiß, arXiv:2602.00778) found no answer.

**Theorem A.** Deciding whether a finite relational structure with relations of arity at most 2 has a polymorphism that is not a projection is NP-hard. Equivalently, deciding whether its polymorphism clone is the clone of projections is coNP-hard.

*Proof.* Reduce from 3-colourability of connected graphs G with at least 3 vertices. Orient the edges.

Let D = V(G) × {1,2,3}; write u_i for (u,i), W_u = {u_1,u_2,u_3}, and call u the class of u_i. The structure B_G has the following relations:
1. R_e = {(u_i, v_j) : i ≠ j} for each arc e = (u,v) (the structure of Chen–Larose, Lemma 6.6);
2. the unary relations W_u;
3. ε = "same class", N = "different class", and R = "different class or equal";
4. the singletons {a_1} and {b_2} for one fixed arc (a,b).

*If G is 3-colourable,* choose a colouring χ with χ(a)=1 and χ(b)=2, and put r(u_i) = u_{χ(u)}.
- r preserves each R_e (Chen–Larose, Claim 1).
- r preserves every relation in items 2 and 3, because it preserves classes and keeps equal pairs equal.
- r preserves the two singletons.
- r is not injective.

So r is a non-trivial unary polymorphism.

*If G is not 3-colourable:*
- (i) Every endomorphism preserves the R_e and the W_u. By Chen–Larose's Claim 2 it is injective, hence an automorphism. On W_u it acts as a permutation π_u. Preservation of R_e forces π_u(i) ≠ π_v(j) whenever i ≠ j, hence π_u = π_v. G is connected, so there is a single π, and the singletons force π = id.
- (ii) For every polymorphism f, the map x ↦ f(x,…,x) is an endomorphism, so f is idempotent.
- (iii) Since f preserves ε, the operation f̄ on V(G) given by f̄(class x_1, …, class x_n) = class f(x̄) is well defined. It is idempotent and preserves "≠" (via N). By the Greenwell–Lovász theorem (the homomorphisms K_m^n → K_m, m ≥ 3, are σ∘π_i), f̄ = π_i.
- (iv) Let x̄ be a tuple and let z̄ agree with x̄ at i and differ in class at every other coordinate. Then the columns of (x̄, z̄) lie in R, so f(x̄) and f(z̄) are R-related. Both lie in the class of x_i, so they are equal. With at least 3 classes, two such moves join any two tuples that agree at i. So f(x̄) = g(x_i), and idempotence gives g = id.

Hence f is a projection. ∎

**Rating.** PARTIAL (lower bound), 85%.

**Open.**
- The exact complexity. A non-deterministic exponential-time upper bound follows from Chen–Larose's arity bound. Semiprojections of large arity block an NP certificate.
- The companion question "has a polymorphism that is not essentially unary". In this reduction every YES witness is unary.

**Credits.** The gadget R_e and both claims about it are Chen and Larose's, after Feder.

## Part 2. The face as the single formula of the phase

**Setting.** A counting class assigns to each target A the problem X ↦ h(X,A), the number (or weighted number, or homotopy cardinality) of homomorphisms. For a probe X with two marked tuples, the deficiency

  D_X(A) = h(Γ₃₂₁₁X, A) − 2 h(Γ₂₁₂₂X, A) + h(Γ₁₀₃₃X, A)

is a fixed linear form in three coordinates. It satisfies D_X ≥ 0, with equality exactly when the matrix of marked counts is block-rank-one (the face theorem for problem classes, a companion note; for relational structures it is a restatement of Dyer–Richerby's strong balance). In the following classes the FP problems are exactly the common zeros of all D_X and the rest are #P-hard:
- (i) finite relational structures of a fixed signature (Dyer–Richerby);
- (ii) symmetric non-negative algebraic matrices (Bulatov–Grohe);
- (iii) π-finite spaces, absolute or over a fixed finite base. This case is the counting dichotomy for finite homotopy types, written and not independently audited.

A *family* is any map A : Θ → 𝒦 from a parameter set. Its phase diagram records, for each θ, whether A(θ) is in FP or #P-hard.

**J1 (the phase diagram is a pullback).** A(θ) is in FP if and only if D_X(A(θ)) = 0 for every marked probe X. Each D_X ∘ A is a non-negative order parameter. It is additive over disjoint unions, and a change of domain sends it to the deficiency of the transformed probe, which is the down-set law of phase diagrams.

**J2 (finite type gives one linear formula).** Suppose finitely many probes X_1,…,X_m decide the face on A(Θ). This holds in each of the following cases:
- A(Θ) contains finitely many targets up to equivalence. This covers all structures with at most n elements, and all π-finite spaces with bounded number of components and bounded homotopy orders below a fixed degree (finitely many Postnikov towers).
- The targets are undirected graphs (one probe, the edge).
- The targets are those of (ii) (the edge).

Then Φ = Σ_k D_{X_k} is one integer linear combination of finitely many homomorphism counts, with Φ ≥ 0 on the family, and

  A(θ) ∈ FP ⇔ Φ(A(θ)) = 0,  A(θ) #P-hard ⇔ Φ(A(θ)) > 0.

*Proof.* A sum of non-negative terms vanishes exactly when every term does. ∎

For graphs, Φ = hom(P₃, ·) − hom(C₄, ·), where P₃ is the path with three edges. For a polynomial family of weighted symmetric matrices, Φ is one polynomial and the FP phase is its real zero set.

**J3 (infinite type: no finite set of counts decides the phase).**

*(a) Digraphs.* For every finite set 𝒴 of digraphs there are digraphs H, with #Hom(−,H) #P-complete, and H′, with #Hom(−,H′) in FP, such that hom(Y,H) = hom(Y,H′) for all Y ∈ 𝒴.

*Proof.* Let L be at least the number of vertices of every Y ∈ 𝒴. Both digraphs are built from directed paths of length L joining sources a, c (level 0) to sinks b, d (level L):
- H has two a→b paths, one a→d, one c→b and one c→d;
- H′ has three a→b paths and two c→d paths.

*Equal counts.* A connected F with at most L vertices has level span below L, so every homomorphism misses level 0 or level L. By inclusion–exclusion, hom(F,·) is a combination of homomorphism counts into three pieces: the in-spiders at the sinks (3 and 2 legs), the out-spiders at the sources (3 and 2 legs), and five paths. These pieces are isomorphic for H and H′, and counts are multiplicative over the components of F.

*H is hard.* The directed L-path marked at its ends gives the marked-count matrix N with N(a,b) = 2 and N(a,d) = N(c,b) = N(c,d) = 1, so D_X ≥ 2 > 0. By Dyer–Richerby the problem is #P-complete.

*H′ is easy.* A homomorphism from a connected F to a theta digraph with k legs fixes a level function on F, up to one of at most L+1 offsets. Each component of F on the interior levels maps into a single leg, and any leg will do. So the count is a sum over offsets of k^(number of such components), computable in polynomial time. ∎

So the counting phase is local for undirected graphs (two counts suffice) and non-local for digraphs.

*(b) π-finite spaces.* For every finite set of probe complexes, of dimension at most d, there are π-finite spaces Y, with #P-hard counting, and Z, with counting in FP, with equal homotopy-cardinality counts on all of them.

*Proof.* Take k even with 2k − 1 ≥ d. Let Y_k be the homotopy fibre of the cup square K(F₃,k) → K(F₃,2k), and let Z_k = K(F₃,k) × K(F₃,2k−1).
- On complexes of dimension at most 2k − 1 the obstruction α² vanishes, and the mapping space of Y_k is a torsor over that of K(F₃,2k−1) above each component. So the homotopy cardinalities of Y_k and Z_k agree.
- Z_k is an H-space, so its counting problem is in FP.
- Y_k is not an H-space, because ι² is not primitive in characteristic 3 (classical: k-invariants of H-spaces are primitive). So its counting problem is #P-hard by the face theorem for homotopy types. ∎

**Reading.** In the phase-diagram layer, a single formula exists when the easy phase is the cone over one finitely presented object. In coordinates the analogue is exact:
- one non-negative linear formula exists on every family of finite type (J2);
- on all digraphs and on all π-finite spaces no function of finitely many coordinates decides the phase (J3).

**Rating.** J1, J2: CLOSED, 90%. J3(a): CLOSED, 85%. J3(b): CLOSED, 80% (assuming the cited classical primitivity fact and the counting dichotomy for homotopy types).

## No-gos and remarks

- **Conservative cyclic metaproblems are not the tractability metaproblem.** The directed 3-cycle with all unary relations is conservative and tractable (the rock-paper-scissors 2-semilattice is a polymorphism). It has no k-cyclic polymorphism when 3 divides k: applying a cyclic t to the edge columns (0,1), (1,2), (2,0), … produces a loop. So the conservative odd-arity cyclic entries left open in Chen–Larose's Table 1 are not settled by Carbonnel's polynomial-time test for conservative tractability (CP 2016, arXiv:1604.07063).
- **Maltsev operations are idempotent.** A Maltsev polymorphism preserves every singleton, so hardness reductions that pass through cores cannot reach the Maltsev metaproblem. That problem has since been shown to be in polynomial time by Delić and Syed (arXiv:2611.14379, not checked here). As a consequence, the strong rectangularity step of the Dyer–Richerby decision procedure for the #CSP dichotomy is in P. Strong balance itself is known to be in NP; no lower bound is known.
- **Projective padding.** The relations ε, N and R over at least 3 classes make every idempotent polymorphism a projection. They are preserved by every class-preserving map, so they can be added to the NO side of metaproblem reductions at no cost to YES witnesses that preserve classes.

## Status of other questions checked (not closed here)

- Barto–Opršal–Pinsker, *The wonderland of reflections*, §8, the converse between the two infinite-domain conjectures: settled by Barto, Kompatscher, Olšák, Pham and Pinsker (LICS 2017).
- Krokhin–Opršal, *An invitation to the PCSP*:
  - approximate graph colouring: settled by Fei–Minzer–Wang, arXiv:2610.12378, with the cited implications;
  - the Brakensiek–Guruswami conjecture: arXiv:2611.01095, arXiv:2611.00619;
  - PCSP(1-in-3, LO_3): NP-hard, Krokhin–Vagnozzi, arXiv:2508.14606. LO_k for k ≥ 4 remains open as far as checked.
- Still open:
  - the sandwich question for tractable PCSPs;
  - Barto–Bulín–Krokhin–Opršal Remark 8.15;
  - the minimal Taylor algebra questions;
  - the "not essentially unary" metaquestion;
  - the exact complexity of strong balance.
