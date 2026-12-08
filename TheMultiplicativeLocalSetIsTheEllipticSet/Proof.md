# The local set of a multiplicative fibre is the elliptic set of a tree

Status: written proof, not independently audited. Informal mathematics; no computation.

## 0. Setting

We use SectionsThroughCuspidalFibres [C] and DisjointSectionsOfMultiplicativeEllipticSurfaces [D]. Let W → P^1 be a
Weierstrass surface, O its zero section, and b a point with fibre of type I_n and vanishing cycle c. Over a small
circle around b the punctured fibration W ∖ O is the mapping torus of a once-bordered torus Σ (boundary around O) under
the Dehn twist T_c. Its fundamental group, based at a point p of a fibre, is

  G = F_2 ⋊_φ Z,  F_2 = π_1(Σ, p) = ⟨α, β⟩,  t α t^{-1} = α,  t β t^{-1} = β α,

where α is a loop at p parallel to c and β crosses c once (one sign convention; the other is symmetric). [C, Prop. 5]
describes the local set Λ_n (boundary loops of continuous sections over a disc through the I_n fibre) as the union of
F_2-conjugates of the lifts T_{c−}^{n−m} T_{c+}^m, m ∈ Z, where c± are the two lifts of c bounding an annulus around p.

## 1. G as an HNN extension

Eliminating α = β^{-1} t β t^{-1}, the relation tα = αt becomes [t, s] = 1 with s := β^{-1} t β. So

  G = ⟨t, β | [t, β^{-1} t β] = 1⟩,

the HNN extension of A = ⟨t, s⟩ ≅ Z^2 with stable letter β and β^{-1} t β = s. Here t and s are the two commuting lifts
of the twist (T_{c−}, T_{c+}), and α = s t^{-1} is the point-push around c. Let ε : G → Z be the exponent of t
(kernel F_2); ε(t^a s^b) = a + b. G acts on its Bass–Serre tree T (vertices gA, edges g·(A, βA), edge stabilisers
conjugates of ⟨t⟩).

**Proposition 1. PROVED.** Λ_n = { x ∈ G : x elliptic on T and ε(x) = n }.

*Proof.* T_{c−}^{n−m}T_{c+}^m = t^{n−m}s^m. Elements of A with ε = n are exactly these. F_2-conjugation equals
G-conjugation on them, because t commutes with A. Elliptic elements are the G-conjugates of elements of A. □

## 2. The smoothing does not land in Λ_n

The n-nodal smoothing of an I_n fibre has n fibres I_1 with the same vanishing cycle; under γ_j ↦ t its boundary loops
over the disc are exactly the products x_1 ⋯ x_n with x_j ∈ Λ_1 (independent conjugators).

**Lemma 2 (Serre). PROVED.** If x, y are elliptic on a tree with disjoint fixed subtrees, xy is hyperbolic.

*Proof.* Let [P, Q] be the bridge, P ∈ Fix x, Q ∈ Fix y, length d > 0, f its edge at P, e its edge at Q. Bridge
minimality gives xf ≠ f and ye ≠ e. So [P, yP] = [P, Q] ∪ y[Q, P] is a geodesic of length 2d. Put g = yx, so gP = yP.
The segment [gP, g²P] = y[P, xyP] = yx[P, yP]; it leaves gP along yx(f), while [P, gP] arrives along y(f), and
yx(f) ≠ y(f). So [P, gP] ∪ [gP, g²P] has no backtracking, and g is hyperbolic with translation length 2d. xy is
conjugate to yx. □

**Theorem 3. PROVED.** For every n ≥ 2, Λ_1^n ⊄ Λ_n. Explicitly, with h = β^{-1} α^{-1} β^{-1} ∈ F_2,

  x = t^{n−1} (n − 1 sections through smooth points on one side), y = h t h^{-1},

the product xy ∈ Λ_1^n is hyperbolic, so not in Λ_n.

*Proof.* h t h^{-1} = g t g^{-1} with g = β^{-1} t β^{-1} (as t β^{-1} t^{-1} = α^{-1} β^{-1}). Let v_0 = A,
w = β^{-1}A; they are adjacent. By Britton's lemma β a β^{-1} ∈ A iff a ∈ ⟨s⟩, and β^{-1} a β ∈ A iff a ∈ ⟨t⟩.
(i) t^{n−1} fixes v_0, and fixes w iff β t^{n−1} β^{-1} ∈ A, false since t^{n−1} ∉ ⟨s⟩.
(ii) y fixes w iff t fixes g^{-1}w = β t^{-1} A = βA, i.e. s ∈ A: true. y fixes v_0 iff t fixes g^{-1}A, i.e.
g^{-1} t g = β^{-1} s β ∈ A: false since s ∉ ⟨t⟩.
Fixed sets are subtrees; one contains v_0 but not w, the other w but not v_0, so they lie on opposite sides of the edge
and are disjoint. Lemma 2 and Proposition 1. □

**Corollary 4. PROVED.** Λ_n ⊆ Λ_1^n (t^{n−m}s^m = (t^{1−m}s^m)·t^{n−1}), and for n = 2 a product xy of two elements of
Λ_1 lies in Λ_2 iff Fix x ∩ Fix y ≠ ∅. So the I_n section problem is strictly more constrained than the nodal one:
the transfer route (every nodal section degenerates to an I_n section) is KILLED. Existence for an I_n surface still
implies existence for its smoothing, consistent with SecondSectionsOfNodalEllipticSurfaces.

## 3. Status of the main question

Whether every multiplicative-only Weierstrass surface of degree N ≥ 2 (trivial Mordell–Weil group, configuration not
from base change) has a continuous section disjoint from O stays OPEN. Reformulation: choose, for each I_{n_j} fibre,
an element of the peripheral group that is elliptic on that peripheral tree with ε = n_j, with product the boundary
relation. A section of the nodal smoothing whose cluster products are all elliptic would suffice; Theorem 3 shows this
is a genuine condition.

## Sources

- Repository: [C] SectionsThroughCuspidalFibres (Prop. 5, local set; used as stated there), [D]
  DisjointSectionsOfMultiplicativeEllipticSurfaces, SecondSectionsOfNodalEllipticSurfaces.
- J.-P. Serre, Trees (Bass–Serre theory; products of elliptic elements, §I.6.5), with a proof included.
- Britton's lemma for HNN extensions (Lyndon–Schupp, Combinatorial Group Theory, IV.2), QUOTED.
- Prior art: elementary; no novelty claimed beyond its use here.
