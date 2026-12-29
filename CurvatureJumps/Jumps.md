# Which rank jumps can occur in p-curvature?

The hypothesis in [ProofAtlas 61](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) concerns vanishing in almost all reductions. Here we determine the freedom at **one** prime for nilpotent p-curvature. The tests include every subspace of directions and every power at once. They detect scheme structure, including different Frobenius multiplicities in position and direction variables.

Let $k$ be a perfect field of characteristic $p>0$, $Z=k^d$, $S=\mathbf A^d_k$ with coordinates $x_i$, and $G_r=\operatorname{Gr}(r,Z)$. Fix $q=p^e$ with $e\ge1$. On a trivial bundle over $S$ consider flat polynomial connections
$$
\nabla_i=\partial_{x_i}+A_i(x),\qquad
B_i=\nabla_i^p,\qquad B_i^q=0.
$$

Write $\Psi(v)=\sum_i v_i^p B_i$. Given a frame $v_1,\ldots,v_r$ of a moving plane $H\in G_r$, form the list of products
$$
P_\alpha=\prod_{a=1}^r\Psi(v_a)^{\alpha_a},
\qquad 0\le\alpha_a<q,\quad\sum_a\alpha_a=j .
$$
Test the following two matrices on $S\times G_r$.
$$
R_{r,j}=\begin{bmatrix}P_{\alpha_1}&\cdots&P_{\alpha_h}\end{bmatrix},\qquad
C_{r,j}=\begin{bmatrix}P_{\alpha_1}\\ \vdots\\P_{\alpha_h}\end{bmatrix}.
$$
The image of $R$ is the radical power and the kernel of $C$ is the corresponding socle for the truncated polynomial action along the plane. A frame change mixes the list invertibly because $q$ is a power of $p$. Define the jump scheme by the ideal of minors of the **generic rank** of the matrix on this product. Use the unit ideal at generic rank zero.

Define $F_c:S\times G_r\to S\times G_r$ over $k$ by raising the $x_i$ to the power $p$ and Grassmannian graph coordinates to the power $p^{1+c}$. The charts and transition functions are defined over the prime field. Set
$$
c(r,j)=\begin{cases}v_p(j)&r=1,\\0&r>1.\end{cases}
$$

**Theorem.** As the finite bundle rank varies, the complete lists of jump schemes of $R_{r,j}$ and $C_{r,j}$, for $1\le r\le d$ and $1\le j\le r(q-1)$, are precisely
$$
F_{c(r,j)}^{-1}(X_{r,j}),\qquad F_{c(r,j)}^{-1}(Y_{r,j}),
$$
where $X_{r,j},Y_{r,j}$ are arbitrary proper closed subschemes of $S\times G_r$, including empty schemes, subject only to
$$
X_{r,j}=Y_{r,j}\quad\text{if }r=1\text{ or }j=r(q-1).
$$
All inverse images are schematic. Each list has a simultaneous realization with exactly one unit of rank loss at every geometric jump point of each test. Even the matrices $A_i$ can be chosen strictly triangular in a single constant basis.

For example, at $q=p^2$, a single direction at power $p$ can have a jump hypersurface with local equation $x_1^p-u^{p^2}=0$ in a direction chart with coordinate $u$. Take the pullback of the closure of the graph $x_1=u$. The equation $x_1^p-u^p=0$ on this chart is impossible since its coefficient at $x_1^0$ does not descend to $k[u^{p^2}]$ and the ideal is principal and monic in $x_1$. More directly, contraction to $k[x_1^p,u^{p^2}]$ gives the ideal of $x_1^{p^2}-u^{p^2}$. At power $p$ on planes of dimension at least two the extra directional divisibility disappears.

## 1. The necessary multiplicities

The prime iterate Leibniz formula makes $B_i$ linear over functions since $\partial_{x_i}^p=0$. Flatness implies $[\nabla_i,B_\ell]=0$ and all $B_i$ commute. For constant directions the binomial formula gives $\Psi(v)=\nabla_v^p$. These are the same prime iterate and commutation facts as [iterate_prime](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/PCurvature/ZeroEstimate/SpectralCurve/Curvature.lean) and [nablaMatrix_comm](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/PCurvature/GrothendieckKatz/Independence/PLinear.lean). On graph charts the $v_a$ depend only on the direction coordinates $u$. In particular every product satisfies
$$
\partial_{x_i}P_\alpha=P_\alpha A_i-A_i P_\alpha.
$$
Every entry is in $D=k[x,u^{p^{1+c}}]$ with $c=c(r,j)$. For $r=1$ first take the $p^c$-th power of the sum defining $\Psi$.

In $D$ the ideal $I$ of the indicated minors is stable under the $x$-derivatives. Differentiation gives row and column operations by the displayed formula, with block diagonal matrices on the repeated side. Write any element of $I$ as
$$
\sum_{0\le b_i<p} x^b f_b(x^p,u^{p^{1+c}}).
$$
Polynomials in the commuting Euler operators $x_i\partial_{x_i}$ project onto individual terms by their distinct residue vectors. Applying $\partial^b$ to that term and dividing by $b!$ puts every coefficient $f_b$ in $I$. Thus $I$ is extended from $k[x^p,u^{p^{1+c}}]$. The same holds after extension to the full chart ring. The descended ideals glue by uniqueness of contraction under faithfully flat extension, here given on each chart by a free monomial basis.

The list length $h$ counts distributions of $j$ among $r$ slots of capacity $q-1$. It equals one for lines and for the top power. In these cases the two matrices coincide. In the remaining cases a unit can move from an occupied slot to another slot with room in some legal distribution, giving $h>1$. Properness follows from generic rank. This proves necessity.

## 2. From families of matrices to flat connections

It suffices to construct polynomial families $T_1(x),\ldots,T_d(x)$ of commuting matrices with $T_i^q=0$, using the ordinary action $v\mapsto\sum v_iT_i$. In that construction the required schemes are $X_{r,j},Y_{r,j}$ when $r>1$. When $r=1$ we require their pullbacks by the map that fixes $x$ and raises direction coordinates to $p^{v_p(j)}$.

Indeed put $B_i=T_i(x^p)$ by substitution, leaving coefficients in $k$ fixed, and set
$$
L_i=\sum_{a=0}^{e-1}x_i^{p^{a+1}-1} B_i^{p^a},\qquad
\nabla_i=\partial_{x_i}-L_i .
$$
The operators commute since the matrices commute and the cross derivatives vanish. The coefficients of $L_i$ and their derivatives belong to a commutative algebra over $k[x]$ generated by the $B_i$. Hence
$$
\nabla_i^p=-L_i^p-\partial_{x_i}^{p-1}L_i=B_i.
$$
For the first equality evaluate on constant columns. The iterates of $\partial+U$ give a sum over set partitions, with factor $\partial^{b-1}U$ for each block of size $b$, by adding a new singleton or differentiating a previous factor. At order $p$, cyclic translation cancels all partitions except the discrete and indiscrete ones. An invariant equivalence relation is given by cosets of a subgroup of the prime cyclic group. For the second equality each term of $\partial_{x_i}^{p-1}L_i$ acquires the coefficient $(p-1)!=-1$ and the two sums telescope using $B_i^q=0$. The directional tests now substitute $x^p$ for $x$ and $u^p$ for $u$ in the tests on the $T_i$. This preserves generic ranks and pulls back the ideals exactly.

## 3. A Grassmannian embedding with one inseparable case

We adapt the method of *Simultaneous realization of all radical and socle jump schemes* to families over $S$ and arbitrary truncation $q$. For the representation-theoretic invariants at $q=p$ see [Carlson, Friedlander and Pevtsova](https://arxiv.org/abs/1106.4474). We give all the constructions.

Write
$$
A=L(Z)=\operatorname{Sym}(Z)/(z^q:z\in Z)
$$
and write $L_j$ for its degree-$j$ functor. Splitting any inclusion of vector spaces shows $L_j$ preserves inclusions. The matrices $T_i$ we seek are the actions of the coordinate vectors on a module over $k[x]\otimes_k A$ free of finite rank over $k[x]$.

Fix $(r,j)$, let $E=L_j(Z)$ and $h=\dim L_j(k^r)$. Consider
$$
G_r\longrightarrow \operatorname{Gr}(h,E),\qquad H\longmapsto L_j(H).
$$
This is the power $p^{c(r,j)}$ on graph coordinates followed by a closed immersion. To prove it first take $r>1$. Projection to a coordinate $r$-space gives an isomorphism on $L_j$ exactly when the original projection is invertible. Indeed a proper subspace has strictly smaller degree-$j$ dimension by counting monomials that involve a specified omitted variable. On the graph chart write the basis of $H$ as $e_i+\sum_a u_{ai}e_a$, with $i$ inside the coordinate space and $a$ outside.

For any $i$ there is a legal monomial of degree $j$ in the inside variables with exponent $\nu_i$ prime to $p$. If $j\ge q-1$ take $\nu_i=q-1$ and distribute the rest. If $j<q-1$ take $\nu_i=1$ and put the rest in a second variable. In its image the coefficient at the monomial obtained by replacing one $e_i$ by $e_a$ equals $\nu_i u_{ai}$. These target chart functions therefore generate the source chart algebra. This proves the claim since the charts cover the image and the image is closed by projectivity.

For $r=1$ write $j=p^c b$ with $p\nmid b$. The vector $v^j$ in $E$ is the $b$-th ordinary power of $\sum_i v_i^{p^c} e_i^{p^c}$. No term is lost to truncation since $j<q$. This factors the map as claimed, with the mixed coefficient $b$ recovering each new graph coordinate after the power map. The same chart argument proves the closed immersion.

Compose this immersion with the Plücker embedding in $\mathbf P(F)$ for $F=\bigwedge^h E$. A prescribed $X=X_{r,j}$ is thus defined inside $S\times G_r$ by polynomials in $x$ and the Plücker coordinates of this embedding. Use homogeneous equations of common degree $m\ge2$ in the Plücker variables, multiplying each homogeneous generator by every monomial of the complementary degree. This preserves the ideal sheaf wherever any Plücker coordinate is invertible. On substitution of $L_j(H)$ these equations give exactly the pullback required in Section 2.

## 4. One moving rank defect

Write $\Gamma^m F=(F^{\otimes m})^{\mathfrak S_m}$, dual to $\operatorname{Sym}^m(F^*)$. Separating the first tensor factor and expanding one exterior vector with alternating signs gives an inclusion
$$
W=\Gamma^m F\ \subseteq E\otimes P,\qquad
P=\bigwedge^{h-1} E\otimes\Gamma^{m-1} F .
$$
Each separated exterior basis term determines its original wedge, so this inclusion needs no division. For every subspace $D\subseteq E$ it satisfies
$$
W\cap(D\otimes P)=\Gamma^m(\bigwedge^h D).
\tag{1}
$$
Use a basis adapted to $D$. An outside index in the first wedge is detected by separating that index. Tensor symmetry then puts all wedges in $\bigwedge^h D$. This calculation is split in local frames, hence applies to moving subbundles.

Choose a constant retraction $\pi:E\otimes P\to W$. The homogeneous equations define a linear map $l_x:W\to k^N$ with polynomial coefficients in $x$. Use the map
$$
E\otimes P\longrightarrow T=((E\otimes P)/W)\oplus k^N,
\qquad b\longmapsto(b\bmod W,\ l_x(\pi b)).
\tag{2}
$$
Retaining the whole output $k^N$ makes the underlying spaces constant even when $l_x$ changes rank. For $D=L_j(H)$ of dimension $h$ the first projection on $D\otimes P$ has constant rank and kernel the line of the $m$-th tensor power of a Plücker vector, by (1). Eliminate its unit pivots locally. The remaining column is the list of defining equations evaluated on the Plücker vector. The generic-rank minors thus give precisely their ideal and the defect is one everywhere on their zero locus. For smaller planes the first projection is injective by (1).

If $r<d$ put $h'=\dim L_j(k^{r+1})>h$. Repeat the construction of (1) with $h'$ instead of $h$ and exponent two, obtaining $W'\subseteq E\otimes P'$. For each member $\lambda$ of a basis of $(W')^*$ choose a linear extension to $E\otimes P'$. For every such $\lambda$ and every basis vector $t$ of $T$, add an input $E\otimes P'$ and a separate output $(E\otimes P')/W'$ with map
$$
b\longmapsto(b\bmod W',\ \lambda(b)t)
$$
to this output and the shared $T$. Together with (2) this gives a polynomial family
$$
\Phi_x:E\otimes U\longrightarrow Q
$$
where $U$ is $P$ plus the copies of $P'$, and $Q$ is $T$ plus all separate outputs. When $r=d$ use just (2).

On planes of dimension at most $r$ the separate projections are injective on $D\otimes P'$, $D=L_j(H)$, and their unit pivots leave (2) unchanged. On every larger dimension their kernels have constant positive dimension by (1) with $h'$. Some $\lambda$ detects the common kernel space in the model copy, so the images of the kernels in the respective copies span the whole shared $T$. This gives constant rank on each larger dimension, independently of $x$.

Consider also the adjoint map $U\to\operatorname{Hom}(D,Q)$. If $D=0$ its rank is zero. Otherwise every separate component of a kernel vector must vanish. In fact for any nonzero $v\in D$, membership $v\otimes w'\in W'$ forces $w'=0$ by (1) for a line, since $h'>1$. The same reasoning applies to the original component when $h>1$. If $h=1$ and the plane has dimension larger than $r$, take two independent vectors $v,w\in D$. The original component would have to lie both on the line of $v^{\otimes(m-1)}$ and on the line of $w^{\otimes(m-1)}$, again by (1). Their intersection is zero since $m\ge2$. For smaller planes the original injection suffices. At the chosen dimension with $h=1$, action and adjoint have the same matrix after a line trivialization. Thus the only adjoint defect is exactly the compulsory one.

## 5. Isolating a power and assembling the tests

Work over $k[x]$, extending fixed spaces by scalars. Make a graded $A$-module with degrees $0$ through $j-1$ equal to $L_a(Z)\otimes U$ in degree $a$, and degree $j$ equal to $Q$. Use free multiplication up to degree $j-1$ and apply $\Phi_x$ to every product ending at degree $j$. Kill higher products. This defines an action even without surjectivity of $\Phi_x$, since all ways of reaching the top from below apply the same map to the same total product.

Let $\mathfrak m$ denote the positive-degree ideal of $A$. Attach
$$
(A/\mathfrak m^j)^*\otimes Q
$$
with action by precomposition with multiplication, placing the dual of degree $a$ in degree $j-a$. Identify its degree-$j$ copy of $Q$ with the existing one by quotienting by the anti-diagonal. Both are killed by $\mathfrak m$. The resulting module is free over $k[x]$ with a basis respecting degrees. All generator actions strictly increase degree. At power $j$ only degree zero contributes and the two matrices are precisely the tests on $\Phi_x$. All higher powers vanish.

At $0<i<j$ the tests are zero when $L_i(H)=0$. Otherwise the attached summand $L_i(Z)^*\otimes Q$ supplies every map $L_i(H)\to Q$ by restriction. It therefore supplies both the entire adjoint output at the top and the whole radical image there. All maps landing below the top have constant ranks because truncated multiplication and its dual are equivariant under $\operatorname{GL}(Z)$, transitive on subspaces of a fixed dimension over the algebraic closure. These contributions separate by degree and summand. Consequently both tests have constant ranks at every lower power.

For a prescribed adjoint exception take transposed actions on the dual. This exchanges the two tests and their determinantal ideals, and reversing the order of degrees preserves strict triangularity. Take one block per requested exception, using only a single block when equality is compulsory. A zero action on a line may be included. The generic-rank minors of a block diagonal matrix generate the product of the generic-rank ideals of the blocks by expansion and the individual rank bounds. At any one test all but at most one of these ideals are the unit ideal. This proves the precise ideals and unit rank jumps simultaneously for the ordinary action.

Finally Section 2 turns the actions into the required connection. Its matrices are sums of positive powers of the strictly triangular actions and are strictly triangular as well. This proves the theorem.

The construction allows the rank and degree to vary with the characteristic. It describes a constraint on arguments using individual reductions and does not settle the arithmetic passage in problem 61.

