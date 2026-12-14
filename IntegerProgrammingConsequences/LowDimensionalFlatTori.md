# Near-linear target dimension for flat tori at sharp distortion

**Theorem.** Every $n$-dimensional Euclidean flat torus admits an embedding in $\mathbb R^{O(n\log(2n))}$ of distortion $O(\sqrt n)$. The constants are independent of the aspect ratio of the lattice.

We strengthen the target dimension conclusion of [Sharp Hilbert distortion of flat tori](SharpFlatTori.md). The distortion order agrees with the [Khot–Naor lower bound](https://arxiv.org/abs/math/0510547). We prove an existence theorem and make no optimality assertion for dimension.

A direct net of an elongated torus at the scale of its smallest loop can be arbitrarily large. We first rescale the orthogonal blocks of a lattice filtration so that all the quotient tori have bounded geometry. Only the weights on the output coordinates will remember the original scales. A single net can then control all large displacements, while the directions of short displacements in nested quotients can be encoded by successive angles.

## 1. A smooth map at unit scale

Write $\tau(D)$ for the minimum normalized covolume of a nonzero sublattice of a Euclidean lattice $D$. Call $D$ stable if $\det D=\tau(D)=1$. Write $\delta_D(x)$ for distance to $D$. We use two consequences of the companion proof for a stable lattice of dimension $m\le n$.

* The covering radius is at most $C\sqrt m$ and the shortest nonzero lattice vector has length at least one.
* There is a random $Z\in D^*$ with $\mathbb E ZZ^{\mathsf T}\preceq C I$ and
$$
\mathbb E |e^{2\pi i\langle Z,x\rangle}-1|^2\ge c\min\{1,\delta_D(x)^2\}.
$$

These are (4)–(6) there, from the torus lift, Gaussian smoothing and slicing. The lift uses the optimal-form argument of [Letwin, Reis and Rothvoss, Appendix A](https://hexagonmath.org/2612.01564v1).

We claim that there is a smooth periodic map $h_D$ to a real space of dimension polynomial in $n$, satisfying

$$
c_1\min\{1,\delta_D(x-y)\}\le
\|h_D(x)-h_D(y)\|\le C_1\delta_D(x-y),\qquad
\|\mathrm d^2 h_D\|\le B
\tag{1}
$$

where $B\ge1$ is polynomial in $n$ and the last norm is the bilinear operator norm, uniformly in the base point.

Replace $Z$ by zero when its length exceeds $A\sqrt n$. The loss in squared distance is at most $4C/A^2$ by the trace bound. Fix $A$ so that a constant lower bound survives whenever $\delta_D\ge1/8$. Take $M$ independent draws from the resulting distribution and use the complex characters divided by $\sqrt M$ as coordinates, viewed over the reals. For $M$ polynomial in $n$ we can ensure simultaneously that the empirical second moment has operator norm at most $C+1$ and the empirical squared distances from zero are bounded below by a positive constant on a fixed fine net of points with $\delta_D\ge1/8$.

Indeed, Hoeffding's inequality applied to each matrix entry with tolerance $1/n$ gives failure probability at most $2n^2\exp(-c_2 M/n^4)$. A net with fixed mesh $\eta$ in this part of the torus has size at most $(1+2C\sqrt n/\eta)^n$ by packing shortest representatives. Squared distances are averages of numbers in $[0,4]$, so a union bound with a fixed positive tolerance suffices. The second moment bound gives the uniform Lipschitz estimate by differentiation. Taking $\eta$ sufficiently small extends the lower bound throughout this part. Distances depend only on differences.

For $0<\delta_D(x)<1/8$ take the least positive integer $l$ with $l\delta_D(x)\ge1/8$. A shortest representative of $x$ multiplied by $l$ has length less than $1/4$ and is still shortest. The triangle inequality and translation invariance give the lower estimate at $x$ by dividing the bound at $lx$ by $l$. Finally the frequency cutoff gives $B=1+4\pi^2 A^2 n$. This proves (1). In particular the singular values of every differential lie in $[c_1,C_1]$.

## 2. One normalization for all the quotients

Start from $D_1=\Lambda$ in $V_1=\mathbb R^n$. At step $j$ choose a primitive sublattice $N_j$ attaining $r_j=\tau(D_j)$, of rank $k_j$ and span $E_j$. Project $D_j$ onto $V_{j+1}=V_j\ominus E_j$ to get $D_{j+1}$. End with $V_{s+1}=0$. Write $P_j$ for the orthogonal projection onto $V_j$. We have $r_{j+1}\ge r_j$, since lifting a sublattice of the quotient and adjoining $N_j$ multiplies the two covolumes.

Define $T$ by multiplication by $1/r_j$ on each orthogonal block $E_j$. All $L_j=TD_j$ are stable. Indeed $N_j/r_j$ is stable, and stability passes from a primitive section and its orthogonal quotient to the whole lattice. The full covolumes multiply, while the covolume of any sublattice is at least the product for its intersection and its projection, since projection may shorten perpendicular volumes. Apply this backwards, with determinant one for the zero space.

Use the map

$$
\Phi(x)=\bigoplus_{j=1}^s \sqrt{k_j}\,r_j\, h_{L_j}(P_jTx).
$$

It is periodic under $\Lambda$. The upper Lipschitz bound is $C_1\sqrt n$ since $\|P_jT\|=1/r_j$ and $\sum k_j=n$.

For the lower bound write $z=T(x-y)$ and $b_j=\delta_{L_j}(P_jz)$. Choose representatives $v_j$ of $P_jz$ modulo $L_j$ going backwards from $v_{s+1}=0$, always projecting to the representative already chosen. If $b_j<1/4$, choose the shortest representative. Its projection is shortest and unique because $L_{j+1}$ has minimum length at least one in positive dimension, and $b_{j+1}\le b_j$. Thus it agrees with the previous choice. Otherwise lift the prescribed representative and adjust the $E_j$ component by the stable section $N_j/r_j$ to length at most $C\sqrt{k_j}$. In both cases

$$
\|P_{E_j}v_j\|^2\le C_2 k_j\min\{1,b_j^2\}.
$$

The vector $T^{-1}v_1$ represents $x-y$ modulo $\Lambda$. Summing its squared block lengths and applying (1) gives

$$
\delta_\Lambda(x-y)^2\le C_2\sum_j k_j r_j^2\min\{1,b_j^2\}
\le C_3\|\Phi(x)-\Phi(y)\|^2.
$$

The dimension $N$ of this map is polynomial in $n$.

## 3. A net for normalized secants

For $0<\epsilon<1/10$, the unit vectors parallel to differences of $\Phi$ have an $\epsilon$-net of size at most

$$
(C_4 n/\epsilon)^{C_4 n}.
\tag{2}
$$

We give details to keep the estimate independent of $r_s/r_1$. Write a unit secant as a direct sum of unit block directions times nonnegative coefficients of squared sum one. The coefficient vector can be covered with mesh $\epsilon/4$ in the unit sphere of $\mathbb R^s$. It suffices to approximate each nonzero block direction within $\epsilon/2$, by orthogonality. Use arbitrary fixed unit directions at zero blocks.

Let $a$ and $z$ now be shortest representatives of $Ty$ and $T(x-y)$ modulo $L_1$. Both have norm at most $C\sqrt n$. Block directions are those of

$$
h_{L_j}(P_j(a+z))-h_{L_j}(P_j a).
$$

Set $\gamma=c_5\epsilon/B$ for a sufficiently small constant $c_5$ so that $\gamma<1/4$. The indices with $b_j\ge\gamma$ form an initial segment. Record its length. Approximate $a,z$ in the ball of radius $C\sqrt n$ to precision $\xi=c_6\epsilon\gamma$ by ordinary Euclidean nets. In the initial segment the displayed vectors have lengths at least $c_1\gamma$ and change by at most $3C_1\xi$. Thus their unit directions are approximated within $\epsilon/2$, using the bound $2\|u-v\|/\|u\|$ for the distance between normalized nonzero vectors.

For the remaining suffix starting at $l$, take the shortest representative $w$ of $P_l z$ modulo $L_l$. Each $P_jw$ is shortest for $j\ge l$ since $\|w\|<1/4$. The nonzero projections end at some index $b$, which we also record, allowing an empty list. On this list use the directions of

$$
\mathrm d h_{L_j}(P_j a)\,u_j,\qquad u_j=P_jw/\|P_j w\|.
$$

The Taylor error after division by $\|P_jw\|$ is at most $B\gamma/2$. Approximating $a$ as above adds at most $B\xi$. Approximating each $u_j$ within $c_7\epsilon$ adds at most $C_1 c_7\epsilon$. By (1) and the normalization bound, choosing the constants sufficiently small gives the desired direction accuracy.

The simultaneous approximation of the $u_j$ uses only $O(n)$ angular parameters. Write $u_b=e_b$ and, going backwards,

$$
u_j=\sin(\theta_j)e_j+\cos(\theta_j)u_{j+1},
\quad e_j\in E_j,\quad \|e_j\|=1,\quad 0\le\theta_j\le\pi/2 .
$$

Use arbitrary $e_j$ for zero components. Net each sphere and angle with mesh $c_7\epsilon/(4n)$. Orthogonality keeps the approximants unit, and the error increases by at most three meshes per step. Since $\sum k_j=n$, these choices, the two index choices and all preceding nets satisfy (2), by the elementary sphere and ball packing bounds. The coefficients carry all dependence on the original scales.

## 4. Projection

Choose $\epsilon=1/(100\sqrt N)$ in (2). A matrix with $m$ rows and $N$ columns of independent centered Gaussian entries of variance $1/m$ sends every vector of the net to a vector of norm between $3/4$ and $5/4$ with probability at least $3/4$ for $m=\lceil C_8 n\log(2n)\rceil$ sufficiently large. Indeed the squared norm for any fixed unit vector is a chi-square variable divided by $m$, with tails at these fixed deviations bounded by $2e^{-cm}$ by the exponential moment bound. Apply a union bound and use that $N$ is polynomial in $n$.

The matrix also has Frobenius norm at most $2\sqrt N$ with probability at least $3/4$, by its second moment. For a realization satisfying both conditions the operator norm times the mesh is at most $1/50$, so every normalized secant is sent to a vector of norm between $1/2$ and $2$. Composition with $\Phi$ proves the theorem.

