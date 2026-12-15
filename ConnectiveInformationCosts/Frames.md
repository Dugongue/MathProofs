# Sharp simultaneous compression with any number of frames

Let $k\ge4$ and $d\ge1$ be integers. A frame is a linear isometry $W: \mathbb C^d\to\mathbb C^r$. Consider the question of identifying a Hermitian $r\times r$ matrix up to a scalar matrix from the differences of its compressions $W_i^*XW_i$ along $k$ frames.

**Theorem.** The largest possible ambient dimension for identification is
$$
 r=\left\lfloor\sqrt{(k-1)d^2+1}\right\rfloor .
$$
At this dimension generic frames work. Equivalently, outside a semialgebraic set of strictly smaller real dimension, equality of all $k$ compressions forces $X$ to be scalar. Observing differences only along any connected graph on the frames has the same effect, by telescoping along paths.

Indeed the $k-1$ differences from a reference compression give at most $(k-1)d^2$ real equations on a space of dimension $r^2$, and all scalar matrices are in the kernel. This gives the upper bound. We prove attainability at the displayed dimension, extending the three-frame compression argument.

For $d=1$ choose $r^2$ unit vectors whose projectors span the Hermitian matrices. Use the coordinate vectors and the normalized sums $e_i+e_j$ and $e_i+\mathrm i e_j$ for every $i<j$. Their projectors recover both off-diagonal coordinates as well as the diagonal. Equality of the measurements to a common real value $c$ makes $X-cI$ orthogonal to all these projectors. Extra frames can be arbitrary. The full-rank condition is open and generic by a nonvanishing minor on the connected real analytic product of spheres.

## 1. Incidence bound for $d\ge2$

Use $r$ as displayed and put $p=r-d$. All dimensions of parameter spaces below are real. Let a nonscalar Hermitian matrix $X$ have eigenvalue multiplicities $q_1,\dots,q_m$ with $m\ge2$. Subtract a scalar and rescale to trace zero and Frobenius norm one, preserving the compression equalities. The normalized stratum has dimension
$$
 r^2-\sum_j q_j^2+m-2,
$$
from the unitary orbit and the $m$ distinct real eigenvalues subject to the two normalizations.

Fix $X$ and a proposed common compression $B$. Denote by $b_j$ the multiplicity in $B$ of the $j$th eigenvalue of $X$, using zero if absent. We recall the bound on the codimension of the fiber $W^*XW=B$ in the space of frames,
$$
 d^2-\tfrac14\sum_j (b_j+q_j-p)_+^2,
 \qquad u_+=\max(u,0).
$$
Here and below a codimension bound is a lower bound. For completeness, let $h_j$ be the complex dimension of the intersection of the frame range with the corresponding eigenspace of $X$. In the decomposition along the frame and its orthogonal complement, write the lower left block of $X$ as $C$. The image under $C$ of the corresponding eigenspace of $B$ has dimension $b_j-h_j$. It is orthogonal to the projection of the eigenspace of $X$ onto the complement, of dimension $q_j-h_j$, by the first block eigenvector equation. Hence $2h_j\ge b_j+q_j-p$.

Choosing preimages of the intersections in the respective eigenspaces of $B$ and their isometric embeddings into the eigenspaces of $X$ costs
$\sum_j(2h_j(b_j-h_j)+2q_jh_j-h_j^2)$ parameters, by the complex Grassmannian and frame dimension formulas. On the remaining spaces remove $h=\sum h_j$ dimensions from domain and codomain. The remaining frame $W'$ has no eigenvector of the remaining operator $X'$ in its range. Compression is then a submersion. Indeed a Hermitian $Y$ orthogonal to all differentials obtained from unitary variations gives $[W'YW'^*,X']=0$ by cyclicity of trace and the nondegenerate trace pairing on skew-Hermitian matrices. The range of $W'YW'^*$ would be invariant and contain an eigenvector if nonzero, so $Y=0$. The remaining fiber therefore has dimension $2p(d-h)$ by the implicit function theorem. Subtract these parameter counts from the frame dimension $2rd-d^2$. The claimed bound follows from
$h_j(2a-3h_j)\le a_+^2/4$ for $a=b_j+q_j-p$ and $2h_j\ge a$.

Taking $k$ such fibers and allowing the common $B$ to vary costs at most $d^2-\sum b_j^2$ extra dimensions, by choosing the designated mutually orthogonal eigenspaces and an arbitrary Hermitian matrix on their complement. Thus for fixed $X$ the codimension of equal compressions on a multiplicity stratum is at least
$$
 (k-1)d^2-\sum_j D_j,\qquad D_j=\frac{k}{4}(b_j+q_j-p)_+^2-b_j^2.
$$
All these strata are semialgebraic. We use the standard dimension bounds for projection, finite unions, and a base with fibers of bounded dimension.

## 2. Multiplicity bounds

Put $q=q_j$, $t=r-q$ and $D=D_j$. When $b_j+q-p\le0$, $D\le0$. On the remaining interval the expression for $D$ is convex in $b_j$ since $k\ge4$. Its maximum over the admissible portion of $[0,d]$ is bounded by evaluating at the endpoints of the interval where $b+q-p\ge0$ in $[0,d]$. If the left endpoint is zero, the right endpoint gives at least as large a value because the derivative there starts nonnegative. Otherwise the left endpoint gives a nonpositive value. Thus
$$
 D\le\max\left(0,\frac{k}{4}(2d-t)_+^2-d^2\right).
$$

**Small multiplicities.** If $q\le r/2$ we claim $D\le q^2-1$. In particular this bound needs a full unit of slack for each eigenvalue. When $t\ge2d$ the claim is clear. For $r/2\le t\le\min(r,2d)$ consider
$$
 \Delta(t)=\frac{k}{4}(2d-t)^2-d^2-(r-t)^2.
$$
It is convex, with negative value at the right endpoint because $r>d$. At the left endpoint write $R=r/d$. The desired negativity is equivalent to
$$
 k(4-R)^2/16 < 1+R^2/4.
$$
We need consider only $R\le4$.

* For $k=4$ the inequality holds for $R>3/2$. The displayed formula for $r$ gives $r>3d/2$ for $d\ge3$ by squaring the next integer, separating odd and even $d$. When $d=2$, $r=3$ and equality at $t=r/2$ is harmless since that value is nonintegral.
* For $5\le k\le7$ use $R\ge2$. For $k=8$ use $R>2$ since $\sqrt7-1/d>2$.
* For $k\ge9$, $R\ge5/2$ follows directly at $d=2,3$ and from $\sqrt8-1/d>5/2$ at $d\ge4$. Also $k<(R+1)^2$, since $(r+1)^2>(k-1)d^2+1$. On $[5/2,4]$ one has $(R+1)(4-R)\le21/4$, and $(21/4)^2/16<1+(5/2)^2/4$.

Consequently $\Delta(t)<0$ for every relevant integer $t$. As the comparison is between $q^2$ and a possibly fractional upper bound for $D$, we still need the unit of slack. For $5\le k\le7$ the gap at $R=2$ is at least $d^2/4\ge1$. For $k\ge9$ the displayed strict bound gives an even larger gap. For $k=8$ the left-endpoint gap divided by $d^2$ is zero at $R=2$ and increases with derivative $4-R/2\ge2$ up to $R=4$, so $r\ge2d+1$ suffices. For $k=4$ the gap at the left endpoint is $d(2r-3d)$, at least one unless $d=2$. In that case $r=3$ and $\Delta(2)=-1$. The right endpoint always has gap at least one by integrality. Convexity therefore gives $\Delta(t)\le-1$ at all required integers, proving the claim.

**Large multiplicity.** At most one $q$ can exceed $r/2$. For this one,
$$
 D\le(k-1)d^2-r^2+q^2 .
$$
The right side is nonnegative by $r^2\le(k-1)d^2+1$, so we only need $D>0$ and hence $t<2d$. Expand the right-endpoint bound
$$
 \frac{k}{4}(2d-t)^2-d^2
 =(k-1)d^2-r^2+q^2-(kd-2r)t+(k/4-1)t^2.
$$
The correction is nonpositive because
$$
 kd-2r-(k/4-1)t\ge(k/2+2)d-2r\ge0.
$$
The last inequality follows by squaring, since $(k/4+1)^2-(k-1)=1+(k-4)^2/16$.

## 3. Conclusion

Without a large multiplicity, the codimension of equal compressions at fixed $X$ is at least $(k-1)d^2-\sum q_j^2+m$. With a large multiplicity it is at least $r^2-\sum q_j^2+m-1$. Both bounds strictly exceed the dimension $r^2-\sum q_j^2+m-2$ of the normalized stratum. Thus the incidence of frames with a nonscalar normalized $X$ has dimension below the dimension of the full frame product. Projecting to the frames and taking the finite union of strata proves generic identification. $\square$

Together with the three-frame argument, this proves attainability at the dimension bound for every $k\ge3$. Two frames are different. The dimension bound then allows at most $r=d$, and for $d>1$ two unitaries always give equal compressions on some nonscalar Hermitian matrix, by taking a rank-one spectral line projection for their relative unitary.
