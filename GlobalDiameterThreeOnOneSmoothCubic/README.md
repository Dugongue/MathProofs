# A smooth cubic of global rational line diameter three realizing every computably enumerable graph

**Theorem.** Assume [the Diophantine definition of the integers by Bhargava and Burungale](https://arxiv.org/abs/2611.16130). There exists a single smooth Fano cubic hypersurface $X/\mathbb Q$ such that the graph on **all** its rational points, with adjacency given by rational lines on $X$, has diameter exactly three. On a computable sequence of points of a rational normal quartic inside $X$, every computably enumerable simple graph occurs on a uniformly computable subsequence by declaring distance two an edge and distance three a nonedge. The distances between distinct points of the sequence are always two over every completion.

This strengthens *Every computably enumerable graph by exact distances on one smooth cubic*. The three-step bound now holds for all rational points of the ambient variety. In particular the rational line graph is connected and has bounded diameter, while its exact distance function is uncomputable. The extension argument giving the diameter bound uses no Diophantine hypothesis.

## 1. A pencil lemma

Call a real form of index at least $k$ on both sides a form having at least $k$ positive and at least $k$ negative eigenvalues. A restriction of codimension $b$ loses at most $b$ of either kind.

**Lemma.** Let $C,D$ be two rational quadratic forms such that $\alpha C+\beta D$ has index at least eight on both sides for every nonzero real pair $(\alpha,\beta)$. Then they have a common nonzero rational zero.

First $D$ takes both signs on the real null cone of $C$. Indeed, if $D\ge0$ there, take arbitrary $x,y$ with $C(x)>0>C(y)$. On their plane choose coordinates with $C=uv$ and write $D=a u^2+buv+c v^2$. On the axes we get $a,c\ge0$, hence $D-bC\ge0$ on the plane. Therefore

$$
 D(y)/C(y)\ \le\ D(x)/C(x).
$$

Taking a supremum on the negative side and an infimum on the positive side gives a single real $\lambda$ with $D-\lambda C\ge0$ everywhere, a contradiction. Apply this also to $-D$.

The strict signs can be attained at nonsingular points of the cone, by adding a small nonsingular isotropic vector if necessary at a radical point. They can also be attained rationally. A rational nondegenerate complement of the radical is indefinite of rank at least five, so has a nonzero rational zero by Meyer's theorem. The rational null vectors are dense in the real smooth null cone by projection from a smooth rational point. Explicitly split a rational hyperbolic plane, write $C=uv+C'(w)$ and use the chart $u\ne0$, which is dense on the real smooth locus since this quadric of rank at least three is irreducible and a nonempty real smooth open is Zariski dense.

Choose such a rational vector $v_+$ with $D(v_+)>0$. Restrict to its $C$-orthogonal hyperplane. Every pencil member still has index at least seven on both sides, so the same argument gives a rational $C$-isotropic $v_-$ there with $D(v_-)<0$. Their span is totally $C$-isotropic. Extend it to a rational totally $C$-isotropic space of dimension five. At each stage of dimension $j\le4$ the orthogonal space has index at least $8-j$ on each side. The current space lies in its radical, so Meyer applied to a nondegenerate complement gives a new direction. Finally $D$ on the resulting five-space is indefinite. Use its radical if nonzero and otherwise apply Meyer once more. This proves the lemma.

## 2. The cubic extension

Use the core cubic $F_0=F/D$ in Section 3 of *Every computably enumerable graph by exact distances on one smooth cubic*, including its marks and all its normal coordinates. Separate its variables into $s'=(s_1,\ldots,s_6)$ and $x$ consisting of all other coordinates, including $s_0$. Write $d=\dim x$, which can be taken at least six. The two properties needed here are

$$
 F_0(s',0)=s_1\|s'\|^2,\qquad
 x\text{ has the same value at all normalized marks}.
$$

Introduce two new vector spaces $Z,W$ of equal dimension $n=2r$. In the notation $A(x,w)[z]$, $A$ is a linear map from $(x,w)$ to symmetric quadratic forms evaluated at $z$, and likewise for $B(x,z)[w]$. Put

$$
 \Phi=F_0(s',x)+s_1(\|z\|^2+\|w\|^2)
          +M\big(A(x,w)[z]+B(x,z)[w]\big).
$$

Here $M$ is a large positive integer. Both $\mathbb P(Z)$ and $\mathbb P(W)$ lie on $\Phi=0$.

Choose $r$ large enough that $(r-9)^2>d+2r-1$ and $r\ge10$. There is a real open set of choices $A,B$ and constants $\gamma>0$, $K>0$ such that for each input $v$ both matrix maps satisfy the following bounds.

* At least ten eigenvalues are $\ge\gamma\|v\|$ and at least ten are $\le-\gamma\|v\|$.
* The operator norm is at most $K\|v\|$.

Indeed, take an $r$-by-$r$ matrix $R(v)$ of general rational linear forms. No nonzero complex input gives rank at most nine, since the closed rank locus has codimension $(r-9)^2$ and evaluation at any fixed nonzero input is surjective. Use the symmetric matrix with zero diagonal blocks and off-diagonal blocks $R(v)$ and $R(v)^{\mathsf T}$. Its nonzero eigenvalues are the signed singular values. Compactness of the real unit sphere gives uniform bounds which persist in an open neighbourhood, shrinking $\gamma$ and enlarging $K$ if needed.

For every fixed $M\ne0$ a general choice of both maps gives geometric smoothness. Off the common zero locus of the varying monomials, apply Bertini to the linear system and take the chart with coefficient one on the fixed part. On $z=w=0$ use smoothness of the core. The remaining base loci are contained in

$$
 x=w=0,\ z\ne0,\qquad\text{or}\qquad x=z=0,\ w\ne0 .
$$

In the first locus the derivative vector in $x,w$ can be varied arbitrarily at any given point by the terms quadratic in $z$. This imposes $d+n$ independent conditions for singularity on a space of dimension $6+n-1<d+n$. The second locus is symmetric. Thus one can take rational maps in the indicated real open with geometric smoothness. The resulting cubic is Fano by adjunction.

## 3. Each point joins one of the two linear spaces

Call a point $p=[s':x:z_p:w_p]$ suitable for $Z$ if

$$
 v=(x,w_p)\ne0,\qquad |s_1|\le M\gamma\|v\|/2 .
$$

Define suitability for $W$ by interchanging $z,w$. On a line from $p$ to $[z]\in\mathbb P(Z)$ the first mixed coefficient is a linear form in $z$. The second is

$$
 C_p(z)=s_1\|z\|^2+M A(x,w_p)[z].
$$

For a point suitable for $Z$, this form has index at least ten on both sides. Thus at a rational point one can impose the mixed linear equation and even one further rational linear equation, and still find a nonzero rational zero by Meyer on a nondegenerate complement. The point $p$ itself is outside $\mathbb P(Z)$ by the nonzero input. The analogous conclusion holds for $W$.

For all sufficiently large $M$, every real point is suitable for at least one space, except possibly points with $s_1=x=z_p=w_p=0$. Such exceptional points are adjacent to **every** point of both spaces by substitution.

To verify this, if $s_1=0$ the assertion follows directly from the definitions. Otherwise normalize $s_1=1$. Failure for both forces

$$
 \|x\|,\|z_p\|,\|w_p\|\le 2/(M\gamma).
$$

Since $\|s'\|\ge1$, the cubic expansion gives

$$
 |F_0(s',x)-\|s'\|^2|\le C\|x\|\|s'\|^2
$$

for $\|x\|\le1$ and a constant depending only on the core. The two multiplied perturbations contribute in absolute value at most $O_{K,\gamma}(M^{-2})$ by the operator norm bound. Thus $\Phi$ is strictly positive for sufficiently large $M$, uniformly even when the other entries of $s'$ are unbounded. This proves the assertion. Fix such an $M$ before making the final smooth rational choice of the maps.

## 4. Three lines for every pair

Points suitable for the same space are at distance at most three, since one can join their neighbours inside the space. The same argument handles exceptional points. For the remaining case take $p$ suitable for $Z$ and $q$ suitable for $W$. Write $x_q,z_q,s_{1,q}$ for the indicated coordinates of $q$.

Choose a rational neighbour $[z]\in\mathbb P(Z)$ of $p$ with the extra linear condition

$$
 \langle z,z_q\rangle=0.
$$

We seek $[w]\in\mathbb P(W)$ adjacent both to $q$ and to $[z]$. There are two linear equations in $w$ from the first mixed coefficients, and two quadratic equations from the second. The latter are

$$
 C(w)=s_{1,q}\|w\|^2+M B(x_q,z_q)[w],\qquad
 D(w)=M B(0,z)[w].
$$

Every nonzero real combination $\alpha C+\beta D$ has at least ten eigenvalues of each sign. Indeed its matrix argument

$$
 v=(\alpha x_q,\alpha z_q+\beta z)
$$

satisfies $\|v\|^2=\alpha^2\|(x_q,z_q)\|^2+\beta^2\|z\|^2>0$. By suitability $|\alpha s_{1,q}|\le M\gamma\|v\|/2$. This gives the stated inertia bounds. After the two linear restrictions the pencil lemma applies and supplies $w$. The chain $p,[z],[w],q$ proves the global bound.

## 5. Preservation of all marked distances

Every core chain remains a chain. In the polar subtraction from Section 4 of the graph construction, the first mixed coefficients at the marks receive no new terms. The second acquire

$$
 a_1(\|z\|^2+\|w\|^2)+M\big(A(x_{\rm mark},0)[z]+B(x_{\rm mark},0)[w]\big).
$$

Since the normalized marks have identical $x_{\rm mark}$, subtraction between two marks leaves only $\delta_1(\|z\|^2+\|w\|^2)$ with $\delta_1>0$. The original expression is nonnegative and forces the core junction equations at equality. Thus every rational junction of the marked pair still has $z=w=0$. The same graph and every local chain persist. There are nonedges of distance three, proving that the global diameter is exactly three.
