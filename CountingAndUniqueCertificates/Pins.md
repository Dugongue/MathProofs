# Off-constant coefficients of a pinned graph

Let $X$ be a graph on $[N]$, with a site for each point taking labels from $[N]$. Use a factor on every pair of sites requiring distinct labels and agreement of adjacency with $X$. At sites $j<i$ include a unary factor requiring label $j$, and at $i$ a unary factor requiring membership in $S$. Expand one independent choice of a label at each site and one satisfying label tuple at each factor. For each incidence use a distinct variable with exponent the site label minus its copy at the factor. Sum the resulting monomials to obtain $P=\sum c_a z^a$. This is a product of local sums. Take $m=N(N-1)+i$ variables and $D=1+2Nm$.

The constant coefficient counts automorphisms satisfying the unary tests and has unique evaluation exactly under two-sided GI, by [stabilizer counts](Transport.md). By contrast each of the following tasks has unique evaluation exactly under $\mathrm{PP}=\mathrm{UP}$.

1. Return the masses $b_j=\sum_{|\operatorname{supp}a|=j}c_a$.
2. Return $\sum_a c_a^2\prod_\ell(D+a_\ell)!$.

This includes every support and oscillator measurement in [the transfer theorem](Measurements.md). For the second task average the squared norms for the two signs and subtract $(D!)^m$. The counting upper bound is immediate by [coefficient extraction](Counting.md).

## Small support and variable flips

Take a graph $H$ on $v$ vertices with $e$ edges. Put $R=2v+1$ and $r=v+Re$. Make $3r+3$ pair roles for each vertex, each consisting of two data points labeled by a bit. Link any two roles for the same vertex by the matching of equal bits. For each edge make $R$ four-point roles indexed by the two endpoint bits. Link each such point to the indicated point of every corresponding endpoint role. Designate one zero point per vertex from one of its pairs and the zero-zero point from every four-point role. There are $r$ designated points.

Order the roles $1,\ldots,h$. With $M$ data points, add $h$ independent anchor blocks of size $L=M+4r+10$ with no edges among anchors. Link data role $j$ to all anchors in blocks $1,\ldots,j$. These are ordinary uncolored graphs. Independent flips of the vertex bits are automorphisms fixing all anchors.

Consider a site assignment with at most $r$ violated pair tests. At most $r$ target labels are missing, since each missing label is accounted for by a repeat and the number of repeats is at most the number of colliding pairs. Each image degree differs from the source degree by at most $2r$. Indeed comparing adjacency against the list of images costs at most $r$ failed comparisons, and replacing the repeats by the missing entries changes the sum by at most $r$. Data degrees in $[jL,jL+M]$ and anchor degrees at most $M$ force every data role into itself and anchors into anchors. Each variable has a pair role untouched by any failed pair, since at most $2r$ points are touched. Its bijection controls every other copy by the matching and both endpoints control every four-point role. Thus on data the map is exactly a flip vector.

Order the designated points first. Use $i=r+1$ and $i=1$, both with $S=[N]$, and for each form $\sum b_j t^j$ modulo $t^{r+1}$. Any violating pair needs a mismatched incidence, hence all contributing assignments have the form just proved. For fixed site labels the all-label unary factor contributes $1+(N-1)t$ wherever placed. A pin contributes $t$ exactly if the site moves and one otherwise. Without pins, for any fixed assignment of anchors into anchors the total pair factor weight is independent of the flip vector by composing all target labels with the corresponding automorphism. Summing over anchors therefore gives a common series $U$, with $U(0)>0$ by the identity. The pinned and unpinned series respectively equal
$$
U(t)\sum_{A\subseteq V(H)} t^{|A|+R\,|\{e:e\cap A\ne\varnothing\}|},
\qquad 2^v U(t)
\pmod {t^{r+1}} .
$$
Division recovers the entire indicated polynomial. The bins with all edges covered count vertex covers.

## Factorial weights and two visible labels

Fix a prime $p>5$ for which $6/5$ has order greater than $v$ modulo $p$. Set
$$
N=(2v+10)p+1,\qquad i=(v+2)p-2.
$$
Then $D-N+4\equiv0\pmod p$. Put the $v$ visible vertices at distinct indices $j<i$ congruent to $N-1$ modulo $p$. Call site $i$ the sentinel and the remaining vertices dummies. For each $h=0,\ldots,v$ build $X$ as follows.

* On the last three labels $x=N-2,y=N-1,z=N$ put only the edge $xz$ among them.
* Link the sentinel to all dummies and no visible vertex. Let the visible graph be $H$.
* Give each visible vertex enough dummy neighbors for its total degree to be $v+h$. All unspecified edges may be absent.

Use two queries with $S=\{s\}$ for $s=N-1,N-2$. Normalize the factorial sum by dividing out $(D+1-N)!$ per pair incidence, $(D+1-j)!$ per earlier pin and $(D+1-s)!$ for the sentinel. Each divides its individual factorial before reduction modulo $p$.

Expand the squared coefficients as pairs of choices with **identical differences** at every incidence. For a pair incidence with site label $a$ and factor label $u$ the normalized factorial is $(D+a-u)!/(D+1-N)!$. Its nonzero entries modulo $p$ lie on rows $1,2,3$ and columns $x,y,z$, giving
$$
A=\begin{pmatrix}2&-2&1\\0&2&-2\\0&0&2\end{pmatrix}.
$$
Indeed the successive factors begin at $-2,-1,0$ modulo $p$. This support restriction holds for both choices by equality of differences. At unary pins the choices have identical site labels. The visible pin weights are $1,-1,0$ for these rows. The same holds at $s=N-1$, while at $s=N-2$ only row one survives. Subtract the normalized second answer from the first, forcing the sentinel to row two with weight $-1$.

Every edge now requires a row-one endpoint because $xz$ is the only target edge available. Thus all dummies are forced to row one in both choices. All other sites are pinned, so the two choices coincide everywhere, including the factor labels. For rows one and two, summing products $A_{a,u}A_{b,w}$ over allowed ordered pairs of distinct labels gives respectively for edges and nonedges
$$
E=\begin{pmatrix}4&-4\\-4&0\end{pmatrix},\qquad
B=\begin{pmatrix}-12&10\\10&-8\end{pmatrix}.
$$
Divide by the unit obtained with only the sentinel in row two. The visible row-two sites must be independent. Each changes its pin by $-1$, each incident edge by $-1$, each nonedge to an ordinary row-one point by $-5/6$ and the nonedge to the sentinel by $-4/5$. A pair of selected vertices requires the additional correction $B_{22}B_{11}/B_{12}^2=24/25$. Thus the normalized difference gives
$$
\sum_{k=0}^v I_k(H)(24/25)^{\binom k2}
\left[\tfrac45(-1)^{v+h}(-5/6)^{N-2-v-h}\right]^k
$$
where $I_k$ counts independent sets of size $k$. The bracket changes by a factor $6/5$ at each increment of $h$, so interpolation recovers all counts modulo $p$. Exclude primes dividing $30\prod_{j=1}^v(6^j-5^j)$, which has $O(v^2)$ bits. By the prime number theorem polynomially many polynomial-size candidates suffice to obtain a product of good primes exceeding $2^v$. Chinese remaindering recovers the integer counts. Factorials, quotients and all graphs used have polynomial bit or description size.
