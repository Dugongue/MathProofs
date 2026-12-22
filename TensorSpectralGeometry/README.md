# Tensor spectra, two-rank matrix spaces and smoothable covers

Twenty informal mathematical arguments. These are research drafts for independent review. No priority or portfolio ranking is asserted.

## Main results

- **[Theorem 9. A boundary face of the asymptotic spectrum](Filtration.md)** gives a proposed classification of all spectral points assigning full value to one bipartite identity. An increasing-slope filtration of a matrix space supplies the formula. The same filtration yields the assisted identity extraction rate with a polynomial finite-power loss over arbitrary fields.
- **[Theorems 1–5. Geometry in two ranks](Geometry.md)** encode any projective scheme by a matrix with just one possible rank drop. Over finite fields the construction recovers point counts from character degrees and jet counts from commuting probabilities over truncated polynomial rings.
- **[Theorems 12 and 15. Smoothable covers](Covers.md)** describe the minimum cover dimension of a short graded algebra by a Grassmannian condition and realize asymptotic rank of arbitrary order as a growth rate of covers of Gorenstein algebras.
- **[Theorem 16. Compact spectral sections](Sections.md)** realizes an arbitrary compact subset of a cube as the top slice of limiting spectral evaluations, retaining nonconvex sets. The same construction gives degree-independent comparisons for positive expressions.

## Reading map

| File | Contents | Main inputs |
| --- | --- | --- |
| [Geometry](Geometry.md) | 1. Tautological kernel. 2. Trilinear hypersurface motives. 3. Two nonlinear character degrees. 4. Character degrees and jets. 5. Commuting probabilities. 6. Undecidable diffeomorphism fibers in one torus bundle. | Linear algebra and algebraic geometry. Theorem 6 also uses the negative solution of Hilbert's tenth problem. |
| [Filtration](Filtration.md) | 7. Spectral points by dimension expansion. 8. Assisted bipartite extraction. 9. Classification at a full identity edge. | Theorem 9 uses the rectangular theorem. Theorems 7 and 8 work directly with matrix spaces. |
| [Networks](Networks.md) | 10. Signed-edge conversion. 11. Exact conversion to mixtures of stars. | Asymptotic restriction duality and the tight-support subrank theorem. |
| [Covers](Covers.md) | 12. Quadratic defects. 13. Generic cover dimension. 14. Exact product additivity. 15. Arbitrary-order Gorenstein realization. | Flat degeneration and interpolation. The rank comparison in 13 uses the cubic bound. |
| [Sections](Sections.md) | 16. Compact sets. 17. Signed optimization. 18. Uniformity in degree. 19. Switching matrices. 20. Constrained cycles. | Spectral rank duality and the separation argument below. The walk formulas themselves do not require separation. |

## Common conventions and external inputs

Tensors have labeled factors over a fixed field. A restriction applies a linear map to every factor. Write $\oplus$ for direct sum, $\boxtimes$ for grouped tensor product, $\mathrm{rk}$ for ordinary tensor rank and $R(T)=\lim_k\mathrm{rk}(T^{\boxtimes k})^{1/k}$ for asymptotic rank. A diagonal of size $d$ is the sum of $d$ matching basis triples. A tensor is concise when every flattening has full row rank. A binary tensor has entries zero or one. Entropy and logarithms use natural units unless a base is given.

**Spectrum.** We use [Strassen, *The asymptotic spectrum of tensors*](https://doi.org/10.1515/crll.1988.384.102) and the tensor framework described by [Wigderson and Zuiddam](https://doi.org/10.1090/bull/1880). A spectral point is a nonnegative real function invariant under isomorphisms, normalized to zero and one on zero and scalar unit, monotone under restriction, additive on direct sums and multiplicative on grouped products. It gives a diagonal its size. Its values are bounded by ordinary rank and are at least one on nonzero tensors. The spectrum is compact in the pointwise topology by the closed defining conditions in the product of bounded intervals. Folding the legs maps direct sum to ordinary sum, giving subadditivity for each point.

We use the rank formula $R(T)=\max_F F(T)$ and the comparison theorem in which domination at every point gives asymptotic restriction with subexponential direct-sum overhead. If a fixed power of the source supplies a diagonal of size two, one can absorb that overhead with a sublinear number of extra copies. For three-party tight supports we use Strassen's asymptotic subrank theorem in the case of a support law with uniform marginals on equally sized alphabets. The asymptotic diagonal size is then the common alphabet size. Theorem 11 also gives the elementary finite slice-cover argument needed for its converse.

**Rectangular theorem.** We take as input Josh Alman, Austin Conner, Mateusz Michałek and Virginia Vassilevska Williams, [*The sharp universal exponent for asymptotic tensor rank*, v1](https://hexagonmath.org/2612.05793v1). For a triangle of log dimensions $a$, the log of asymptotic rank is at most its smallest enclosing diameter $D(a)$, with the sharp limiting exponent over each field under common scaling. In particular $D(1,1,t)=2/\sqrt{4-t^2}$ for $0\le t\le1$ and the cubic exponent is $2/\sqrt3$.

## Separated binary blocks used in Theorems 16–18

We include the argument to specify the strength of separation required. For any fixed finite number of blocks, choose that many distinct scalene acute triangles near equilateral with sides $a_s$ in a single strict ordering chamber and $D(a_s)=1$. For example use the sines of ordered angles near $\pi/3$ summing to $\pi$. Fix $\beta<1$ above all their side lengths.

For any distinct shapes, even after permutations, $D(a_s+a_t)<2$. Indeed $D(v)^2$ is the maximum of $4\sum_{\rm cyc}p_jp_kv_i^2$ over vertex probability weights, with side $i$ opposite edge $jk$. The expression is four times the weighted variance, bounded by four times the squared radius. Putting the barycenter at the center with weights on the contact vertices attains equality. For acute triangles the maximizing weights are strictly positive. Equality at the midpoint of two normalized shapes would force its maximizing quadratic to maximize at both endpoints and vanish on their difference by the parallelogram identity. Positivity then forces identical shapes.

For a fixed large integer base $d$ choose a near-extremal tensor in dimensions $\lfloor d^{a_s}\rfloor$ coordinatewise. In its $q$th power the coefficient depends only on the histogram of the letter triples, as in [Kaski and Michałek](https://doi.org/10.4230/LIPIcs.ITCS.2025.64). With $h$ entries there are at most $(q+1)^h$ histograms. Decomposing the power as a weighted sum of their binary indicators and using subadditivity gives an indicator with rank at least the original asymptotic rank to power $q$ divided by $(q+1)^h$. For $q=\lfloor\log_d b\rfloor$, taking $d$ to infinity sufficiently slowly gives binary blocks of asymptotic rank $b^{1+o(1)}$ fitting the indicated shapes at base $b$.

Place each block on three disjoint alphabets within $\lceil b^\beta\rceil-1$ coordinates. Include its six permutations. Add a last coordinate $z$ with ones at $(z,z,z)$ and the permutations of $(i,i,z)$ for each old $i$. This keeps entries binary and gives the identity when the last coordinate is fixed at $z$. The resulting symmetric concise $B_s$ has $R(B_s)=b^{1+o(1)}$ by restriction and subadditivity. Each of the 36 oriented products for a pair of distinct shapes has rank at most $b^{2-\delta}$ for a common $\delta>0$. The extra entries cost ordinary rank $O(b^\beta)$ per block. Submultiplicativity and subadditivity therefore give
$$
\max_{s\ne t}\frac{R(B_s\boxtimes B_t)}{R(B_s)R(B_t)}\longrightarrow0 .
$$

This argument is for fixed list size. When approximating a compact set the scale is chosen afresh for each finite net.
