# Directed girth on an abelian ring of orbits

**Theorem.** Let a finite abelian group act by automorphisms on a finite simple loopless digraph of order $n$ and minimum outdegree $k>0$. Suppose its $r\ge3$ orbits admit a cyclic ordering such that each arc stays in its orbit or goes to the next orbit. Then the directed girth is at most $\lceil n/k\rceil$. Orbit sizes, internal arc sets and forward arc sets may all vary.

This extends the two-orbit argument of *Directed girth with two abelian orbits* to cyclic systems of arbitrary length with internal arcs. For background on cyclic layers see [Cinna Davis's project](https://itsdavis.com/solved-conjectures/results/caccetta-haggkvist/). We use [Kneser's addition theorem](https://arxiv.org/abs/1303.3539). The unrestricted Caccetta–Häggkvist conjecture remains open.

## Encoding the degrees

We use the following consequence of Kneser. If a sum in $P+Q$ has exactly one representation $p+q$, then $|P+Q|\ge |P|+|Q|-1$. Indeed let $K$ stabilize $P+Q$. For each nonzero $z\in K$, at least one of $p+z$ and $q-z$ is missing from its respective set. This gives at least $|K|-1$ omissions in total from the two coset enlargements. Now apply $|P+Q|\ge |P+K|+|Q+K|-|K|$.

Write $L=\lceil n/k\rceil$ and suppose no cycle has length at most $L$. Write $m=|G|$, and choose an origin $v_i$ in each orbit of size $n_i$, with indices modulo $r$. Let $A_i$ and $X_i$ consist of the displacements $g\in G$ giving arcs from $v_i$ to $g v_i$ and $g v_{i+1}$ respectively. Displacements add along walks. A nonempty return to the initial orbit with total displacement zero produces a cycle of at most the walk length.

Take $A$ of largest size among the $A_i$. For every subgroup $J$,
$$
1+L|A\cap J|\le |J|.
$$
Indeed zero has just the all-zero representation in the sum of $L$ copies of $(A\cap J)\cup\{0\}$. Kemperman–Scherk applied successively gives the bound, since uniqueness persists for each prefix.

By equal fiber sizes the degree in orbit $i$ is
$(n_i|A_i|+n_{i+1}|X_i|)/m\ge n/L$.
In particular all $X_i$ are nonempty. Summing after division by $n_{i+1}$ gives
$$
\sum_i |X_i|/m\ge r(r-1)/L+r(1/L-|A|/m)>r(r-1)/L.
$$
Here each sum $\sum_i n_{i+j}/n_{i+1}$ is at least $r$ by AM–GM, and the coefficient of the internal ratio is positive. Thus $L\ge r$.

## Compressing the possible returns

We use the following consequence of Kneser. If a sum in $P+Q$ has exactly one representation $p+q$, then $|P+Q|\ge |P|+|Q|-1$. Indeed let $K$ stabilize $P+Q$. For each nonzero $z\in K$, at least one of $p+z$ and $q-z$ is missing from its respective set. This gives at least $|K|-1$ omissions in total from the two coset enlargements. Now apply $|P+Q|\ge |P+K|+|Q+K|-|K|$.

Write $L=rT+e$ with $T\ge1$ and $0\le e<r$. Let $U=A\cup\{0\}$, $D=\sum_i X_i$, $V=D\cup rU$, where multiples denote repeated sumsets and $0U=\{0\}$. Then
$$
Z=D+(T-1)V+eU
$$
omits zero. Each representation can be ordered as complete laps from the orbit of $A$, followed by internal steps there, discarding zero padding.

Quotient by the translation stabilizer $H$ of $Z$. Write primes for images and set
$$
M=m/|H|,\quad b=|U'|-1,\quad s=\sum_i|X_i'|,\quad w=|V'|-1.
$$
The sum $Z'$ is aperiodic and omits zero since $Z$ is a union of whole cosets. In particular $0\notin D'$. All summands occurring in $Z'$ are aperiodic since their periods survive addition. Kneser's bound for an aperiodic sum, applied first to $D'$ and then to $Z'$, gives
$$
w\ge |D'|\ge s-r+1,\qquad
M\ge s-r+2+(T-1)w+eb\ge T(s-r+1)+1+eb. \tag{1}
$$
Coset counting in the degree estimate gives
$$
s>r(r-1)M/L,\qquad
s\ge r^2M/L-r|A|/|H|. \tag{2}
$$

**If $b=0$**, then $A\subseteq H$, so $s>(r^2M-r)/L$. Since $s\ge r$, (1) gives $M\ge T+1$. Hence $s>r$ by $L\le rT+r-1$, and (1) improves to $M\ge2T+1$. But
$$
T((r^2M-r)/L-r+1)+1\ge M
$$
throughout this range. The left slope exceeds one and at the endpoint this reduces to $r^2(2T+1)-r\ge(r+1)L$, whose slack is at least $(r-1)^2$. This contradicts (1).

**If $b\ge1$**, then $M\ge 2T+e$. For $T=1$ this follows directly from (1). Otherwise $V'$ is aperiodic and $w\ge2$, because for any nonzero $u\in U'$ it contains $0,u,2u$, and a two-element set of this form would be a subgroup. Apply the middle bound of (1) to get the claim. Now
$$
T(r(r-1)M/L-r+1)+1+e>M.
$$
Again the left slope exceeds one. At $M=2T+e$ this reduces to
$T(r-1)(rT+(r-1)e)>(2T-1)(rT+e)$, immediate for $r\ge3$. Equations (1) and (2) contradict this, completing the proof.

## Sharpness and scope

On $\mathbb Z/r\mathbb Z\times\mathbb Z/q\mathbb Z$ take all arcs to the next layer, and optionally add the step $+1$ within each of a nonempty proper subset of layers, with $q>r$. Translation on the second coordinate gives the required action. The minimum degree is $q$ and girth is exactly $r$. The proof uses the fact that all forward steps can be reordered into complete laps. Branching between several successor orbits remains outside this argument.
