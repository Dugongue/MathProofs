# Prescribing point existence on all rational members of one Lefschetz pencil

**Theorem.** Fix a finitely generated field $F$ of characteristic zero and a computably enumerable set $S\subseteq\mathbb Q$. There exist a smooth hypersurface $H\subseteq\mathbb P^n_{\mathbb Q}$ and two independent rational linear forms $u,v$ giving a Lefschetz pencil
$$
H_t=H\cap\{u=tv\},\qquad H_\infty=H\cap\{v=0\},
$$
with the following simultaneous properties.

* **Every** rational member, including infinity, is smooth, geometrically integral, of dimension at least three and has ample canonical bundle.
* The common base locus has points in every completion of $\mathbb Q$ and a zero-cycle of degree one.
* For every $t\in\mathbb P^1(\mathbb Q)$ and every intermediate field $\mathbb Q\subseteq E\subseteq F$,
$$
H_t(E)\ne\varnothing \quad\Longleftrightarrow\quad t\in S.
$$

Thus one can prescribe the solubility set exactly, with no deleted rational parameters. In particular for a computably enumerable complete subset of the integers, the failures of the Hasse principle in this one pencil are co-computably enumerable complete on integer parameters over $\mathbb Q$. They survive the étale Brauer–Manin obstruction. The same statement holds over every number field contained in $F$.

The proof takes as inputs [Jaswal–Ryan, Theorem A](https://hexagonmath.org/pdf/2612.01489v1), [Poonen, Theorem 1.3](https://arxiv.org/abs/0712.1782) and [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem B and the positivity of (1.2)](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). The latter preprint supplies the arithmetic bound used to remove unwanted points. This is an existence proof. Numerical bounds on degree and dimension are not asserted.

## 1. An initial scheme and two linear forms

Write $K$ for the number field of constants of $F$. Choose a smooth projective geometrically integral model $M/K$ of $F$ by resolution, permitting the point when $K=F$. Choose a finite extension $L/K$ with $M(L)\ne\varnothing$ by taking a closed point. For **every** proper scheme $Z/\mathbb Q$ we have
$$
Z(F)\ne\varnothing\quad\Longrightarrow\quad Z(L)\ne\varnothing
$$
by Lang–Nishimura applied after base change of the rational map $M\dashrightarrow Z_K$. One can also restrict to a smooth curve through the chosen smooth point meeting the domain of the map and extend by properness. In dimension zero the claim is immediate. Thus it suffices to arrange rational witnesses on $S$ and exclude $L$-points outside $S$.

By Davis–Putnam–Robinson–Matiyasevich, the computably enumerable integer pairs $(a,b)$ with $b\ne0$ and $a/b\in S$ are a projection of an integer polynomial zero set. Use the Diophantine definition of $\mathbb Z$ over $L$ from Jaswal–Ryan on all integer variables, and add $bt=a$ and an inverse for $b$. This gives an affine scheme $V/L$ whose $L$-point image under $t$ is precisely $S$. Take its projective closure in a product $\mathbb P^1\times\mathbb P^m$ and use Poonen's theorem for the open $V$ in that closure. It gives a projective scheme $Y/L$ with a map to $\mathbb P^1_L$ having $L$-point image exactly $S$ and no $L$-point above infinity. The empty set can also be handled by taking $Y$ empty.

Put
$$
W=\mathbb P^1_{\mathbb Q}\times_{\operatorname{Res}_{L/\mathbb Q}\mathbb P^1_L}
\operatorname{Res}_{L/\mathbb Q}Y
$$
using the diagonal map. Weil restriction here is projective by descent of the exterior product of conjugate ample bundles over a Galois splitting field. For rational $t$ including infinity, a point of $Y_t(L)$ gives a rational point of $W_t$, and a point of $W_t(L)$ gives a point of $Y_t$ over $L\otimes_{\mathbb Q}L$, hence over $L$ by multiplication.

Embed $W$ by a graph in $\mathbb P^1\times\mathbb P^m$, enlarging $m$ as needed. Choose a rational homogeneous form $Q$ of degree $e>0$ in the second factor with no $L$-point on its zero locus. For example choose a rational prime unramified in $L$, hence nonsquare there, and recursively combine coordinate pairs by $A^2-pB^2$, padding with zero coordinates to a power of two. Under the embedding by $\mathcal O(1,e)$ the two sections $t_0 Q,t_1 Q$ are independent linear forms on the ambient projective space and give the chosen projection at all $L$-points of $W$.

In a disjoint coordinate line add a finite reduced scheme $Z$ whose points are the roots of
$$
(x^2-p)(x^2-q)(x^2-pq)(x^3-p)
$$
where $p,q$ are distinct primes unramified in $L$, $p\equiv1\bmod8$, $q\equiv1\bmod 8p$. Such primes exist by Dirichlet. No root belongs to $L$ by valuation at primes over $p,q$. Over each odd completion away from $pq$, one of $p,q,pq$ is a square by reduction and lifting. At $p,q$ use the congruences and reciprocity, at two use $p\equiv1\bmod8$, and at infinity use positivity. There are points of degrees two and three. Extend the two linear forms to vanish on the line. Call the resulting forms $u,v$, the union $T=W\sqcup Z$ and its ambient space $\mathbb P^q$ (from now on $q$ denotes dimension). Enlarge linearly to $\mathbb P^n$ with $n>2q+3$ and $n\ge5$, extending the forms. Write $\Lambda_t$ for the hyperplane of parameter $t$ and $\Lambda_*$ for the common codimension-two space.

We construct $H$ through $T$ with $H(L)=T(L)$, with smooth pencil base, and without rational critical values. This will suffice by the preceding arguments.

## 2. The linear system

Choose $a$ large enough that the space $V_a$ of homogeneous forms of degree $a$ vanishing on $T$ generates its twisted ideal sheaf, separates second jets at every point outside $T$ and simultaneously at any two distinct points outside $T$. For the jet statements start with generators at a common degree $a_0$. At one point multiply a generator nonzero there by forms giving arbitrary Taylor coefficients through order two. At a pair, multiply additionally by the cube of a linear form vanishing at the other point but not at this one, then interchange the roles. Degree $a\ge a_0+5$ suffices.

Set $r=\dim V_a$ and $m=r+5n+2$. Choose integral linear forms $L_i$ for $1\le i\le m$, with any $n+1$ independent, such that no forest of $2n-1$ edges on the indices admits a projective line where the used forms are all nonzero on restriction and proportional across edges. For fixed forest and line, restriction to binary forms is surjective for each vertex. After rooting each tree the proportionalities cost one dimension per nonroot vertex. The lines vary in dimension $2n-2$, strictly below the number of conditions. Thus the projected bad sets have proper closures, which a rational choice avoids. Clear denominators.

For a large positive integer $D$ use the family
$$
G=\sum_{i=1}^m F_i L_i^D,\qquad F_i\in V_a,\qquad H=\{G=0\}.
$$
The parameter space is affine space $\mathcal A$ of dimension $N=mr$ with respect to a fixed integral basis of forms over $\mathbb Q$. Impose that every $r$ of the $F_i$ span $V_a$. This is open dense. Off $T$ the family separates jets as above, since at any point some $L_i$ is nonzero. For a pair the same $L_i$ may be chosen nonzero at both by $m>2n$. Hence general $H$ and its restriction to $\Lambda_*$ are smooth off $T$ by Bertini.

At a point of $T$ the first derivatives of $G$ span at least $n-q$ directions by the normal linear coordinates to $\mathbb P^q$ and any summand with nonzero $L_i$. On $\Lambda_*$ at least $n-q-2$ directions remain. These counts exceed $q$, so incidence dimension gives smoothness of both loci also on $T$. For singularities of $H\cap\Lambda_t$ on $T$ we have at least $n-q-1$ derivative conditions and a point-parameter space of dimension at most $q+1$. This excludes all such singularities for general choices. A smooth base excludes singularities there for every member, since the differential along $\Lambda_*$ is already nonzero.

## 3. Avoiding every rational critical value

Over $\mathbb P^n\setminus(T\cup\Lambda_*)$ each point $P$ determines a unique member $\Lambda_{t(P)}$. The incidence of parameters in $\mathcal A$ and points $P$ with $G|_{\Lambda_{t(P)}}$ singular at $P$ is a vector bundle over this open set of points. Indeed vanishing of the value and the $n-1$ tangential derivatives gives $n$ independent linear equations by jet separation. Thus the incidence $I$ is geometrically integral of dimension $N$.

Its projection to $\mathcal A$ is dominant and generically of degree at least two. Here are details to ensure the degree assertion. Pick two points off $T\cup\Lambda_*$ with distinct parameters. In local coordinates $(t,z_1,\ldots,z_{n-1})$ for the pencil projection, prescribe at each the two-jet
$$
(t-t(P))+\sum z_j^2
$$
in a local frame centred at that point. The Jacobian with respect to $(t,z)$ of the incidence equations $G=G_{z_1}=\cdots=G_{z_{n-1}}=0$ is invertible there. By the complex implicit function theorem both points persist in disjoint neighbourhoods with distinct parameters as coefficients vary on a common analytic open. This implies dominance and degree at least two, since a nonempty analytic open meets every nonempty Zariski open of the affine space.

For general coefficients every singularity is an ordinary double point, since degenerate Hessian imposes an additional condition on $I$ by second-jet separation. Two distinct singular points on the same member have incidence dimension at most
$$
N+(1+2(n-1))-2n=N-1
$$
by simultaneous first-jet separation. Over a nonempty open of $\mathcal A$, the map from $I$ is finite étale of degree at least two by generic finiteness and characteristic zero. One can also see finiteness by using the projective incidence of all point-parameter pairs, since the cases on $T$ and on the base have already been excluded. The pencil there is Lefschetz, with distinct critical values.

Hilbert irreducibility gives a rational coefficient tuple in this open over which the incidence fibre is a single closed point of degree at least two. Its critical values are distinct, hence form a single Galois orbit of the same size. A transitive permutation group of degree at least two has a derangement by the fixed-point average. By Chebotarev there is a finite prime $\ell$ where Frobenius acts without a fixed point on this orbit, omitting the finitely many primes of bad reduction of the orbit. Thus this tuple has no critical value in $\mathbb P^1(\mathbb Q_\ell)$.

The same property persists in an $\ell$-adic neighbourhood. Indeed over the finite étale open the incidence of critical values is isomorphic to $I$ after shrinking if necessary, since the values are distinct. Alternatively the critical values are the zeros of the discriminant of the hyperplane sections, computed in each standard pencil chart. Nonvanishing for all $\mathbb P^1(\mathbb Q_\ell)$ persists by compactness. Scale the rational tuple to an integral one, which does not affect any sections or their singularities. All integral tuples in some fixed congruence class modulo $\ell^k$ around it therefore have no rational critical values. This congruence class has positive density in growing integer grids. It may depend on $D$, which will be fixed before taking the grid limit.

## 4. Excluding unwanted $L$-points

We record the required arithmetic argument. For each $s\le m$ and nonzero $z_i\in L$ summing to zero with no proper nonempty zero subsum, one has
$$
h([z_1:\ldots:z_s])\le C(1+R(z)),
$$
where $h$ is absolute logarithmic height and $R(z)$ is the sum of $\log\#\kappa(w)/[L : \mathbb Q]$ over finite places where the valuations are not all equal. The constant depends only on $m,L$. For $s=2$ this is immediate. For $s\ge3$ apply the cited Theorem B to the hyperplane of zero sum with coordinate boundary. The pair is of log general type, with $s$ hyperplanes in general position on $\mathbb P^{s-2}$. We verify that a point without a vanishing proper subsum is in the required geometric open.

Normalize $z_s=1$. For a positive-dimensional integral complex subvariety meeting the torus and not contained in a proper subsum hyperplane, consider its logarithmic Gauss map, taking a smooth torus point to the translated tangent plane. If the map were not generically finite, a curve with constant translated tangent plane $V$ would pass through a general point. At a zero or pole of some coordinate on its smooth projective model the nonzero vector of orders lies in $V$, by taking residues of the linear combinations of $dz_i/z_i$ annihilating $V$. Some fixed nonzero integral vector $w$ then belongs to the translated tangent plane generically, since these are countably many closed incidence conditions over $\mathbb C$. The derivation $z_i\mapsto w_i z_i$, with $w_s=0$, preserves the ideal by tangency. Applying successive powers to $\sum z_i$ and inverting the Vandermonde matrix on the distinct weights forces a zero subsum in each weight class, a contradiction. Thus the Gauss map is generically finite. On a resolution with reduced inverse image of the coordinate boundary a simple normal crossings divisor, the top wedges of the logarithmic differentials give log canonical sections defining its Plücker coordinates. Hence the log canonical bundle is big. This proves the geometric-open assertion. Theorem B with degree bound one now gives the inequality since $L$ is fixed and the truncated count is $R(z)$ up to a bounded error.

Take the parameters on the grid $\{1,\ldots,R\}^{N}$. Suppose the spanning condition holds and $P\in H(L)\setminus T(L)$. At most $r-1$ of the $F_i(P)$ and $n$ of the $L_i(P)$ vanish. Partition the more than $4n$ surviving terms $z_i=F_i(P)L_i(P)^D$ into minimal vanishing subsums. In each block,
$$
R(z)\le m((a+1)h(P)+\log R+O(1)).
$$
Indeed, normalize the coordinates locally to be primitive. A difference of valuations requires positive valuation of some surviving form or linear factor. For a degree-$a$ integral form $Q$ of coefficient size $O(R)$ and any global representative $x$ of $P$ with $Q(x)\ne0$, the local nonnegative order is $w(Q(x))-a\min_i w(x_i)$. Its weighted sum over finite places is at most $a h(P)+\log R+O(1)$ by the product formula and the archimedean triangle inequality. The fixed linear forms contribute $h(P)+O(1)$ each. The exponent $D$ has no effect on this truncated count.

Joining each block by a tree gives a forest from which we can retain $2n-1$ edges because each block has size at least two. For every edge put $t_{ij}=L_i(P)/L_j(P)$. Then
$$
D h(t_{ij})\le h(z_i/z_j)+h(F_j(P)/F_i(P))\ll 1+h(P)+\log R,
$$
since the last form ratio has height at most $a h(P)+\log R+O(1)$. The rows $L_i-t_{ij}L_j$ have rank $n$, as they kill $P$ and their kernel cannot contain a line through $P$ by the forest condition. The maximal minors of $n$ independent rows therefore give $P$. By the determinant height bound $h(P)\le\sum h(t_{ij})+O(1)$ over those rows. We obtain
$$
(D-A)h(P)\le B\log R+C'+D C''
$$
with all constants independent of $D,R,P$.

There are $O(\exp(cT_0))$ points of $\mathbb P^n(L)$ of height at most $T_0$ for a fixed $c$. Normalize one coordinate to one, then count possible minimal polynomials of the other entries, of degree at most $[L : \mathbb Q]$ and coefficients bounded by $2^{[L : \mathbb Q]}\exp([L : \mathbb Q]T_0)$ by Mahler measure. Fix $D$ large enough that $D>A$, $cB/(D-A)<1$ and $D+a>n+1$. Therefore a set of $o(R)$ points contains all possible unwanted points for this grid. Each point outside $T$ excludes at most $R^{N-1}$ grid vectors since it imposes a nontrivial linear condition on the parameters. The remaining Zariski bad locus from Sections 2–3 costs $O_D(R^{N-1})$ vectors by the polynomial grid zero bound. Altogether the exclusions cost $o(R^N)$ vectors, so some vector remains in the positive-density congruence class of Section 3. This gives the required pencil with $H(L)=T(L)$.

## 5. Conclusion

Every rational member is a smooth hypersurface of degree $D+a$ in $\mathbb P^{n-1}$, geometrically integral by projective intersection and with ample canonical bundle by adjunction. Points over $L$ on a member must belong to $W$ since $Z(L)$ is empty, and the projection on $W(L)$ is given by $u,v$ without base points. Thus Section 1 proves precisely the asserted equivalence. The included $Z$ gives a point everywhere locally and a zero-cycle of degree one on the base.

For any of the number fields under consideration, geometric Lefschetz gives trivial geometric fundamental group, Picard group generated by the hyperplane class, and trivial geometric Brauer group by degree-two weak Lefschetz with finite coefficients and the Kummer sequence. Hochschild–Serre therefore gives only constant Brauer classes. Every adelic point is orthogonal by reciprocity. Every finite étale torsor comes from the base field, hence can be twisted to have a section, along which the adelic point lifts preserving orthogonality by functoriality. This proves the assertion about étale Brauer–Manin.
