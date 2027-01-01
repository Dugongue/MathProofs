# Explicit determinant cycles for triple covers

This gives a second proof of the determinant input for the two cyclic triple-cover families in [Curve correspondences](AbelianProducts.md). It applies to **every** distinct branch configuration for the determinant classes. The full mixed-product conclusion still uses a Hodge group hypothesis.

The construction uses the permutation quotient and character method of C. Schoen, *Hodge classes on self-products of a variety with an automorphism*, Compositio Math. 65 (1988), §§1–2. The even case is in his pairable setting. See also the general determinant treatment in [Abelian covers, Gale correspondences, and the Hodge conjecture for powers](https://github.com/openai/math/tree/main/preprints/Abelian-covers-Gale-correspondences-and-the-Hodge-conjecture-for-powers-October-6-2026), §3. Here two explicit incidence loci detect the odd determinant after adjoining one elliptic curve.

## Coordinates and the character projection

Write $C$ for the smooth model of

$$
y^3=\prod_{i=1}^u(x-a_i)\prod_{j=1}^v(x-b_j)^2,\qquad g=u+v-2,
$$

where the points are distinct and finite. We use $(u,v)=(l+1,l+1)$ for $g=2l$ and $(l+3,l)$ for $g=2l+1$, reindexing as needed. In both cases $u+2v$ is divisible by three and infinity is unbranched. Write $\zeta$ for a primitive cube root and let $\sigma$ act by $y\mapsto\zeta y$.

Send $C^g$ to $\mathrm{Sym}^g\mathbf P^1=\mathbf P^g$ by taking the unordered divisor of the $x$-coordinates. Represent a divisor by its binary form $P$. Evaluation at the $g+2$ branch labels has one linear relation, with every coefficient nonzero since any $g+1$ evaluations are independent. Scale each evaluation by its coefficient, writing the resulting coordinates $z_A,z_B$ for labels of exponent one and two. Their sum is zero.

The product of the $g$ sheet coordinates has cube equal, up to a fixed nonzero constant, to

$$
F(z)=\prod_A z_A\prod_B z_B^2.
$$

Indeed evaluating the binary form multiplies the linear factors at the chosen label. Homogeneously this product of sheet coordinates is a section of the pullback of $\mathcal O((u+2v)/3)$, since the symmetric quotient pulls $\mathcal O(1)$ back to the external product of $\mathcal O(1)$ on the lines. On the normalized cover the sheet coordinate is the tautological section pulled back from the cyclic equation. Absorb the fixed constant once by scaling. In odd genus we multiply also by a sheet coordinate on an elliptic curve as specified below.

Suppose a middle-dimensional locus in the base admits a chosen cube root $R$ of the resulting form as a section of the corresponding line bundle. On its inverse image where the form is nonzero the product of sheet coordinates divided by $R$ takes values in $\mu_3$. Weight each part of the inverse cycle by this ratio, with its flat pullback multiplicity, and take closures. The opposite weights give the conjugate character. These are cycles with coefficients in $\mathbf Q(\zeta)$. The maps are finite flat since source and target are smooth of the same dimension. No component of top dimension lies over the deleted subset when the locus is irreducible and meets the open.

Each separate deck generator acts on the cohomology class with the same nontrivial character, and the cycle is permutation invariant in the $g$ copies. Since the only nontrivial characters occur in $H^1$, the Künneth sign rule puts the class in

$$
\bigwedge^g H^1(C)_{\chi}
$$

tensored in odd genus with the corresponding elliptic eigenline. Each of the two eigenspaces on $C$ has dimension $g$, by conjugation and the genus-zero quotient. Thus detecting a nonzero class suffices.

For two such loci meeting properly only where the form is nonzero, pair the first weighted cycle with the oppositely weighted second. Above an intersection point the weight product is the constant ratio $R_2/R_1$ pulled back from the base. The local contribution is this ratio times the degree of the finite map times the base intersection multiplicity, by flat pullback and the projection formula. This argument allows repeated roots of $P$. The phases are locally constant on the inverse loci, so the same weights apply to local intersection multiplicities even at ramification of the symmetric quotient.

## Even genus

Use a bijection of the $l+1$ labels of each kind and impose $z_{A_i}=-z_{B_{\pi(i)}}$. This is a projective $l$-plane. A cube root is a constant times $\prod_B z_B$, with the same constant for all bijections. Take two bijections whose relative permutation is a single cycle. The planes meet in the unique projective point with all $A$-entries one and all $B$-entries minus one. The intersection pairing is nonzero.

## Odd genus

Use indices $A_0,\ldots,A_{l+2}$ and $B_1,\ldots,B_l$. Take the elliptic curve $E$ with equation $w^3=\prod_{j=0}^2(t-c_j)^2$ on its smooth model, with distinct labels. Use scaled evaluations $u_0,u_1,u_2$ of a binary linear form, so $\sum u_j=0$. The base is now $\mathbf P^g\times\mathbf P^1$ and the form is $F(z)(u_0u_1u_2)^2$ after constant normalization.

For the first locus impose $z_{A_i}=-z_{B_i}$ for $1\le i\le l$ and

$$
(z_{A_0},z_{A_{l+1}},z_{A_{l+2}})=\lambda(u_0,u_1,u_2).
$$

For the second impose $z_{A_{i-1}}=-z_{B_i}$ for $1\le i\le l$ and

$$
(z_{A_l},z_{A_{l+1}},z_{A_{l+2}})=\lambda'(u_1,u_2,u_0).
$$

Proportionality includes the zero triple and is closed by the two-row minors. Each locus is a projective $l$-bundle over the line, with free coordinates given locally by the $B$-entries and the proportionality scalar. The dimension is $l+1$, half the base dimension. The two cube roots are respectively

$$
(-1)^l\lambda\Big(\prod_B z_B\Big)u_0u_1u_2,\qquad
(-1)^l\lambda'\Big(\prod_B z_B\Big)u_0u_1u_2.
$$

They are regular sections of bidegree $(l+1,2)$, since the scalar is obtained locally by dividing by a nonvanishing $u$-coordinate and has bidegree $(1,-1)$.

At intersection all entries $A_0$ through $A_l$ are equal. The remaining triples in the two displays therefore coincide and cannot vanish, since otherwise all $z$ vanish. Thus $u$ is an eigenline of the three-cycle on the sum-zero plane. There are exactly two such lines, $[1:\zeta:\zeta^2]$ and its conjugate, and each determines a unique projective $z$. All entries are nonzero. The root ratios are $\zeta$ and $\zeta^2$. No sum of these two numbers with strictly positive real multiplicities can vanish. This proves nonvanishing and hence algebraicity of the paired determinant line and its conjugate.

The Abel–Jacobi map identifies degree one of the Jacobian with that of the curve. The inverse on degree one is a divisor correspondence from the curve by the Lefschetz $(1,1)$ theorem. Applying it in every slot and taking cup products realizes the determinant comparisons of [the mixed-product theorem](AbelianProducts.md), since the extra elliptic eigenline balances the odd column. The two conjugate lines span the rational Weil space after scalar extension, so rational algebraicity follows by linear descent.

**Consequence independent of the two cited preprint inputs in the mixed-product proof.** Take any mixed powers of individually very general covers' Jacobians from these families of genus at least four, optionally with elliptic factors of CM field $\mathbf Q(\zeta)$. The curve-source conclusion there holds. Indeed [Moonen, Proposition 4.7(i)](https://arxiv.org/pdf/1006.3400#page=14) gives special unitary connected monodromy since both multiplicities exceed one. By the monodromy theorem of André the generic derived Hodge group contains this group, and the polarization and field action give the reverse inclusion on the derived group. The two columns are inequivalent, giving exactly the quadratic endomorphism field. Use the explicit cycles above and the single-field pairing argument at the end of the mixed-product proof. No simultaneous genericity of the factors is needed.
