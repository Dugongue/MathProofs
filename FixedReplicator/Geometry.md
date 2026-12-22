# Undecidable attraction under nearly uniform catalytic copying

A pair of individuals meets. The first copies just one coordinate of the second, who remains unchanged. With constant unit rates for the two coordinates, the population approaches independence and both marginals are conserved. Arbitrarily small rational variation of the copying rates permits undecidable stability, even when every initial distribution except one pure state approaches the designated set pointwise.

We work with the deterministic mass-action equation on the unit simplex. Attraction means uniform convergence in distance on a relative neighborhood. An invariant compact set is required to map onto itself at each positive time. Minimality is among nonempty compact invariant attracting sets.

## G1. Exact realization on the complete trajectories

For every rational bimatrix game $(A,B)$ of size $m\times n$ and rational $\epsilon>0$, there is an effective conservative bimolecular system on $mn$ species with all nontrivial copying rates in $[1,1+\epsilon]$. Its complete trajectories in the simplex are precisely the independent products of bimatrix replicator trajectories, after a common constant time change. On **every** forward trajectory ordinary matrix rank is constant at all finite times and nonnegative rank is nonincreasing.

**Proof.** Add constants separately to the tables so their entries belong to $[0,M]$ for some rational $M\ge1$, retaining the names $A,B$. This leaves replicator dynamics unchanged. Choose rational $h>0$ with $hM\le\epsilon$. For each ordered pair of species use the reactions

$$
(i,j)+(k,l)\longrightarrow(k,j)+(k,l),\qquad
(i,j)+(k,l)\longrightarrow(i,l)+(k,l)
$$

at rates $a_{kl}=1+hA_{kl}$ and $b_{kl}=1+hB_{kl}$ respectively, omitting unchanged outputs. Write $Z$ for the probability matrix, $x,y$ for its column-vector marginals, and set

$$
u_i=\sum_l a_{il}Z_{il},\qquad v_j=\sum_k b_{kj}Z_{kj},\qquad
s=\sum_i u_i,\quad t=\sum_j v_j .
$$

With time denoted by $\tau$, mass action gives

$$
\dot Z=u y^T+x v^T-(s+t)Z,\quad
\dot x=u-sx,\quad \dot y=v-ty .
$$

These equations conserve mass and have nonnegative inflow at each zero entry, hence give a global forward semiflow $S_\tau$. Subtraction gives the exact identity

$$
D=Z-xy^T,\qquad \dot D=-(s+t)D .
$$

Since $s+t\ge2$ and $D$ stays bounded, every complete trajectory has $D=0$. There the marginal equations are the replicator equations multiplied by $h$, and every such solution exists in both directions by invariance of all faces. The rank equals $1+\operatorname{rank}D$ because $Z\mathbf1=x$, $D\mathbf1=0$, and the columns of $D$ have sum zero. Finally, along a fixed solution the equation reads $\dot Z=P Z+Z Q^T$ with $P=u\mathbf1^T-sI$ and $Q=v\mathbf1^T-tI$. The fundamental matrices of $P,Q$ are nonnegative by their nonnegative off-diagonal generators. Left and right multiplication by these matrices transports any nonnegative factorization without adding factors. $\square$

## G2. A support-preserving phase map

For sufficiently small effective $h$, write $\phi_\tau$ for the replicator flow at speed $h$ and $J(x,y)=xy^T$. There is a continuous map $\pi$ from the full probability simplex to the product of marginal simplices satisfying

$$
\pi J=\mathrm{id},\qquad \pi S_\tau=\phi_\tau\pi,\qquad
\|S_\tau Z-J\phi_\tau\pi Z\|_1\le C e^{-2\tau}\|D(0)\|_1 .
$$

Each component of $\pi Z$ has exactly the support of the corresponding initial marginal. Thus $J\pi$ retracts the entire simplex onto the probability part of the Segre variety and commutes with the dynamics.

**Proof.** Use entrywise sum norms and their sum on pairs. Let $L\ge1$ bound the derivative norm of the speed-one replicator field on the product, obtainable by summing absolute polynomial coefficients of the derivatives. Decrease $h$ until $hL,hM\le1/4$. Write $w(\tau)=(x(\tau),y(\tau))$. Its velocity differs from the speed-$h$ field at $w$ by at most $4hM\|D(0)\|_1 e^{-2\tau}$ by substituting $Z=xy^T+D$ in the marginal equations. Each marginal contributes one direct term and one mean term. For fixed $r\ge0$ differentiate

$$
\phi_{r-\tau}w(\tau),\qquad \tau\ge r .
$$

The autonomous field terms cancel, leaving a derivative bounded in norm by

$$
4hM\|D(0)\|_1 e^{-2\tau+hL(\tau-r)}
$$

by the variational equation on the product simplices. For $r=0$ this proves uniform convergence to a continuous limit $\pi Z$. Time translation gives the intertwining identity, and on independent inputs the pulled-back pair is constant. For general $r$ the limit is $\phi_r\pi Z$, within $4hM e^{-2r}\|D(0)\|_1/(2-hL)$ of $w(r)$. The product map is 1-Lipschitz in these norms, proving the estimate with $C=1+4hM/(2-hL)$.

Zero marginal coordinates stay zero throughout the pullback. Each initially positive coordinate of $w$ is bounded below by its initial value times $e^{-hM\tau}$ by the copying equations. Its limiting phase coordinate cannot vanish, since that would force the corresponding coordinate of $w(r)$ to decay as $O(e^{-2r})$. $\square$

## G3. Simultaneous hardness on all matrix rank bounds

Mark one row and one column by stars. Take as phase space the full simplex, or its subset of ordinary rank at most $r$, or of nonnegative rank at most $r$, for any $r\ge1$. In all these spaces use the same target

$$
E=\{Z: \text{all two-by-two minors vanish},\ Z_{**}=0\}.
$$

For each prescribed rational $\epsilon>0$, attraction, minimal attraction and Lyapunov stability of $E$ are each $\Sigma^0_1$-hard by computable many-one reductions for the systems of G1. One reduction works simultaneously for every bound. Every orbit except the starred vertex approaches $E$ pointwise. In negative instances a complete orbit outside $E$ approaches it in both time directions.

**Proof.** Use the computable reduction of [Ganz, Theorem 8.13](https://hexagonmath.org/pdf/2612.00734v1#page=92) from empty-input nonhalting to immortality and [Yuan and Sun, Theorem 1.3](https://hexagonmath.org/pdf/2612.05984v1) from machines to rational games. Apply G1 with the choice of G2. All stated spaces are forward invariant by G1 and contain $J$ of the entire product. The nonnegative rank bound also defines a compact space, being the image of mixtures of $r$ independent distributions with simplex weights.

Write $K=\{(x,y):x_*y_*=0\}$. Then $E=J(K)$ since rank-one probability matrices are independent. G2 sends only the starred vertex to the starred pair, by support preservation. Hence Yuan and Sun's pointwise convergence away from that pair and G2 give the claimed pointwise convergence on the entire simplex.

For halting inputs $K$ is a minimal attractor. Pull back an attracting neighborhood by $\pi$. The estimate of G2 is uniform there since $\|D(0)\|_1\le2$, proving attraction of $E$. Uniform attraction implies stability by continuity on compact time intervals and compactness of $E$. Any proper attracting invariant subset of $E$ would restrict to one on the independent products and contradict minimality via the homeomorphism $J$ onto its image.

For nonhalting inputs Yuan and Sun give an exterior orbit approaching $K$ backwards. This orbit cannot be the stationary starred pair. Its independent product therefore approaches $E$ in both directions. Starting arbitrarily far in its past gives arbitrarily close initial points reaching a fixed positive distance from $E$, contradicting stability in every space under consideration. $\square$

The reduction varies the alphabet sizes. The rates may be required to lie within any given positive computable rational tolerance depending on those sizes, since the choice of $h$ follows construction of the tables.

**Fixed species corollary.** Replacing the game compiler in G3 by [F3](README.md) fixes the number of species, the reaction list, the target and all rank bounds under consideration simultaneously. Even the ordering of row-copying rates at each fixed catalyst column and column-copying rates at each fixed catalyst row is fixed, by the positive affine rescaling in G1.
