# Critical tensor contractions and exceptional slopes in Erdős similarity

Let $A$ be any infinite subset of the line. For a compact $E\subset[0,1]$ write
$$
 S_E=\{t\ne0:\ \exists x,\ x+tA\subset E\}.
$$
This set is Borel. Two distinct points of $A$ bound both parameters, so allowing zero gives a compact parameter set, which we may project before removing zero.

We show that one can make $S_E$ null simultaneously for a class of bilinear images at the critical dimension, with $E$ of measure arbitrarily close to one. The main estimate bounds the **number of dyadic shells** of large oscillatory correlation, uniformly in the input measures. It uses all scales of a single additive progression. We also give a restriction on the geometry of surviving copies. Neither statement proves that $S_E$ is empty.

## Main result

An $s$-Frostman probability is a Borel probability satisfying $\mu(B(x,h))\le C h^s$ for all balls. We allow any finite constant. For each $\eta>0$ there is a compact $E\subset[0,1]$ with measure greater than $1-\eta$ such that
$$
 (\mu\times\nu)\{(x,y):x^{\mathsf T}By+f(x)+g(y)\in S_E\}=0 .
 \tag{1}
$$
This holds simultaneously under the following hypotheses.

* $B$ is any real $d$ by $e$ matrix of rank $r\ge1$, and $f,g$ are arbitrary real Borel functions on the respective spaces.
* The inputs are compactly supported $s$- and $t$-Frostman probabilities in dimensions $d,e$. Either $s+t>d+e-r$, or $s+t=d+e-r$ and $s$ is nonintegral.

In particular any two independent real inputs with positive Frostman exponents summing to one have product outside $S_E$ almost surely. For unbounded supports restrict to bounded intervals of positive mass, renormalize and exhaust the line. Equation (1) also applies to multilinear tensor contractions with independent inputs whenever, after fixing all but two inputs, the hypotheses hold almost surely for the resulting matrix. This follows by conditioning, since the same $E$ works for all matrices.

The integer endpoint cannot satisfy the general oscillatory estimate below. In the square case with $B$ the identity, measures on complementary orthogonal coordinate cubes can have identically zero pairing. Adding a constant realizes any single prescribed slope. Thus extending (1) to this unrestricted endpoint would give full avoidance.

## Uniform shell estimate

Write $e(z)=\exp(2\pi i z)$. Fix $r\ge1$ and a noninteger $0<\sigma<r$. Let $\mu,\nu$ on $\mathbb R^r$ have Frostman exponents $\sigma,r-\sigma$ respectively. Fix upper bounds for their support radii about zero and Frostman constants. For each $\varepsilon>0$ there are only boundedly many integers $j\ge0$ for which
$$
 \left|\int e(\lambda x\cdot y)\,a(x)b(y)\,d\mu(x)d\nu(y)\right|\ge\varepsilon
 \quad\text{for some }2^j\le|\lambda|<2^{j+1}
 \tag{2}
$$
and measurable complex weights bounded by one in modulus. The bound depends only on the fixed data and $\varepsilon$. The weights may change with the shell. Throughout the proof comparison constants can depend on these same data.

### From correlation to a progression

We use the standard Balog–Szemerédi–Gowers theorem and Freiman's theorem for torsion-free abelian groups in the following form. A finite $D\subset\mathbb Z^r$ with at least $c|D|^3$ solutions of $a+b=c'+d$ in $D^4$ has a subset of size $\gg_c |D|$ in a generalized arithmetic progression of bounded rank and box volume $O_c(|D|)$. Indeed the first theorem gives a subset of comparable size with bounded doubling, and the second gives the progression. We do not require uniqueness of the progression coordinates.

Choose a witness in (2). Put $M=\lceil C_0|\lambda|\rceil$ and $\delta=(M|\lambda|)^{-1/2}$ with a sufficiently large fixed $C_0$. Round $x,y$ to $\delta u,\delta v$ for integer vectors $u,v$, using nearest points with fixed tie breaking. The error in the exponential is $O(|\lambda|\delta)$, less than $\varepsilon/2$ with this choice. The integer vectors have maximum norm less than $M/8$ by increasing $C_0$. The new phase is $\pm u\cdot v/M$.

Let $p_u,q_v$ be the two cell masses, and $a_u,b_v$ the integrals of the respective weights on the cells. Thus
$$
 |a_u|\le p_u\lesssim\delta^\sigma,\qquad
 |b_v|\le q_v\lesssim\delta^{r-\sigma}.
$$
For $F(v)=\sum_u a_u e(\pm u\cdot v/M)$ we have $\sum_v q_v|F(v)|\ge\varepsilon/2$. Jensen's inequality and the bound on $q_v$ give
$$
 \sum_{v\in(\mathbb Z/M)^r}|F(v)|^4\gtrsim\delta^{-(r-\sigma)} .
$$
By character orthogonality, division by $M^r$ and taking absolute values yield
$$
 \sum_{u_1+u_2=u_3+u_4}\prod_{i=1}^4 p_{u_i}\gtrsim\delta^\sigma .
$$
The congruence is equality by the coordinate bounds, and $M\asymp1/\delta$.

Restrict to $D=\{u:p_u\ge c_0\delta^\sigma\}$ for sufficiently small fixed $c_0>0$. Terms with a light entry cost at most $4c_0\delta^\sigma$ by fixing the other three entries. Therefore $D$ has $\gtrsim\delta^{-3\sigma}$ additive quadruples and size comparable to $\delta^{-\sigma}$. Apply the two stated theorems and rescale. We obtain
$$
 P=z+\left\{\sum_{i=1}^k m_i v_i:0\le m_i<L_i,\ m_i\in\mathbb Z\right\},\qquad
 \prod_i L_i\lesssim\delta^{-\sigma}
$$
with bounded $k$. There is a set $U_\delta$ of $\mu$-mass at least a fixed $\kappa>0$ covered by $O(\delta^{-\sigma})$ grid cells centered in $P$. We may omit side lengths one.

### How many coarser scales can overlap?

Fix this progression. For $h\ge\delta$ set
$$
 Q(h)=\#\{m\in\mathbb Z^k: |m_i|\le L_i,\ |Vm|\le h\},
 \qquad Vm=\sum_i m_i v_i ,
$$
with Euclidean norm in the image. We claim
$$
 Q(h)\lesssim (h/\delta)^\sigma .
 \tag{3}
$$
Choose a maximal $3h$-separated set in $P$, with one index per chosen point. Translates of the index set counted by $Q(h)$ by these indices are disjoint since their images lie in disjoint balls. They fit in an enlarged box of volume in lattice points at most $4^k\prod L_i$. Hence $U_\delta$ is covered by $O(\delta^{-\sigma}/Q(h))$ balls of radius $O_r(h)$. Frostman and the mass lower bound give (3).

Suppose $U_\rho$ from a coarser witness at mesh $\rho\ge\delta$ satisfies $\mu(U_\rho\cap U_\delta)\ge\kappa^2/2$. Some one of its $O(\rho^{-\sigma})$ cells captures $\gtrsim\rho^\sigma$ mass of $U_\delta$. Each fine cell has mass $O(\delta^\sigma)$, so $\gtrsim(\rho/\delta)^\sigma$ distinct fine centers lie within $O_r(\rho)$ of one another. Subtract the index of one of them. For a fixed sufficiently large $C_r$ this proves
$$
 Q(C_r\rho)\asymp(\rho/\delta)^\sigma .
 \tag{4}
$$

### Integer slopes of the lattice count

As $h$ increases the real span $W$ of the counted lattice points is nested, so it takes at most $k+1$ values. On a range with fixed $W$ put $m=\dim W$, $\Lambda=W\cap\mathbb Z^k$ and
$$
 C_h=\{x\in W: |x_i|\le L_i,\ |Vx|\le h\}.
$$
Then $Q(h)$ is comparable, up to constants depending only on $k$, to $\operatorname{vol}_W(C_h)/\operatorname{covol}(\Lambda)$. For the lower bound average the lattice count in translates of $C_h/2$ over a fundamental domain and difference from any one point in a maximizing translate. For the upper bound choose $m$ independent lattice points in $C_h$. Their centered fundamental parallelepiped lies in $(m/2)C_h$. Within each coset of their sublattice, its translates about counted points have disjoint interiors and lie in $(1+m/2)C_h$. Summing over cosets gives the bound. In dimension zero the count is one.

Use the Euclidean structure $\sum_i x_i^2/L_i^2$ on $W$. The index box section is between its unit ball and the ball of radius $\sqrt{k}$. In singular vector coordinates for $V|_W$ in this metric, let $\gamma_i$ be the positive singular values. The intersection of the box section with $|Vx|\le h$ has volume comparable to
$$
 C_W\prod_i\min(1,h/\gamma_i),
$$
where $C_W$ is independent of $h$. Indeed take a rectangular box with these half-lengths and half-length one in kernel directions. Enlarging or shrinking by a dimension-dependent constant sandwiches the intersection, and the change of volume element is fixed.

On each of boundedly many intervals, therefore, $Q(h)$ is comparable to $C h^j$ for some integer $0\le j\le r$ with fixed comparison factors. Since $\sigma$ is nonintegral, (4) is possible on only boundedly many dyadic scales per interval. This uses just the positive distance of $\sigma$ to the integers. Since $\rho\asymp|\lambda|^{-1}$ for its own witness, only boundedly many coarser shells can have the indicated overlap with any fixed finer witness.

Take one witness from each of any $J$ distinct resonant shells. By Cauchy–Schwarz,
$$
 \sum_{i,j=1}^J\mu(U_i\cap U_j)\ge\kappa^2 J^2 .
$$
Order the witnesses by mesh size. The diagonal and all pairs with overlap at least $\kappa^2/2$ contribute $O(J)$ by the preceding paragraph. The rest contribute at most $\kappa^2 J^2/2$. This bounds $J$ and proves the uniform estimate.

## From shells to one avoiding set

First reduce (1) to the square pairing. Factor $x^{\mathsf T}By=Lx\cdot Ry$ through two surjections to $\mathbb R^r$. The projected exponents are at least $s-d+r$ and $t-e+r$ by covering bounded pieces of the fibers thickened at scale $h$ by $O(h^{-(d-r)})$ and $O(h^{-(e-r)})$ balls. Thus we can lower them to complementary exponents $\sigma,r-\sigma$ with $\sigma$ rational nonintegral in the strict case, and take $\sigma=s-d+r$ at equality. The weights $e(\lambda f(x)),e(\lambda g(y))$ descend to weights of modulus at most one by taking Radon–Nikodym derivatives of the weighted pushforwards with respect to the unweighted projections.

Consequently the image probability $\theta$ under the scalar map in (1) has at most a bounded number of shells with
$$
 \sup_{2^j\le|\lambda|<2^{j+1}}|\widehat\theta(\lambda)|>\tau
$$
for each $\tau>0$. We group these probabilities in countably many classes with uniform bounds by bounding $r$, the projected support radii, the Frostman constants and the reciprocal distance of $\sigma$ to the integers by positive integers. The proof is uniform with those bounds, including in (4) since the difference of exponents stays bounded away from zero.

For unbounded $A$ there is nothing to prove. Otherwise take points $a_i$ approaching an accumulation point from one side with successive distances to it decreasing at least by a factor eight. Given a class and $0<p<1/4$, select $M$ of these points in order. Choose an integer $F$ so large that $F|a_i-a_j|\ge1$ for all distinct selected points. Delete $\|Fy\|<p$ from the unit interval, where $\|\cdot\|$ denotes distance to the integers. This costs $2p$.

For every nonzero integer $k$ put
$$
 Z_k(s)=M^{-1}\sum_i e(kFsa_i).
$$
For pairs $i<j$ with a fixed first index, the numbers $|kF(a_i-a_j)|$ lie between $7/8$ and one times $|kF|$ times the first distance to the limit. The dyadic shells visited by different first indices are disjoint. Thus if $D(\tau)$ bounds the number of large shells for this class, expanding the square gives
$$
 \int|Z_k|^2\,d\theta\le M^{-1}+\tau+2D(\tau)/M .
$$
This holds for all $k\ne0$ with no upper cutoff.

Use the periodic tent $\psi(y)=\max(1-\|y\|/p,0)$. Its Fourier coefficients are nonnegative with sum one and mean term $p$, since it is the periodic self-convolution of the centered interval indicator of length $p$, divided by $p$. If $x+sA$ survives, averaging the tent over the selected phases gives zero, so
$$
 p\le \sum_{k\ne0}\widehat\psi(k)|Z_k(s)|.
$$
By weighted Cauchy–Schwarz and the integral bound, the $\theta$-mass of the slopes satisfying this test is at most $(M^{-1}+\tau+2D(\tau)/M)/p^2$.

Give each class an infinite sequence of tests, with the total cost over all classes and tests less than $\eta$. On the $n$th test for a class take $\tau$ small and then $M$ large so the last bound is less than $2^{-n}$. No choice depends on a particular measure inside a class. A compact subset of the remaining set of the required measure satisfies (1).

## The parameter set of surviving copies

One may simultaneously require that the set of pairs $(x,s)$ with $s\ne0$ and $x+sA\subset E$ meets every regular $C^1$ curve in a set of length zero. Here is a separate deletion argument, using an arbitrarily small share of the budget.

Translate the input so a limit point is zero, a linear shear in parameter space. Then $x\in E$ by compactness. Ordinary surviving slopes are Lebesgue null by (1), for example by taking two interval probabilities in the scalar case and choosing $f(x)=0$, $g(y)=0$. Their product distribution has strictly positive density on $(0,1)$ for uniform inputs there, and varying the nonzero scalar matrix covers the nonzero line.

We also make the radial slopes $v=s/(1+x)$ Lebesgue null. Fix a compact band $|v|\le R$ with $R$ a positive integer. Choose $M$ distinct input offsets $a_i$ so small that $|v a_i|\le1/2$ there. Delete points where $\|F\log(1+y)\|<p$ at cost $O(p)$ for a large positive integer $F$, by change of variables. On a surviving copy the phases are
$$
 F\log(1+x)+F\log(1+v a_i).
$$
Use the same tent test. On this band the difference of two log terms has derivative
$$
 \frac{a_i-a_j}{(1+v a_i)(1+v a_j)} .
$$
For the chosen finite list it is bounded away from zero for every distinct pair. Integration by parts therefore bounds every off-diagonal integral with normalized band measure by $O_{R,M,(a_i)}(1/F)$ uniformly in nonzero harmonics. The squared average bound is now $1/M+O_{R,M,(a_i)}(1/F)$. For each band take a sequence of summably small costs and choose $M$, then $F$, to make the measure bounds tend to zero as before.

Finally $(x,s)\mapsto(s,s/(1+x))$ is a local diffeomorphism here. In these coordinates the surviving parameters lie in a product of two null sets. Each regular curve is locally a $C^1$ graph over one of the two coordinates, so its intersection has zero length by countably many local charts. This argument permits a nonempty parameter set. Excluding all individual copies remains open here.

