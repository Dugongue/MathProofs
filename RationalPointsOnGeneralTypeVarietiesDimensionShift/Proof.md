# Proofs

Throughout, `Special` means `BombieriLangHeights.Arithmetic.ProjectiveHeights.Special`, with G(g) = ack(21, g+5). "Size ≤ D" is the Lean `Site.Size D`: each coordinate x_b is a root of a nonzero integer polynomial H_b(X_b, X_T) of total degree ≤ D and ℓ¹-norm ≤ 2^D, where x_T is a transcendence basis.

## 1. The site list is finite and computable

H_b must involve X_b, since x_T is algebraically independent. There are finitely many tuples (T, (H_b)_b). For each tuple, the generic point x lies on a component of ∩_b {H_b = 0} that dominates A^T. The components dominating A^T have dimension |T|, and there are finitely many of them, computable by primary decomposition over Q. So every site of size ≤ D has, as its closure, one member of an explicit finite list L_D(M). Sp_D(V) and the coarse set Coarse_D(V) = ⋃{Z ∈ L_D(M) : Z ⊊ V, dim Z ≥ 1} are finite unions. The coarse set needs no decision about general type. Sp_D(V) needs one decision per member.

## 2. The lift

Let W ⊂ P^M_F be geometrically integral of dimension k, and H = O(1). For δ ≥ 1, g = 2, and Ψ a bihomogeneous form on W × P^1 of bidegree (2δ, 2g+1), put Φ = s·Ψ(x; t, s). Let V = V_{δ,Ψ} be the double cover y² = Φ of W × P^1, the cyclic cover attached to L = O(δ) ⊠ O(g+1) with L² = O(div Φ). V is finite over W × P^1, hence projective, and geometrically integral because s is a simple factor of Φ.

*Points.* Above (x, [1:0]) we have Φ = 0, so there is exactly one point, with y = 0, and it is F-rational whenever x is. So V(F) → W(F) is surjective, and V(F) ≠ ∅ ⇔ W(F) ≠ ∅, for every F.

*General type.* Let μ: W̃ → W be a resolution, and pull the construction back to W̃ × P^1. The system |μ*O(2δ) ⊠ O(2g+1)| is base-point free, so a general Ψ gives a smooth B' meeting W̃ × ∞ transversally (Bertini, char 0). The branch divisor W̃×∞ + B' is then snc with two components. The double cover has only singularities of the form (y² = uv) × smooth, which are canonical. Hence

κ(V) = κ(K_{W̃×P^1} + L) = κ((K_W̃ + δμ*H) ⊠ O(g−1)).

By Künneth this is κ(K_W̃ + δμ*H) + 1. Since μ*H is big, K_W̃ + δμ*H is big for δ ≫ 0, so V is of general type for δ ≫ 0 and general Ψ.

*Algorithm.* Enumerate pairs (δ, Ψ) together with candidate Σ1 certificates of general type: an m and dim V + 1 pluricanonical forms that are regular on a computed resolution and have algebraically independent ratios. Regularity on a smooth projective model is equivalent to regularity at every divisorial valuation, which is the Lean definition. Output the first certified V. The search terminates by the previous paragraph. The point equivalence holds for every (δ, Ψ), so correctness does not depend on which pair is found.

Reducing RAT on arbitrary projective schemes to geometrically integral ones is standard. An F-irreducible but geometrically reducible Y has Y(F) inside the intersection of its Galois-conjugate components, which is a lower-dimensional F-variety. So RAT^(k) ≤_m RAT_GT^(k+1). Taking the union over k, RAT_GT(F) ≡_m PROJ(F). Over Q, PROJ ≡ H10(Q) (Poonen).

## 3. Dimension shift under `Special`

Let V be geometrically integral and of general type, of dimension k+1, defined over Q by polynomials of size ≤ g with g ≥ M. Work in each affine chart. Let y ∈ V(F) with log H(y) above the bound B(g, F) = G(g+[F:Q])(1+log|disc F|). `Special` gives a site X with closure Z ∋ y, of size ≤ G(g), not of general type, and with Z ⊆ every size-≤g hypersurface through y. In particular Z ⊆ V.

Z ≠ V. Otherwise X.K would be the function field Q(V), and `IsGeneralType ℚ X.K` depends only on that field.

So V(F) = {y ∈ V(F) : log H(y) ≤ B} ∪ ⋃_{Z ∈ Coarse_{G(g)}(V)} Z(F). Equality holds because each Z ⊆ V. The first set is finite and computable (Northcott, effectively). Hence V(F) ≠ ∅ iff either a small point is found or some Z(F) ≠ ∅. That is a disjunctive truth-table reduction to RAT^(≤k)(F), and RAT^(≤k) ≡ RAT^(k) via W ↦ W × P^{k−dim W}.

Varieties over F with non-rational coefficients: adjoin θ (a generator of F) as an extra coordinate with its minimal polynomial. The resulting Q-variety V' is Q-irreducible, its function field is F(V), and it is of general type. The same argument then applies.

## 4–5. Surfaces

For k+1 = 2 the coarse Z are curves. Points on the singular locus are finite and computable, so reduce to normalisations. Genus 0: decidable (Hasse–Minkowski, effective). Genus ≥ 2: finite and computable (`Special` again, since such a curve has no positive-dimensional non-general-type subvariety). Genus 1: G1EX. Hence RAT_GT^(2) ≡_tt G1EX, with the lower bound from the lift. G1EX is decidable if Sha is finite (search plus n-descent, Manin).

Finiteness: V(F) is infinite iff some coarse curve of genus 0 has a point, or some coarse curve of genus 1 has a point and positive rank. This gives the upper bound G1EX ⊕ POS.

Lower bound POS ≤_m FIN_GT^(2): apply the lift to E. The torsion E(F)_tors is finite and computable, so choose Ψ (an open condition) so that the fibres over the torsion points are smooth of genus 2. Then V_E(F) is infinite iff E(F) is infinite iff rank > 0.

## 6–9. Lang loci

(6) Let Y ⊆ V be potentially dense, so Y(F') is Zariski dense for some F'. Points of bounded height are finite over F'. So a dense subset of Y lies in the closed set Sp_D(V), hence Y ⊆ Sp_D(V). Curves of geometric genus 0 or 1 are potentially dense: for genus 1, take a quadratic twist point to get an infinite E(L). Abelian varieties are potentially dense (Frey–Jarden).

(7) Sp_D(V) ⊆ Exc_geo(V) by definition. Conversely, in dimension ≤ 2 every non-general-type Y is covered by curves of geometric genus ≤ 1:

- uniruled (κ = −∞, which is equivalent to uniruled in dimension ≤ 3);
- κ = 1 (elliptic fibration);
- κ = 0 (abelian, bielliptic, Enriques via an elliptic fibration, K3 via Mori–Mukai).

Each such curve lies in Sp_D(V) by (6), so Y ⊆ Sp_D(V). For a surface V the members of Sp_D(V) are finitely many curves, which gives the finiteness and size bound.

(8) For dim V = 4 the remaining Y are threefolds. Uniruled threefolds are covered by (6). For κ ∈ {1, 2}, the Iitaka fibres are κ = 0 surfaces or elliptic curves, covered as in (7). For κ = 0, minimal models exist (Mori) and K_min is torsion (Kawamata). The decomposition theorem in dimension 3 gives a quasi-étale cover that is an abelian threefold, a product E × S with S of κ = 0, or a strict CY3. The first two are covered by elliptic curves, and images of such curves on Y have genus ≤ 1. This leaves only strict CY3. Explicit decision of general type for the threefold candidates in L_D: φ_57 is birational for threefolds of general type (J. A. Chen–M. Chen).

(9) In dimension n, general type is decidable via r_n from Hacon–McKernan–Takayama–Tsuji. The constant is not explicit for n ≥ 4, so the algorithm exists but is non-uniform. The covering argument additionally needs non-vanishing (κ = −∞ ⇒ uniruled) in dimension ≥ 4, and covering by genus-≤1 curves (or potential density) for κ = 0 varieties of dimension ≥ 3.

## 10. Campana core

Non-special means there is a saturated rank-one L ⊂ Ω^p with κ(L) = p > 0. A certificate is a rational p-form w, an m, and p+1 regular sections f_i w^{⊗m} with ratios of transcendence degree p. This is Σ1, and κ(L) ≤ p always (Bogomolov). In dimension ≤ 2 the classification decides specialness: compute κ, q, and the multiple fibres of the Iitaka fibration (Katsura–Ueno bound).

Refinement inside a non-special Z along its core c: Z ⇢ (C, Δ):

- If Δ = 0, apply `Special` to C. The points then lie over finitely many base points together with c^{-1}(Sp_D(C)).
- If dim C = 1, use announced-abc orbifold Mordell (cited package).
- Otherwise, the announced truncated forms (`LangVojtaWith`, `LevelWith`) bound h(y) ≤ G(g)·N^(1)(y) + err. A Δ-point with multiplicity ≥ m has N^(1) ≤ (deg/m)·h + O(1), so the bound gives finiteness only when m > G(g)·deg. Small multiplicities are OPEN.
