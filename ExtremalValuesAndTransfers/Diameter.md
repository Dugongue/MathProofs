# Small descriptions of all graphs near the Moore bound

## Results

Use the degree–diameter convention of [Pineda-Villavicencio and Wood, §1](https://arxiv.org/abs/1307.4456). Both bounds are inclusive. Write $N(d,k)$ for the largest order of a simple undirected graph of maximum degree at most $d$ and diameter at most $k$. For digraphs use outdegree, directed distance and no loops or parallel arcs. Opposite arcs are allowed. The same formulas with an extra indegree test cover the convention imposing both degree bounds.

The results below give an exact finite formula for the order and a construction of a labelled extremizer for **every** $d,k$. The main result is a structural compression theorem controlling the size of that formula. In particular, its asymptotic cost on undirected graphs is smaller than every fixed positive power of the number of labelled degree-bounded graphs in the relevant range. The construction involves finite sums. It gives neither a simple evaluation of the defect from the Moore bound nor a practical running time for large parameters.

An [earlier coefficient formula](../DegreeDiameterMoments/README.md) already recovers an extremal order and graph. The point here is a bound on the description length of every graph in a whole interval of orders.

**Theorem 1.** Fix $k\ge2$ and let $n\ge2$. Put $D=d+1$. Suppose
$$
 (1-\delta)D^k\le n\le D^k,\qquad 0\le\delta\le\lambda_1^2 L^{-6}.
$$
Here $L$ and $\lambda_1$ are specified in §1. All labelled undirected graphs on $[n]$ satisfying the two bounds belong to a family with the following description.

* There are $\exp(O_k(nd))$ templates, each specifying at most $nd(\log n)^{O_k(1)}$ unordered pairs.
* Every such graph can be obtained by taking at most $nd/2$ pairs from one template and adding $O_k(nd/\log n)$ more pairs.

The templates have elementary descriptions, enumerable and decodable with polynomial bit cost per description for fixed $k$. The formula for $N(d,k)$ and one labelled extremizer can consequently be evaluated, for fixed $k$ and $d\to\infty$, in
$$
 \exp\!\big(O_k(d^{k+1}\log\log d)\big)
$$
bit operations. This also bounds the number of labelled extremizers.

For the directed variants the corresponding evaluation bound is
$$
 \exp\!\left(\left(\frac{(k-1)^2}{k}+o_k(1)\right)d^{k+1}\log d\right) . \tag{1}
$$
The elementary exponent for unrestricted choices of $d$ outneighbors per vertex at order $n\sim d^k$ has leading coefficient $k-1$. The proof below explains a difference between the directed and undirected versions, already visible at diameter two.

The key is to store samples at several **different** radii. At each vertex one part of a ball can be described by a short union of other balls, and the remainder has small intersections with almost all other balls. Together these two alternatives identify a short list of possible edges. We give all details so the description need not call an oracle for any graph parameter.

## 1. Sets and scales

Treat undirected edges as opposite arcs. Adjoin a loop at every vertex for the argument only. Write $F_v$ for the outneighbors including $v$, and $B_j(v)$ for the vertices reachable in exactly $j$ steps with loops. Thus $B_0(v)=\{v\}$ and $B_k(v)=[n]$. For $0\le j<k$,
$$
 \begin{split}
 (1-\delta)D^j&\le |B_j(v)|\le D^j,\\
 B_{j+1}(v)&=\bigcup_{x\in F_v}B_j(x),\\
 \sum_{x\in F_v}|B_j(x)|-|B_{j+1}(v)|&\le\delta D^{j+1}.
 \end{split} \tag{2}
$$
The first lower bound follows by extending walks for $k-j$ more steps. In particular the incidences in each union falling on points of multiplicity at least two number at most $2\delta D^{j+1}$.

Here are explicit parameters for the proof. Let $L=\lceil\log_2(2n)\rceil$, $\rho_j=L^{-4j-4}$ for $0\le j<k$, and $\lambda_k=1$. In descending order from $k-1$ to $1$ put
$$
 \tau_j=\lambda_{j+1}\rho_j^2 L^{-7},\qquad
 \lambda_j=\tau_j L^{-6},\qquad
 s_j=1/\lambda_j,\qquad b_j=L^6/\lambda_j .
$$
Use $s_k=1$, $b_0=1$. All $s_j,b_j$ are integral powers of $L$, with exponents depending just on $k$. We first argue for sufficiently large $d$ at fixed $k$. A finite numerical applicability test and a formula valid without size restrictions are given below.

## 2. Describing a ball by others

For $1\le j<k$ write $m=D^j$. We choose a common list $R_j$ of at most $\lceil n/L^2\rceil$ centres. For each $x$ select a list $I_j(x)$ of at most $s_j$ of these centres. Write
$$
 U_j(x)=\bigcup_{y\in I_j(x)}B_j(y),\qquad W_j(x)=B_j(x)\setminus U_j(x).
$$
We can ensure
$$
 \sum_{y: \, |W_j(x)\cap B_j(y)|>\lambda_j m}\deg^-(y)
 \le 10d\,L^4(s_j+1) \quad\text{for every }x, \tag{3}
$$
where indegrees include the loops.

To see this, sample $\lceil n/L^2\rceil$ centres independently with probabilities proportional to indegree. There are at most $n(n+1)^{s_j}$ possible residual sets formed by any vertex and any list of at most $s_j$ centres. For any fixed one violating (3), the probability of missing every centre with the indicated large intersection is at most $\exp(-5L^2(s_j+1))$, since total indegree is at most $nD$. A union bound gives a list hitting every such violation. For each $x$ start with $B_j(x)$ and successively remove a ball from this list meeting the remainder in more than $\lambda_j m$ points until none exists. There are at most $s_j$ removals and the terminal remainder satisfies (3).

Set $U_k(v)=[n]$, $W_k(v)=\varnothing$, $U_0(v)=\varnothing$ and $W_0(v)=\{v\}$. Give vertex $v$ the level
$$
 \ell(v)=\max\{0\le j<k: |W_j(v)|\ge\rho_j D^j\}.
$$
The maximum always exists. We shall recover short lists for arcs $v\to x$ satisfying $\ell(v)\le\ell(x)$. Every undirected edge has such an orientation.

## 3. Sampled incidences

Choose a set of terminals $T_j$ at each $1\le j<k$ by independent sampling with probability $b_j/D^j$. For $j=0$ take all terminals. Put
$$
 A_j(x)=W_j(x)\cap T_j,\qquad
 P_{j,v}=U_{j+1}(v)\cap T_j,\qquad
 Z_j(y)=B_j(y)\cap T_j .
$$
Store all lists $Z_j(y)$. They give $A_j(x)$ by removal of the specified unions. Crucially, to obtain $P_{j,v}$ one does **not** store the much larger next ball at this sampling rate. Instead store the outneighbors of the centres in $R_{j+1}$. Then for $j+1<k$
$$
 P_{j,v}=\bigcup_{y\in I_{j+1}(v)}\ \bigcup_{u\in F_y} Z_j(u).
$$
For $j=k-1$ it is simply $T_j$.

The samples may be fixed so that all the following conditions hold at once.

1. $|Z_j(y)|\le2 b_j$ and $|P_{j,v}|\le2s_{j+1}D b_j$.
2. If $\ell(x)=j$ then $|A_j(x)|\ge\rho_j b_j/2$. If $\ell(v)\le j$ then $|W_{j+1}(v)\cap T_j|\le2\rho_{j+1}D b_j$ for $j+1<k$, and this set is empty for $j+1=k$.
3. For $j\ge1$ every pair outside the exceptional relation (3) satisfies $|A_j(x)\cap Z_j(y)|\le 2\lambda_j b_j$.
4. In the union of $Z_j(x)$ for $x\in F_v$, the total number of incidences on points of multiplicity at least two, **summed over $v$**, is at most $20k\delta nD b_j$ for each $j$.

For the first three assertions use the standard multiplicative Chernoff bounds for a half or twice the mean, using stochastic domination when only a one-sided bound on the mean is available. The reference means are at least $L^6$ for $j\ge1$ once $D\ge b_1 L^{4k+8}$. There are at most $10kn^2$ tests. At $j=0$ the assertions are deterministic by their unsampled versions. For the fourth assertion use (2), linearity of expectation and Markov's inequality, taking all zero expectations literally. This proves simultaneous existence.

## 4. Rejecting false neighbours by a small sample of true ones

Fix $1\le j<k$. Consider only sources $v$ with $\ell(v)\le j$ and targets $x$ of level $j$. Put $b=b_j$, $\rho=\rho_j$, $\tau=\tau_j$, $s=s_{j+1}$. Write
$$
 C_x=A_j(x)\cap P_{j,v}.
$$
The dependence on $v$ is suppressed. For each source first retain only targets with $|C_x|\ge\rho b/4$. A true target $x\in F_v$ discarded by this test loses at least $\rho b/4$ incidences to $W_{j+1}(v)$. By conditions 2 and 4, over all sources this discards at most
$$
 (8L^{-4}+80k\delta/\rho)nD
$$
true incidences, counting unique hits and repeated hits separately.

Mark a target at source $v$ exceptional if **any** $y\in F_v$ has the large intersection of (3) with $W_j(x)$. For each target the number of such sources is at most $10dL^4(s_j+1)$ sources, by (3). In particular every true target is exceptional. The total over all sources is at most
$$
 E_j=10ndL^4(s_j+1).
$$
One need not recognize these exceptions from the stored data.

Select a seed $S_v\subset F_v$ by including every member with probability $1/L$. We can take $|S_v|\le 2D/L$ so that **every** nonexceptional target with
$$
 |C_x\cap\bigcup_{y\in F_v} Z_j(y)|\ge\tau b
$$
has overlap at least $\tau b/(2L)$ with $\bigcup_{y\in S_v} Z_j(y)$. Indeed assign each covered point to one covering $y$. By condition 3 each $y$ receives at most $2\lambda_j b$ points. After division by this bound the selected sum is a sum of independent variables in $[0,1]$ with expectation at least $\tau/(2L\lambda_j)=L^5/2$. The multiplicative lower tail bound gives failure probability at most $\exp(-L^5/16)$ per target. Use a union bound and the binomial size estimate. Choose seeds separately at each source and each layer.

Store $S_v$ and discard targets whose overlap with the seed union reaches the indicated threshold. The true losses are at most
$$
 (2/L+40k\delta L/\tau)nD
$$
since a true hit from outside the seed on such a point is a repeated incidence. Every surviving nonexceptional target now meets the entire true union in fewer than $\tau b$ points. The next step removes the many possible false targets almost disjoint from that union.

## 5. A sparse template

For each source store only the number $e_v$ of exceptional targets there, so $\sum_v e_v\le E_j$. While the remaining number $h$ of candidates exceeds $e_v/\tau$, call a point of $P_{j,v}$ heavy if it belongs to at least
$$
 \frac{\rho h}{32sD}
$$
remaining $C_x$. Remove candidates with at least $\rho b/8$ heavy points. At most $h/2$ remain. In fact each survivor needs at least $\rho b/8$ light points and the light points together supply at most
$$
 |P_{j,v}|\frac{\rho h}{32sD}\le \rho b h/16
$$
incidences. At most $2L$ rounds suffice.

To justify the pruning, call a point of $Z_j(x)$ unique at $v$ when it occurs in just one $Z_j(y)$ with $y\in F_v$.

First charge once all true targets having more than $\rho b/16$ points of multiplicity at least two in the true union. This costs at most $320k\delta nD/\rho$ by condition 4. Each other true target removed at a round owns at least $\rho b/16$ **unique** heavy points. These owned points are disjoint across removed true targets. On the other hand all current candidates together have at most
$$
 h\tau b+2e_v b\le3h\tau b
$$
incidences within the true union, by the seed test and condition 1. Thus at most
$$
 1536\,sD\tau/\rho^2=1536\,D/L^7
$$
such true targets can be removed per round at a source.

At termination there are at most $E_j/\tau_j$ pairs across all sources. At level zero no seed is necessary. For $\ell(v)=\ell(x)=0$ retain just $x\in P_{0,v}$. This gives at most $2ns_1D$ pairs and loses at most $2\rho_1 nD$ true pairs. Consequently the ordered template has at most
$$
 B=2ns_1D+\sum_{j=1}^{k-1} E_j/\tau_j
$$
pairs, and misses at most $H=\lceil 10^4 k^2 nD/L\rceil$ arcs with $\ell(v)\le\ell(x)$. These bounds follow by summing the displayed losses, using $\delta\le\lambda_1^2 L^{-6}$. For an undirected graph forget the order of all pairs. This proves the structural assertion for undirected graphs.

### Directed losses

Let $A$ be the adjacency matrix including the loops, $P=A/D$ and $u$ the uniform probability row. Rows of $P$ have mass between $1-\delta$ and $1$, and $P^k$ dominates $(1-\delta)\mathbf1u$ entrywise. Every row of $P^k$ is within $2\delta$ of $u$ in $\ell^1$. Comparing $P^k P$ with $P P^k$ gives $\|uP-u\|_1\le5\delta$ by the triangle inequality, since right multiplication by $P$ is contractive in that norm. The sum of $\ell(v)-\ell(x)$ over all ordered arcs is therefore at most $6k\delta nD$. Each strict descent contributes at least one, and all other arcs contribute at least $-(k-1)$. There are at most
$$
 (1-1/k+6\delta)nD
$$
strict descents. Allow this many extra unrestricted pairs in the directed construction. No bound on maximum indegree was used.

## 6. Explicit finite ranges and an extremal graph

For $n=1,\ldots,D^k$ use the template rule when the following numerical tests hold.
$$
 \begin{gathered}
 k\ge2,\quad d\ge2,\quad L\ge 32+k,\quad D\ge b_1 L^{4k+8},\\
 0\le\delta=1-n/D^k\le\lambda_1^2 L^{-6}.
 \end{gathered}
$$
Indeed the union bounds hold already here. For instance $10kn^2\exp(-L^6/8)<1/4$ and $n\exp(-L^5/16)+\exp(-D/(3L))<1$. Otherwise use one unrestricted template of all pairs, allowing no exceptions. This fallback will be unnecessary for the largest orders in the asymptotic estimate below.

The finite template range consists of the following data.

* A level in $\{0,\ldots,k-1\}$ per vertex.
* For each $1\le j<k$, a list $R_j$ of at most $\lceil n/L^2\rceil$ centres and at most $D$ outneighbors per centre. For each vertex give a list of at most $s_j$ positions in $R_j$, a set $Z_j$ of at most $2b_j$ vertex labels, a seed of at most $\lfloor 2D/L\rfloor$ labels and an integer $e_v$ between zero and $n$. Terminal positions use their original vertex labels. It suffices to use $T_j=\bigcup_x Z_j(x)$ since every sampled vertex belongs to its own ball.

Decode using §§3–5. Skip descriptions violating the size bounds on $P_{j,v}$ or the final template size $B$, and drop loops. No consistency with an unobserved graph needs to be decided. All steps on a description are elementary set operations and rational comparisons. In particular the contractions in §5 hold even with arbitrary data satisfying the checked size bounds.

For every template select up to $m=\lfloor nd/2\rfloor$ unordered pairs from it and at most $H$ additional unordered pairs from outside, with total at most $m$. In the directed case use $m=nd$ ordered pairs and the enlarged exception allowance of §5 rounded up. Call each resulting zero-diagonal adjacency matrix $A_i$, listing choices in any fixed lexicographic order. The list may have repetitions.

For a statement $Q$ write $[Q]$ for its indicator. Using the list at order $n$, form
$$
 w_i=
 \prod_v \left[\sum_x (A_i)_{vx}\le d\right]
 \prod_{v,x} [((I+A_i)^k)_{vx}>0].
$$
For the additional indegree constraint also use the first product for $A_i^{\mathsf T}$. Put
$$
 t_n=1-\prod_i(1-w_i),\qquad
 C_n=\sum_i A_i w_i\prod_{h<i}(1-w_h).
$$
The exact extremal order $N$ and an extremal adjacency matrix are given by
$$
 N=\sum_{n=1}^{D^k} n\,t_n\prod_{a=n+1}^{D^k}(1-t_a),
 \qquad C_N. \tag{4}
$$
Indeed all valid graphs have been covered, and $w_i$ exactly detects the two restrictions by the walk interpretation of matrix powers. The first nonzero term in decreasing order of $n$ gives the answer, and the formula for $C_n$ selects the first valid matrix in that list. There is always a graph of order one. This avoids any assumption that admissible orders have no gaps. One can require diameter exactly $k>0$ by adding the test that some entry of $(I+A_i)^{k-1}$ vanishes, and require maximum degree exactly $d$ by testing equality at some vertex. With such changes a zero order reports infeasibility.

## 7. Size of the construction

At fixed $k$ with $n$ in the range of Theorem 1, $L=\Theta_k(\log d)$. The centre rows cost $O_k((n/L^2+1)D L)$ bits. Seed lists cost $O_k(nD)$ bits. All other records cost $n(\log n)^{O_k(1)}$ bits. These are explicit list lengths and entries with padding, so the total is $O_k(nd)$ bits. Testing a description and iterating the allowed subset choices has polynomial cost per description plus polynomial cost per choice. Subsets of at most $m$ from the $B=nd(\log n)^{O_k(1)}$ pairs have log-count $O_k(nd\log\log d)$ by the elementary binomial bound. Choosing $O_k(nd/L)$ additional pairs from anywhere costs $O_k(nd)$ bits.

For directed graphs the extra strict descents contribute at most
$$
 \left((1-1/k)(k-1)+o_k(1)\right)nd\log d
$$
to the natural logarithm of the count, by the same binomial bound from an ambient set of size at most $n^2$. Formula (4) can be evaluated from the top down, stopping at the first positive test. Only polynomial bit lengths are needed at each step, even without truncating the matrix powers.

To justify that these estimates suffice for extremal orders, the directed case admits order $d^k$ by the words of length $k$ on $d$ letters, shifting one place and appending a letter. Deleting loops cannot increase distance. For the undirected case use [Cames van Batenburg and Korsky, Proposition 3.1 and proof of Theorem 1.1](https://arxiv.org/abs/2608.03965). For prime $q$ their flag graph has order $q^{2k^2}(1+O_k(q^{-1}))$, maximum degree below $(q+1)^{2k}$ and diameter at most $k$. Take a prime in $[x-x^{0.525},x]$ for $x=d^{1/(2k)}-1$, by [Baker, Harman and Pintz](https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf) for sufficiently large $d$. Thus all orders reached before stopping have
$$
 1-n/D^k=O_k(d^{-0.475/(2k)}).
$$
The threshold in Theorem 1 is a fixed negative power of $L$ for each fixed $k$, hence the template rule applies throughout that interval for all sufficiently large $d$. The numerical threshold for the prime distribution result is not needed to evaluate (4). This proves the bit bounds. The same asymptotic conclusions hold for the exact-diameter convention since order $(1-o(1))d^k$ precludes diameter less than $k$.

For comparison, at any $n\sim d^k$ there are $\exp(\Omega_k(nd\log d))$ labelled graphs satisfying just the degree constraint. On two parts of size $h=\lfloor n/2\rfloor$ take the union of $d$ arbitrary perfect matchings, allowing repeated edges before simplifying. There are $(h!)^d$ lists and each simple result comes from at most $d^{hd}$ lists by specifying partners of the left vertices. Taking logs proves the comparison.

## 8. Why orientation matters

Here is a near-bound directed family of diameter two having log-count of order $d^3\log d$. Thus the undirected structural estimate cannot hold for all directed graphs of nearly maximum order.

Take vertices $(i,j)\in[d]^2$ and the shift matrix $A$ with arcs $(i,j)\to(j,l)$ for all $l$, including loops. Then $A^2$ is the all-ones matrix. Split the alphabet into sets $I,J$ of sizes differing by at most one. For every $i\in I$ and every $l\in[d]$, replace independently the arcs
$$
 (i,j)\longrightarrow(j,l) \quad (j\in J)
$$
by
$$
 (i,j)\longrightarrow(\pi_{il}(j),l),
$$
where $\pi_{il}$ is any permutation of $J$. Degrees do not change. If $H$ denotes the change matrix, then $H^2=0$ since affected sources and targets have disjoint first-coordinate sets. Also $AH=0$ since in each group of rows with fixed first coordinate the column sums are unchanged. Thus $(A+H)^2=J_{\rm all}+HA$, where $J_{\rm all}$ denotes the all-ones matrix. Finally $HA=0$ because for each redirected arc the old and new targets have the same second coordinate, hence identical rows in $A$. This gives diameter at most two. Delete the loops. No redirected arc was or became a loop, so the number of labelled results is
$$
 (|J|!)^{|I|d}=\exp(\Theta(d^3\log d)).
$$
Maximum outdegree and indegree are at most $d$ and the order is $d^2$. This lower bound concerns the near-bound window, without asserting that its order is the extremal directed order.
