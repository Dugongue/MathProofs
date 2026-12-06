# The dual-number cube: a hidden determinant layer and thick split-form relations

Notation. A vector of Z² is x = (n_x, b_x), meaning n_x + b_x ε with ε² = 0. The dual-number cube is

T(x, y, z) = n_x n_y b_z + n_x n_z b_y + n_y n_z b_x.

Pins and restriction to lines are as in `OneValuePairingExtensions/ArityAndOutputs.md`, Results 1 and 2. An *n-register* is a vertex restricted to a line {(s, μ) : s ∈ Z} with μ ≠ 0 fixed; its value is s.

## 1. Decomposition of the form

Write ⟨y, z⟩ = n_y b_z + b_y n_z. This is a nondegenerate bilinear form of rank two on Z² × Z², equal to a determinant after z ↦ (n_z, −b_z). Then

T(x, y, z) = n_x · ⟨y, z⟩ + b_x · n_y n_z.   (1)

So a hyperedge mixes two slices of the pair (y, z): the determinant pairing and the product of scalar parts. Three special cases:

- x pinned to (1, 0): the hyperedge prescribes ⟨y, z⟩ = λ. Call this a *det-edge* with label λ.
- x pinned to (0, 1): the hyperedge prescribes n_y n_z.
- x an n-register (s, μ), on a pair that also carries a det-edge with label λ ≠ 0: s λ + μ n_y n_z = c, so s = (c − μ n_y n_z)/λ. The register *reads the product* n_y n_z. The two hyperedges use different triples, so both are allowed.

By symmetry of T the same holds in every pair of slots.

## 2. The hidden layer

Consider vertices y_i in slot 2 and z_j in slot 3 that are **free** (not restricted to lines), joined by det-edges with labels λ_ij on a bipartite graph G. Constraints (det-edges only) are exactly an instance of the rank-two scalar problem for the determinant form. Its solution set is invariant under GL₂(Z) acting simultaneously on all y_i and contragrediently on all z_j; the elements of determinant −1 account for the common sign below. (Det-edges may join any two slots, so the det-edge graph need not be bipartite; an odd cycle removes part of this symmetry. The statements here are for the bipartite case.)

**Lemma (rigid 2 × 2 block).** Let G = K_{2,2} with label matrix Λ = (λ_ij) and det Λ = ±1. The integral solutions are exactly: (n_{z_1}, n_{z_2}) = (p, q) any coprime pair, and

n_{y_i} = ±(λ_i2 p − λ_i1 q),  i = 1, 2 (one common sign),

with the b-coordinates determined up to the common shear.

*Proof.* Put α_i = n_{y_i}, β_j = n_{z_j}, and δ = β_1 b_{z_2} − β_2 b_{z_1}. From the two equations of row i, eliminating b_{y_i}:

α_i δ = λ_i2 β_1 − λ_i1 β_2,   and   b_{y_i} = (λ_i1 b_{z_2} − λ_i2 b_{z_1})/δ.

First δ ≠ 0: if δ = 0 then λ_i2 β_1 = λ_i1 β_2 for i = 1, 2, so β_1 = β_2 = 0 by unimodularity, and then λ_ij = α_i b_{z_j} has rank at most one, a contradiction. Let g = gcd(β_1, β_2). Then g | δ. Since Λ is unimodular, gcd over i of (λ_i2 β_1 − λ_i1 β_2) equals g, so δ | g; hence δ = ±g. Integrality of b_{y_1}, b_{y_2} and unimodularity of Λ give δ | b_{z_1}, b_{z_2}. So g divides both coordinates of z_1 and of z_2, hence g² | δ = ±g and g = 1. Conversely, for coprime (p, q) choose b_{z_j} with p b_{z_2} − q b_{z_1} = 1; then α_i = λ_i2 p − λ_i1 q, and b_{y_i} = λ_i1 b_{z_2} − λ_i2 b_{z_1} is integral and satisfies all four equations (direct substitution). ∎

*Check.* Λ = [[1,1],[1,2]], (p, q) = (2, 1): z_1 = (2,1), z_2 = (1,1), y_1 = (1,0), y_2 = (3,−1). Pairings: 1·1+0·2 = 1, 1·1+0·1 = 1, 3·1−1·2 = 1, 3·1−1·1 = 2. (p, q) = (3, 1): z_1 = (3,2), z_2 = (1,1), y_1 = (2,−1), y_2 = (5,−3); pairings 1, 1, 1, 2.

**Further vertices.** Once a unimodular block fixes the frame, every further free vertex joined to both z_1 and z_2 (or to both y_1 and y_2) by det-edges is determined, and its scalar part is a fixed integral linear form in (p, q). Every integral linear form occurs. So a rigid piece realizes: a coprime pair (p, q) and any finite list of linear forms ℓ_k(p, q) as scalar parts of hidden vertices. In particular hidden scalar parts **add**: forms p, q and p + q occur together.

## 3. Thick relations among registers

Combining Section 2 with the product reader of Section 1:

**Theorem (split-form relations).** Let ℓ_1, m_1, …, ℓ_k, m_k be integral linear forms in two variables with ℓ_i, m_i not proportional. The relation

{ ±(ℓ_1(p,q) m_1(p,q), …, ℓ_k(p,q) m_k(p,q)) : gcd(p, q) = 1 }

(with one common sign, and up to fixed affine rescalings of each coordinate coming from the reader) is definable among n-registers by an instance of constant size.

*Proof.* Take a unimodular block with nonzero labels, for example Λ = [[1,1],[1,2]]. Add a slot-2 vertex with form ℓ_i and a slot-3 vertex with form m_i for each i. The pairing of the two is forced to equal the determinant λ_i of the two coefficient vectors (up to the common sign), which is nonzero because the forms are not proportional; no extra det-edge is needed. Read the product with a register of type μ = λ_i and label 0: this gives exactly ∓ℓ_i m_i with no congruence condition. (A register of type 1 would instead see the product only on a residue class modulo λ_i.) ∎

Example. With Λ = [[1,1],[1,2]] alone, four registers take exactly the values

(p(p−q), q(p−q), p(2p−q), q(2p−q)),  gcd(p, q) = 1,

up to a common sign. This is a two-parameter family in Z⁴. Each pair of coordinates is still a thin subset of Z², consistent with the earlier no-go results, which concerned relations of arity at most three built from registers and at most one free vertex.

**Other pieces.**
- *Chains.* A path of det-edges with labels 1, free at both ends, has scalar parts K_0, K_1, K_2, … with K_{j+1} = k_{j+1} K_j + K_{j−1} and free integers k_j (continuants). Registers read K_j K_{j+1}. With K_0 = 1 this gives s and s + k s², the divisibility relation s² | w − s.
- *Shared vertices.* Two rigid pieces sharing one vertex with scalar part p have parameters (p, q) and (p, q′) with q′ ≡ ±q (mod p), q′ otherwise free.
- *Equal products.* Tying two registers that read p_1 q_1 and p_2 q_2 forces p_1 = eg, q_1 = fh, p_2 = ef, q_2 = gh with e, f, g, h pairwise coprime and otherwise free.

## 4. What stays invisible

This section is a heuristic guide, not a theorem; the precise statements are in `HiddenLayerStructure.md` (hyperedge table, normal form) and `EllipticCurveBarrier.md` (counting bound for forward-only instances).

A vertex v = (n, b) joined by a det-edge with label λ to u satisfies n_u b ≡ λ (mod n). So v carries the pair (n, b mod n), and when gcd(n, b) = 1 every partner's scalar part is fixed modulo n by the label.

- A scalar part is *visible* (an affine function of a register) when the b-coordinate is constant modulo the scalar part, for instance when the vertex has a pinned partner or is itself a register on an axis-parallel line. Pairings between two such vertices are affine in their values. Slope-type registers (1, t) act on scalar-type data only through unit twists (n, b) ↦ (n, b − tn).
- Hidden scalar parts add and multiply thickly, but a hidden vertex reused in two rigid pieces forces the two partner parameters to agree modulo its scalar part (up to sign).

## 5. Reformulation of the open problem

The dual-number cube is undecidable as soon as the existential theory of the following two-sorted structure is undecidable: register values in Z with unary affine maps and the squaring map; hidden coprime pairs (a separate sort) with the split-form readouts of Section 3 (all arities), the continuant and shared-vertex relations; and equal-product ties. Any decision procedure must handle all of these. The earlier decidable fragments contain none of the split-form relations. A two-way normal form for a large instance class, and the list of hyperedge types it leaves out, is in `HiddenLayerStructure.md`.

Useful identities for attempts at coding arithmetic: (p−q)(p−4q) + 10pq = (p+q)(p+4q), a three-term linear relation among split forms with no common factor; pq, p(p+q), q(p+q) with p(p+q) + q(p+q) = (p+q)².

Status: Sections 1–3 are proved above (the lemma with a worked check) and were re-derived independently. Section 4 is heuristic. Section 5 is a reduction, not a decision.
