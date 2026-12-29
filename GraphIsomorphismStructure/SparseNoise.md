# Expected polynomial time below the inverse-order scale for separated neighborhoods

Let $A$ be the zero-diagonal adjacency matrix of a graph $G$. Write

$$
s(G)=\min_{u\ne v}|N_G(u)\mathbin{\triangle}N_G(v)|.
$$

Open neighborhoods count both endpoints as differences for an adjacent pair. Form $G$ by independently toggling every unordered pair of an $n$-vertex graph $G_0$ with probability $p$. The algorithm sees only the two graphs to compare.

**Theorem.** Fix $0<\alpha\le 1$ and $c,c_0>0$. Put $h=\lceil20/\alpha\rceil$ and $\delta=\alpha/(4h+2)$. If $s(G_0)\ge c n^\alpha$ and

$$
c_0 n^{-1-\delta}\le p\le 1/2,
$$

there is an always correct deterministic graph isomorphism test with

$$
\sup_{G_0}\ \mathbb E\left[\max_{\pi,Y} T(\pi G,Y)\right]=n^{O(1)}.
$$

The supremum ranges over the indicated centers, the maximum over all relabelings and all graphs on $n$ vertices. The constant in the polynomial may depend on the fixed parameters.

This covers Latin-square graphs and Steiner triple system block graphs at $\delta=1/324$, and conference graphs at $\delta=1/82$. It concerns random perturbations of these graphs. It gives no worst-case algorithm for the unperturbed families.

## 1. Orthogonal differences from consecutive ties

Use ordinary color refinement, recording the old color and counts of neighbors of each color, until the partition stops changing. It is then equitable. Choose two vertices still tied and assign each its own new color. Stabilize again, and repeat. A history of length $t$ consists of the ordered pairs $(u_i,v_i)$ chosen in this way. The $2t$ vertices are distinct. Set

$$
z_i=A(e_{u_i}-e_{v_i}).
$$

All $z_i$ sum to zero over every cell of the **initial** stable partition, since the two endpoints have the same counts there. If $i<j$, the vector $z_i$ is constant on the cells just before choice $j$ because both of its endpoints are singletons. The vector $z_j$ sums to zero on these cells. Thus $z_i^\top z_j=0$. In particular, writing $d_x$ for degree and $e_b$ for the coordinate vectors indexed by residues modulo $h+1$, we have

$$
\sum_x z_i(x)e_{d_x\bmod (h+1)}=0
\qquad(1\le i\le t).
\tag{1}
$$

The use of both pins gives orthogonality even when many ties involve similar neighborhoods.

For any pair, the mismatch indicators at all columns other than the endpoints are independent. A previously unequal pair of bits stays unequal with probability $(1-p)^2+p^2\ge 1/2$. Hence, except on an event of probability $\exp(-\Omega(n^\alpha))$ by a Chernoff bound and a union bound, $s(G)\ge c n^\alpha/8$. All estimates below are for sufficiently large $n$.

Fix a proposed sequence of $t$ pairs, where $1\le t\le (\log n)^a+1$ for any fixed $a>1$. Reveal only the edges incident with its endpoints. This determines all $z_i$ and all endpoint degrees. Discard the sequence for this estimate if the vectors are not orthogonal or a squared length is below $c n^\alpha/8$. For the remaining vertex set $V$, let $w_x=(z_i(x))_{1\le i\le t}$. Removing the endpoint columns costs at most $2t^2$ in operator norm, by summing the squared column lengths. Hence

$$
\sum_{x\in V}w_xw_x^\top\succeq (c n^\alpha/16)I_t,\qquad \|w_x\|^2\le t.
\tag{2}
$$

We bound (1) subject only to these exposures and inequalities. We never condition the remaining graph on the choices actually being valid.

## 2. Many bases in a random matching

Put $\rho=\kappa n^{-1-\delta}$ with $0<\kappa\le \min(1,c_0)$. For each pair inside $V$, independently with probability $\rho$ reserve its final adjacency as a fair bit. Otherwise flip its original status with probability

$$
q=(p-\rho/2)/(1-\rho)\in[\rho/2,1/2].
$$

This gives exactly the required law. For the degree adjustments below factor the latter flip as the XOR of an independent flip of probability $\rho/4$ and a flip of probability $(q-\rho/4)/(1-\rho/2)$. All parameters lie in $[0,1]$.

The isolated edges of the graph of reserved pairs supply a uniform matching of deterministic size $m=\lfloor \kappa n^{1-\delta}/32\rfloor$ except with probability $\exp(-\Omega(n^{1-\delta}))$. Indeed its edge count $l$ lies between $\kappa n^{1-\delta}/4$ and $\kappa n^{1-\delta}$ with this error. Given $l$, expose a uniform ordered sample of distinct edges. Each edge has conditional probability $O(l/n)=o(1)$ of meeting a previous endpoint. Except with probability $\exp(-\Omega(l))$ fewer than $l/4$ do so, by binomial domination. Each such edge spoils at most two previously isolated edges. At least $l/4$ remain isolated. Choose $m$ uniformly among the isolated edges. Permutation invariance gives the claimed uniform law conditional on success.

For every proper subspace $H$ spanned by fewer than $t$ vectors from the list $w_x+w_y$ for distinct $x,y\in V$, at least

$$
\Omega(n^{\alpha-\delta}/t)
\tag{3}
$$

matching edges have $w_x+w_y\notin H$, simultaneously except with probability $\exp(-n^{\Omega(1)})$. Take a unit normal $b$ orthogonal to $H$. By (2) at least $c n^\alpha/(16t)$ projections $b^\top w_x$ are nonzero. Choose the more frequent strict sign. From vertices of that sign take a set $D$ of size $\Omega(n^\alpha/t)$ at most $|V|/8$. The remaining vertices of the same weak sign contain a set $E$ of size at least $|V|/4$. Every edge between $D$ and $E$ works. Generate the matching by sampling $m$ distinct left endpoints and then $m$ distinct partners from the remainder in order. Hypergeometric lower tails first give $\Omega(m|D|/n)$ left endpoints in $D$, and then a constant fraction of those with partners in $E$, since $m=o(n)$. The error is $\exp(-\Omega(n^{\alpha-\delta}/t))$. There are at most $(1+n^2)^t$ candidate spans, which proves (3).

## 3. Degree residues and integer concentration

Assign each matching edge independently to a uniform index $j\in\{0,\ldots,h-1\}$. Let $U$ consist of the vertices in $V$ outside the matching. Leaving the assignments hidden, expose everything except the matching bits and the independent $\rho/4$ flips from matching endpoints to $U$. These flips are available because each matching edge was isolated among reserved pairs. For an edge assigned to $j$, call it usable if both endpoint degrees **excluding the matching edge** are congruent to $j$ modulo $h+1$.

At each endpoint at least half the edges to $U$ have a common current status. By toggling exactly $k$ of those edges and no others into $U$, with $0\le k\le h$, one can attain the desired residue. This has probability at least

$$
\binom{\lfloor |U|/2\rfloor}{k}(\rho/4)^k(1-\rho/4)^{|U|-k}
\ \ge\ c_1 n^{-h\delta}
$$

for a constant $c_1>0$. Different endpoints use disjoint sets of flips. Conditional on the exposures, each matching edge therefore has probability at least $c_1^2 n^{-2h\delta}/h$ of being usable at any specified index. The events for distinct edges are independent. By (3), Chernoff bounds and the same union bound over spans, except with probability $\exp(-n^{\Omega(1)})$ every index has at least

$$
c_2 n^{\alpha-(2h+1)\delta}/t=c_2 n^{\alpha/2}/t
$$

usable edges outside each candidate span. Greedily removing whole bases, we get at least $R=\lfloor c_3 n^{\alpha/2}/t^2\rfloor$ disjoint bases per index for a sufficiently small constant $c_3>0$. Indeed as long as fewer than the displayed number of edges have been removed, a maximal independent subset of the remainder cannot span a proper subspace.

Expose the assignments, adjustments and all unused bits. Changing one usable matching bit from zero to one adds

$$
(w_x+w_y)\otimes(e_{j+1}-e_j)
$$

to the vector of the equations (1). These changes add independently because no two matching edges share endpoints. The $h$ displayed residue differences form a basis of the zero-sum subspace. Dropping the last residue coordinate thus gives $R$ disjoint integer bases in dimension $b=ht$, where a basis here means linear independence over the reals.

Independent fair bits along $R$ such bases have maximum point probability at most $(C/\sqrt R)^b$. By Fourier inversion on the unit torus the probability is bounded by the integral of the product of $|\cos(\pi\langle v,\theta\rangle)|$ over the columns $v$. Extra columns may be dropped. Apply Hölder to the $R$ basis products with exponent $R$. Each integral of a basis product to this power equals

$$
\left(\int_0^1|\cos(\pi u)|^R\,du\right)^b\le (C/\sqrt R)^b
$$

since an integer matrix of nonzero determinant maps uniform torus measure to itself by surjectivity and translation invariance. The scalar estimate follows by bounding the cosine by a Gaussian in distance to the nearest integer. This proves the point bound for any prescribed shift.

Consequently the probability of (1) for the fixed sequence with the required lengths and orthogonality is at most

$$
\exp(-n^{\Omega(1)})+n^{-(h\alpha/4-o(1))t}.
$$

All errors are uniform for polylogarithmic $t$. Since $h\alpha/4\ge5$, summing over at most $n^{2t}$ sequences shows that a history of length $t$ exists with probability at most $n^{-5t/2}+\exp(-n^{\Omega(1)})$.

## 4. Cost and examples

Use [Babai's quasipolynomial GI theorem](https://arxiv.org/abs/1512.03547) with time $\exp(O((\log n)^b))$ for some absolute $b$. Choose an integer $a>b+2$. Run the history on the first input, choosing ties deterministically in the presented order. Stop at a discrete coloring or after $L=\lceil(\log n)^a\rceil$ pairs. In the latter case use the general test. In the former case try every ordered image of the pinned vertices on the second graph, reproduce the color refinements with matching pins, and verify the bijection given by the discrete colors. Use consistent color names on both sides. Every isomorphism survives its own pin choices.

The work for a history ending at $t<L$ is at most $n^{2t+O(1)}$. The event that any presentation reaches $t$ is bounded by the history estimate, independently of the second input. The expected cost through $L-1$ is polynomial since $\sum_{t\ge0}n^{-t/2}=O(1)$ and the stretched exponential errors absorb every $n^{O(L)}$ factor. The probability of reaching $L$ absorbs the quasipolynomial fallback as well. This proves the theorem.

For a conference graph with parameters $(n,(n-1)/2,(n-5)/4,(n-1)/4)$ the minimum row distance is $(n-1)/2$. A Latin-square graph of order $s$ has $n=s^2$ and degree $3(s-1)$. Two cells sharing a line have $s-2$ common neighbors on it and at most two others. For disjoint cells the three line types give at most six intersections. Thus $s(G_0)=\Omega(\sqrt n)$ for large $s$. In a Steiner triple system on $v$ points, $n=v(v-1)/6$ blocks have intersection graph degree $3(v-3)/2$. Blocks sharing a point have at most $(v-5)/2+4$ common neighbors, counting other blocks through that point and choices of one point on either side. Disjoint blocks have at most nine. Again the distance is $\Omega(\sqrt n)$. These counts use only the incidence axioms.

## 5. Why the separation hypothesis matters

Here is the unrestricted implication in the same model. Suppose a deterministic always correct algorithm has polynomial expected time uniformly over **all** centers at some fixed power below $1/n$. By mixing an extra independent flip into the center one may increase the rate to a dyadic probability $p$ of order $n^{-1-\eta}$ for a fixed rational $0<\eta<1$ smaller than the given power saving. Indeed two independent flip rates $p_1\le p\le1/2$ and $(p-p_1)/(1-2p_1)$ compose to $p$ when $p_1<1/2$. This mixture is only an analysis of the law. The reduction samples directly at the dyadic rate, for example $2^{-\lceil(1+\eta)\log_2 n\rceil}$, whose exponent is obtainable by integer comparisons.

Given two $k$-vertex graphs, adjoin to each a universal vertex, yielding connected graphs on $k+1$ vertices, and pad with isolated vertices to $n=\lceil k^{2/\eta}\rceil$ (increasing $n$ for bounded $k$ if needed). Repeatedly sample the noise until no edge incident to the connected part is flipped. The rejected probability is at most $(k+1)np=o(1)$. Use the same accepted padding graph on both sides. Disjoint-union cancellation follows by subtracting component multiplicities. Adjoining a universal vertex is also cancellable, since universal vertices are interchangeable. Thus one comparison is exact. Conditioning the first input on acceptance multiplies its expected time by at most the reciprocal acceptance probability, and the second input is arbitrary. This is a worst-case zero-error randomized polynomial-time test. The padded centers have many equal rows and fail the separation hypothesis.
