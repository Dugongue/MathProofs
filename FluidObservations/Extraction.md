# From shared position readings to exact multipartite state conversion

A pure state can have large Schmidt rank across every cut while being a sum of very few vectors that factor across different cuts. For example, add a maximally entangled pair of dimension $d$ on each edge of a connected graph, putting all other parties in a vacuum vector orthogonal to their pair spaces. Every cut crosses an edge. Projecting onto that edge's occupied endpoints and onto vacuum elsewhere gives Schmidt rank $d$ across the cut. For three or more vertices the original sum has partition rank at most the number of edges.

Here a single family of local measurements certifies something stronger. From one copy we can extract an exact maximally entangled pair between a chosen party and **each** of the other parties simultaneously. We give a quantitative theorem for arbitrary complex Hilbert spaces. An application conditional on the cited Newtonian preprints gives a lower bound on the distance to failure in terms of the entire upper tail of a universal output distribution.

## A local extraction theorem

Let $N\ge2$, let $H_i$ be complex Hilbert spaces, and use the Hilbert tensor product. A restriction of a vector is its image under the tensor product of bounded linear maps on the individual factors. For a nonzero result these maps can be rescaled to contractions, giving the desired normalized state with positive probability by local filtering. We claim no uniform lower bound on this probability.

For a positive integer $r$ write $[r]=\{1,\ldots,r\}$. With party 1 as hub, the desired unnormalized vector is

$$
B_r=\sum_{a\in [r]^{N-1}}e_a\otimes e_{a_2}\otimes\cdots\otimes e_{a_N},
\qquad a=(a_2,\ldots,a_N).
$$

The hub holds $N-1$ registers of dimension $r$. A linear map on that hub alone can now produce any prescribed vector in $(\mathbb C^r)^{\otimes N}$, by assigning its coefficient vectors to the $e_a$. Write $\mathcal F_r$ for the set of inputs from which $B_r$ fails to be a restriction for **at least one** choice of hub. Different choices may use different maps.

**Theorem 1.** For each party take pairwise orthogonal projections $P_{i,z}$ indexed by $D$ labels. Write $P_z=\bigotimes_iP_{i,z}$ and $Q=\bigotimes_i(\sum_zP_{i,z})$. Suppose a unit vector $\psi$ satisfies

$$
\|P_z\psi\|^2\ge w/D\quad\text{for every }z,\qquad 0<w\le1.
$$

Put $d=N-1$, $k=r^d$, $p=2^{-N-2}$ and $C_N=1024\cdot 4^d p^{-N}$. If $Dw\ge C_N k$, every $\phi\in\mathcal F_r$ satisfies

$$
\|Q(\phi-\psi)\|^2\ge w/16.
$$

In particular the error can be charged separately to orthogonal local sectors. The projections may have arbitrary rank, and all the other amplitudes and phases of $\psi$ are unrestricted.

**Proof.** Suppose the displayed error is smaller, and write $v=Q\phi$, so $\|v\|<2$. At least $D/2$ labels satisfy

$$
\|P_z v\|\ge \tfrac12\sqrt{w/D}.
$$

Indeed, every failure costs more than $w/(4D)$ in squared error on orthogonal summands. Put $K=(2r)^d=2^d k$, which is at most $D/2$ by hypothesis. Choose a uniformly random set of $K$ of the good labels. For a tuple of labels that are not all equal the probability that they all survive is at most $4K^2/D^2$, by considering two distinct labels. Orthogonality therefore gives a choice for which

$$
\sum_{\text{retained nonconstant tuples }b}
  \|v_b\|^2\le16 K^2/D^2,\qquad
v_b=(P_{1,b_1}\otimes\cdots\otimes P_{N,b_N})v .
$$

Within every retained local range take finite-dimensional orthogonal projections large enough that every retained diagonal block still has norm at least $\tfrac14\sqrt{w/D}$. This is possible by approximation by finite sums of simple tensors, with finitely many blocks. The off-diagonal sum can only decrease. Denote the projected blocks by $u_b$.

For every party and label choose an independent linear functional with independent standard circular complex Gaussian coefficients in an orthonormal basis of the finite range. Applying the corresponding functionals to a block gives a scalar $X_b$. We have

$$
\mathbb E|X_b|^2=\|u_b\|^2,\qquad
\mathbb E|X_b|^4\le 2^N\|u_b\|^4.
$$

For the second estimate one Gaussian contraction of a vector with coefficient vectors $v_j$ has fourth norm moment
$(\sum_j\|v_j\|^2)^2+\sum_{j,l}|\langle v_j,v_l\rangle|^2$
by the two Gaussian pairings. This is at most twice its original fourth power of the norm. Iterate conditionally. The second moment follows by the same independence.

For a constant tuple $(z,\ldots,z)$ the event $|X_b|^2\ge \|u_b\|^2/2$ has probability at least $p$ by Cauchy–Schwarz applied to the contribution above that threshold. These events are independent over $z$. Condition on all of them. Each nonconstant tuple uses functionals from at most $N$ labels, so the events at all other labels cancel out of its conditional expectation. Its conditional second moment is at most $p^{-N}\|u_b\|^2$. We can thus fix scalar contractions giving

$$
\min_z |X_{z,\ldots,z}|^2\ge w/(32D),
\qquad
\sum_{b\ \mathrm{nonconstant}}|X_b|^2\le 16p^{-N}K^2/D^2 .
$$

These scalars form a tensor on $K$ labels per party. Each local map records the functional value in the coordinate of its label.

Identify the labels bijectively with $[2r]^d$. At each party $i\ne1$ send $e_a$ to $\epsilon_{i,a} e_{a_i}$ with independent uniform signs. In the flattening with the hub as row index, the constant tuples now give an invertible diagonal matrix. The other terms give an error matrix whose expected squared Frobenius norm equals their previous total squared modulus. Indeed terms colliding in a matrix entry have the same hub index, and distinct tuples differ in at least one other party's sign variable. Fix signs attaining at most the expectation. Write the flattening as $M=A+E$ with $A$ the diagonal contribution. Then

$$
\|E\|_F^2\le 16p^{-N}K^2/D^2\le kw/(64D).
$$

On $\ker M$ we have $\|Ex\|^2=\|Ax\|^2\ge w\|x\|^2/(32D)$. Summing on an orthonormal basis gives $\dim\ker M\le k/2$. The key point is that we can tolerate this many missing dimensions while keeping every map local.

**Avoiding the kernel.** In $V=(\mathbb C^{2r})^{\otimes d}$ every subspace $L$ of dimension less than $(r+1)^d$ is disjoint, except for zero, from some product of $d$ subspaces of dimension $r$. To see this, first take the same space $W$ in each factor, consisting of evaluations of polynomials of degree below $r$ at $2r$ distinct complex numbers. Every nonzero vector of $W^{\otimes d}$ has at least $(r+1)^d$ nonzero coordinates. In one factor this follows by counting roots. For more factors, a nonzero fiber parallel to the first axis meets at least $r+1$ nonzero slices perpendicular to that axis, and induction applies to each slice.

Order the coordinate tuples lexicographically. Give each tuple its zero-based index $j$ in that order, and let $T(t)$ multiply coordinate $j$ by $t^j$ for $t>0$. This is a tensor product of diagonal maps because $j$ is a sum of place values. Take a row echelon basis of $L$. After applying $T(t)$ to each vector and dividing by the power at its first nonzero coordinate, the vectors converge as $t\downarrow0$ to nonzero multiples of distinct coordinate vectors. Their limiting span is disjoint from $W^{\otimes d}$ by the support bound. Linear independence of these limiting vectors together with a basis of $W^{\otimes d}$ persists for small $t>0$ by a nonzero minor. Thus $L$ is disjoint from $T(t)^{-1} W^{\otimes d}$ as claimed. The threshold is exact. A product of $d$ subspaces of dimension $r+1$ meets every such product of $r$-dimensional spaces in a nonzero simple tensor by the dimension formula in each factor.

Apply this argument to $L=\ker M$. Choose injections $J_i\colon\mathbb C^r\to\mathbb C^{2r}$ for the nonhub parties whose product image avoids $L$. Acting on those parties by $J_i^{\mathsf T}$ gives the flattening $M(\bigotimes_{i\ne1} J_i)$ of full column rank $k$. A left inverse acting on the hub now yields exactly $B_r$. All discarded sectors were removed by local projections, so this is a restriction of $\phi$ itself. Relabeling the parties proves the assertion for every hub. $\square$

**Sharpness in the measured weight and dimension.** Partition $D=mL$ labels into $m$ groups $G$ of size $L$. Take the unit vector

$$
\frac1{\sqrt m}\sum_G
\left(\frac1{\sqrt L}\sum_{z\in G}e_z\right)
\otimes
\left(\frac1{\sqrt L}\sum_{z\in G} e_z^{\otimes d}\right).
$$

With coordinate measurements each diagonal probability is $1/(mL^2)$, so $w=1/L$ and $Dw=m$. The first party's Schmidt rank is exactly $m$. Local maps cannot increase it, while $B_r$ needs $r^d$ there. Thus the scale $Dw\asymp_N r^{N-1}$ is optimal up to the constant even without perturbations.

The squared error scale $w$ is also sharp up to a constant. Add a local basis vector $e_0$ outside the labels and use $\sqrt{1-w}\,e_0^{\otimes N}+\sqrt{w/D}\sum_{z=1}^D e_z^{\otimes N}$. Removing the second summand costs exactly $w$ in squared norm and precludes extraction for $r\ge2$.

## Arbitrary cuts and border partition rank

Let $\mathcal P_s$ be the norm closure of sums of $s$ vectors, each factoring across a nontrivial bipartition that may depend on the summand. Then

$$
\mathcal P_{r-1}\subseteq\mathcal F_r .
$$

To prove it, restrict $B_r$ on the hub by keeping precisely the constant multi-indices and mapping them to the corresponding basis vectors of $\mathbb C^r$. The resulting diagonal tensor has border partition rank $r$. Here are details of the lower bound. A sum of $s$ products corresponds to a multilinear polynomial $\sum_{j=1}^s A_jB_j$ in $Nr$ scalar variables, with both factors of every summand homogeneous of positive degree. The common zero set of all $2s$ factors contains the origin, has codimension at most $2s$ by the height theorem, and is singular for the polynomial in the sense that its gradient vanishes there. For the diagonal polynomial

$$
\sum_{j=1}^r \prod_{i=1}^N x_{ij}
$$

the gradient vanishes precisely when each column contains at least two zeros, a locus of codimension $2r$. The bound on the dimension of the gradient zero set persists in limits. Indeed, for $s<r$ the projective gradient zero set has dimension at least $Nr-2s-1$ for each sum, and upper semicontinuity of fiber dimension for the projective incidence of vanishing gradients preserves this lower bound. Bounded local maps preserve norm limits and product factorizations. This proves the inclusion, with the zero-summand case immediate.

## Newtonian application

Take $N\ge6$ labeled particles of arbitrary positive masses in dimension 2 or 3, in laboratory coordinates with Newtonian attraction. Normalize the total mass and gravitational constant to one. In mass coordinates $x_i=\sqrt{m_i}q_i$ evolve pure unit vectors by $\exp(-itH_h/h)$ with the form Hamiltonian

$$
H_h=-\tfrac12 h^2\Delta_x-\sum_{i<j}\frac{m_im_j}{|q_i-q_j|}.
$$

Write $\psi_h(t)$ for the resulting vectors. Assume the initial Husimi probability laws converge weakly to a probability with strictly positive continuous density on collision-free phase space for Liouville volume, conditional volume on an energy shell, or conditional volume on the regular part of a fixed energy and angular momentum level. Take any nonempty compact $J\subset\mathbb R\setminus\{0\}$.

Fix any universal prefix-free machine $U$ with positive integer outputs, with universality by fixed simulation prefixes. Define

$$
M_U(r)=\sum_{u\,\mid\, U(u)\ \mathrm{halts},\ U(u)\ge r} 2^{-|u|}.
$$

**Theorem 2 (conditional on the dynamical inputs below).** There is $c>0$ independent of $r$ such that for every positive integer $r$

$$
\liminf_{h\downarrow0}\ \inf_{t\in J}
\operatorname{dist}(\psi_h(t),\mathcal F_r)^2
\ \ge\ c\, M_U(r).
$$

The same bound holds for distance to $\mathcal P_{r-1}$. In particular this applies to initially unentangled pure product families with independent standard Gaussian limiting positions and velocities. Such families exist by the one-particle coherent superposition construction following Theorem 1.1 of Paper V, followed by tensor products. The Gaussian refers to the limiting phase law.

**Dynamical inputs.** We use two OpenAI preprints of December 29, 2026.

* [Paper IV, *Universal computation and algorithmic randomness in Newtonian gravity*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf), Proposition 4.4(i), supplies simultaneous classical position signals for all particles on a time interval. Its varying-$Z$ settings include all laboratory levels above.
* [Paper V, *Newtonian explosions and superlinear escape in the semiclassical limit*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Newtonian-explosions-and-superlinear-escape-in-the-semiclassical-limit-December-29-2026/paper.pdf), Theorem 1.1 and Corollary 11.1, supplies sharp position convergence and almost sure exclusion of finite collisions. We use the open-set argument in the proof of its Theorem 12.3, retaining all particles simultaneously. Its Corollary 12.4 treats approximation across each fixed cut.

These are assumptions on the dynamics for this application. The upstream scattering paper [Paper II, *Symplectic approximation and scattering in the Newtonian three-body problem*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Symplectic-approximation-and-scattering-in-the-Newtonian-three-body-problem-December-29-2026/paper.pdf) reports computer assistance. The proof of Theorem 1 and the border rank argument above are independent of those inputs.

**Proof of Theorem 2.** For each halting program $u$ let $m=U(u)$ and take $D_u$ to be the least power of two at least $2^{2|u|}m^{N-1}$. Use one prefix-free machine that reads $u$, then exactly $\log_2 D_u$ further bits encoding a label $z$, and prints an injective encoding of $(u,z)$. The domain is prefix-free because the first programs are prefix-free and their suffix lengths are fixed on halting.

Enclose the positive part of $J$ in a compact positive interval, and likewise treat the negative part by time reversal. By Paper IV there are disjoint sets of complete launches in a common compact regular region, one set per extended program, on which the first position coordinates of all particles decode the specified word throughout the interval. Each lies strictly inside the corresponding open decoding bands in absolute value. The reference volume of each launch set is at least a common positive constant times $2^{-|u|}/D_u$. Taking the positive minimum of the limiting density there gives the same form of probability bound. Use the smaller constant if both time directions occur.

At particle $i$ take $P_{i,u,z}$ to be multiplication by the indicator of the union of these open bands for the word encoding $(u,z)$, tested on $|q_{i1}|$. Distinct words give orthogonal projections. For any finite list of programs and all their labels, for all sufficiently small $h$, uniformly in $t\in J$,

$$
\left\|\left(\bigotimes_iP_{i,u,z}\right)\psi_h(t)\right\|^2
\ge \frac{b\,2^{-|u|}}{D_u},
$$

with $0<b\le1$ independent of the list. In fact each joint event is an open set of finite configurations, hence open also in the one-point compactification. Along any sequence of times tending to a point of $J$, Paper V and the open-set inequality give the classical lower bound in the limit inferior. Halving that bound and using compactness and finiteness proves the assertion.

For all sufficiently long programs we have

$$
D_u b\,2^{-|u|}\ge C_N m^{N-1} .
$$

Consequently for all sufficiently large $r$ every program with output $m\ge r$ meets the estimate, since there are only finitely many shorter programs. Apply Theorem 1 with $w=b2^{-|u|}$ separately to every program in a finite subset of this tail. Their projections $Q_u$ are mutually orthogonal. For every $\phi\in\mathcal F_r$ this gives

$$
\|\psi_h(t)-\phi\|^2\ge
\sum_u\|Q_u(\psi_h(t)-\phi)\|^2
\ge \frac b{16}\sum_u 2^{-|u|},
$$

with both sums over that finite subset. Take the infima and limit inferior before exhausting the tail. This proves the bound for large $r$. Extraction at larger dimension implies extraction at smaller dimension by local coordinate projections. Since the universal tail is positive at each finite threshold and at most one, decreasing the constant covers all smaller $r$. $\square$

**Consequence.** Given *any* computable positive integer sequence $r_j$, for all sufficiently large $j$ and then all sufficiently small $h$ depending on $j$, every vector within norm $2^{-j}$ of $\psi_h(t)$, uniformly for $t\in J$, admits exact local conversion to every $N$-party pure state of local dimension $r_j$. Indeed a machine reading $1^j0$ and printing $r_j$ gives $M_U(r_j)\ge c'2^{-j}$ by a fixed universal simulation prefix. The squared radius $2^{-2j}$ is eventually smaller than the bound of Theorem 2. The maps may depend on the vector and the desired output. The conclusion supplies no rate for the semiclassical limit and makes no assertion about a mixed input.