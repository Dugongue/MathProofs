# Arbitrarily long deflation sequences for two by two matrix multiplication

**Theorem.** For every $r\ge 30$ the complex Brent system for $2\times 2$ matrix multiplication has a length-$r$ solution with generic full-Jacobian deflation sequence

$$
e_j=12r-63-\min\{j,2r-12\}.
$$

In particular $i_0=2r-12$. All factor matrices can be taken invertible and the simple tensors pairwise nonproportional. This disproves the proposed three-step bound in [Li, Zhang and Ke, Question 6.1](https://arxiv.org/pdf/2310.11686#page=16), using their [Definition 3.4](https://arxiv.org/pdf/2310.11686#page=7). These decompositions are redundant. The minimum-length case remains separate.

## Deflation of a hypersurface with a smooth critical locus

Use the [local elimination argument](AlgebraDeflation.md) for the recursion adjoining one normalized tangent vector at each step. Suppose that after eliminating equations with independent differentials a germ in $e$ free coordinates is defined by a single function $f$ with zero linear part. Suppose its Hessian has rank $h$ at the point and there is a smooth submanifold $S$ of dimension $e-h$ through the point on which both $f$ and $df$ vanish.

Then the generic sequence is $e-\min(j,h)$. Indeed, in the free coordinates associated to the new normalization the lifted equations are $f=0$ and $df(b)=0$ for a generic constant direction $b$. This holds for any generators of the residual ideal $(f)$ by the product rule in both directions. The hypotheses persist under coordinate changes because the gradient vanishes along $S$. For $h>0$ choose $b$ with $H(b,b)\ne0$, where $H$ is the Hessian. The second equation defines a smooth hypersurface containing $S$ with tangent hyperplane $H(b,-)=0$. The restricted function has Hessian of rank $h-1$, since the hyperplane splits off the nondegenerate line through $b$. Its differential still vanishes along $S$. The resulting presentation in $e-1$ coordinates has the same hypotheses. At rank zero $S$ fills the ambient germ, so the remaining equation vanishes identically. This proves the sequence by induction.

## Decompositions with one marked entry per term

Use the same matrix space $V$ in each slot. Put $P=E_{12}$, let $p(X)=X_{12}$, and put $U=\ker p$. Use the cyclic convention

$$
M=\sum_{a,b,c=1}^2 E_{ab}\otimes E_{bc}\otimes E_{ca}.
$$

Call a slot marked in a coordinate tensor if its matrix unit is $P$. There are no entries of $M$ with two or three marks, since two consecutive edges of the cyclic index triple cannot both be $12$.

Partition $r$ terms into three groups of sizes at least ten. The first group has the form

$$
(P+a_i)\otimes b_i\otimes c_i,\qquad a_i,b_i,c_i\in U.
$$

The other two groups are cyclic rotations of this description. Require the pairs $b_i\otimes c_i$ in each group to span $U\otimes U$ and sum to the corresponding one-mark slice of $M$.

For a group of size $s$, choose $s$ decomposable pairs so that any nine form a basis. Each such condition is a nonempty open condition on the irreducible parameter space of lists of pairs, since a tensor product basis is available. We can also require each $b_i,c_i$ invertible and their respective projective classes pairwise distinct, by the same open-set argument. In the affine space of coefficients expressing the required slice, each coefficient can vary freely since the remaining pairs still span. Choose all coefficients nonzero and absorb them into the $b_i$.

The unmarked part of $M$ can now be obtained by choosing the $a_i$, since the linear map from them to $U^{\otimes 3}$ is surjective even from any single group. In its solution space any one $a_i$ is freely variable, by compensating with a different group. Therefore all $P+a_i$ can simultaneously be made invertible. Within each group the pair choices preclude proportional terms, and across groups the marked slots distinguish them.

## The tangent space and the remaining Hessian

Work in the full $12r$ factor coordinates. Near our point write the terms in first-group order as

$$
(d_i P+a_i)\otimes(b_i+x_i P)\otimes(c_i+y_i P)
$$

and rotate for the other groups. At the point $d_i=1$ and $x_i=y_i=0$. Let $z$ denote all $2r$ coordinates $(x_i,y_i)$. Keep the scalars $d_i$ as variables.

In the map from factors to their tensor sum, the 54 entries with at most one mark have surjective differential even with $z=0$. Varying the $d_i$ spans the three one-mark slices independently, and varying the $a_i$ spans the unmarked part. The nine entries with two marks have differential $Lz$ depending only on the variations in $z$. A first-group term contributes $x_i c_i$ in the slice with marks in slots one and two, and $y_i b_i$ in the slice with marks in slots one and three. Use the cyclic formulas for the other groups. Thus $L$ is onto since the vectors in each list span $U$ and each variable contributes to just one slice.

Consequently the first 63 equations define a smooth ambient germ $Y$ of dimension $e=12r-63$. Its tangent space projects onto $\ker L$ in the $z$ coordinates, since the lower-mark equations can always be corrected with $z$ fixed. The last equation on $Y$ is $f=0$ where $f$ is the restriction of $\sum_i d_i x_i y_i$. Its differential vanishes at the point. Its Hessian on $Y$ is the pullback from $\ker L$ of the restriction of the invertible symmetric matrix $H$ interchanging $x_i$ and $y_i$ in every pair.

To find that restriction, let $u,v,w$ be covectors on the three copies of $U$, extended by zero on $P$. Pair them with the two-mark slices according to the position of the unmarked slot. The first group contributes $2\sum_i v(b_i)w(c_i)$ to the quadratic form of $LH^{-1}L^{\mathsf T}$ on $(u,v,w)$. Together with its cyclic rotations, this is twice the degree-two part of

$$
((p+u)\otimes(p+v)\otimes(p+w))(M)
=\operatorname{tr}((P+u)(P+v)(P+w)),
$$

where covectors are identified with matrices by entrywise pairing. Indeed the quadratic terms use exactly the prescribed one-mark slices. That degree-two part is

$$
u_{21}(v_{11}+w_{22})+
v_{21}(w_{11}+u_{22})+
w_{21}(u_{11}+v_{22}).
$$

The six linear forms in these three products are independent, giving rank six. The radical of the restriction of $H$ to $\ker L$ is the image under the injection $H^{-1}L^{\mathsf T}$ of $\ker(LH^{-1}L^{\mathsf T})$, hence has dimension three. Thus the Hessian rank of $f$ is

$$
h=(2r-9)-3=2r-12.
$$

## Realizing the whole radical

Inside $Y$, imposing $z=0$ gives a smooth submanifold $S_0$ of dimension $12r-2r-54$. Indeed the two-mark equations vanish identically there and the other 54 have independent differentials there after shrinking. The function $f$ and its differential vanish on $S_0$.

Apply the sandwich action

$$
(A,B,C)\longmapsto (G_1 A G_2^{-1}, G_2 B G_3^{-1}, G_3 C G_1^{-1})
$$

simultaneously to all terms. This action preserves $M$ and preserves the rank of the full differential of the tensor sum by equivariance. Hence the translates of $S_0$ near our point are still in $Y$ with $f=df=0$. Indeed the total rank there is 63 and the first 63 equations remain independent.

Take $G_j=I+t_j E_{12}$. The three parameters supply three independent tangent directions modulo $T S_0$. For an unmarked matrix $X$ in slot $j$, the first variation of its marked entry under the action is

$$
t_j X_{22}-t_{j+1} X_{11}
$$

with cyclic subscripts. If the variation in $z$ vanishes, these functionals vanish on spanning lists of $U$ in every slot. Thus all $t_j$ vanish. The map from $S_0$ times these three parameters is therefore locally an immersion, giving a smooth submanifold $S$ of dimension

$$
12r-2r-54+3=e-h.
$$

The hypersurface argument now gives exactly the asserted sequence. In fact $Y$ has dimension $e$ and its nonzero single equation cuts the local dimension to $e-1$, whereas the terminal nullity is $e-h$. Thus even the difference between local dimension and terminal nullity is unbounded.
