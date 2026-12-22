# A single strict replicator game with a noncomputable three-dimensional rotation set

We fix **all** payoffs and the three polynomial observables. The variable in the first theorem is just a direction of support in three-space. In the second it is a smooth restriction on a neighborhood of the same sink. In the third, samples of the support function encode the failure of exact index coding and the instability of bimatrix games.

The source of the dynamics is [Yuan and Sun, *The arithmetical complexity of attraction in multipopulation replicator flows*](https://hexagonmath.org/pdf/2612.05790v1), abbreviated M. We also use [Yuan and Sun, *Undecidability of attraction in bimatrix replicator dynamics*](https://hexagonmath.org/pdf/2612.05984v1), abbreviated B, and [Nunley, *Prime spectra of nonlinear index codes at rate three*](https://hexagonmath.org/pdf/2612.05482v2), abbreviated P. Both dynamical constructions use the form of Hooper's theorem recorded in [Ganz, Theorem 8.13](https://hexagonmath.org/pdf/2612.00734v1). The coding problem is studied in [Ganz, *Finite attainment and prime spectra in index coding*](https://hexagonmath.org/pdf/2612.03101v1).

## Theorem 1. Global invariant measures and support functions

There is one finite rational binary-action game with strict unilateral comparisons against pure profiles, a unique sink, and three rational polynomial observables $f=(f_0,f_1,f_2)$ with the following properties. Write $X$ for the product of the probability intervals, $\phi$ for the replicator flow and

$$
\mathcal R=\left\{\int_X f\,d\mu \mid \mu\ \text{is an invariant probability on }X\right\},
\qquad h(c)=\max_{z\in\mathcal R} c\cdot z.
$$

The compact convex body $\mathcal R\subset\mathbb R^3$ has Turing degree exactly that of the halting problem under approximation in Hausdorff distance by finite rational sets. In fact testing $h(c)=0$ is computably enumerable complete on an effectively indexed family of rational vectors with first two coordinates bounded and last coordinate $-1$. On this family an explicit positive rational gap separates the two outcomes at each input. The zero set of the three observables contains all pure profiles.

### The fixed game

We record the exact inputs from M. Index the primes by $p_i$ starting at $i=0$. Fix a universal enumeration $(W_e)$ of the computably enumerable subsets of the nonnegative integers. Fix a computable bijection $i=\langle e,j,l\rangle$ with triples of nonnegative integers and let

$$
S=\{p_{\langle e,j,l\rangle}: j\in W_e\}.
$$

Use one index $u$ in M for the enumerable set $\{i:p_i\in S\}$. Choose its rational payoff parameter $b_u$ from M (9). We use M's game from §§5–7, with no further changes. The replicator equation is $\dot x_i=x_i(1-x_i)$ times the expected gain of switching to action one. Denote the competitor probabilities by $x_1,\ldots,x_m$ and the capacity coordinate by $a$. Put $V=\prod x_i$. The sink content $K$ is $\{V=0\}$. It is Lyapunov stable by M §7.

Here and below $N_i=N(u,i)$ is the computable injection of M Lemma 3.1. We use the following consequences of the cited results.

* There is rational $0<\rho<1$ such that $\dot V<0$ on $\rho\le V<1$, by M (21) in forward time. The faces $V=0,1$ are invariant.
* Write $A$ for the maximal full invariant subset of $\{V\le\rho\}$. Every orbit in $A\setminus K$ has constant $a>0$. It satisfies $V\le C_0a$ and $\operatorname{dist}((2\pi a)^{-1},\mathbb Z)\le 1/(2\pi)$. For every $s>0$ a sufficiently small $\delta(s)>0$ excludes any entire backward orbit with $a\ge s$ and $0<V\le\delta(s)$ throughout. These are M Lemma 6.1, Proposition 6.2 and Theorem 4.1.
* When $a\le b_u$, the nearest integer to $(2\pi a)^{-1}$ on such an orbit is some $N_i$ with $p_i\notin S$, by M (H0) and (8). Conversely, for all sufficiently large $N_i$ with $p_i\notin S$ there is a nonempty compact invariant set in $A$ with $a=(2\pi N_i)^{-1}$ and

$$
V\ge \tfrac12\left(\frac{\kappa a}{m-1}\right)^m.
$$

Indeed M (H0) gives a strong solution. The nonexiting orbit in the proof of M Proposition 6.3 satisfies this bound by (24) and the bound $e^{-11/100}>1/2$. Its backward limit set retains the inequality, lies below $\rho$, and retains the fixed neutral parameter. We can decrease $\kappa$ to a positive rational lower bound here.

Fix once and for all a large integer $J$ beyond those finite exceptions, with $(2\pi J-2)^{-1}<b_u$. All subsequent effectiveness assertions concern this one game, with this fixed constant. For any pair $e,j$ we can find arbitrarily many $l$ with $N_{\langle e,j,l\rangle}\ge J$ by injectivity.

### Isolating directions

For each $N\ge J$ take rational endpoints $r_N,s_N$ giving a closed interval $I_N=[r_N,s_N]$ whose interior contains the whole band $|(2\pi a)^{-1}-N|\le1/(2\pi)$ and which lies strictly inside $|(2\pi a)^{-1}-N|<1/3$. These intervals are effectively obtainable by rational approximation, are disjoint and tend to zero. Set

$$
W=V(1-V),\qquad f=W(1,a,a^2),\qquad
c_N=(-r_Ns_N,r_N+s_N,-1).
$$

Then $c_N\cdot f=W(a-r_N)(s_N-a)$. Every invariant probability gives zero mass to $\rho\le V<1$. Points there are nonrecurrent by the strict derivative and forward invariance of the lower region, so this follows from Poincaré recurrence. By invariance and countably many rational times almost every orbit outside $V=1$ stays in $A$ for all time. Thus a positive integral requires a band with nearest integer $N$ as above. Conversely an invariant probability on the compact witness set exists by taking a weak limit of time averages, and gives a strictly positive integral. At $N=N_i\ge J$ the precise conclusion is

$$
p_i\in S\Rightarrow h(c_N)=0,\qquad
p_i\notin S\Rightarrow h(c_N)\ge\eta_N>0.
$$

Here $\eta_N$ can be any positive rational below

$$
\frac{1-\rho}{2}
\left(\frac{\kappa}{2\pi N(m-1)}\right)^m
\left(\frac1{2\pi N}-r_N\right)
\left(s_N-\frac1{2\pi N}\right).
$$

The zero vector belongs to the body by a pure profile. Three distinct witness parameters give linearly independent vectors by Vandermonde, so the body has interior. On inputs $i$ with $N_i\ge J$ the zero test is exactly membership in $S$ under prime indexing. Padding by $l$ preserves completeness. A Hausdorff approximation with sufficiently small error relative to $\eta_N/\|c_N\|$ decides this test.

### Upper bound on the degree

It suffices to give a uniform semidecision of $h(c)<r$ for rational $c,r$. This holds exactly when for some positive integer $T$ the average of $c\cdot f$ over $[0,T]$ is less than $r$ at every starting point. One direction follows by integration against invariant measures and compactness. Otherwise choose longer and longer integer intervals violating the strict bound. A weak limit of their empirical measures is invariant by translation of the interval and has integral at least $r$. The finite-time strict test is semidecidable by compactness and effective approximation of the flow on the cube. Explicitly, polynomial coefficient bounds give speed and Lipschitz bounds, hence Euler error bounds on a fixed interval by summing local quadratic errors with the Lipschitz growth factor. The integral is an extra coordinate and a finite rational mesh controls initial points by the same growth bound. This argument requires no orbit samples for the proof.

The halting oracle therefore approximates $h$ on all rational directions. To recover the body take a mesh in a known bounding cube and a fine rational net of the unit sphere. Retain points whose tested support inequalities hold to a tolerance covering mesh and approximation errors. The support function is Lipschitz with constant bounded by the radius of the cube. Thus all retained points satisfy every unit support inequality up to an error tending effectively to zero. Projection onto a closed convex set identifies the greatest positive violation with distance to it, and the mesh approximates every point of the body. This proves the upper bound. ∎

## Theorem 2. A lattice of stable sets and a complete attraction test

In the same fixed game write $L_N=(A\setminus K)\cap\{a\in I_N\}$. For **every** subset $U$ of the integers from $J$ onward put

$$
A_U=K\ \cup\ \bigcup_{N\in U}L_N.
$$

All these sets are compact, invariant and Lyapunov stable. On indexing just the nonempty layers the family is an inclusion copy of a power set with intersections and finite unions preserved. Moreover

$$
A_U\text{ attracts a neighborhood uniformly}
\quad\Longleftrightarrow\quad
A_U\text{ is isolated invariant}
\quad\Longleftrightarrow\quad
\{N\ge J:N\notin U,\ L_N\ne\varnothing\}\text{ is finite}.
$$

For the specific uniformly decidable choices of $U$ below, these tests are $\Sigma^0_3$-complete. Each tested set is the maximal invariant subset of a closed region defined by one polynomial inequality and one computable smooth equality. Equality between two such invariant sets is $\Pi^0_2$-complete.

**Proof.** First retain all layers of index greater than some $M\ge J$ and an arbitrary selection from $J$ through $M$. Build a continuous threshold $q(a)$ equal to $\rho$ on the retained intervals and near zero, and a fixed $0<\delta<\rho$ on the deleted intervals and above the largest interval. Interpolate only in the open gaps disjoint from every permitted band, including the gap between the bands of index $J-1$ and $J$. Choose the start of the constant tail near zero inside the gap below $I_M$ at some $s>0$ and take $\delta\le\delta(s)$.

The points with entire past in $V\le q(a)$ are exactly the indicated union with $K$. Indeed any such exterior orbit lies in $A$ by the forward boundary derivative. Its capacity is constant, cannot occupy the interpolations and cannot remain under the smaller threshold by the choice of $\delta$. Conversely all retained points qualify. They lie strictly inside the region by the boundary derivative, and the union is compact as an intersection of closed past constraints. It is invariant. The backward-orbit criterion M Lemma 2.1 proves attraction.

For general $U$, take the decreasing intersection of these finite-deletion choices agreeing with $U$ through $M$. This gives exactly $A_U$, compact and invariant. It is stable because each neighborhood contains an entire approximant by compactness, and that approximant is stable. If only finitely many nonempty layers were removed, the set already equals a finite-deletion approximant. Otherwise each neighborhood contains disjoint compact invariant witnesses from omitted bands of arbitrarily large index by Theorem 1, since $V\le C_0a$ and $K=\{V=0\}$. No such neighborhood isolates or attracts. The lattice assertion follows from disjointness.

Here are effective choices avoiding any need to invert a general computable injection. For given $e,j$ choose $l$ by search until $N_{\langle e,j,l\rangle}\ge J+e+j$. Denote this selected index by $n(e,j)$. The image of this injective map is decidable by the displayed bound. The layer there is nonempty exactly when $j\notin W_e$. Delete the selected indices for one $e$ and keep all others. Attraction is precisely cofiniteness of $W_e$, complete by M §3. Equality with the all-retained set is precisely $W_e=\mathbb N_0$, a complete universal-existential test by enumerating each integer once it receives a witness. Pairwise equality is in that class as a nonempty differing layer is witnessed by one selected index and nonenumeration.

To see the smooth description, choose positive disjoint open neighborhoods of the closed intervals $I_N$ still within their one-third bands. On each omitted interval take a nonnegative smooth bump positive on that interval supported in its neighborhood. Add a smooth cutoff positive above the gap immediately above $I_J$ and zero on the retained range, making sure it covers all bands of smaller index and the possible band about zero in the reciprocal variable. Multiply the $N$th bump by a computable positive rational making all derivatives through order $N$ bounded by $2^{-N}$. This is possible using rational rescalings of the standard bump $\exp(-1/(1-x^2))$ on $|x|<1$ extended by zero, whose derivative bounds follow by bounding powers times a decaying exponential. The sum $g_U$ is uniformly computable with all derivatives by these tail bounds. Take the region

$$
V\le\rho,\qquad V g_U(a)=0 .
$$

Constancy of the exterior capacity and the gaps prove the claimed description. ∎

## Theorem 3. One graph, one rotation set and a family of strict bimatrix games

There is a single undirected rate-three index instance of missing degree at most four and an effective sequence of strict rational bimatrix games $B_i$ such that for each $i$ with $N_i\ge J$ the following statements are equivalent.

1. The graph attains rate three at some positive width over the prime alphabet $p_i$.
2. It does so with a prime-field linear encoder.
3. The unique sink content of $B_i$ is Lyapunov stable.
4. That content attracts, with the robust local power-exponential estimate of B Lemma 10.2.
5. $h(c_{N_i})=0$.
6. Removing layer $N_i$ leaves the all-retained invariant set unchanged.

In every bimatrix game here all orbits except one corner approach the content. In the negative case there is an exterior orbit converging to that content in backward time as well. On the positive cases neither the minimum unrestricted successful width nor the first infeasible certificate level of B §10 is bounded by any total computable function of the index. 

**Proof.** Apply P Theorems 1 and 4 to $S$. The undirected graph preserves the eventual divisor in both models, so positivity of the divisor gives precisely the first two tests. Apply the effective form of Hooper's theorem in Ganz Theorem 8.13 to the procedure waiting for $p_i$ to enter $S$. Use B Theorems 1.3 and 9.1 on the resulting machine. Mortality gives attraction and the robust estimate by B Proposition 10.3 and Lemma 10.2. Immortality gives the exterior backward orbit and instability. The last two tests follow from Theorems 1 and 2.

For either certificate a total computable upper bound from $i$ would decide the complete set by finite search. At a fixed width the alphabet and all tables are finite, and a certificate level is a finite rational linear feasibility test as in B §10. In particular no total computable function of the rational support direction and its stated positive gap bounds either search on positive instances. ∎
