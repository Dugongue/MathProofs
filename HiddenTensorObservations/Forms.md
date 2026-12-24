# One form, with no distinguished splitting

**Theorem 5.** In [Theorems 2 and 3](Observations.md) the observed object may be a single ordinary homogeneous cubic, or a single alternating three-form, under the full general linear group of its variables. This holds in every characteristic. Observation means restriction to the common variable space together with the indicated coefficient directions. No splitting, labels or distinguished subspace are supplied to the equivalence group. The same conclusions hold in every fixed degree $`d\ge3`$, with $`d-3`$ more common variables. In the single fully observed case all these transfers preserve the pointed orbit closure germs up to smooth factors.

### Recover the variables

Write $`M`$ for the space of the doubled system in [Theorem 4](Congruence.md), $`R`$ for the observed coefficient space and $`a=\dim R`$. For the cubic use
```math
 f(v,z)=q_z(v)\quad(v\in M,\ z\in R).
```
For the exterior form use $`\Omega(z,v,w)=B(z)(v,w)`$ for the alternating double, extending by alternation and setting all other grades to zero. In the cubic case $`B`$ denotes the polar. Choose all marker sizes greater than the full coefficient dimension. Their restrictions span $`R^*`$, so $`\operatorname{rank}B(z)>a`$ for every nonzero $`z`$.

In both cases $`M`$ is the unique subspace $`L`$ of dimension $`\dim M`$ on which every second contraction vanishes, meaning $`\Omega(L,L,-)=0`$ or $`\partial_u\partial_v f=0`$ for $`u,v\in L`$ using directional derivatives of polynomials. Indeed if some vector in $`L`$ projects to $`z\ne0`$, then $`L\cap M`$ of codimension at most $`a`$ in $`M`$ lies in the radical of $`B(z)`$, impossible. A vertical tangent of this incidence is the graph of $`\epsilon H`$ for $`H:M\to R`$. Pairing a vector $`u`$ with a vector in $`\ker H`$ shows $`\ker H\subseteq\operatorname{rad} B(Hu)`$, again impossible unless $`H=0`$.

Take the reduced closure of the graph of this subspace on the actual orbit, inside the product with the Grassmannian. As in the marker argument the proper projection has a singleton reduced fiber at every corresponding model point and is an isomorphism locally there. This works on finite unions as well. Straighten the recovered subspace by a Grassmann chart. The form vanishes on it, by density, including for cubics in small characteristic. Its part linear in the complementary variables is intrinsic and recovers the system up to congruence and coefficient mixing. In particular one uses the full quadratic coefficient of the cubic, even in characteristic two.

This regular recovery gives the ideal inclusion from the observed system and the converse follows by lifting the system transformations block diagonally. It proves orbit and ideal reflection as in Theorem 4. The formulas are linear in the original entries and retain them as coefficients.

### The complementary terms for a fully observed block

It remains to check smooth factors. Once $`M`$ is straight, changes of complement are translations $`v\mapsto v+Hz`$ with $`H:R\to M`$. They produce the grade with two coefficient variables by a linear map $`\delta_B(H)`$. Its kernel for exterior forms is
```math
 B_i(H_j,-)=B_j(H_i,-)
```
and for cubics is
```math
 B_i(H_j,-)+B_j(H_i,-)=0\quad(i\ne j),\qquad B_i(H_i,-)=0,
```
where $`H_j=H(e_j)`$ and $`B_i=B(e_i)`$. These equations follow by expanding the forms. A marker with coefficient $`\ell`$ contributes kernel maps proportional to $`\ell`$ for the exterior form and zero for the cubic, by nonsingularity. A translation in this exterior kernel contributes no pure coefficient term since all its values in that marker are proportional.

For the core write $`H_j=(a_j,w_j)\in V^*\oplus W`$. Comparing distinct indices forces all $`a_j=0`$ because the joint evaluation at each pair is onto. Then $`b_{ij}=D_iw_j\in V`$ is a symmetric array in the exterior case, an alternating array with zero diagonal for the cubic. The remaining constraints are
```math
 \sum_i N_i^* b_{ij}=0\qquad(1\le j\le h).
```
These $`h\dim U`$ scalar equations are independent. A dual relation with vectors $`u_j\in U`$ in the symmetric case gives $`N_j u_j=0`$ from the diagonal. In the alternating case it gives $`N_i u_j=N_j u_i`$ for every pair. Pairs $`(1,j)`$ for $`j\ge3`$ and $`(2,3)`$ have disjoint images, forcing all $`u_j=0`$. Thus the rank of $`\delta_B`$ is constant at all the models, including the reference, and on its full system orbit by equivariance. The translations in its kernel fix the entire form since their core images lie in $`W`$ and the marker contributions vanish as above.

In a maximal minor chart of $`\delta_B`$ at a model point in the system closure, larger minors vanish by density. Choose a regular right inverse on the image bundle. On the orbit the pure coefficient term is a polynomial in the chosen lift of the second grade and the system coefficients. It is independent of the lift since kernel translations fix the form and translations add. Hence in this chart the orbit is a graph over the image bundle on the system orbit. The reduced closure is the same graph over the image bundle on the system closure by density. With the Grassmann chart this proves the smooth comparison.

### Higher degree

Write $`r=d-3>0`$ and add variables $`t_1,\ldots,t_r`$. For the alternating case take the exterior product with $`dt_1\wedge\cdots\wedge dt_r`$. The linear forms whose wedge with the result vanishes are exactly the span of these $`r`$ covectors. Indeed $`\Omega`$ has no linear factor. If it vanished on the hyperplane of a nonzero covector, choose a nonzero $`z`$ in its intersection with $`R`$ and two arguments in its intersection with $`M`$. The alternating form $`B(z)`$ would vanish on a subspace of codimension at most one, implying rank at most two. The same argument works for $`a=2`$. The recovered span varies regularly on a constant-rank chart. Straightening it leaves precisely the original exterior problem on its annihilator, with a free Grassmannian factor. Scalars are absorbed by changes of variables on points over $`k`$.

For ordinary forms take $`g f`$ with $`g=\prod t_i`$. The cubic $`f`$ is irreducible. A linear factor depending only on $`z`$ would force $`q_z=0`$ on a hyperplane. A factor with a nonzero $`M`$-part forces the quadratic cofactor to vanish at $`z=0`$ and then every $`q_z`$ is divisible by the same linear form on $`M`$, giving polar rank at most two.

Record the projective degree-$`r`$ product of linear factors on the orbit. Divisibility and being such a product are closed projective incidences. At each model it is unique by irreducibility. A vertical tangent satisfies $`\dot g f+g\dot f=0`$ after local normalization, whence $`g\mid\dot g`$ by coprimality. Here division by a chosen nonzero $`g`$ is regular on coefficient minor charts since multiplication is injective. The proper projection argument again gives regular recovery. The span of the factors is the annihilator of the kernel of the directional derivative map of $`g`$, by independence of its squarefree partial products, in any characteristic. On the corresponding rank chart straighten this span, normalize $`g`$ projectively and divide. Restriction of the quotient to the annihilator recovers the original cubic up to scalar, which is immaterial. This proves orbit and ideal reflection by recovery and lifting.

For the germ assertion the fully observed cubic has injective directional derivative map. Its derivative along $`(v,z)`$ has pure $`M`$-part $`q_z`$ and mixed part $`B(-)(v,-)`$, and the full system has zero common radical. After straightening, the quotient on the orbit has the form $`f_0(u+Ht)`$ with $`f_0`$ in the cubic orbit. Its linear-in-$`t`$ terms recover $`H`$ regularly on the injective derivative chart. Higher terms form a graph there, persisting by density. The projective product of independent factors varies in a smooth orbit, open in its closure, and the span varies on a Grassmann chart. Together with the translation parameters these give only smooth factors. This completes the degree extension.
