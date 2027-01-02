# A component bound after eliminating two matrix variables

Take a concise trilinear form on named spaces of dimensions $r,b,c$ over $k=\mathbb F_q$, of characteristic $p$. Put $n=r+b+c$. Let $\mathcal G$ be its ordinary stabilizer scheme of dimension $g$, and $\mathcal H$ the subgroup scheme imposing determinant one on any subset of the three maps. Write $c_G,c_H$ for their geometric component counts, including components having no rational points.

## 1. A parameter from linear algebra

Let $E$ be the pair adjoint algebra on sites two and three, and $A$ the one on sites one and two, identified with its first projection. An operator transferable to the second site has a unique partner by concision. Use opposite multiplication on the partner. Units act by an operator and the inverse of its partner. These two unit groups are kernels of the actions on the respective missing sites. They commute and have trivial intersection since an element changing just one site is trivial. The assertions hold over coefficient algebras by base change of linear equations. Put
$$
 a=\dim A,\quad e=\dim E,\quad L=A^\times E^\times,\quad
 B=\operatorname{Cent}(A),\quad D=\operatorname{Cent}(B).
$$
Centralizers are in the first matrix algebra. The product $L$ is smooth connected normal of dimension $a+e$. Its two factors can be read off from the first and third maps. Define
$$
 t=\min\{r^2-a,\;(\dim B)^2+\dim D-a\},\qquad
 v=g-a-e,\qquad M=(n+2)^{30}.
$$
One can minimize over all six orders of the sites, retaining the corresponding $a,e$. Compare the [bounded double centralizer algorithm](../TensorIsomorphismBySmallCommutants/Extensions.md). Here the parameter may grow.

**Theorem.** One has $0\le v\le t$, and
$$
 \begin{aligned}
  c_G\,p^{\sum_{j=1}^s(r_j-g)}&\le M^{t-v}\quad(s\ge1),\\
  c_H &\le n^3 M^t,\qquad
  [\mathcal G(k):L(k)]\le q^{5t}.
 \end{aligned}
$$
Here $r_j$ is the dimension of the first-coefficient space of ordinary based jets through degree $p^j-1$. In particular $p>M^t$ forces ordinary smoothness. The proof uses the [jet and length argument](../PrimeFieldsAndTensorStabilizerOrders/Dimension.md) after taking a transverse section. The generic choices below serve to prove numerical bounds. No algorithm to find generic points or list components is required.

## 2. One chart meeting all the required components

Write the slice pencil as $X$ and use coordinates $(f,U,V)$ with
$$
                         X(fx)U=V X(x).
$$
The trilinear maps are $f,U,V^{-t}$ with the corresponding ordering of the matrix slots. For attainable $f$ these equations are linear in $(U,V)$, with solution dimension $e$ since any invertible solution identifies the solution space with the ordered pencil endomorphisms. The invertible solutions form one orbit of $E^\times$. For a triple over a local algebra satisfying the equations, the same identification is valid over that algebra.

Over the algebraic closure take one point in every component of each of $\mathcal G,\mathcal H$. Choose $a$ common linear functions $\mu$ on first matrices giving an isomorphism on each of the finitely many spaces $fA$. Impose $\mu(f)=u$ for a common generic $u$. The unique solution in each $fA$ is invertible for generic $u$ since the image of its invertible open set is open dense. Realize this adjustment by right multiplication by first pair units. Next fix $e$ common linear functions $\nu$ on $(U,V)$ and impose $\nu(U,V)=w$ by the same argument on each of the new linear solution spaces. Use the second pair units, leaving $f$ fixed.

Where both linear normalizations are invertible the resulting ordinary section $Z$ times $L$ identifies with an open subset of $\mathcal G$. Solving for the two correcting units gives regular maps, and multiplication recovers the original point. On a right $L$-orbit the normalized point is independent of the starting point, by uniqueness first of $f$ and then of $(U,V)$. These formulas work over local algebras where the indicated minors are units. Thus the product description preserves scheme structure. The section has pure dimension $v$ and meets every ordinary component. For $\mathcal H$ retain the normalized points even if the adjustment left $\mathcal H$.

The first option for coordinates uses $r^2-a$ parameters by the affine restriction on $f$. For the second take a basis $B_1,\ldots,B_m$ of $B$. Conjugation by $f$ preserves $B$ since it preserves $A$. Record that action by $m^2$ entries $\alpha_{ij}$ and impose
$$
 f B_j=\left(\sum_i \alpha_{ij}B_i\right)f .
$$
This is a scheme identity by the linear kernel descriptions of $A,B$. For realizable $\alpha$ the solution space is $fD$. Record $\dim D-a$ further linear functions on $f$, chosen so that together with $\mu$ they are bijective on all the selected $fD$ at once. This is possible since $fA\subseteq fD$.

Recover $f$ by a square linear solve in its $r^2$ entries. Generic constant linear combinations of the rows give a single invertible square subsystem at all the selected normalized points. Retain every equation after substitution. Similarly recover $(U,V)$ with $b^2+c^2$ unknowns using the pencil equations and $\nu$. On the required open set the substitutions and their inverses identify the section with a locally closed scheme on $t$ coordinates. In particular $v\le t$.

The first solve uses affine linear data, giving a common denominator and numerators of degree at most $n^2+1$. After clearing this denominator the second solve has entries of degree at most $n^2+2$, giving denominator and numerators of degree at most $n^2(n^2+2)$. The original equations and linear constraints after substitution have degrees below $(n+2)^8$. The determinant equation below also has degree below $M$. Open conditions require no additional variables.

## 3. Local lengths

At each normalized point the section first-coefficient ranks are $r_j-a-e$ by translation and the product with $L$. Choose a tangent basis adapted to the nested ordinary jet images through level $s$, including a basis of the common orbit tangent from $L$. For each remaining vector last present at level $i$ take a jet through $p^i-1$. Multiply these jets in independent variables, translate to the point and normalize again. The resulting first coefficients are independent since normalization has kernel the orbit tangent. Thus the local ring of the section surjects onto
$$
              \bar k[z_h:h]/(z_h^{p^{i_h}}:h)
$$
of length $p^{\sum_j(r_j-a-e)}$. Surjectivity on cotangents suffices by filtration by powers of the nilpotent maximal ideal.

Cut by $v$ generic affine hyperplanes. Each represented component has a nonempty finite cut in the open chart by generic linear projection and avoidance of the lower-dimensional boundary. At a cut point each hyperplane costs a factor of at most $p^s$ in length, since its image in the local quotient is nilpotent of that exponent. Thus each ordinary component contributes at least $p^{\sum_j(r_j-g)}$. The total length is at most $M^{t-v}$. Indeed inside the affine cut take $t-v$ generic combinations of the equations, cutting properly on the open set, and use hypersurface Bézout. Isolated complete intersections count with their local lengths, which can only decrease on imposing the remaining equations. For a characteristic-independent justification start with the open affine cut, which is smooth. At each step choose the combination to avoid every remaining component. The open intersection stays a pure complete intersection and is Cohen–Macaulay, so the next equation is a nonzerodivisor there. Take the scheme-theoretic projective closure at each step. It has no associated points supported in the boundary by saturation. Multiplication by the homogenized equation is therefore injective on this closure with the appropriate twist. The Hilbert polynomial difference multiplies degree by the degree of that equation, and restricting back to the open set and taking closure can only decrease that degree. At dimension zero the degree equals length. This proves the first bound. Every ordinary tangent lifts through $p-1$ by truncated exponentials in the three factors. Below degree $p$ their tensor product acts by the exponential of the differential, which fixes the tensor because the differential annihilates it. Thus $r_1$ is the tangent dimension. Equality with $g$ gives smoothness over the perfect field.

## 4. Imposing determinants

Write $\chi$ for the required list of determinant characters. The image of $L$ on the full triple contains the two-dimensional torus
$$
        (s^r,(t/s)^b,t^{-c})
$$
up to ordering the second and third slots and their dimensions. These are the scalar changes with scalar product one. On any proper sublist the image is full. On the full list it is full or exactly that torus since $L$ is connected. In the latter case its equation is the single primitive relation with exponents $(l/r,l/b,l/c)$ for $l=\operatorname{lcm}(r,b,c)$. Thus points $z$ of the section admitting a correction to $\mathcal H$ are cut out by no extra equation or one equation $\chi(z)\in\chi(L)$ of degree below $M$ after clearing denominators. This discussion uses geometric points.

The kernel of $\chi$ on $L$ has at most $n^3$ geometric components. Indeed pass in each algebra to the product of full matrix factors modulo the radical. Radical units are connected unipotent and the kernels of the individual factor determinants are products of connected special linear groups. On the remaining torus the weights of each site determinant are the signed multiplicities of the simple modules on that site. This follows by using a composition series for the action of each pair, inverting the appropriate determinant on the opposite site. Each row has sum of absolute values at most the site dimension **per incident factor algebra**. For the bound on minors it suffices that for any one column each entry in row $i$ has modulus at most $n_i$, the corresponding dimension. A minor of size three is at most $6rbc\le n^3$, and the same bound covers smaller minors. Smith normal form gives the component bound since the prime-to-characteristic part of the gcd of maximal nonzero minors bounds the number of geometric components.

The admissible locus of the section has at most $M^t$ irreducible components by successive hypersurface Bézout on the open set. For this application take generic combinations successively, retaining components already contained in the locus and cutting all others, for at most $t$ steps. Over any irreducible piece the corrected points $(z,l')$ with $\chi(l')=\chi(z)^{-1}$ have at most $n^3$ irreducible components. Indeed this projection is a base change of the group quotient $L\to\chi(L)$, faithfully flat and open, so every component dominates the base. Over the geometric generic point the fiber is a translate of the kernel. This reasoning permits inseparable power maps. The chart contains a corrected point from every component of $\mathcal H$ by construction, proving the second bound.

## 5. Counting over the ground field

Here is an elementary estimate preventing a loss from a large number of field factors. If $A\subseteq D$ are unital finite $k$-algebras and $l=\dim D-\dim A$, then
$$
                      [D^\times:A^\times]\le q^{5l}.
$$
Pass to $D/\operatorname{rad}D$ and take the image of $A$. The lost kernel contributes $q^{l-l'}$ where $l'$ is the new codimension, since the kernel is the group of elements one plus a nilpotent ideal. In the semisimple ambient algebra take the module consisting of one natural module for each matrix factor **after extension to the algebraic closure**. In a factor of size $m$ list the dimensions $d_1,\ldots,d_j$ of the composition factors under the smaller algebra. Call the block split in this argument if $j>1$. Its missing strictly lower blocks cost at least $\sum_{h<i}d_hd_i\ge j-1$ dimensions in the codimension, and these costs add over ambient factors. Thus at most $2l'$ composition factors, counted with multiplicity, occur in split blocks.

Every geometric simple type of the smaller algebra occurs somewhere because this module is faithful, as one sees by applying a primitive idempotent for that type. The projections to unsplit blocks are surjective by irreducibility over the algebraic closure. An orbit of such blocks under field Frobenius consists of blocks of equal dimension $m$ and length $d$, and their simple types form an orbit of length $d'$ dividing $d$. Distinct rational simple types with an unsplit occurrence can be matched to distinct such orbits. If $d'<d$, the repetition of equal diagonal actions costs at least $(d-d')m^2$ in codimension, in addition to the lower blocks already counted. This follows by taking the diagonal actions on all composition factors, whose simultaneous image has dimension the sum of the squared dimensions of the distinct simple types. Therefore at most another $l'$ matched types have shorter orbit.

In the unit proportion formula a rational factor $M_m(\mathbb F_{q^d})$ contributes $\prod_{i=1}^m(1-q^{-di})$, between $1/4$ and one. For the lower bound separate $i=1,2$ and use $\prod_{i\ge3}(1-2^{-i})\ge1-\sum_{i\ge3}2^{-i}$. The radical has no effect. Matched factors with equal orbit lengths cancel. To see the exponent $5l'$ precisely, let $l_1$ be the lower-block cost and $l_2$ the repeated-diagonal cost, so $l_1+l_2\le l'$. At most $2l_1+l_2\le2l'$ denominator factors remain. The index is at most $q^{l'}4^{2l'}\le q^{5l'}$, as required.

For the ordinary projected group there are at most $q^{(\dim B)^2}$ possible actions on $B$, and within each fiber the first matrices lie in one translate of $D^\times$. Alternatively use all first matrices, replacing $D$ by the full matrix algebra in the estimate. Since every attainable first matrix has $|E^\times(k)|$ lifts, division by $|L(k)|$ proves the final bound.
