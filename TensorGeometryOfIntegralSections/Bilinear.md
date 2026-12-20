# A smooth integral model for every nonzero bilinear map

Fix a nonzero bilinear map $B:U\times V\to W$ of finite free abelian groups. For any computably enumerable relation on natural tuples $b$ there is one fixed list

$$
 \sum_{i,j} c_{\ell ij}B(x_i,y_j)=w_\ell+\sum_a b_a w_{\ell a}
$$

whose integral solvability is exactly the relation. The following hold simultaneously.

* For each prime $p$ there is an affine section over $\mathbb Z[1/p]$.
* The schematic closure of the generic family in the original affine coordinates is a principal open in a relative affine space, up to isomorphism. It is smooth over the input space with nonempty geometrically integral rational fibers in every characteristic.
* The closure has exactly the same integral points as the original equations. In characteristic zero the original equations already describe this smooth model.

The distinction concerning closure matters. Multiplying every equation by a prime can change a raw special fiber dramatically. We use schematic closure from the rational base, equivalently contraction of the rational ideal.

## The reference table as an integral scheme

Split off the two saturated radicals. Their coordinates on all columns contribute only affine factors. Write $p_i,q_j$ for bases of the reduced lattices. Require reference columns $P_i=A p_i,Q_j=C q_j$ to satisfy $B(P_i,Q_j)=B(p_i,q_j)$.

Let $J$ be the finite free adjoint algebra of pairs $(L,R)$ with $B(Lu,v)=B(u,Rv)$ and multiplication $(L,R)(L',R')=(LL',R'R)$. Its defining integral linear kernel is saturated. The two actions are faithful by the zero radicals.

Over any rational algebra the frame equations make $A,C$ invertible. For example the injection $U_{\mathbb Q}\to\operatorname{Hom}(V,W)_{\mathbb Q}$ has a linear left inverse, and precomposition with $C$ takes the image of $Au$ back to the image of $u$. This gives a left inverse of $A$, sufficient for a square matrix over a commutative ring. Similarly for $C$. Hence the rational frame is the unit scheme of $J_{\mathbb Q}$ via $(A,C^{-1})$.

For the integral closure let $L_0$ be the saturation of the image of $U$ in $\operatorname{Hom}(V,W)$ and choose an integral retraction onto this direct summand. The determinant of precomposition by $C$ on $L_0$ followed by this retraction is an integral polynomial in $C$. On the rational frame it equals $(\det A)^{-1}$ by change of basis over the rationals. Thus the polynomial identity giving an inverse to $\det A$ holds on the closure. Likewise for $\det C$. On this closure $(A,C^{-1})$ and its inverse satisfy all linear equations defining the saturated adjoint lattice, since they do so rationally. Conversely the unit scheme $J^\times$ is the principal open given by invertibility of the determinant of left multiplication in $J$. It is flat over $\mathbb Z$ and maps to the frame by $(A,R)\mapsto(A,R^{-1})$. Flatness makes the rational fiber schematically dense, so this map factors through the closure. The two maps are inverse. In particular every integral frame can be normalized integrally.

## Ring coordinates and their closure

Normalize all other left and right columns by $A^{-1},C^{-1}$, regular transformations on the frame closure. The following instructions use the unnormalized names, so every test can be read as an allowed bilinear equation.

* Represent an adjoint by $X_i,Y_j$ with $B(X_i,Q_j)=B(P_i,Y_j)$. Equality and sums are tested on left columns paired with every $Q_j$.
* For a product $D=EF$ require $B(X_i^D,Q_j)=B(X_i^F,Y_j^E)$. Name a fixed adjoint by specifying all left pairings against the reference columns.
* Commute with a fixed additive basis of $J$ to obtain its center $R$. Use fresh product tuples for both orders. In normalized coordinates these extra tuples are unique polynomial graphs.

The corresponding rational schemes are precisely the linear adjoint and center spaces with the indicated graphs, by linear left inverses over $\mathbb Q$. Their integral models use the actual saturated lattices and integral polynomial multiplication. All basis constants lift integrally.

Choose a simple nonzero submodule $S$ of $U_{\mathbb Q}$ for the commutative algebra $R_{\mathbb Q}$. A nonzero vector in $S$ generates it. Its annihilator is maximal, giving a number field $K$ acting on $S$. The image $O$ of $R$ in $K$ is an order, since the elements act by integral matrices and span the field rationally. Choose $p_1$ primitive on $S\cap U$ and extend it to a basis before fixing the frame. Equality in $O$ is equality of the actions on $p_1$, tested against all right reference columns. Pin an input lift by requiring $B(X_1,Q_j)=b_a B(p_1,q_j)$ for each $j$. The scalar lift $b_a I$ works.

## Assembly and verification of the closure

Take the [order construction](Open.md). For each free order variable allow any representative in $R$. Compute every polynomial by actual ring operations in $R$ with fixed lifts of constants. For each required inverse introduce a free lift of the inverse and test the product against 1 **in the quotient**. No equality of arbitrary lifts is required. All intermediate product and sum tuples are graphs. On the rational fiber the quotient test is exact over every rational algebra since the kernel of evaluation at $p_1$ is the kernel of the order projection after scalar extension.

The surjection $R\to O$ splits additively. Consequently the resulting model consists of the frame unit scheme, the order principal open in additive coordinates, and affine factors for the kernels of the free lifts, input lifts, inverse lifts and removed radicals. The inverse in the order is regular on its determinant open. This description is a principal open in relative affine space, hence flat over $\mathbb Z$.

For clarity, its map back to the original coordinates is a closed immersion into the ambient frame closure times the column space. After the regular normalization, membership in the direct summand lattices is closed linear, and gate graphs are closed. Inverse coordinates are retained, so the unit opens here are presented by closed equations $az=1$ in the enlarged space. The frame closure itself is closed in the original frame space. Since this flat closed model agrees with the rational equations scheme-theoretically, it is precisely their schematic closure. Any integral point of the raw equations factors through this closure by torsion-freeness of $\mathbb Z$.

Choose the identity frame and the sections from the order construction. For the input term $(ch)b_i$ it is essential to choose the lift of the zero coefficient carefully. Its computed lift may lie in the kernel of $R\to O$. Even then its product with the scalar input is affine in $b_i$. **Stop this dependence before multiplying two such lifts.** Use separate residuals for each input and test the unit factors $1+3jG$ individually, multiplying each only by a constant lift of the inverse on the section. The remaining gates are internal or linear. Thus all original columns are affine, as claimed.

The fixed affine input format is related to [Ganz, Theorems 3.14 and 3.29](https://hexagonmath.org/pdf/2612.00484v2). The additional conclusions here concern the integral model and splitting over every prime inversion.