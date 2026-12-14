# Hilbert embeddings for finitely supported Gromov–Wasserstein spaces with arbitrary masses

Let $\mathcal X_n$ consist of isometry classes of probability metric spaces with at most $n$ support points. Isometries must preserve the measure, and points of zero mass are discarded. We use the Gromov–Wasserstein distance with the normalization

$$
d_p(X,Y)=\min_{\pi\in\Pi(\mu,\nu)}
\left(\sum_{i,a,j,b}\pi_{ia}\pi_{jb}|D_{ij}-E_{ab}|^p\right)^{1/p},
$$

where $X=(D,\mu)$ and $Y=(E,\nu)$ in distance matrix notation and $\Pi$ denotes couplings. The triangle inequality follows by gluing couplings over the common marginal and using Minkowski. Zero distance forces a measure-preserving isometry since the support of a coupling with zero error pairs points bijectively.

**Theorem.** For all $n\ge2$ and $1\le p<\infty$,

$$
\boxed{c_2(\mathcal X_n,d_p)\le (Cpn)^{Cn}.}
$$

Here $c_2$ is the least distortion into Hilbert space. The same bound with $p=1$ holds for Gromov–Prokhorov distance. For either metric, even the subspace of two-point spaces of diameter at most one has no bi-Lipschitz embedding into any finite-dimensional Euclidean space.

No bound on diameters or lower bound on atom masses is required for the positive result. For a related quotient construction for uniform measures on a fixed number of points see [Hohmeier, Fraiman and Moosmueller](https://arxiv.org/abs/2606.10295). With variable masses one must also control transport between different weight vectors, changes of support size and approximate symmetries. We use local models by finite group quotients and combine them by induction on support size.

## 1. Alignments near a fixed support size

Fix $j\ge2$, let $A=\mathcal X_{j-1}$ and take $X\in\mathcal X_j\setminus A$. Write $\lambda(X)=d_p(X,A)$ and define the metric of row differences

$$
r_X(i,h)=\left(\sum_l\mu_l|D_{il}-D_{hl}|^p\right)^{1/p}.
$$

For distinct $i,h$ this is positive by considering $l=i$. Merging atom $i$ into $h$ costs at most $2\mu_i^{1/p}r_X(i,h)$ by using this deterministic coupling and summing the contributions when precisely one sampled point equals $i$. Thus

$$
\lambda(X)\le 2\min(\mu_i,\mu_h)^{1/p}r_X(i,h).
\tag{1}
$$

In fact $\lambda(X)>0$. For a coupling of cost $\delta$ with any $Y=(E,\nu)$ put

$$
e_{ia}=\left(\sum_{l,b}\pi_{lb}|D_{il}-E_{ab}|^p\right)^{1/p}.
$$

Each $i$ can choose a partner $a(i)$ with $e_{i,a(i)}\le\delta/\mu_i^{1/p}$ by averaging. If two choices agree then $r_X(i,h)\le e_{i,a(i)}+e_{h,a(h)}$, which gives a positive lower bound on $\delta$ depending only on $X$. This proves positivity when $Y\in A$.

Suppose next that $Y\in\mathcal X_j$ and $\delta=d_p(X,Y)\le\lambda(X)/(100j)$, and use an optimal coupling. The same argument and (1) force a bijection. Label $Y$ by this choice, so $e_{ii}\le\delta/\mu_i^{1/p}$. Put $\theta=\delta/\lambda(X)$. The reverse triangle inequality on the coupling gives

$$
|r_Y(i,h)-r_X(i,h)|\le e_{ii}+e_{hh}\le4\theta r_X(i,h).
\tag{2}
$$

For $i\ne h$, $r_X(i,h)\le e_{ih}+e_{hh}$, so $e_{ih}\ge r_X(i,h)/2$. As $\sum\pi_{ia}e_{ia}^p=\delta^p$, we obtain

$$
\pi_{ih}\le(4\theta)^p\min(\mu_i,\mu_h),\qquad
\pi_{ii}\ge\mu_i/2,\qquad
|\nu_i-\mu_i|\le 4j\theta\mu_i .
\tag{3}
$$

In particular the last estimate uses $(4\theta)^p\le4\theta$. The diagonal terms and the off-diagonal error bound give respectively

$$
\|D-E\|_{p,\mu\otimes\mu}\le4\delta,\qquad
\left(\sum_{i,h}\pi_{ih}r_X(i,h)^p\right)^{1/p}\le2\delta .
\tag{4}
$$

## 2. A metric on labelled parameters

For vectors $w$ with sum zero let $N_X(w)$ be the minimum cost of a nonnegative flow on the complete directed graph with divergence $w$ and edge costs $r_X(i,h)^p$ for $i\ne h$. This is a norm by reversal, addition and scaling of flows and strict positivity of the finitely many edge costs. For probability vectors $\alpha,\beta$ on the same labels,

$$
N_X(\alpha-\beta)^{1/p}
\le W_{p,r_X}(\alpha,\beta)\le j N_X(\alpha-\beta)^{1/p}.
\tag{5}
$$

Here $W_{p,r_X}$ is ordinary transport with ground metric $r_X$. A coupling gives a flow. Conversely remove cycles and decompose a flow into simple paths from surplus to deficit by repeatedly subtracting the available amount along such a path. Sending that mass directly costs at most $j^{p-1}$ times its path cost by the triangle inequality and Hölder. Keep the common mass stationary.

Define a metric on pairs of labelled arrays and probability vectors by

$$
\rho_X((E,\alpha),(F,\beta))
=\|E-F\|_{p,\mu\otimes\mu}+N_X(\alpha-\beta)^{1/p}.
$$

If $Y=(E,\alpha)$ and $Z=(F,\beta)$ are labelled so that their masses and row metrics are within factors $1/2,2$ of those of $X$, then

$$
d_p(Y,Z)\le Cj\rho_X(Y,Z).
\tag{6}
$$

Indeed first change the masses on $E$ from $\alpha$ to $\beta$. For a coupling $\sigma$ of these masses and two independent draws $(i,h),(l,b)$ from it, split

$$
|E_{il}-E_{hb}|\le|E_{il}-E_{hl}|+|E_{hl}-E_{hb}|.
$$

The first term has $L_p$ norm given by the transport cost to power $1/p$ for $r_Y$, and the second uses the same row differences weighted by $\beta$ in place of $\alpha$. Their sum is at most a universal constant times $(\sum \sigma_{ih} r_X(i,h)^p)^{1/p}$. Use (5), then change $E$ to $F$ under the identity coupling with weights $\beta$, costing at most $4\|E-F\|_{p,\mu\otimes\mu}$.

## 3. Approximate symmetries and a local quotient

Choose $\eta=c j^{-4}$ with a sufficiently small universal $c>0$. Consider the open ball $\mathcal B=B(X,\eta\lambda(X))$ in $\mathcal X_j$. Label each member by any one alignment of Section 1 with $X$. In particular each mass and each nonzero row distance differs from the corresponding parameter of $X$ by a factor whose logarithm has absolute value at most $8j\eta$.

For each pair $Y,Z$ in this ball apply Section 1 with center $Y$, using $\lambda(Y)\ge(1-\eta)\lambda(X)$ and $d_p(Y,Z)\le2\eta\lambda(X)$. The alignment gives a permutation $g$ relabelling $Z$. By (4) and (5),

$$
\rho_X(Y,gZ)\le C d_p(Y,Z).
\tag{7}
$$

Indeed the two terms are bounded first for $\rho_Y$ by (4) and the first inequality in (5), and replacing the weights and the row metric by those of $X$ costs a universal factor. By (2) and (3), comparing $X$ to $Y$, then $Y$ to $gZ$, then $gZ$ to $gX$, shows that $g$ changes the logarithms of the masses and of positive row distances of $X$ by at most $C_0j\eta$.

Let $\Gamma\le S_j$ be generated by all such permutations. Although a product may be long, on the set of labels and separately on the set of ordered distinct pairs, each orbit under the generators and their inverses has a connected graph with at most $j^2$ vertices. Thus for **every** $h\in\Gamma$, the logarithms of the masses and positive row distances of $hX$ differ from those of $X$ by at most $C_0j^3\eta$. Choose $c$ small enough that the parameters of $hY$ for all $Y\in\mathcal B$ are within factors $1/2,2$ of those of $X$. Also $\rho_X(hY,hZ)\asymp\rho_X(Y,Z)$ with universal constants for arbitrary labelled parameters, by permuting the flows and weights in the definitions.

Consequently

$$
\bar\rho(Y,Z)=\max_{h\in\Gamma}\rho_X(hY,hZ)
$$

is an invariant metric comparable to $\rho_X$. Give the orbit space of labelled parameters under $\Gamma$ its quotient metric $\delta_\Gamma$ induced by $\bar\rho$. The assignment of an orbit to each chosen labelling in $\mathcal B$ satisfies

$$
(Cj)^{-1}d_p(Y,Z)\le \delta_\Gamma([Y],[Z])\le C d_p(Y,Z),
\tag{8}
$$

by (6) for every relabelling in $\Gamma$ and (7) for a suitable one.

We record two consequences of this model.

* The ball $\mathcal B$ embeds into Hilbert space with distortion $P\le Cj^C$. Each of the two parameter norms has dimension at most $j^2$ and therefore embeds linearly in Euclidean space with distortion at most $j^2$. For instance, choose a basis of unit ball vectors maximizing absolute determinant. Every vector in the unit ball has basis coefficients bounded by one by determinant replacement, and the triangle inequality gives the other comparison with Euclidean coefficient norm. Taking the $1/p$ power of a Euclidean metric gives a Hilbertian metric. For $p>1$ this follows by integrating squared distances $2(1-e^{-t\|u-v\|_2^2})$ against $t^{-1-1/p}\,dt$, which gives a constant times $\|u-v\|_2^{2/p}$. Each integrand is a squared Hilbert distance by the Gaussian kernel expansion, and subtracting the feature at zero gives square-integrable vectors in the direct integral. The two Hilbert maps combine by orthogonal sum. Apply the [finite orbit distortion theorem](FiniteOrbitDistortion.md) to $\bar\rho$ and $\Gamma$, at a further cost $O(\sqrt{\log(2j!)})$, then use (8).
* Inside $\mathcal B$, a subset with distances at least $\eta\lambda(X)/1000$ has cardinality at most $M=(Cj)^{Cp j^2}$. All the chosen labels are in a $\rho_X$-ball of radius $6\eta\lambda(X)$ about $X$ by (4) and (5). By (6) the parameters are separated by at least $\eta\lambda(X)/(1000 Cj)$. Cover the norm ball in the matrix factor at a relative radius $c'/j$ and the norm ball in the mass factor at a relative radius $(c'/j)^p$. Taking $c'$ small enough, each product piece contains at most one point. The count follows from the volume bound $(1+2/u)^l$ for covering a norm ball of dimension $l$ at relative radius $u$, using maximal separated sets.

## 4. Combining the support sizes

We give the gluing argument because the full space need not be doubling. Suppose the lower stratum $A$ admits a Hilbert embedding $f$ with distance bounds $1/D,1$, where $D\ge1$. In this section $d=d_p$ and $\lambda(x)=d(x,A)$. Outside $A$ put $r_x=\eta\lambda(x)/10$. Select a maximal family of pairwise disjoint open balls $B(x_i,r_i/8)$ with $r_i=r_{x_i}$, by maximality under inclusion of families. Put

$$
h_i(x)=(1-d(x,x_i)/r_i)_+.
$$

Outside $A$ some $h_i(x)\ge1/2$. Indeed the corresponding small ball about $x$ meets a selected one unless already selected, and $|r_x-r_i|\le(\eta/10)d(x,x_i)$ makes their radii comparable within a factor two. When $h_i(x)>0$, $r_x/2\le r_i\le2r_x$ and $d(x_i,x)<2r_x$. The centers with this property are mutually at distance at least $r_x/16$, by disjointness of the small balls. The packing estimate in Section 3 with center $x$ shows that there are at most $M$ of them.

Set $L=\lceil\log(2M)\rceil$ and define $w(x)$ by normalizing $(h_i(x)^L)_i$ to have Euclidean norm one. For $d(x,y)\le r_x/10$ we have

$$
\|w(x)-w(y)\|_2\le C L d(x,y)/r_x .
\tag{9}
$$

Indeed the union of the active coordinate sets has size at most $2M$, with $r_i\asymp r_x$. For nonnegative $a,b$,
$|a^L-b^L|\le L|a-b|\max(a,b)^{L-1}$. Apply Hölder on these coordinates to bound the norm of the unnormalized difference by

$$
\frac{CLd(x,y)}{r_x}(2M)^{1/(2L)}
\big(\|h(x)^L\|_2+\|h(y)^L\|_2\big)^{1-1/L},
$$

where powers are coordinatewise. Normalization costs at most twice the reciprocal of the larger norm, which is at least $2^{-L}$. This gives (9).

Choose $a_i\in A$ with $d(a_i,x_i)\le2\lambda(x_i)$, and define

$$
E(x)=\sum_i w_i(x)^2 f(a_i)
$$

outside $A$, extending by $f$ on $A$. For every $a\in A$ with $d(x,a)\le2\lambda(x)$,

$$
\|E(x)-f(a)\|\le C\lambda(x),
\tag{10}
$$

since all contributing anchors lie within $C\lambda(x)$ of $x$. If $d(x,y)\le r_x/10$ outside $A$, subtract the same anchor value from both sums and apply (9) with
$\sum_i|w_i(x)^2-w_i(y)^2|\le2\|w(x)-w(y)\|_2$. Thus $E$ is Lipschitz with constant $CL/\eta$ for such pairs. For other pairs $\lambda(x)+\lambda(y)\le C d(x,y)/\eta$ by the Lipschitz property of $\lambda$, and (10) gives the same conclusion, including pairs meeting $A$.

On $B(x_i,r_i)$ take a local Hilbert embedding $F_i$ with distance bounds $1/P,1$ and $F_i(x_i)=0$. Form the orthogonal sum

$$
J(x)=\bigoplus_i w_i(x)(r_i,F_i(x))
$$

with zero blocks where $h_i=0$ and zero on $A$. Its norm is at most $C r_x$, where $r_x=0$ on $A$. For pairs with $d(x,y)\le r_x/10$ outside $A$, splitting the difference into the weight change and the map change shows that the Lipschitz bound is $CL$, by (9) and $\|F_i\|\le r_i$. A block active at just one endpoint costs at most $\sqrt2 r_i$ times its weight change. For other pairs use the norm bound and $r_y\le r_x+(\eta/10)d(x,y)$.

For $x\notin A$ and every $y$,

$$
\|J(x)-J(y)\|\ge \frac{c'}P\min(r_x,d(x,y)).
\tag{11}
$$

In a block active at both points the difference controls $w_i(x)\|F_i(x)-F_i(y)\|$ up to a factor two, since its first component controls $r_i|w_i(x)-w_i(y)|$ and $\|F_i(y)\|\le r_i$. If the block is active only at $x$ it contributes at least $w_i(x)r_x/2$. Sum squares and use $\sum_iw_i(x)^2=1$.

Consider $E\oplus J$. If $d(x,y)\ge C_1D(\lambda(x)+\lambda(y))$ for a sufficiently large constant $C_1$, (10) and the lower bound for $f$ give separation at least $d(x,y)/(2D)$. Otherwise take $\lambda(x)\ge\lambda(y)$ by symmetry and apply (11) to get separation at least $c''\eta d(x,y)/(PD)$. The distortion is therefore at most $C L P D/\eta^2$. Since $L\le Cp j^2\log(2j)$, the cost of this step is at most $Cp j^C$ times the previous distortion. Starting with the singleton $\mathcal X_1$ proves the stated estimate.

## 5. Gromov–Prokhorov distance

Use the formulation as the least $\epsilon$ admitting a relation $R\subseteq X\times Y$ and a coupling $\pi$ such that $\pi(R)\ge1-\epsilon$ and

$$
|D_{ij}-E_{ab}|\le2\epsilon
\qquad((i,a),(j,b)\in R).
$$

This is the usual Gromov–Prokhorov distance by the coupling characterization in a common ambient space. Indeed one may join each related pair by an edge of length $\epsilon$ and take the shortest path metric, since the inequality prevents any shortcut on either side. In the reverse direction take all pairs at ambient distance at most $\epsilon$. See also [Löhr on the relation with the box metric](https://arxiv.org/abs/1111.5837).

Here $\lambda(X)$ for a space of size $j$ is positive and is at most both the smallest mass and the smallest nonzero distance. For the upper estimates one can discard one atom and reassign its mass, or merge two closest atoms. For positivity, at error less than both the smallest mass and half the smallest distance, the relation must meet every row and no two rows can share a column.

On the ball of radius $\eta\lambda(X)$ every element has exactly $j$ atoms. For any two members the same argument at their own distances from $A$, each at least $(1-\eta)\lambda(X)$, forces the optimal relation to be a bijection. Thus on the ball the distance is the quotient by $S_j$ of the labelled metric

$$
\max\{\tfrac12\|D-E\|_\infty,\tfrac12\|\mu-\nu\|_1\}.
$$

Indeed the maximum coupling mass on a prescribed bijection is the sum of the paired minimum masses. This normed model has dimension at most $2j^2$. The finite orbit theorem yields polynomial local distortion as above, and lifting to representatives aligned to the center gives the same local packing estimate with $p=1$. Section 4 applies verbatim.

## 6. Failure of finite-dimensional embeddability

Fix $p$ and choose $t>0$ small. For every $\alpha=4^{-l}$ with integer $l\ge1$ and $\alpha\ge t^p$, take two atoms of masses $\alpha,1-\alpha$ at distance $t/\alpha^{1/p}\le1$. Their $d_p$ distances to the one-point space are at most $2t$. If $\beta\le\alpha/4$, every coupling places mass at least $3\alpha/4$ on the pair consisting of the smaller atom of the $\alpha$-space and the larger atom of the $\beta$-space. It places at least $1-\alpha-\beta\ge1/2$ on the two larger atoms. Comparing these two pairs gives $d_p\ge (3/8)^{1/p}t$. Thus the packing number at a fixed relative scale is unbounded as $t$ decreases to zero.

For Gromov–Prokhorov distance take masses $t,1-t$ and vary the interpoint distance in $[1/2,1]$ at spacing $3t$. All spaces lie within $t$ of the one-point space and distinct members have distance at least $t$, since any smaller error forces a bijection. In both constructions one can center the ball at a member of the family at the cost of doubling its radius. This contradicts Euclidean volume packing for any fixed finite target dimension and distortion.
