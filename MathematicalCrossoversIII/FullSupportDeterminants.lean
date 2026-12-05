import Mathlib.Tactic.Ring

namespace FullSupportDeterminants

/-! Each equation corresponds to a nonzero matrix coefficient at an off-diagonal
position. The four integer linear combinations below force both determinant
profiles to lie on the stated lines in characteristic three. -/

theorem equal_matrix_sum {R : Type*} [CommRing R] (characteristic : (3 : R) = 0)
    (h1 h2 h3 h4 h5 h6 g1 g2 g3 g4 g5 g6 c1 c2 c3 : R)
    (edge1 : h1 - g2 - c2 = 0)
    (edge2 : h1 - g3 - c1 = 0)
    (edge4 : h1 - g6 - c2 = 0)
    (edge5 : h2 - g4 - c3 = 0)
    (edge6 : h2 - g5 - c3 = 0)
    (edge7 : h2 - g6 - c1 = 0)
    (edge8 : h3 - g5 - c1 = 0)
    (edge11 : h4 - g2 - c2 = 0)
    (edge13 : h5 - g1 - c1 = 0)
    (edge18 : h6 - g1 - c1 = 0)
    : h1 + h2 + h3 + h4 + h5 + h6 + g1 + g2 + g3 + g4 + g5 + g6 = 0 := by
  calc
    h1 + h2 + h3 + h4 + h5 + h6 + g1 + g2 + g3 + g4 + g5 + g6 =
        (h1 + h2 + h3 + h4 + h5 + h6 + g1 + g2 + g3 + g4 + g5 + g6) + 3 * (h1 + h2 - g1 - g2 - g3 - g4 - g5 - g6 - 2 * c1 - c2 - c3) := by
      rw [characteristic, zero_mul, add_zero]
    _ = (h1 - g2 - c2) + 2 * (h1 - g3 - c1) + (h1 - g6 - c2) +
        2 * (h2 - g4 - c3) + (h2 - g5 - c3) + (h2 - g6 - c1) +
        (h3 - g5 - c1) + (h4 - g2 - c2) + (h5 - g1 - c1) +
        (h6 - g1 - c1) := by ring
    _ = 0 := by simp only [edge1, edge2, edge4, edge5, edge6, edge7, edge8, edge11, edge13, edge18, mul_zero, add_zero]

theorem equal_color_sum {R : Type*} [CommRing R] (characteristic : (3 : R) = 0)
    (h1 h2 g4 g6 c1 c2 c3 : R)
    (edge3 : h1 - g4 - c1 = 0)
    (edge4 : h1 - g6 - c2 = 0)
    (edge5 : h2 - g4 - c3 = 0)
    (edge7 : h2 - g6 - c1 = 0)
    : c1 + c2 + c3 = 0 := by
  calc
    c1 + c2 + c3 =
        (c1 + c2 + c3) + 3 * (h1 + h2 - g4 - g6 - c1 - c2 - c3) := by
      rw [characteristic, zero_mul, add_zero]
    _ = (h1 - g4 - c1) + 2 * (h1 - g6 - c2) + 2 * (h2 - g4 - c3) +
        (h2 - g6 - c1) := by ring
    _ = 0 := by simp only [edge3, edge4, edge5, edge7, mul_zero, add_zero]

theorem mixed_matrix_sum {R : Type*} [CommRing R] (characteristic : (3 : R) = 0)
    (h1 h2 h3 h4 h5 h6 g1 g2 g3 g4 g5 g6 c1 c3 : R)
    (edge1 : h1 - g2 - c1 = 0)
    (edge5 : h2 - g5 - c3 = 0)
    (edge6 : h3 - g4 - c3 = 0)
    (edge7 : h4 - g3 - c1 = 0)
    (edge11 : h5 - g6 - c1 = 0)
    (edge12 : h6 - g1 - c3 = 0)
    : h1 + h2 + h3 + h4 + h5 + h6 - g1 - g2 - g3 - g4 - g5 - g6 = 0 := by
  calc
    h1 + h2 + h3 + h4 + h5 + h6 - g1 - g2 - g3 - g4 - g5 - g6 =
        (h1 + h2 + h3 + h4 + h5 + h6 - g1 - g2 - g3 - g4 - g5 - g6) + 3 * (-c1 - c3) := by
      rw [characteristic, zero_mul, add_zero]
    _ = (h1 - g2 - c1) + (h2 - g5 - c3) + (h3 - g4 - c3) +
        (h4 - g3 - c1) + (h5 - g6 - c1) + (h6 - g1 - c3) := by ring
    _ = 0 := by simp only [edge1, edge5, edge6, edge7, edge11, edge12, add_zero]

theorem mixed_color_sum {R : Type*} [CommRing R] (characteristic : (3 : R) = 0)
    (h1 h2 h3 h4 h5 h6 g1 g3 g4 g5 c1 c2 c3 : R)
    (edge2 : h1 - g3 - c3 = 0)
    (edge5 : h2 - g5 - c3 = 0)
    (edge6 : h3 - g4 - c3 = 0)
    (edge7 : h4 - g3 - c1 = 0)
    (edge8 : h4 - g5 - c3 = 0)
    (edge9 : h5 - g1 - c2 = 0)
    (edge10 : h5 - g4 - c3 = 0)
    (edge12 : h6 - g1 - c3 = 0)
    : h1 + h2 + h3 + h4 + h5 + h6 + c1 + c2 + c3 = 0 := by
  calc
    h1 + h2 + h3 + h4 + h5 + h6 + c1 + c2 + c3 =
        (h1 + h2 + h3 + h4 + h5 + h6 + c1 + c2 + c3) + 3 * (h4 + h5 - g1 - g3 - g4 - g5 - c1 - c2 - 3 * c3) := by
      rw [characteristic, zero_mul, add_zero]
    _ = (h1 - g3 - c3) + (h2 - g5 - c3) + (h3 - g4 - c3) +
        2 * (h4 - g3 - c1) + 2 * (h4 - g5 - c3) + 2 * (h5 - g1 - c2) +
        2 * (h5 - g4 - c3) + (h6 - g1 - c3) := by ring
    _ = 0 := by simp only [edge2, edge5, edge6, edge7, edge8, edge9, edge10, edge12, mul_zero, add_zero]

#print axioms equal_matrix_sum
#print axioms equal_color_sum
#print axioms mixed_matrix_sum
#print axioms mixed_color_sum

end FullSupportDeterminants

/-!
# Full-support determinant subgroups over F₄

Use the physical tensor action on three ordered factors. In the matrix-pencil convention M'(f z)=hM(z)g⁻¹, the physical determinant triple is ((det f)⁻¹, det h, (det g)⁻¹).

## Theorem 1. Determinant images of rigid colored supports

Let K be any field. On each of X and Y take n equal blocks of dimension v≥1. Use n diagonal label variables x_i and c other variables y_d. The block in row i and column i is x_i I_v. A prescribed set of off-diagonal positions carries blocks y_d I_v, with exactly one specified color d at each such position; all other blocks vanish. Suppose:

- Each color has two positions (i,j),(k,l) with four different vertex indices and with both cross-positions (i,l),(k,j) absent from the support.
- The directed uncolored off-diagonal support is connected after forgetting directions, and has no nontrivial automorphism as a directed graph.

Then the tensor is concise with scalar centroid. The exact determinant image of its stabilizer consists of the triples

    ((∏_i s_i t_i⁻¹ ∏_d a_d)⁻¹, D^n ∏_i s_i^v, D⁻ⁿ ∏_i t_i⁻ᵛ),

as D,s_i,t_i,a_d range over K* with s_i/t_j=a_d for every position (i,j) of color d. Over a finite field this computes the profile by modular linear equations on exponents after fixing a generator of K*. In particular it applies to non-square tensors and arbitrary block width.

*Proof.* A nonzero slice with y_d≠0 has rank at least 2v because the private cross-positions give an invertible 2v×2v submatrix with two diagonal blocks y_d I_v and zero cross-blocks. With all y_d zero, the rank equals v times the number of nonzero x_i. Thus the rank-v label lines are exactly the x_i-lines. An automorphism permutes them by a common permutation π. Their images are the Y_i blocks. Their kernels determine the X_i blocks by intersecting all other kernels. It follows that the row and column changes are block monomial with that same π.

The off-diagonal slices are recognized as those with zero diagonal after the block systems are fixed. Since the common permutation preserves diagonal positions, the label automorphism preserves their space. Its action carries the union of possible nonzero off-diagonal positions to itself by π. By directed rigidity π is the identity. At any one position of color d, the output coefficient is a linear scalar depending only on the input y_d, since the row and column maps in that block are invertible. Every color occurs. Thus the label map is diagonal in all labels.

Write H_i and G_j for the row and column block maps. Each nonzero diagonal position implies H_i G_i⁻¹ is a nonzero scalar. On any off-diagonal position (i,j) of color d the equation is H_i G_j⁻¹=a_d I_v. Connectivity through these relations yields H_i=s_i W and G_j=t_j W for a common W∈GL_v(K) and nonzero scalars. The diagonal label multiplier is s_i/t_i, and the remaining equations are exactly s_i/t_j=a_d. Taking determinants gives the displayed formula with D=det W. Every expression in the formula occurs by choosing an invertible W of determinant D and using the displayed maps.

The diagonal blocks witness matrix-mode conciseness, and disjoint nonempty supports give linear independence of all label slices. For the centroid, use its equivalent pencil equation M(Φz)=U M(z)=M(z)V. At a diagonal x_i slice, the middle matrix has nonzero columns only in X_i and the last has nonzero rows only in Y_i. Their equality with a single slice forces the sole surviving (i,i) block to be scalar. Hence both centroid maps preserve each block and act there by a common scalar b_i. Then on every off-diagonal position their equality forces b_i=b_j. Connectivity and label conciseness make all three endomorphisms common scalars. ∎

## Theorem 2. Two missing generators, with arbitrarily large formats

Over F₄ there are concise scalar-centroid tensors of format (9,6v,6v) for every v≡1 modulo 3 with determinant images respectively

    { (t,t,t) : t∈F₄* },     { (t,t,t⁻¹) : t∈F₄* }.

Mode permutations of the latter cover the three mixed full-support lines. The first is the remaining all-equal line.

*Proof.* Use Theorem 1 with n=6 and exactly three colors. The two supports are specified below.

| Model | Color 1 | Color 2 | Color 3 |
| --- | --- | --- | --- |
| Equal | (1,3), (1,4), (2,6), (3,5), (4,3), (5,1), (6,1) | (1,2), (1,6), (3,6), (4,2), (5,3), (5,4), (6,3), (6,4), (6,5) | (2,4), (2,5), (4,1), (5,2), (5,6) |
| Mixed | (1,2), (4,3), (5,6), (6,5) | (2,3), (2,4), (5,1) | (1,3), (2,5), (3,4), (4,5), (5,4), (6,1) |

The private diagonal positions of the 2×2 witnesses, in each color order, are ((4,3),(2,6)), ((6,5),(4,2)), ((4,1),(2,5)) for the equal model and ((6,5),(1,2)), ((5,1),(2,3)), ((6,1),(3,4)) for the mixed model. Every listed witness uses four different vertices and both cross-positions are absent by the table. Every vertex is connected to either vertex 1 or vertex 5 in the equal model, and 1 is connected to 5. In the mixed model the undirected edges 1–2, 1–3, 2–4, 2–5, 5–6 give a spanning tree. The ordered pairs (row degree, column degree) on vertices 1,…,6 are (4,3), (3,3), (2,4), (3,4), (5,3), (4,4) in the equal model and (2,2), (3,1), (1,3), (2,3), (3,3), (2,1) in the mixed model. They are distinct within each support, proving rigidity.

Write H_i, G_i, C_d for the exponents of s_i,t_i,a_d in the cyclic group of order three. Let H, G, C be the three sums. The profile exponents from Theorem 1 are (-H+G-C,H,-G) since 6≡0 and v≡1 modulo 3. Each edge (i,j,d) has linear equation E_k := H_i-G_j-C_d=0, with k numbered in lexicographic order (first i, then j). For audit the ordered rows are:

- Equal (1,2,2), (1,3,1), (1,4,1), (1,6,2), (2,4,3), (2,5,3), (2,6,1), (3,5,1), (3,6,2), (4,1,3), (4,2,2), (4,3,1), (5,1,1), (5,2,3), (5,3,2), (5,4,2), (5,6,3), (6,1,1), (6,3,2), (6,4,2), (6,5,2).
- Mixed (1,2,1), (1,3,3), (2,3,2), (2,4,2), (2,5,3), (3,4,3), (4,3,1), (4,5,3), (5,1,2), (5,4,3), (5,6,1), (6,1,3), (6,5,1).

The following combinations of edge rows, over Z/3, give the indicated expressions.

| Model | Expression | Combination |
| --- | --- | --- |
| Equal | H+G | E₁+2E₂+E₄+2E₅+E₆+E₇+E₈+E₁₁+E₁₃+E₁₈ |
| Equal | C | E₃+2E₄+2E₅+E₇ |
| Mixed | H−G | E₁+E₅+E₆+E₇+E₁₁+E₁₂ |
| Mixed | H+C | E₂+E₅+E₆+2E₇+2E₈+2E₉+2E₁₀+E₁₂ |

Thus in the equal model the profile lies on (H,H,H), and in the mixed model on (H,H,-H). For attainability, use W=I and the following assignments to the exponents, then multiply all exponents by any desired class.

| Model | (H_i) | (G_i) | (C_d) |
| --- | --- | --- | --- |
| Equal | (0,2,0,0,1,1) | (1,2,0,0,0,2) | (0,1,2) |
| Mixed | (0,1,0,1,0,2) | (0,0,1,1,2,0) | (0,0,2) |

Direct substitution verifies the edge equations, and the sum H is one in both models. Therefore both profiles attain their whole stated line. ∎

## Corollary 3. The complete 28-subgroup interval over F₄

Define TI(H) to accept a tensor pair if one ordinary transporter has physical determinant tuple in H, for any H≤(F₄*)³. Every one of its 28 subgroups satisfies

    ordinary TI ≤ₘᵖ TI(H) ≤ₘᵖ SL-TI.

Also H⊆K implies TI(K)≤ₘᵖTI(H). These are many-one results on cubic inputs as well as on rectangular inputs.

*Proof.* The appendix constructs the two-coordinate support lines and the determinant-trivial balancing family. Unused coordinates supply coordinate slack. Theorem 2 supplies every missing one-dimensional subgroup. Write any K as a span of at most three lines over Z/3, and attach identical copies of their slack gadgets on the two inputs, using the dimensions here large enough and pairwise distinct to distinguish their ordered formats. Conciseness and scalar centroid distinguish each new gadget as one direct summand. A transporter permutes the primitive centroid summands, because the centroid projections are exactly the direct-sum projections. It cannot move one of the large new types into the original sectors or exchange distinct new formats. Therefore the possible determinant tuples in the padded comparison are exactly those in the original comparison multiplied by K. This remains true for deficient original modes, whose unused quotients already contribute arbitrary determinants. A coordinate slack line can be realized by adding three unused coordinates in that mode. If H⊆K then a padded tuple can lie in H precisely when an original tuple lies in K. Taking H trivial yields the upper endpoint. Adding an unused coordinate in every mode gives the lower endpoint, since determinants on those quotients can be independently corrected.

For cubic inputs, these gadgets have all dimensions divisible by 3, preserving the congruence of the three side lengths. The balancing gadgets below of format (3,N,N) for large multiples N of 3, with the short mode chosen independently, then make the three lengths equal with no change to the determinant test. Choose the added long sides larger than all existing widths. Their short modes distinguish the three balancing formats even when long sides coincide. The subgroup count is 1+13+13+1. The argument establishes reduction relations without deciding strictness. ∎
## Two-coordinate slack and cubic balancing over F₄

Take three label coordinates and four linear forms x₁,x₂,x₃,x₁+x₂+x₃. For four pairwise distinct positive multiples m_i of three, use the diagonal blocks ℓ_i(x) I_(m_i)+u(x) J_(m_i), with J one nilpotent Jordan block and u a nonzero form vanishing at (1,1,1). All ℓ_i are nonzero there. The matrix determinant is the product of the four powers ℓ_i^{m_i}. Unique factorization forces a label stabilizer to preserve the four hyperplanes separately. The first three make its matrix diagonal, and the fourth makes it scalar. For labels fixed, normalize at the invertible anchor (1,1,1). The four distinct normalized eigencharacters force the commuting map to preserve the blocks, since an intertwiner between operators with disjoint eigenvalues is zero. Within each block some normalized slice has nonzero Jordan coefficient, and the commutant is the ring of polynomials in J. Units have determinant equal to their constant term to the m_i-th power, hence one. Scalar labels have determinant one, and correcting them by a scalar in one matrix mode also has determinant one because N=Σ m_i is divisible by three. Thus these gadgets have trivial determinant image. Every sufficiently large multiple N of three occurs by fixing the first three distinct sizes and varying the fourth. Dropping the Jordan terms gives the physical inverse-pair line (1,t,t⁻¹), since each resulting commuting block is a full matrix group and the two matrix actions are inverse-dual.

For the physical equal-pair line adjoin to the Jordan pencil two rectangular blocks on the same labels, K_a=x₁[I_a|0]+x₂[0|I_a] and K_bᵀ, with a,b positive and both 1 modulo 3. The matrix dimensions are equal and divisible by three. The gcd of the maximal nonzero minors is still the product of the four powers ℓ_i^{m_i}: a maximal nonzero minor must take a maximal nonzero minor in each direct block, and each Kronecker block has minors x₁^a,x₂^a or their b-th powers, of gcd one. Constant invertible matrix changes preserve the gcd by Cauchy–Binet and its converse, so label stabilizers remain scalar. The strict endomorphisms of K_a are scalars because its equations make the two overlapping a-row parts of the column endomorphism [H|0] and [0|H]. Their overlap equates neighboring diagonal entries of H and forces zero off the diagonal. The same applies to the transpose. The regular and rectangular summands are nonisomorphic, with local endomorphism rings. The endomorphism algebra modulo its radical is the product of their scalar residues by Krull–Schmidt. Units lifting identity in this quotient are unipotent and make no contribution to either determinant. The strict scalar exponent pairs in physical matrix modes are (a,−a−1) and (b+1,−b), giving one equal-pair line modulo three. Scalar labels have trivial determinant correction as before. The regular anchors and the Kronecker kernel and image formulas also give conciseness.

Every one of these concise pencils is indecomposable as a tensor. A centroid idempotent would give a label automorphism 1+(c−1)e, for c≠0,1 in F₄, by applying the inverse of the same centroid action in one matrix mode. Since the pencil admits only scalar label automorphisms, the idempotent is zero or identity on the labels, and conciseness forces the same in all modes. In a direct sum of concise tensors the centroid is the product of the individual centroids: an off-diagonal block in one centroid component would move exactly one mode into another sector, and comparing with the action in a different mode forces such a component to vanish. The primitive centroid sectors are therefore intrinsic. For deficient tensors one first restricts to the spans of the contractions in each mode, which are intrinsic. Each unused quotient contributes arbitrary independent determinants. These facts justify the separation of distinct large gadget formats in the padding argument.

The four modular forcing identities in Theorem 2 are verified in Lean. The stabilizer and reduction statements have written proofs.
-/
