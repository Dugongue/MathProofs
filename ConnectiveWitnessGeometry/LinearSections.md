# Two universal presentations of witness spaces

## Affine witnesses

Take a commutative ring $B$ with identity, an affine scheme
$$
 W=\operatorname{Spec} B[x_1,\ldots,x_n]/(f_1,\ldots,f_m)
$$
and finitely many distinguished polynomial functions. These can include observations, answers and shared parameters.

**Theorem 1.** There is an isomorphism over $B$ from $W$ to a section of the symmetric matrix space defined by
$$
 I_2(Z)=0,\qquad Z_{00}=1,\qquad \ell_j(Z)=0
$$
where $I_2$ denotes the ideal of two-rowed minors and the $\ell_j$ are linear forms. Each distinguished function becomes a first-column entry. The presentation works after arbitrary base change.

**Proof.** Express all the polynomials by sums, scalar multiples, constants and products. For each intermediate expression record its value by a new variable $u$. Adjoining $u$ with the defining relation $u-g=0$ involving only earlier variables induces an isomorphism on coordinate rings by substitution. Require each final variable for a defining polynomial to vanish. All equations are now of degree at most two.

Call the variables $z_i$ and put $z_0=1$. Replace $z_i$ by $Z_{i0}$, $z_i z_j$ by $Z_{ij}$ and $1$ by $Z_{00}$. The pivot minors imply $Z_{ij}=Z_{i0}Z_{j0}$. Conversely these identities and symmetry imply every minor vanishes. The inverse maps are first-column extraction followed by forgetting auxiliary variables, and evaluation of the expressions followed by $z\mapsto zz^{\mathsf T}$. All identities hold over $B$. $\square$

To retain a principal open condition adjoin $gu=1$. This means that $g$ is a unit over a ring and nonzero over a field. By contrast, expressing real nonnegativity by a square can introduce two choices, changing the witness space.

**Gluing.** Equating the entries for shared parameters in two such presentations gives their fiber product over the parameter space. Both matrices can be replaced by one larger symmetric rank-one matrix sharing the pivot. All mixed entries are forced by the two first columns. Thus gluing costs no extra choices even for infinitesimal witnesses.

**Transfer.** Fix any observation values, possibly after extending the base. Coordinate rings of the corresponding fibers agree. This preserves residue fields, local rings, multiplicities, components and lengths of finite fibers. The same inverse formulas identify lifts over every nilpotent thickening. In particular the relative tangent spaces agree by taking points over $K[\epsilon]/(\epsilon^2)$ with the observation fixed.

For instance $x^2=t$ becomes
$$
 \det\begin{pmatrix}1&x\\x&t\end{pmatrix}=0.
$$
The fiber at zero has one geometric point, length two and tangent dimension one. Replacing it by its set of points loses exactly the structure that distinguishes the collision from a simple solution.

## Projective witnesses

Let $W\subseteq\mathbb P^n_B$ be defined by homogeneous polynomials $f$ of degrees at most $2d$, with $d\ge1$. Index rows and columns of $Z$ by exponent vectors of weight $d$. In projective symmetric matrix space impose the minors $I_2(Z)$ and the linear identifications
$$
 Z_{\alpha\beta}=Z_{\gamma\delta}\quad
   (\alpha+\beta=\gamma+\delta).
$$
Write $z_\rho$ for the common entry with index sum $\rho$. For every monomial multiple $x^\eta f$ of degree $2d$, impose its linearization under $x^\rho\mapsto z_\rho$.

**Theorem 2.** This projective section is isomorphic to $W$ under the degree-$2d$ Veronese embedding, over any $B$.

**Proof.** Consider a product of two coordinates $z_\rho z_\tau$. View their monomials as four packets of $d$ letters paired into two monomials. The minors and symmetry permit all three pairings. Within one pair we can repartition the letters freely by the linear identifications. To trade any letter in the first monomial with any letter in the second, pair the two packets containing them, exchange them inside that pair and restore the original pairing.

Thus products of equally many coordinates with the same total exponent are equal. Indeed exchanges fill the desired monomials successively. In particular
$$
 z_\rho^{2d}=\prod_i z_{2d e_i}^{\rho_i}.
$$
The opens $z_{2d e_i}\ne0$ therefore cover. On such an open normalize this coordinate to one and put $u_j=z_{(2d-1)e_i+e_j}$. Comparing $z_\rho z_{2d e_i}^{2d-1}$ with the product of the corresponding $2d$ coordinates gives $z_\rho=\prod_j u_j^{\rho_j}$ with $u_i=1$. Conversely these expressions satisfy all minors and identifications. The multiple $x_i^{2d-\deg f}f$ gives $f(u)=0$, implying all other multiples. These are the charts of $W$ with their usual transitions. $\square$

## Projection and limits

For projective witnesses over an affine parameter space the parameter image is closed by properness. Geometric feasibility thus agrees with membership in its Zariski closure. For affine witnesses the image may acquire extra parameters. The equation $tx=1$ has no witness at zero. Its projective closure $tX=U$ in coordinates $[X:U]$ has a witness at infinity there.

Over an algebraically closed field the closure of the parameter image equals the projection of the closure of the total witness space in the product with projective space. The projection is closed, and continuity gives the other inclusion. One must use the actual closure. For example the equations $x=0,xy=1$ are inconsistent, but their separate homogenizations $X=0,XY=U^2$ admit $[X:Y:U]=[0:1:0]$.

For Euclidean limits over the reals or complexes the image statement holds with Euclidean closure of actual points by compactness of projective space. No passage from geometric to rational feasibility follows. The section for $x^2=2$ over the rationals already distinguishes them.
