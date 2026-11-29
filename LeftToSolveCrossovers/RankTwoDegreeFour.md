# Binary rank-two completion with at most four entries per row and column

Every binary partial matrix admits a polynomial-size reduction to a binary partial matrix with at most four specified entries in each row and column. The reduction preserves rank-at-most-two completion over every field, using the same entry list over every field. An identity anchor can be included on both sides. In the anchored form it also preserves existence of solutions to the vanishing-three-by-three-minors equations over every commutative ring. Applied to the MathProofs universality theorem, it gives ∃ℝ-completeness of degree-four binary rank-two completion and the same polynomial equivalence to the existential theory of each fixed field established there. [Rank-two universality](https://github.com/Dugongue/MathProofs/blob/main/RankTwoAndRingUniversality/RankTwoCompletion.md)

## Copying a nonzero vector

Use row and column factors in two coordinates. For up to three row ports with factors x₁, x₂, x₃, add two private columns U,V and one private row T. For every port xᵢ prescribe xᵢ·U = 1 and xᵢ·V = 0, and prescribe T·V = 1. With fewer ports use the same equations for those present.

Take any one port x. The matrix with rows x,T multiplied by the matrix with columns U,V gives a lower triangular matrix with diagonal entries one. Its determinant is one, so the determinant of the matrix with columns U,V is a unit. Each xᵢ has the same image against that column basis, so all ports equal x. The equation x·U = 1 also ensures that x is unimodular, meaning its coordinates generate the unit ideal.

Conversely any unimodular x extends to the gadget. Choose U = (u₁,u₂) with x·U = 1. Set V = (−x₂,x₁) and T = (−u₂,u₁). Then x·V = 0 and T·V = 1. This works over any commutative ring. The gadget with column ports is its transpose.

The port equations use two prescribed entries at each port, the private column U has at most three prescribed entries, the private column V has at most four, and the private row T has one. The invertibility test uses the same unit-pairing determinant identity as the chromatic completion construction. [Companion scheme proof](RankTwoChromaticSchemes.md) · [Left to Solve graph-coloring input](https://lefttosolve.com/p/HedetniemiConjecture.hedetniemi_conjecture.variants.el_zahar_sauer)

## Splitting all incidences

Start by discarding each row and column with no prescribed one. Every equality deleted this way prescribed zero, and zero factors extend any solution across those rows and columns. Every remaining row or column has a prescribed one on an edge whose two endpoints remain, so its factor in any realization is unimodular.

Consider a remaining vertex of degree d in the bipartite entry graph. Replace its d incidences by d distinct occurrence ports of its own row or column type. If d = 1, the only port stands alone. If d = 2, tie both ports with one copying gadget. For d ≥ 3 use a chain of d−2 copying gadgets. When d = 3 a single gadget ties all three ports. In the longer chain each pair of consecutive gadgets shares one internal port. The first and last gadgets each receive two occurrence ports and the interior gadgets each receive one, using d ports in total. A shared port carries no original constraint. Its two copying gadgets force the same factor through the chain.

For every original specified entry impose its value once on the two occurrence ports representing its endpoints. Each occurrence port now has at most three prescribed entries. Each shared port has four, and private gadget vertices have at most four. The added vertices and specified entries are linear in the input row and column counts and the number of specified entries. Writing a dense array, if required by the input model, still takes polynomial time.

A factorization of the original pattern extends by copying each vertex's factor at all of its ports and choosing the private gadget entries by the construction above. A factorization of the new pattern assigns one common factor to each linked vertex's ports, so the extracted factors satisfy every original edge. The zero factors extend it to the discarded entries.

Over a field, factoring through two coordinates is equivalent to rank at most two. Over a commutative ring, add a fully specified identity block of size two with free cross entries. In any anchored instance, expanding the size-three minor through the anchor shows that each entry outside the anchor rows and columns is the dot product of its two anchor coordinate vectors. The converse follows by factorization. The added block has degree two when kept disjoint. It forces rank exactly two over fields.

## The solution scheme after pruning

For an already anchored pattern, the reduction can keep that same anchor. At each of its four vertices use a single occurrence port for the two identity entries. Attach that port to at most one copying gadget, so it has at most four prescribed entries. Apply the original chain construction to the resulting number of ports. The four distinguished ports now span the identity block in the output. This way the input and output factorizations use the same normalized anchor basis.

Let the input be the pruned anchored pattern, and let g be the number of copying gadgets. Its solution scheme and the output scheme differ by a globally trivial factor A^{2g} × G_m^g over the integers. For a row factor x choose U₀ from a designated original unit entry at that row, so x·U₀=1. Write J(a,b)=(−b,a). All choices for the private gadget are uniquely

$$
U=U_0+sJx,\qquad V=\lambda Jx,\qquad T=\lambda^{-1}JU+t x
$$

with s,t arbitrary and λ a unit. The kernel of the pairing with x is freely generated by Jx, as follows from unimodularity. The condition T·V=1 forces λ to be a unit. The affine parameter of T follows since the kernel of the pairing with V is freely generated by x. The inverse parameter maps are regular. Pair U−U₀ and V with JU₀ to recover s and λ, and pair T−λ⁻¹ JU with U₀ to recover t. The equations for column gadgets are the transposes of these equations. Each shared port is fixed by the recovered original factor and each gadget's private indices are distinct. All arguments are natural in the coefficient ring. Thus over a finite field the pruned input completion count is multiplied by (q²(q−1))^g.

The construction permits all fixed coefficients of a field if the pattern has a nonzero prescribed entry at each retained vertex, since the extension uses some unit pairing with the factor. For the binary reduction, retaining vertices with a prescribed one makes the same construction work over all commutative rings. The full reduction has a written proof. The Lean companion checks equality of the ports and extension from a unit pairing. Priority for the sparsity bound remains provisional.
