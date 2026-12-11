# Mazur finiteness on varieties of general type: proofs

Status: informal, not independently audited.

## 0. Conventions

A variety over a number field K is a separated reduced K-scheme of finite type; for projective varieties we also allow reducible ones (projective schemes, reduced). K ⊂ R is a real number field with a fixed real embedding. For X projective over K, cl X(K) is the closure of X(K) in X(R) (Euclidean topology) and c(X) ∈ {0, 1, …, ∞} is the number of its connected components. X is *Mazur-finite* if c(X) < ∞ (Mazur's Conjecture 3, Exp. Math. 1 (1992), Astérisque 228 (1995)).

Index sets:
- MF = codes of projective schemes X over Q with c(X) < ∞;
- MF^(n) = the geometrically integral members of dimension n; MF^(≤n) = the members (reducible allowed) of dimension ≤ n;
- MF_GT^(n) = the geometrically integral members of dimension n that are of general type (promise problem: the reductions below only ever produce, or only ever receive, varieties of general type).

General type: a geometrically integral projective X is of general type if a (any) resolution X̃ has K_X̃ big. The announced Lean files use a hand-made definition (`IsGeneralType` in BombieriLangHypersurface.lean: n + 1 pluricanonical forms with algebraically independent ratios, regular at every divisorial valuation). Regularity at every divisorial valuation is regularity on a smooth projective model, and n + 1 sections with algebraically independent ratios is bigness of mK_X̃, so the two notions agree. We use the standard notion and flag the gap once here.

Input from earlier packages:
- **[MZ]** MazurFinitenessIsSigmaThreeComplete, Theorem A: (1) on projective X, "c(X) > k" is Σ⁰₂ uniformly in k, so MF is Σ⁰₃ (the proof uses only compactness of X(R), so it applies to reducible projective schemes); (2) there is a computable e ↦ X_e, geometrically integral projective over Q, with c(X_e) = 2r(e); MF restricted to geometrically integral projective varieties is Σ⁰₃-complete, and {c ≤ 2j} is Π⁰₂-complete for every j ≥ 1. The same holds over totally real fields.
- **[DS]** RationalPointsOnGeneralTypeVarietiesDimensionShift, §2 (the lift and its general-type certificate search).

## 1. Theorem A (unconditional): no drop on general type

**Theorem A.** There is a computable map X ↦ V(X) from geometrically integral projective varieties over Q of dimension n to geometrically integral projective varieties of general type of dimension n + 1 such that c(V(X)) = 4·c(X). Consequently:
1. MF_GT (all dimensions) is Σ⁰₃-complete;
2. for every j ≥ 1, {V of general type : c(V) ≤ 8j} is Π⁰₂-complete;
3. if MF^(n) is Σ⁰₃-hard then MF_GT^(n+1) is Σ⁰₃-hard.

Over a real number field K the same holds with 4 replaced by #C(K) for the curve C below; the map is computable for each fixed K (the finite set C(K) is part of the algorithm), so Σ⁰₃-completeness on general type holds over every real field where it holds for all projective varieties, in particular over every totally real field.

### 1.1 The curve

Let C ⊂ P² be the Fermat quartic x⁴ + y⁴ = z⁴, smooth of genus 3. Fermat's theorem for exponent 4 gives C(Q) = {P_1, …, P_4} = {[±1 : 0 : 1], [0 : ±1 : 1]} (a rational point with z = 0 would give x⁴ = −y⁴, so x = y = 0). Put D_0 = P_1 + P_2 + P_3 + P_4, a reduced effective divisor of degree 4 defined over Q.

### 1.2 The double cover

Let X ⊂ P^M be geometrically integral projective of dimension n, H = O_X(1), and Y = X × C, with projections p, q. Fix integers δ, μ ≥ 1 and put

  L = p*O_X(δ) ⊗ q*(O_C(μ) ⊗ O_C(D_0)),   N = p*O_X(2δ) ⊗ q*(O_C(2μ) ⊗ O_C(D_0)).

Then L^{⊗2} ≅ N ⊗ q*O_C(D_0). The line bundle O_C(2μ)(D_0) has degree 8μ + 4 ≥ 2g(C) + 1 = 7, so it is very ample, and N is base-point free (a tensor product of pullbacks of base-point-free bundles). Let s_0 ∈ H⁰(C, O_C(D_0)) be the section with divisor D_0 and choose b ∈ H⁰(Y, N). Put s = b · q*s_0 ∈ H⁰(Y, L²). Its divisor is

  R = div(s) = X × D_0 + B,  B = div(b).

Define V = V_{δ,μ,b} = Spec_Y(O_Y ⊕ L^{-1}), with algebra structure given by L^{-1} ⊗ L^{-1} → O_Y, multiplication by s. Locally, on an open U where L is trivial with generator ℓ, V is {y² = s_U} ⊂ U × A¹. V → Y is finite of degree 2, so V is projective, and explicit equations are computable from (X, δ, μ, b).

*V is geometrically integral* as soon as B does not contain X × P_1: then s vanishes to order exactly 1 along the prime divisor X × P_1 of Y_Q̄, so s is not a square in Q̄(Y) and y² − s is irreducible over Q̄(Y).

### 1.3 Rational and real points

**Lemma 1.** For every choice of (δ, μ, b) with B ⊉ X × P_1:
(a) π: V → Y maps V(Q) bijectively onto X(Q) × {P_1, …, P_4};
(b) let Σ = π^{-1}(X × D_0) with its reduced structure. Then π|Σ: Σ → X × D_0 is an isomorphism, V(Q) ⊂ Σ(R), and π restricts to a homeomorphism Σ(R) → X(R) × {P_1, …, P_4};
(c) cl V(Q) = (π|Σ)^{-1}(cl X(Q) × {P_1, …, P_4}), so c(V) = 4·c(X).

*Proof.* (a) A rational point of V maps to a rational point of Y = X × C, so to X(Q) × C(Q) = X(Q) × {P_1, …, P_4}. Over a point (x, P_i), s vanishes (s_0(P_i) = 0), so the fibre of V is Spec Q[y]/(y²), which has exactly one Q-point (y = 0). Hence the map is injective with the stated image, and surjective since y = 0 always gives a point.
(b) Locally, if f is a local equation of X × P_i and s_U = f·u, then π^{-1}(X × P_i)_red = {y = 0, f = 0}, which maps isomorphically onto {f = 0}. The four divisors X × P_i are pairwise disjoint, so π|Σ is an isomorphism onto X × D_0. By (a), V(Q) ⊂ Σ. On real points an isomorphism of schemes induces a homeomorphism.
(c) Σ(R) is closed in V(R), so the closure of V(Q) in V(R) equals its closure in Σ(R), which corresponds under the homeomorphism of (b) to the closure of X(Q) × {P_1, …, P_4} in X(R) × {P_1, …, P_4}, that is, to four disjoint copies of cl X(Q). ∎

The point count and topology do not depend on (δ, μ, b). Only the general-type property does.

### 1.4 General type

**Lemma 2.** For μ ≥ 1, for δ large enough and for general b ∈ H⁰(Y, N), V is of general type.

*Proof.* Let ρ: X̃ → X be a resolution and Ỹ = X̃ × C, with the pulled-back bundles L̃, Ñ. The system |Ñ| is base-point free (pullback of a base-point-free system), so by Bertini (characteristic 0) a general b has B̃ = div(ρ*b) smooth and transversal to each of the four disjoint smooth fibres X̃ × P_i. Then R̃ = X̃ × D_0 + B̃ has simple normal crossings and is reduced. The normalisation Ṽ of V ×_Y Ỹ is the double cover of Ỹ branched along R̃. Its only singularities lie over B̃ ∩ (X̃ × D_0), where it is locally (y² = uv) × smooth, an A_1 singularity times a smooth germ. These are canonical (Gorenstein, rational double points times smooth). Hence K_Ṽ = π̃*(K_Ỹ + L̃) and

  κ(Ṽ) = κ(Ỹ, K_Ỹ + L̃),

because pullback under a finite surjective morphism preserves Iitaka dimension. Now

  K_Ỹ + L̃ = (K_X̃ + δ ρ*H) ⊠ (K_C + O_C(μ) + D_0),

and K_C = O_C(1) for a plane quartic, so the second factor has degree 4 + 4μ + 4 > 0 and Iitaka dimension 1. By Künneth, H⁰ of an external tensor product is the tensor product of the H⁰'s, so Iitaka dimensions add. ρ*H is big and nef, so K_X̃ + δρ*H = δ(ρ*H + δ^{-1}K_X̃) is big for δ large (the big cone is open). Hence κ(Ṽ) = n + 1 = dim V. Ṽ is birational to V, and general type is a birational invariant. ∎

**Algorithm.** Enumerate triples (δ, μ, b) with b of integer coefficients, together with candidate certificates of general type for V_{δ,μ,b} (an m, a computed resolution, and n + 2 sections of mK with algebraically independent ratios that are regular on it). This is the certificate search of [DS] §2. Output the first certified V. The search terminates by Lemma 2, and by Lemma 1 the output satisfies c(V) = 4c(X) whatever triple is found. This defines the computable map X ↦ V(X).

### 1.5 Proof of Theorem A

(1) Upper bound: MF_GT ⊂ MF and MF is Σ⁰₃ by [MZ](1). Lower bound: e ↦ V(X_e) is computable, produces varieties of general type, and c(V(X_e)) = 8 r(e) is finite iff r(e) is finite. By [MZ](2) {e : r(e) < ∞} is Σ⁰₃-complete.
(2) c(V(X_e)) ≤ 8j iff c(X_e) ≤ 2j, which is Π⁰₂-complete by [MZ](2b); the upper bound is [MZ](1).
(3) Compose a reduction to MF^(n) with X ↦ V(X).

Over a real number field K: replace D_0 by the divisor C(K) (finite by Faltings, containing the four points above). The parity is handled the same way: take N = p*O_X(2δ) ⊗ q*(O_C(2μ) ⊗ O_C(C(K))) and L = p*O_X(δ) ⊗ q*(O_C(μ) ⊗ O_C(C(K))), with μ large. Then Lemma 1 gives c(V) = #C(K)·c(X). The set C(K) is a fixed finite datum for fixed K, so the reduction is computable for each K (uniformity in K needs C(K) computed from K; the effective Mordell statements of the announced list give this, but Theorem A does not need it). [MZ] proves Σ⁰₃-completeness over every totally real field. ∎

## 2. Theorem B (given statement 26): the exact dimension shift

**Theorem B.** Assume BombieriLangHypersurface.lean, conjunct `FromEquations`, clause `GeneralOver` with G(g) = ack(19, g + 6) (statement 26). There is a function V ↦ E_V, defined on geometrically integral projective varieties of general type over Q and computable on them, such that E_V ⊂ V is a closed subscheme of dimension ≤ dim V − 1, and a computable finite set F_V ⊂ V(Q) with

  V(Q) = E_V(Q) ∪ F_V,  c(V) = c(E_V) + #(F_V \ cl E_V(Q)).

Hence MF_GT^(n+1) ≤_m MF^(≤n) by V ↦ E_V. With Theorem A:

  MF^(n) ≤_m MF_GT^(n+1) ≤_m MF^(≤n).

So general-type varieties of dimension n + 1 are exactly as hard, for Mazur finiteness, as arbitrary projective schemes of dimension ≤ n. The map V ↦ (E_V, F_V) is computable in Grzegorczyk class E^19.

### 2.1 The statement used

`GeneralOver G`: let V ⊂ P^M_k be given by a homogeneous prime ideal, b an index with x_b ∉ I(V), T: Fin n → indices such that t_l = x_{T(l)}/x_b are algebraically independent over Q, every coordinate ratio x_o/x_b satisfies a nonzero integer polynomial relation with t of total degree ≤ g and coefficient sum ≤ 2^g ("AlgOfSize g"), M ≤ g, and V of general type of dimension n. Then for every number field F and every x ∈ V(F) (as a vector):

  x_b = 0, or some nonzero H ∈ Z[t_1, …, t_n] of total degree ≤ G(g) and coefficient sum ≤ 2^{G(g)} has H(x_T/x_b) = 0, or Height.logHeight x ≤ G(g + [F:Q]) · (1 + log|disc F|).

### 2.2 Construction of E_V and F_V

Given V (over Q, so θ = 0 works), compute b, a transcendence basis T among the ratios (Noether normalisation by linear algebra over Q(V) is not needed: some n of the coordinate ratios form a transcendence basis, found by elimination), the minimal relations of the other ratios over Q(t), and the least g satisfying the size hypotheses. Let 𝓗 be the finite set of nonzero H ∈ Z[t_1, …, t_n] with deg H ≤ G(g) and coefficient sum ≤ 2^{G(g)}. Put

  E_V = V ∩ ({x_b = 0} ∪ ⋃_{H ∈ 𝓗} {x_b^{deg H} H(x_T/x_b) = 0}),

a closed subscheme of V (with reduced structure). It is proper in V: the t_l are algebraically independent on V, so H(t) ≠ 0 in Q(V) for H ≠ 0, and x_b ≠ 0 on V; V is irreducible, so a finite union of proper closed subsets is proper. Hence dim E_V ≤ n − 1.

Let F_V be the set of x ∈ V(Q), written as primitive integer vectors, with logHeight ≤ G(g + 1) (disc Q = 1). It is finite and computable (enumerate primitive integer vectors with entries ≤ e^{G(g+1)} and test the equations).

By `GeneralOver` with F = Q, every x ∈ V(Q) lies in E_V or in F_V. Hence V(Q) = E_V(Q) ∪ F_V.

### 2.3 Counting components

cl V(Q) = cl E_V(Q) ∪ F_V, since closure commutes with finite unions and F_V is finite, hence closed. E_V(R) is closed in V(R), so cl E_V(Q) is the same in E_V(R) and in V(R). The connected components of a union of a compact set A with a finite set F are the components of A together with the singletons of F \ A: a point of F \ A has a neighbourhood missing A (A compact) and the other points of F, so it is clopen in A ∪ F; a point of F ∩ A lies in a component of A. Hence c(V) = c(E_V) + #(F_V \ cl E_V(Q)), and c(V) < ∞ iff c(E_V) < ∞. This is the many-one reduction V ↦ E_V.

### 2.4 Complexity

g is computable in time elementary in the input size. #𝓗 ≤ (2^{G+1} + 1)^{binom(G + n, n)} with G = ack(19, g + 6), and writing down E_V and the height search to e^{G(g+1)} are elementary in G. Fixed rows of the Ackermann function satisfy ack(m, ·) ∈ E^m \ E^{m−1} for m ≥ 3, and E^m (m ≥ 3) is closed under composition with elementary functions. So V ↦ (E_V, F_V) is in E^19. Nothing announced gives a better bound: the only announced input with a degree bound for the exceptional set is ack(17, ·) in `BombieriLangWith`/`WithForms`, which needs pluricanonical forms as input data. Using those (they are found by the certificate search, whose length is not bounded primitive-recursively in terms of the input), we only get E^17 relative to the certificate.

## 3. Theorem C (given statement 26): surfaces and hereditary general type

Oracles: G1EX = {genus one curves over Q with a rational point}; MW = the function giving generators of E(Q) for an elliptic curve E/Q. (MW ≡_T RANK; AnnouncedHeightLowerBoundsTorsionAndRanks, Result 2.)

**Theorem C.** Assume `GeneralOver` as in Theorem B.
1. Every projective surface of general type over Q is Mazur-finite. More generally, every projective X over Q all of whose closed subvarieties of dimension ≥ 2 are of general type is Mazur-finite.
2. For such X, c(X) is computable relative to G1EX ⊕ MW, by an oracle algorithm whose non-oracle part is in E^19. If X contains no curve of geometric genus ≤ 1 (X "Mordellic"), c(X) = #X(Q) is computable with no oracle.

*Proof.* Induction on dimension using Theorem B: V(Q) = E_V(Q) ∪ F_V, and E_V is again of the same hereditary type and of lower dimension. After dim − 1 steps we reach a finite union of curves and points (all computable). Points: finite. A curve Γ (reduced, irreducible over Q, with normalisation ν: Γ̃ → Γ; Γ(Q) = ν(Γ̃(Q)) ∪ (finitely many rational singular points, computable)):
- Γ geometrically reducible: Γ(Q) lies in the intersection of conjugate components, a finite computable set.
- geometric genus ≥ 2: Γ is of general type of dimension 1, and `GeneralOver` (with n = 1) bounds Γ(Q) inside a finite computable set (bounded height together with the roots of finitely many one-variable H). So Γ(Q) is finite and computable.
- genus 0: Γ̃ is a conic; Γ̃(Q) ≠ ∅ is decidable (Legendre). If nonempty, Γ̃ ≅ P¹ over Q and Γ̃(Q) is dense in Γ̃(R), so cl Γ(Q) = ν(Γ̃(R)) ∪ (rational singular points), a compact semialgebraic set computable from ν.
- genus 1: ask G1EX whether Γ̃(Q) ≠ ∅. If yes, Γ̃ is an elliptic curve E; ask MW for generators P_1, …, P_r and the torsion. If r = 0, E(Q) is finite and explicit. If r ≥ 1, some P_i has infinite order; 2P_i lies in the identity component E(R)⁰ ≅ R/Z and has infinite order, so its multiples are dense in E(R)⁰. Hence cl E(Q) = ⋃ of the components of E(R) containing a generator or torsion point, which is E(R)⁰ or E(R). Then cl Γ(Q) = ν(cl E(Q)) ∪ (rational singular points).
Finally cl X(Q) is a finite union of these compact semialgebraic sets and finitely many points, and the number of connected components of a compact semialgebraic set given by real algebraic data is computable (cylindrical algebraic decomposition; elementary). Each piece has finitely many components, so c(X) < ∞. Without curves of genus ≤ 1, everything is finite and no oracle is used. ∎

Remark. Part 1 is the folklore consequence "Bombieri–Lang ⇒ Mazur's conjecture for surfaces of general type"; the content added here is the explicit E^19 computation and the precise oracle. G1EX is decidable if Tate–Shafarevich groups of elliptic curves over Q are finite (descent plus search), and MW then too; neither is among the 41 statements.

## 4. Corollaries

**Corollary 1 (where the threshold sits).** Let d* = least n with MF^(n) Σ⁰₃-hard (d* ≥ 2: curves are always Mazur-finite) and d*_GT the same for general type. Then d*_GT ≤ d* + 1 unconditionally, and d*_GT = d* + 1 given statement 26 (if MF^(≤ n) is not Σ⁰₃-hard, neither is MF_GT^(n+1)). Given 26, general-type threefolds are Mazur-hard iff surfaces are.

**Corollary 2 (Mazur hardness is carried by subvarieties that are not of general type).** Given 26: for every V of general type, every component of cl V(Q) that is not a point lies in a positive-dimensional subvariety of E_V; iterating, the infinitely-many-components phenomenon on the hard instances V(X_e) lives on the subvarieties of V(X_e) whose iterated exceptional loci stop being of general type. The companion package RationalPointsConcentrateOnArithmeticallySpecialVarieties identifies them (given statement 24) as arithmetically special.

**Corollary 3 (answer to the question "does Σ⁰₃ drop?").** No. The lower bound of [MZ] is unconditional (Bhargava–Burungale), so no hypothesis can lower the Σ⁰₃-completeness of MF on all projective varieties; by Theorem A the same holds on varieties of general type, with no hypothesis at all. What the announced statements change is the *dimension* at which hardness can first appear on general type (Theorem B) and the *computability* of c on hereditarily general-type varieties (Theorem C).

## 5. Self-check

- Lemma 1(a) uses only C(Q) = D_0 and that s vanishes on X × D_0; no genericity. Real points: the fibre of V over a real point (x, P_i) is the single point y = 0, and over (x, P) with P ∉ D_0 there are no rational points because P ∉ C(Q).
- Could rational points of V lie over (x, P) with x ∈ X(Q) and P ∈ C(R) \ C(Q)? No: π maps Q-points to Q-points.
- Geometric integrality needs B ⊉ X × P_1; the general b of Lemma 2 satisfies it, and the certificate search can test it.
- Canonical singularities: the branch divisor R̃ is snc with two smooth meeting components locally, giving y² = uv, which is canonical; there are no triple points since the four fibres are disjoint and B̃ is smooth.
- Theorem B applies `GeneralOver` over F = Q; the bound has [F:Q] = 1 and log|disc Q| = 0. The proper-subset argument needs V geometrically integral; for Q-irreducible but geometrically reducible V, V(Q) lies in a lower-dimensional subset and the reduction is easier.
- The union formula in 2.3 uses compactness of cl E_V(Q), true since V is projective.
