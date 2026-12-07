# Continuous sections through cuspidal fibres

Informal written proof. Not independently audited. No computation is used.

This note answers, for every Weierstrass elliptic surface over P¹ with at least one additive fibre, the question left
open in **SecondSectionsOfNodalEllipticSurfaces** [NS]: does the surface have a continuous section disjoint from the
zero section O? It uses the local-set description of continuous sections from **ContinuousSectionsOverCurves** [CS]
and **SectionsOfCurveFamiliesWithInfiniteMonodromy** [IM, Remark 0′].

## 0. Setting

f : V → P¹ is a family of relative dimension one, B ⊂ P¹ its atypical values, c a connected generic fibre component
with N = π₁(c), E°_c the corresponding component over P¹ ∖ B, G = π₁(E°_c), p : G → π₁(P¹ ∖ B). By [CS] (as recalled
in [IM, §0]), a degree-one loop λ around b (p(λ) = γ_b) is the boundary loop of a continuous section over a small disc
D_b iff λ lies in

 Λ_b = ⋃_{(q, κ)} ⋃_{n ∈ N} n (t_κ H_κ) n^{-1},

where q runs over points of the fibre V_b, κ over Milnor-monodromy-fixed components of the Milnor fibre of f at q
lying in E°_c, H_κ = image of π₁(κ) in N, and t_κ a transported tube loop. A continuous section through c exists iff
λ_b ∈ Λ_b can be chosen with ∏_b λ_b = 1 (genus-0 base).

## 1. A general criterion

**Lemma 1 (a carrying Milnor fibre).** Suppose some fibre V_{b₀} contains a point q whose Milnor fibre κ (a fixed
component in E°_c) has π₁(κ) → N surjective, and Λ_b ≠ ∅ for every b ∈ B (e.g. every V_b has a point where the reduced
fibre is smooth and lies in the closure of E°_c). Then f has a continuous section through c, and through q.

*Proof.* H_κ = N, so Λ_{b₀} ⊇ t_κ N = N t_κ = p^{-1}(γ_{b₀}). Choose λ_b ∈ Λ_b for b ≠ b₀ and put λ_{b₀} the inverse of
the ordered product of the others (rotated appropriately). Since ∏ γ_b = 1, p(λ_{b₀}) = γ_{b₀}, so λ_{b₀} ∈ Λ_{b₀}. □

At a point where the reduced fibre is smooth and V is smooth, f is a submersion and a holomorphic local section exists,
so the side condition holds for all reduced fibres.

## 2. Weierstrass surfaces with an additive fibre

Let W = {y²z = x³ + a xz² + b z³} → P¹ be a Weierstrass surface of degree N (a ∈ H⁰(O(4N)), b ∈ H⁰(O(6N)), Δ ≢ 0), O
its zero section, and V = W ∖ O. The generic fibre component is c = E_t ∖ O, a once-punctured torus, N = F₂. A fibre is
*additive* if a(t₀) = b(t₀) = 0; it is then the cuspidal cubic C₀ : y² = x³ (Kodaira types II, III, IV, I_n*, IV*,
III*, II* after resolution), with cusp q = (0, 0) at which W may itself be singular. Other singular fibres are nodal
cubics (multiplicative). Every Weierstrass fibre is irreducible and reduced.

**Lemma 2.** At the cusp q of an additive fibre, the Milnor fibre κ of f|W at q is E_t ∩ B_q (t near t₀), a torus minus an
open disc containing E_t ∩ O, and π₁(κ) → π₁(E_t ∖ O) is an isomorphism.

*Proof.* C₀ is unibranch at q, so for a small ball B_q, C₀ ∩ B_q is a cone over one circle (a disc), and C₀ ∖ int B_q is
a closed disc (C₀ is homeomorphic to its normalisation P¹), containing O and consisting of smooth points of C₀ where W is
smooth and f is a submersion, and C₀ is transverse to ∂B_q. By Ehresmann's theorem for manifolds with boundary,
E_t ∖ int B_q is a closed disc for t near t₀, containing E_t ∩ O. Hence κ = E_t ∩ B_q is E_t minus an open disc around
O: connected, fixed by the Milnor monodromy, and a deformation retract of E_t ∖ O. □

**Theorem 3.** Every Weierstrass elliptic surface over P¹ with at least one additive fibre has a continuous section
disjoint from the zero section, which can be taken through the cusp of that fibre. Moreover, any prescribed degree-one
boundary loop around the additive fibre extends.

*Proof.* Lemma 2 gives H_κ = N at the cusp; all fibres are reduced, so Λ_b ≠ ∅ for all b; E°_c = V over P¹ ∖ B is
connected. Apply Lemma 1. □

**Corollary 4.** The rational elliptic surfaces with a II* fibre (trivial Mordell–Weil group, so O is the only
holomorphic section, as noted in [NS, §5]) have continuous sections disjoint from O. So do all Weierstrass surfaces
whose singular total space comes from an additive fibre (types III onward).

*Remark.* A section through the cusp is not smooth there when W is singular at q, and is never a holomorphic section.
Whether a *smooth* section disjoint from O exists (through smooth fibre points only, where H_κ = 1) is not decided
here.

## 3. Multiplicative-only degenerations

If all singular fibres are multiplicative (nodal Weierstrass cubics, Kodaira I_n, with an A_{n−1} point of W at the node
when n ≥ 2), Lemma 1 does not apply.

**Proposition 5 (local set at I_n).** At an I_n fibre with vanishing cycle c, let c^± be the two lifts of c to the
torus with marked point bounding an annulus around the marked point. In the marked mapping class group (where Ĝ embeds,
Dehn–Nielsen–Baer), Λ_b is the union of the point-push conjugates of {T_{c⁻}^{n−m} T_{c⁺}^{m} : m ∈ Z}; sections through
smooth points of the fibre give exactly m ∈ {0, n}.

*Proof.* At the node, W is locally uv = tⁿ; the Milnor fibre of t is the annulus uv = ε with Milnor monodromy the n-th
power of a Dehn twist, H_κ = ⟨c⟩, tube group ⟨t_κ, c⟩ ≅ Z², degree-one part t_κ c^Z. In the annulus with a marked point,
the lifts of T_cⁿ fixing the point are T_{c⁻}^{a}T_{c⁺}^{b} with a + b = n, and pushing the point around the core changes
(a, b) by (−1, 1). At smooth points H_κ = 1 and the marked point lies on one side of the annulus, giving T_{c^∓}ⁿ. □

The local set at I_n is the set of products of n nodal local elements (n = 1 case of Hillman–Pedrotti) *with a common
conjugator*. A nearby nodal surface (n distinct I₁ fibres with the same vanishing cycle) has the larger set with
independent conjugators, so the existence result of [NS] for nodal surfaces does not transfer directly.

**Open.** Multiplicative-only Weierstrass surfaces with some I_n, n ≥ 2: decide whether the lift of the monodromy
factorisation ∏_j T_{c_j}^{n_j} = T_δ^N with block factors of the form of Proposition 5 exists. A positive answer
would follow from explicit examples with an integral section disjoint from O in each configuration stratum together
with connectedness and topological triviality of that stratum, as in [NS, Lemmas 1–3].

## 4. What it rests on

- [CS] Theorem B and its local-set description (Milnor tubes; stratification inputs), as recalled in [IM].
- Ehresmann's theorem for proper submersions of manifolds with boundary; local structure of unibranch plane curve
 singularities (conic structure).
- Weierstrass models and Kodaira types (Kodaira; Miranda, *The Basic Theory of Elliptic Surfaces*).
- Dehn–Nielsen–Baer; Hillman–Pedrotti arXiv 2604.10943 (nodal local sets).
