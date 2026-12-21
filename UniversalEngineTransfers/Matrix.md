# Exact sublevel topology from a single cost matrix

A scalar function on a compact semialgebraic space can be converted into an expected cost of two independent finite random variables. On any prescribed bounded range this preserves the homotopy types of all sublevels and their inclusion maps through one common comparison. The alphabet sizes depend on a triangulation. We give no polynomial bound for producing it.

## The matrix theorem

Let $K$ be a nonempty finite simplicial complex with vertices $V$ and nonempty maximal faces $\mathcal F$. Write $s=\max_{F\in\mathcal F}|F|$. Realize $|K|$ inside the probability simplex on $V$ by requiring support in a face. Let $f_j$ for $1\le j\le m$, $m\ge1$, be continuous functions affine on each simplex, taking values in $[0,M]$. Write $a_{jv}=f_j(v)$ and $A_j(p)=\sum_v p_v a_{jv}$ on the whole simplex.

Fix a common upper limit $T\ge M$. Choose $L>(s+1)T$. Use the matrices

$$
C^j_{vF}=a_{jv}+L\mathbf 1_{v\notin F}.
$$

The two distributions $p,q$ range over $V,\mathcal F$ respectively. For every threshold vector $t$ with $t_j\le T$ define

$$
X_t=\{p\in|K|: f_j(p)\le t_j\ \forall j\},
\qquad
Y_t=\{(p,q): p^\top C^j q\le t_j\ \forall j\}.
$$

**Theorem.** There is a single continuous map $Y_{(T,\ldots,T)}\to |K|$ restricting to a homotopy equivalence $Y_t\to X_t$ at every such $t$. In particular it induces isomorphisms of homology persistence modules in every degree, with any fixed coefficients. The assertion also holds after restricting the row distributions to any coordinate face, using the corresponding restriction of $|K|$.

**Proof.** Let $b(p)=\min_{F\in\mathcal F}\sum_{v\notin F}p_v$. The image of $Y_t$ under row projection equals

$$
Z_t=\{p:A_j(p)+Lb(p)\le t_j\ \forall j\}
$$

because the same minimizing face works for all $j$. This projection is a homotopy equivalence. Indeed its fibers are convex, and one can use the approximate section proof in [Binary witnesses](Binary.md), Step 1. Explicitly take weights proportional to $[\delta+b(p)-\sum_{v\notin F}p_v]_+$, where $[x]_+=\max(x,0)$. These selectors simultaneously increase the allowed levels by at most $L\delta$. Retracting that enlarged set into $Y_t$ for small $\delta$ via a neighborhood retraction and interpolating as in Step 1 proves the assertion. All sets here are compact semialgebraic.

Now put $w_v=[p_v-b(p)]_+$ and $D=1-\sum_v w_v$. For any minimizing face $F$ every outside weight vanishes and

$$
D\le (|F|+1)b(p)\le (s+1)T/L<1.
$$

The distribution $r(p)=w/(1-D)$ lies in $|K|$. Also

$$
A_j(r(p))-A_j(p)\le MD\le Lb(p).
$$

Indeed the initial distribution is a mixture of the retained law and a discarded law of mass $D$. Along the segment $p_u=(1-u)p+ur(p)$ the same face witnesses $b(p_u)\le(1-u)b(p)$. Thus $A_j(p_u)+Lb(p_u)\le A_j(p)+Lb(p)$ for every $j$. This gives a strong deformation retraction $Z_t\to X_t$, fixing $|K|$ wherever defined. Composing projection with $r$ proves the theorem. The formula is independent of all thresholds, so the comparisons commute strictly with inclusions. No absent row letter is introduced. $\square$

## Range and sharpness

The strict inequality in the universal bound matters. For $s\ge1$ take the boundary of the simplex on $s+1$ vertices, with every cost zero and $T>0$. Then $b(p)=\min_v p_v\le1/(s+1)$. At $L=(s+1)T$ the projected sublevel $Z_T$ is the full simplex and the matrix sublevel is contractible. The input sublevel is a sphere of dimension $s-1$.


## Compact semialgebraic input

Let $W$ be a nonempty compact semialgebraic set and $f:W\to\mathbb R$ a continuous semialgebraic function. By the [triangulation theorem for scalar functions in Coste's notes](https://perso.univ-rennes1.fr/michel.coste/polyens/RASroot.pdf#page=9), there is a finite triangulation $h:|K|\to W$ with $f\circ h$ affine on simplices. Subtract the minimum of $f$, shifting all thresholds by the same amount. The theorem with $m=1$ now yields a single nonnegative matrix and the common comparison $h\circ r\circ\mathrm{pr}_1$ on any prescribed bounded range. A range reaching the maximum records the entire varying part of the filtration. Above the chosen range the matrix can develop additional changes.

The scalar triangulation step does not assert simultaneous linearization of general vector-valued semialgebraic functions. The matrix theorem already applies to vectors supplied on a common triangulation.

## Finite diagrams of subcomplexes

Let $(K_\alpha)$ be any finite family of subcomplexes of $K$ ordered by inclusion. Barycentrically subdivide $K$. Its new vertices are nonempty faces $\sigma$ of $K$. Assign cost zero in coordinate $\alpha$ exactly when $\sigma\in K_\alpha$, and cost one otherwise. The zero set in that coordinate is precisely the subdivision of $K_\alpha$, since a simplex is a chain of faces. Use $T=1$ and impose threshold zero in coordinate $\alpha$ and one elsewhere. If $K_\alpha\subseteq K_\beta$, then $C^\beta\le C^\alpha$ entrywise, so the corresponding matrix spaces are nested despite the different threshold vectors. The common comparison therefore realizes the entire inclusion diagram by homotopy equivalences, including arbitrary intersections obtained by several simultaneous zero thresholds.

The construction expresses filtering by numerical inequalities and filtering by subcomplex membership with the same two probability distributions. Its hypotheses concern the chosen presentation. In particular the matrix need not have rational entries when critical levels are irrational.
