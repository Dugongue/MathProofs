# Recovering a maximal torus from tensor equations

## Statement

Let $k=\mathbb F_q$ have characteristic $p$, let $\Omega$ be its algebraic closure and let $\mathcal H$ be the stabilizer scheme of a dense tuple of tensors on named spaces $V_i$ with primal and dual slots. Put $n=\sum_i\dim V_i$ and $C=(\mathcal H_{\Omega,\mathrm{red}})^\circ$. For a fixed polynomial bound $L\ge1$ in the input length assume

$$
 f^L=0\qquad\text{for every nilpotent }f\in\mathcal O_{\mathcal H_\Omega,1}.
 \tag{1}
$$

One can take $L=1$ for smooth stabilizers. The input need not describe the reduced group.

**Theorem 1.** Under (1) one can recover the following data in polynomial time with one uniquely verified arithmetic transcript.

* The Lie algebra of the reduced identity component and its dimension.
* The geometric weight spaces on every $V_i$ of one maximal torus $T$ of $C$ defined over $k$, with their projectors and Frobenius permutation.
* Equations for $T$ in the torus of scalars on these spaces and all its weights as integral characters.

For fixed characteristic the construction can be deterministic. The torus can be nonsplit. The choice depends on the input coordinates. In particular there is no assertion that every comparison preserves the selected torus.

Use the [compatible field and factorization rules](../FiniteFieldTensorEPAudit/circuits.md) with fixed pivot, ordering and padding conventions. A sorted complete irreducible factorization is uniquely verifiable by multiplication and finite-field irreducibility tests. For fixed characteristic see also [Shoup, Theorem 3.1](https://www.shoup.net/papers/detirred.pdf#page=8). Standard integer kernel, saturation and lattice basis operations have polynomial bit complexity, as in [Kannan and Bachem](https://doi.org/10.1137/0208040). All dimension bounds below count the given dense data.

## 1. The first coefficient of a jet

Use based points of an affine matrix group in $k[u]/(u^{s+1})$, reducing to $1$ at $u=0$. Write $J_s$ for this finite group. The equations used below are stabilizer equations in representations, possibly including one-dimensional characters, in a smooth ambient product of general linear groups and multiplicative groups with block data permuted by Frobenius. The ambient block matrices and scalars can be lifted coefficient by coefficient. Write $D$ for the differential of the equations.

Construct generators ordered by increasing first nonzero degree in their difference from $1$, independent over $\mathbb F_p$ in leading coefficient within each degree. Require the ordered products with exponents from $0$ to $p-1$ to give all points exactly once. For $s=1$ use an additive basis of $\ker D$. Suppose the list is available at $s-1$.

Lift any point with zero new coefficient. The degree-$s$ errors modulo $\operatorname{im}D$ define an additive homomorphism on $J_{s-1}$. Indeed changing a lift changes errors by a differential, and errors add under multiplication because lower errors vanish and the matrices reduce to identity. Its kernel is exactly the liftable subgroup. For each generator whose error lies in the prime-field span of later errors, multiply it on the right by fixed powers of later generators to cancel its error class. Keep precisely those corrected generators. This triangular replacement preserves leading independence. Their number is the old number minus the rank of the error map. Their ordered products are distinct by successive leading coefficients and exhaust the kernel by order. Lift them using fixed solutions of the differential equations and append a degree-$s$ basis of $\ker D$. This proves the induction. The number of generators is bounded by the ambient additive dimension times $s$. Powers cost polynomial time even for binary $p$.

At $s=L$ the first coefficients give exactly $\operatorname{Lie} C(k)$, where we use the descended group over $k$. Indeed the local map of a based jet sends any nilpotent into $(u^2)$ by (1), since a nonzero linear term would survive in degree $L$ of its $L$th power. Conversely every tangent to the reduced group lifts through all jet levels by smoothness over the perfect field. This also works for a prescribed larger $L$. Later we use the same argument for an auxiliary group.

## 2. A restricted Lie algebra test

Let $E$ be a restricted matrix Lie algebra over $k$ in a product of matrix blocks. Suppose $E$ contains the full algebra $\mathfrak d$ of block scalars, with all geometric blocks and their scalars interpreted by descent. We find a $k$-rational semisimple element outside $\mathfrak d$, or prove that even geometrically there is none.

For $X\in E$ the semisimple part $X_s$ belongs to $E$. Take $q^b$ at least the matrix size. The image of $Y\mapsto Y^{q^b}$ on $k[X]$ is the reduced coefficient algebra, as is seen on Jordan blocks after extending scalars. On this image the map is bijective. Invert it there on $X^{q^b}$ by linear algebra. The result is $X_s$. It is an iterated $q$-power of $X$ since the automorphism on the image has finite order.

Grow a Lie subalgebra $F\le E$, initially zero, whose adjoint operators on $E$ are simultaneously strictly triangular. If $F\ne E$, the action on $E/F$ has a common nonzero fixed vector in the Lie sense, giving $X\in N_E(F)\setminus F$ by linear equations. Return $X_s$ if nonscalar on the blocks. Otherwise $\operatorname{ad} X$ is nilpotent since $X_s$ centralizes $E$. Adjoin $X$ to $F$. The common kernel for $F$ is stable under $X$ in the adjoint action, so it contains a nonzero vector killed also by $X$. Repetition on quotients proves the triangularity assertion.

If $F=E$, every geometric semisimple element of $E$ is central in $E$, since its adjoint action is both semisimple and nilpotent. Test the semisimple parts of a basis of $Z(E)$. They suffice since taking semisimple parts on commuting matrices is additive and homogeneous over $\Omega$, by simultaneous generalized eigenspaces. This completes the test. Only polynomially many linear operations and matrix powers were needed.

## 3. Enlargement by block scalars

Maintain a Frobenius-stable decomposition into geometric blocks on each named space. The invariant is that these are the exact weight spaces of a **connected diagonalizable subgroup scheme** $\Delta\le C$ over $\Omega$. It can have infinitesimal factors. Such a subgroup is contained in a torus of the smooth group by the containment argument in Section 4. At first take $\Delta=1$. Let $D_0$ be the torus of all separate block scalars. Each tensor is the sum of its block projections. Index its nonzero projections, over the whole tuple, by $a$, write them as $v_a$, and let $R$ have row $r_a$ counting signed slot occurrences of the blocks. The number of projections is bounded by the number of given entries. Write $R(D_0)$ for the image torus under the corresponding monomial map.

Use the following group $\mathcal G$ of blockwise invertible operators $g$ with auxiliary scalars $c_a$.

$$
 g v_a=c_a v_a,\qquad
 \prod_a c_a^{z_a}=1\quad(z\text{ in a lattice basis of }\ker_{\mathbb Z}R^t).
 \tag{2}
$$

Each $c_a$ is forced by a nonzero coordinate. The lattice equations describe the **image torus**, including in characteristic dividing an invariant factor of $R$. They are imposed before differentiation. Using only the image of $R$ modulo $p$ could lose torus directions.

Let $\mathcal Z$ be the blockwise part of $\mathcal H_\Omega$, equivalently $Z_{\mathcal H_\Omega}(\Delta)$. Multiplication gives a faithfully flat cover
$$
 D_0\times\mathcal Z\longrightarrow\mathcal G_\Omega .
$$
Indeed after adjoining a preimage of $c$ in $D_0$, division yields an element of $\mathcal Z$. This is the base change of the faithfully flat surjection $D_0\to R(D_0)$, as is also clear from Smith form.

Bound (1) passes to $\mathcal Z$. The smooth reduced group of $\mathcal H_\Omega$ has smooth fixed subgroup under conjugation by $\Delta$. At identity one may lift a weight basis of the cotangent space to homogeneous parameters in the maximal ideal, since representations of a diagonalizable group scheme are graded by its character group. In the completed regular local ring the fixed subscheme is obtained by killing just the parameters of nonzero weight. Translation gives smoothness at every point. Thus the nilradical for $\mathcal Z$ is the image of that for $\mathcal H_\Omega$. No enlargement of $L$ is needed. The bound on element powers passes to the product with a torus over $\Omega$ by specializing its Laurent variables at all points of the infinite field and using polynomial identity. To see this locally, translate (1) to all geometric points, apply it to sections of the nilradical on affine opens, and then to Laurent polynomials in those sections. Localization preserves the bound. Faithful flatness passes it down to $\mathcal G$. Hence Section 1 supplies $E=\operatorname{Lie}(\mathcal G_{\mathrm{red}}^\circ)$.

Put $Z=Z_C(\Delta)^\circ$. The connected reduced group just found is $D_0 Z$. Indeed the product is closed by the algebraic group image theorem and has finite index by the cover. For any maximal torus $T_0$ of $Z$, the product $D_0T_0$ is maximal in $D_0 Z$. A torus containing it is the product of $D_0$ with the reduced identity component of its intersection with $Z$, by factoring geometric points and using connectedness. Maximality of $T_0$ proves the claim. All maximal tori of $D_0 Z$ are of this form by conjugacy. Moreover $T_0$ contains the central subgroup $\Delta$ by containment and conjugacy and is maximal in $C$, since a maximal torus of $C$ containing $\Delta$ lies in $Z$ and all maximal tori of $Z$ have the same dimension.

## 4. Splitting the blocks

Apply Section 2 to $E$ and the scalars of $D_0$. If no nonscalar semisimple element exists, every maximal torus of $D_0 Z$ has the dimension of $D_0$ by its Lie algebra. Hence $T_0\subseteq D_0$. The blocks are exactly its weight spaces because $\Delta$ already distinguishes the blocks on each named space. Return
$$
 T=((D_0\cap\mathcal H)_{\mathrm{red}})^\circ,
$$
which equals $T_0$ by maximality and is defined over $k$. Its character lattice is the free quotient of $\mathbb Z^{\#\text{blocks}}$ by the saturation of the row lattice of $R$.

Otherwise split the blocks by the eigenspaces of the semisimple $X\in E$ found by the test. We justify that the invariant persists. The restricted subalgebra generated by $X$ over $\Omega$ is toral. More explicitly take a basis of the prime-field span of its eigenvalues. The diagonal matrices giving the prime-field coordinates of the eigenvalues lie in the span of the $p^i$-powers of $X$, by invertibility of the Moore matrix on that basis. Each such operator $Y$ satisfies $Y^p=Y$. Its eigenspaces define a $\mu_p$ action with exponents in $\mathbb F_p$ inside $\mathcal G_{\Omega,\mathrm{red}}^\circ$. Indeed, for a smooth closed group the left invariant derivation of a tangent matrix preserves the defining ideal in the ambient matrix group. On the proposed $\mu_p$ its iterates at identity give the moments of the exponents $0,\ldots,p-1$. Their Vandermonde matrix is invertible. Thus every defining function restricts to zero, proving the scheme inclusion.

The commuting actions together generate a connected diagonalizable subgroup contained in a maximal torus of the smooth group. This uses the multiplicative-type containment result in [Jeannin, Corollary 4.10](https://doi.org/10.1112/S0010437X23007108). Equivalently one can centralize this subgroup in the smooth group, using homogeneous parameters as in Section 3, and take a maximal torus of the connected centralizer. The central subgroup lies in that torus since a Cartan subgroup over $\Omega$ is a torus times a unipotent group and a diagonalizable group maps trivially to a unipotent group. See [Milne, Algebraic Groups](https://www.jmilne.org/math/Books/iAG2017.pdf#page=384).

A maximal torus containing the separators could distinguish additional lines. To keep exactly the required refinement, work in the maximal torus $D_0T_0$ above. The new infinitesimal separators lie in the product and need not lie in $T_0$. Take their inverse image in $D_0\times T_0$ and its identity component. This connected diagonalizable group still maps onto the connected infinitesimal separator group. Indeed for a surjection of diagonalizable groups over $\Omega$ the identity component maps onto the identity component, by the character group description or by finite index. Project to $T_0$ and combine with $\Delta$. Within an old block ratios of weights are trivial on $D_0$, hence they are trivial on the projected subgroup exactly when they were trivial on the new separators. This gives exactly the refined partition. The procedure terminates within $n$ strict refinements.

## 5. Avoiding a large splitting field

Only the projectors, tuple projections, scalar coordinates and relation checks need extension arithmetic. A projector orbit has length at most $n$, and a projected tuple orbit has length at most the number of explicit entries. Each object is computed over the field of its period. To split by $X$, factor its characteristic polynomial and intersect the eigenspaces with the old blocks over pairwise composite fields, descending projectors to their least periods. For a tuple the compositum of its block fields has degree the least common multiple of the periods, bounded by the product of the numbers of blocks in its slots. That product is at most the length of its dense array. Use compatible models obtained by tensoring prime-power towers of coprime degrees. Frobenius-equivariant collections of coefficients use one variable in the field of each orbit. Thus the ambient lifts in Section 1 are available by coefficientwise arithmetic. The only operation still to justify is a product over many orbits in (2).

For local fields $k_e=\mathbb F_{q^e}$, addition of elements of their sum in $\Omega$ can be done in their direct sum modulo pairwise identifications of $k_{\gcd(e,f)}$. Indeed, in the common finite extension, used only for the proof, Frobenius is cyclic as a linear operator by the normal basis theorem. Its submodule lattice is distributive by the divisor lattice description for a cyclic $k[X]$-module. Each new field intersects the sum of earlier ones in the sum of pairwise intersections. Induction gives exactly the claimed relations.

In a based jet character equation form the powers of the individual scalar series in their own fields. Suppose the product is $1$ through degree $j-1$ and all factors have been made $1$ to that precision. The degree-$j$ coefficient is the sum of the individual coefficients in the additive space just described. If it vanishes, express that cancellation by pairwise transfers by linear algebra. For each transfer multiply one factor by $1+b u^j$ and the other by its inverse, using the common subfield, with signs chosen to cancel the individual coefficients. This preserves the product and gives the induction for the next degree. At the first unverified degree the sum gives the obstruction used in Section 1. The same procedure covers relations whose chosen lattice basis is not fixed termwise by Frobenius, since one works with rational unknowns and checks all geometric equations. There is no common field of exponential degree in the calculation.

This proves Theorem 1. The group enlargement is important even for smooth inputs. A weight difference divisible by $p$ can disappear entirely from a Lie algebra calculation made before enlargement.
