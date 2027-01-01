# Generic termination of deflation by one tangent vector

We use the recursive system of [Li, Zhang and Ke, equations (3.5) and (3.15)](https://arxiv.org/pdf/2310.11686#page=5). We prove the dense-open and pointwise statements of their [Deflation Conjecture 1](https://arxiv.org/pdf/2310.11686#page=8) for generic choices. We also give a uniform, very large bound for the stabilization index in [Question 6.1](https://arxiv.org/pdf/2310.11686#page=16) and prove the orbit invariance asked for in Question 6.2. [A separate construction](LongDeflation.md) disproves the proposed constant three for unrestricted lengths. For the related theory of strong deflation see [Hauenstein and Wampler, Isosingular Sets and Deflation](https://academicweb.nd.edu/~cwample1/Preprints/hwIsosingular.pdf). Here each step uses a single normalized tangent vector, even when the kernel has large dimension.

## Definitions and result

Work over $\mathbb C$. At a zero $a$ of a polynomial system $F$ in $N$ variables put $e=\dim\ker JF(a)$. Choose a matrix $R$ with $e$ rows such that $R$ restricts to an isomorphism on this kernel, and a column $b$ of length $e$. Replace $F(x)$ by

$$
\left(F(x),\ JF(x)v,\ Rv-b\right)
\tag{1}
$$

at its unique lift $(a,v_0)$. Reapply this operation to the **entire** new system in all its variables. Denote the successive nullities of the full Jacobians by $e_0,e_1,\ldots$. Let $i_0$ be the first index from which the sequence is constant. The choices at each step are generic, meaning outside a proper algebraic subset of the parameter space for that step. We justify below that one finite sequence of generic nullities is well defined.

**Theorem.**

1. For every $a$ the generic process reaches a smooth scheme germ in finitely many steps. The final nullity is the dimension of that germ and is at most $\dim_a V(F)$.
2. For each irreducible component $C$ of the reduced zero set, there is a nonempty Zariski open $U\subseteq C$ on which the entire generic sequence is constant, with final value $\dim C$. One can also fix common generic parameters for the component and take a suitable dense open of points. This includes the case of generically nonreduced components.
3. Suppose the degrees are at most $D\ge 2$. Put $B_0=0$ and
   $$
   B_{j+1}=B_j+D^{\,N2^{B_j}+1}.
   $$
   Then $i_0\le B_{e_0}$. For the Brent system of length $r$ in format $(m,n,p)$ one may take $D=3$ and $N=r(mn+np+pm)$.
4. The sequence is invariant under invertible linear changes of variables and invertible linear recombinations of equations. In particular, two solutions of the same Brent system with different generic sequences are in different de Groote orbits.

The open set in part 2 may need to be smaller than the locus of smooth points of the reduced component with constant initial nullity. The distinction is illustrated below.

## Local elimination

Center coordinates at $a$. Choose $N-e$ components $h$ of $F$ having independent linear parts. By choice of $R$ the map

$$
x\longmapsto (u,t)=(h(x),Rx)
$$

has invertible derivative. In local analytic coordinates write its inverse as $x=\phi(u,t)$. The same argument works with formal power series. If $g$ denotes the remaining equations, put $f(t)=g(\phi(0,t))$. Then the original germ has local equations $f(t)=0$ in $e$ variables with **no linear terms**, since all differentials of $F$ lie in the span of those of $h$ at the point.

In the enlarged space change the vector coordinates to $(Dh(x)v,Rv)$. This is invertible near the point since the matrix at $a$ is invertible. System (1) prescribes these coordinates to be $(0,b)$ and imposes $u=0$. Substitution in $Dg(x)v$ gives precisely $D_t f(t)b$ by the chain rule. Hence in $t$ the lifted germ is cut out by

$$
f(t)=0,\qquad D_t f(t)b=0.
\tag{2}
$$

All these eliminations are isomorphisms of germs with their defining ideals, preserving nilpotents. The projection to the old germ is the closed inclusion given by (2). Thus local dimension and embedding dimension, the latter equal to the full Jacobian nullity, cannot increase.

If $f$ vanishes identically then the germ is smooth, (2) does nothing to it, and every further admissible lift remains smooth with the same nullity. Otherwise let $\nu\ge2$ be the least order of a nonzero component of $f$. This order is independent of the particular reduction to $e$ variables. Indeed, in a presentation with no linear terms it is the first degree in which the associated graded ring of the local ring has fewer linearly independent elements than a polynomial ring in $e$ variables. Up to degree $\nu-1$ no initial relation occurs, and in degree $\nu$ at least one does.

A nonzero homogeneous leading term of degree $\nu$ has nonzero directional derivative for generic $b$ in characteristic zero. Accordingly (2) has least order $\nu-1$. If $\nu=2$ the nullity now drops strictly. If $\nu>2$ the nullity is unchanged and the intrinsic least order decreases by one. Thus from every nonsmooth germ the next strict drop takes exactly $\nu-1$ generic steps. There are at most $e_0$ drops. Nullity zero is automatically smooth, by elimination in zero free variables. This proves finite termination, and the closed inclusions prove the pointwise upper bound on the final nullity by the original local dimension.

## A bound independent of the point

For any current system in $M$ variables of degrees at most $D$ and nullity $e$, a finite least order satisfies

$$
\nu\le D^{M-e+1}.
\tag{3}
$$

To see this, choose an equation $g_j$ whose restriction to $h=0$ has order $\nu$. Cut the free $t$-space by $e-1$ linear equations through zero to a line on which the leading form does not vanish identically. The line equations are linear also in $x$ because $t=Rx$. Now the $M-e$ equations $h$, these $e-1$ linear equations and $g_j$ have an isolated zero of multiplicity exactly $\nu$. In fact their completed local quotient is a one-variable power series ring modulo a series of order $\nu$. The isolated-intersection bound of Bézout gives (3). Equivalently one may perturb the $M$ polynomial equations generically, count the $\nu$ nearby simple zeros by conservation of local intersection number, and bound the total by the product of the degrees.

Each step doubles the variable count and keeps the degree bound $D$, since Jacobian entries of degree at most $D-1$ are multiplied by new variables. After $t$ steps the next drop, if needed, is therefore at most $D^{N2^t+1}$ steps away. Induction on the number of drops proves part 3. This bound is only for termination and is far too large to suggest sharpness.

## Generic choices and common opens

For a fixed point one may first run the argument with independent indeterminates for the normalizations, using successive field extensions. All local arguments above hold with formal power series over these characteristic-zero fields. Each lifted point has rational coordinates in the parameters by solving the full-column-rank system in (1). At each stage the generic rank is fixed by a nonvanishing minor and vanishing of all larger minors. Only finitely many steps through the uniform bound are needed.

Here is a precise way to specialize this reasoning. Through that bound, keep nonzero the finitely many denominators and chosen nonzero minors for each stage. The larger minors vanish identically as rational functions. For each step starting at a nonsmooth germ, the finite least order and the nonvanishing of its chosen directional derivative are also conditions on finitely many Taylor coefficients, rational in the point and parameters. These coefficients are obtained by formal inversion of a map with invertible linear part, solving by the same linear part in each successive degree. At the terminal germ all Taylor coefficients of the remaining $f$ vanish identically in the function field. This imposes no infinite list of open restrictions. Their denominators are products of powers of the fixed coordinate denominators and the determinant of the linear part, so on that open set every zero coefficient specializes to zero. This proves constancy and termination for a nonempty open of finite parameter tuples. All subsequent admissible lifts leave the sequence constant.

Now start at the generic point of $C$, taking the point coordinates in $\mathbb C(C)$ and adjoining the normalizations as indeterminates. The same reasoning gives a nonempty open subset of the product of $C$ with the finite parameter space on which the whole sequence agrees. One may take the points in the smooth locus of the reduced component and away from all other components. After shrinking to a principal open in an affine chart, its defining nonzero polynomial in the parameters remains nonzero for all points in a dense open of $C$, by keeping one nonzero coefficient nonvanishing. This gives the pointwise generic assertion. Conversely, one can fix generic parameters and obtain a dense open of $C$ by the same argument with the roles reversed.

For such fixed parameters the lifted points are a graph of regular functions on a dense open of $C$, projecting isomorphically back there. This graph lies in the final system, so its local dimension $\dim C$ is a lower bound on the terminal dimension. The closed-inclusion argument gives the opposite inequality at points away from other components. Hence the final value is precisely $\dim C$, proving part 2.

This argument also yields a finite partition of the reduced zero set into smooth locally closed pieces with constant generic sequence on each piece. Indeed the function-field argument for constancy applies to every irreducible closed subvariety, without requiring it to be a component. Take dense smooth opens away from the intersections of the current components, and repeat on the closed remainder by Noetherian induction. The graph argument shows that the dimension of each piece is at most its final nullity. In particular the locus with final nullity at most $s$ is constructible of dimension at most $s$.

The shrinking in the component assertion matters. Take $F(y,z)=(y^3,y^2z)$. The reduced zero set is the smooth line $y=0$, and the initial Jacobian is zero everywhere on it. At $z\ne0$ the least order is two and the first generic lift cuts out the reduced line locally. At the origin the least order is three and the first lift leaves nullity two. More precisely, with first generic direction $(a,b)$, the new ideal at zero is $(y^2,yz)$ because $a\ne0$. A second generic derivative gives both linear constraints, so the sequence there is $(2,2,0)$ through stabilization, versus $(2,1)$ on the dense open. Thus constant initial nullity on the smooth reduced locus alone does not ensure a common regular sequence of nullities on that whole locus.

## Orbit invariance

Suppose $\widetilde F(Lx)=QF(x)$ with $L,Q$ invertible linear maps. Transport the normalization to $(RL^{-1},b)$ and $v$ to $Lv$. Then

$$
J\widetilde F(Lx)Lv=QJF(x)v.
$$

The lifted systems satisfy the same relation with maps $\operatorname{diag}(L,L)$ and $\operatorname{diag}(Q,Q,I_e)$. The parameter change is invertible and preserves genericity. Iterating proves equality of the full generic sequences. Arbitrary exceptional parameter choices at separate points are outside this assertion.

The Brent equations are the coordinates of the map

$$
F((A_i,B_i,C_i)_i)=\sum_i A_i\otimes B_i\otimes C_i-M
$$

for the matrix multiplication tensor $M$. A sandwich transformation acts linearly on the factors and by the corresponding tensor product on the target, fixing $M$. Permuting the terms or scaling their three factors by nonzero scalars with product one leaves $F$ unchanged. Compatible permutations of the three slots and transpositions preserving $M$ also induce invertible linear maps on both sides. Thus all these equivalences satisfy the hypothesis. This proves the assertion of [Li, Zhang and Ke, Question 6.2](https://arxiv.org/pdf/2310.11686#page=16). Already the first derivative gives the affirmative answer to the Jacobian rank question in [Li, Bao and Zhang, preprint Question 3.24](https://arxiv.org/pdf/2303.09754#page=15), with no need to assume the Brent ideal radical.

## Why the full Jacobian matters

The nullity in the recursion is the nullity in all current variables. The shortcut involving only the first columns in [equation (3.17)](https://arxiv.org/pdf/2310.11686#page=6) need not agree with it. Take

$$
F(x,y,z)=(x+y^2,z^2)
$$

at the origin. The initial nullity is two on a smooth reduced curve. A generic first tangent vector is $(0,a,b)$ with $ab\ne0$. The first three columns of the lifted Jacobian have rank three, from the rows for $x+y^2$, $v_x+2yv_y$ and $2zv_z$. But the full nullity is one. Indeed the tangent constraints are $\delta x=\delta z=0$, $\delta v_x=-2a\,\delta y$ and $R\delta v=0$. For each $\delta y$ the remaining two vector coordinates are uniquely determined by invertibility of $R$ on the original tangent space. Full column rank of the new-variable block alone does not allow adding the ranks of the two column blocks.
