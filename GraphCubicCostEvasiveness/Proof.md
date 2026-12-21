# How many multiplications does one cubic polynomial need?

Count nonscalar multiplications in a division-free arithmetic circuit over a field. Additions, subtractions, constants, arbitrary scalar operations and reuse are free. The output is a formal polynomial, also over finite fields. Denote the minimum by $M$.

**Theorem.** For every finite simple graph $G=(V,E)$ and every field,
$$
 M\left(\sum_{ij\in E} z_{ij}x_i x_j\right)=|E|+\tau(G),
$$
where $\tau$ is the minimum vertex cover size. This concerns one scalar output. No homogeneity, depth, multilinearity, disjointness of subcomputations, or restriction on cancellations is imposed on the circuit.

More generally let $X,Z$ be finite-dimensional variable spaces. Let $F(x,z)=\sum_{i=1}^m z_i q_i(x)$, with $m=\dim Z$ and the quadrics $q_i$ linearly independent. Let $c$ be the least codimension in $X$ of a linear space on which all $q_i$ vanish identically. Then
$$
                                  M(F)\ge m+c .
$$
The lower bound is valid even for computing the cubic part with zero quadratic part and arbitrary terms of higher degree.

## 1. What cancellation leaves

Let a circuit use $s$ multiplications. Normalize the two inputs of every gate to have zero constant term. Indeed multiplying $a+A$ by $b+B$ for scalars $a,b$ requires only $AB$ as new product. Keeping the other terms by free operations gives the normalization successively. Every gate input is then a linear form plus a linear combination of earlier normalized gates. Write $l_i,r_i$ for the two linear parts. The quadratic output of gate $i$ is $l_i r_i$.

Call a gate active if its coefficient $\alpha_i$ in the final linear combination is nonzero. Let $t$ be the active count and $W$ the span of both input linear parts for all active gates. Then
$$
                   \sum_{\text{active }i}\alpha_i l_i r_i=0,
                  \qquad \dim W\le t .
$$
Indeed evaluation of the listed linear parts has totally isotropic image for a split quadratic form in $2t$ coordinates, whose polar pairing is perfect even in characteristic two.

In degree three, only a linear part times an earlier quadratic part can contribute. Thus
$$
                 F=F_0+\sum_{j=1}^{k} L_j u_j v_j,
                 \qquad k\le s-t ,
$$
where $F_0$ is a cubic in $W$, every $L_j$ is nonzero in $W$, and $u_j,v_j$ are the two linear parts of one inactive gate. Terms with the same inactive gate are combined. This identity retains the effect of all higher-degree cancellations that can matter here.

## 2. Recovering a common zero space

Let $K=W^\perp\subset X\oplus Z$ mean the common kernel and put $Z_0=K\cap Z$. Divide the $k$ terms into $A$ where $L_j|_Z\ne0$ and $B$ where it vanishes. For any index set $J$ define
$$
     T_J(w)=(u_j(w),v_j(w))_{j\in J}.
$$
The map $T_{A\cup B}$ is injective on $Z_0$. A vector in its kernel there would leave $F$ invariant under translation, contradicting independence of the $q_i$ unless it is zero.

Write $D=T_A(Z_0)$ and $H=T_A(K)$. We claim
$$
                         \dim D\ge\dim Z_0-|B|.
$$
Indeed on $Z_0$ the quadratic terms in $z$ of $F(w+z)$ vanish for every $w$. By the preceding expansion this says
$$
                   \sum_j L_j(w)u_j(z)v_j(z)=0 .
$$
Use a generic $w$, so all weights are nonzero. On the kernel of $T_A$ in $Z_0$ the $B$ coordinates give an injective totally isotropic image of dimension at most $|B|$. This proves the claim. Throughout, generic weights can be taken over a purely transcendental extension. The dimensions of all spaces defined over the original field are unchanged.

For $w\in K$ and $z\in Z$ the derivative in direction $z$ is
$$
                  \sum_i z_i q_i(x_w)=
                   \sum_{j\in A} L_j(z) u_j(w)v_j(w),
$$
where $x_w$ is the $X$ component. Thus $D$ lies in the radical on $H$ of each quadratic form on the right, and the forms themselves vanish on $D$. Indeed the left hand side does not change on adding any element of $Z_0$ to $w$.

In the $2|A|$ coordinates let $E$ be the subspace with first coordinate zero in each pair. The subspace
$$
                         H'=(H\cap E)+D
$$
annihilates all the quadratic forms simultaneously. Its codimension in $H$ is at most $|A|-\dim D$. To see this, take $z$ generic so all $L_j(z)$ on $A$ are nonzero. For the resulting perfect polar pairing, $H+E$ is orthogonal to $D\cap E$. Hence
$$
 \begin{aligned}
  \dim H-\dim H'
      &=\dim(H+E)-|A|-\dim D+\dim(D\cap E)\\
      &\le |A|-\dim D .
 \end{aligned}
$$
These subspaces use only linear algebra over the original field, so the use of generic weights costs no descent assumption.

Take the preimage of $H'$ in $K$. It contains $Z_0$, and its projection to $X$ is a common zero space of the $q_i$ of dimension at least
$$
 \dim X+m-\dim W-|A|+\dim D-\dim Z_0
       \ \ge\ \dim X+m-t-k\ \ge\ \dim X+m-s .
$$
This proves the lower bound.

## 3. The graph case and hardness

For the distinct edge monomials $q_{ij}=x_i x_j$ a common zero space must kill at least one endpoint variable on each edge because its coordinate ring is a polynomial ring. Conversely a vertex cover suffices, so $c=\tau(G)$. Given a minimum cover, assign each edge to a covering endpoint. Compute the products $z_{ij}x_j$ for edges assigned to $i$, sum them at $i$, and multiply by $x_i$. This gives the matching upper bound.

For the constant gap, use the bounded-occurrence satisfiability theorem in [Feige, Theorem 1](https://thibaut.horel.org/submodularity/papers/feige1998.pdf). Put a triangle on the three occurrences of each clause and join complementary occurrences across clauses. An independent set selects consistent witnesses, so its maximum size equals the maximum number of satisfied clauses. Thus with $n$ clauses and optimum $n-h$, the cover size is $2n+h$. The graph has bounded degree and $O(n)$ edges. The gap $h=0$ versus $h\ge\eta n$ implies NP-hardness of approximating the number of multiplications within a constant factor greater than one, even on squarefree cubics with binary coefficients and bounded occurrence of every variable. On this graph family the threshold problem is NP-complete because a cover is a certificate.

## 4. Adjacency-query complexity of multiplication-cost thresholds

Write $\mu(G)=M(F_G)=|E(G)|+\tau(G)$, as proved above. The invariant is independent of the field.

**Theorem.** For every $n\ge2$ and nontrivial threshold $1\le k\le9$, deciding $\mu(G)\ge k$ on $n$-vertex graphs requires all $\binom n2$ adjacency queries in the deterministic worst case. For each fixed $k\ge1$, at most $k-1$ integer orders $n\ge2$ fail this equality; in particular it holds for all sufficiently large $n$.

The quantitative finite-exception assertion follows from the polynomial argument below. Shi's theorem gives an independent eventual result for fixed thresholds [Shi 2026]. The all-order assertion through nine is an exact finite-range calculation.

### 4.1. Finite-support Euler polynomials

A non-evasive monotone increasing graph property has a collapsible complex of negative graphs. Hence its alternating sum over negative graphs, including the empty graph, vanishes [Kahn–Saks–Sturtevant 1984]. Define
$$
P_k(n)=\sum_{\substack{G\subseteq K_n\\ \mu(G)<k}}(-1)^{|E(G)|}.
$$
A nonzero $P_k(n)$ certifies evasiveness.

If $H$ has no isolated vertices and $C$ is a minimum cover, each vertex outside $C$ is incident to an edge, and each edge meets at most one vertex outside $C$. Choosing an incident edge for each such vertex is injective. Therefore
$$
|V(H)|\le |E(H)|+|C|=\mu(H).
$$
Every graph with $\mu<k$ has at most $k-1$ nonisolated vertices. Let $a_v(k)$ be the signed count of labeled, no-isolate graphs on $v$ vertices with $\mu<k$, with $a_0(k)=1$. Decomposing by support yields
$$
P_k(n)=\sum_{v=0}^{k-1}a_v(k)\binom nv.
$$
Thus each fixed-threshold Euler sum is an integer-valued polynomial of degree at most $k-1$. At $n=0$ it has value $P_k(0)=a_0(k)=1$, so it is not the zero polynomial. It has at most $k-1$ roots. Since a nonzero Euler sum forces evasiveness, there are at most $k-1$ exceptional integer orders $n\ge2$. This proves the quantitative assertion. It also makes the eventual threshold effective: compute the coefficients $P_k(n)=\sum_{i=0}^{d}c_i n^i$ by finite graph enumeration, and for $d>0$ every integer $n>1+\max_{i<d}|c_i/c_d|$ is outside the complex root disk by the Cauchy bound; if $d=0$, there are no roots.

**Finite-support evasiveness principle.** More generally, let $\phi$ be any isomorphism-invariant, nonnegative integer-valued graph statistic with $\phi(\varnothing)=0$, unchanged by isolated vertices and monotone under adding edges. Suppose every graph without isolates satisfying $\phi(H)<k$ has at most $b(k)$ vertices. The same support decomposition makes the negative Euler sum a polynomial of degree at most $b(k)$ with value $1$ at $n=0$. Consequently the threshold property $\phi(G)\ge k$ is evasive at all but at most $b(k)$ integer orders. The cost invariant $\mu=m+\tau$ has $b(k)=k-1$ by the displayed support inequality. For the plain edge-count statistic, the corresponding support bound is only $2(k-1)$; the vertex-cover term cuts the degree bound in half. The cover number $\tau$ by itself has no such support bound: arbitrarily large stars have $\tau=1$. Thus the multiplication-cost statistic retains information that the cover statistic alone loses for these Euler sums. This principle is a sufficient theorem; it makes no assertion at a root of its Euler polynomial.

There are predictable roots at trivial small orders. Since $\mu(K_n)=\binom n2+n-1$ for $n\ge2$, whenever $\binom n2+n-1<k$ every graph on $n$ vertices lies in the negative complex, whose alternating sum is $(1-1)^{\binom n2}=0$. Hence $P_k(n)$ is divisible by the product of $(n-r)$ over these integer orders $r\ge2$. If there are $t(k)$ such orders, at most $k-1-t(k)$ nontrivial orders can escape the Euler certificate. The factors $(n-2)$ and $(n-3)$ in the table below arise in this way.

### 4.2. The first nine thresholds

For $k=1,2$, the property is the presence of an edge. For $k=3$, it is the presence of at least two edges. Both are evasive by an edge-count adversary. Put $N=\binom n2$. For $4\le k\le9$, edge-count and cover-size classification gives:

| $k$ | $P_k(n)$ |
|:---:|---|
| 4 | $1-N+n\binom{n-1}{2}=1+n(n-1)(n-3)/2$ |
| 5 | $1-N+\binom N2-n\binom{n-1}{3}=-(n-2)(n^3-16n^2+27n+12)/24$ |
| 6 | $1-N+\binom N2-\binom N3+15\binom n6+n\binom{n-1}{4}=-(n-3)(n-2)(5n^3-12n^2-n-4)/24$ |
| 7 | $(n-3)(n-2)(43n^4-240n^3+317n^2-40n+40)/240$ |
| 8 | $-(n-3)(n-2)(29n^5-203n^4+241n^3+713n^2-1020n-120)/720$ |
| 9 | $-(n-3)(n-2)(1695n^6-23921n^5+126887n^4-300487n^3+299818n^2-117432n-6720)/40320$ |

For $k=4$, the value is positive for $n\ge3$. For $k=5$, the cubic factor has no integer root: any such root divides $12$, and substitution of all signed divisors excludes them. For $k=6,7,8,9$, the nontrivial range starts at $n=4$. Write $n=4+t$. The other factors in those four rows have these strictly positive coefficient vectors, in increasing powers of $t$:
$$
\begin{array}{c|l}
k&\text{coefficients}\\
6&(120,143,48,5)\\
7&(600,1984,1565,448,43)\\
8&(360,1404,2677,1633,377,29)\\
9&(20160,136008,74486,71945,55267,16759,1695).
\end{array}
$$
Thus $P_k(n)\ne0$ throughout every listed nontrivial range.

The finite motif counts needed for the last three rows are as follows. Each number counts labeled graphs with no isolated vertices on a fixed support of $v$ vertices.

| Edges | Cover condition | Nonzero counts $v\mapsto\#H$ |
|:---:|:---:|---|
| 4 | $\tau\ge3$ | $5\mapsto10,\ 6\mapsto180,\ 7\mapsto315,\ 8\mapsto105$ |
| 5 | $\tau\le2$ | $4\mapsto6,\ 5\mapsto150,\ 6\mapsto576,\ 7\mapsto525$ |
| 5 | $\tau\ge4$ | $7\mapsto105,\ 8\mapsto2520,\ 9\mapsto3780,\ 10\mapsto945$ |
| 6 | $\tau\le2$ | $5\mapsto70,\ 6\mapsto780,\ 7\mapsto2107,\ 8\mapsto1568$ |

For example, with $k=7$, every graph with at most three edges is negative; at four edges, omit exactly the first row; and at five edges, include only stars. The analogous rule $|E|+\tau<k$ yields the other polynomials. The following exact enumeration certificate verifies all four count rows using only integer arithmetic and finite subsets:

    from itertools import combinations
    from math import comb

    def counts(m, n, condition):
        pairs = list(combinations(range(n), 2))
        out = {}
        for edges in combinations(pairs, m):
            vertices = set().union(*map(set, edges))
            v = len(vertices)
            def covered(r):
                return any(all(any(x in edge for x in cover) for edge in edges)
                           for cover in combinations(vertices, r))
            if condition(covered):
                out[v] = out.get(v, 0) + 1
        return {v: count // comb(n, v) for v, count in out.items()}

    assert counts(4, 8, lambda c: not c(2)) == {5:10, 6:180, 7:315, 8:105}
    assert counts(5, 10, lambda c: c(2)) == {4:6, 5:150, 6:576, 7:525}
    assert counts(5, 10, lambda c: not c(3)) == {7:105, 8:2520, 9:3780, 10:945}
    assert counts(6, 8, lambda c: c(2)) == {5:70, 6:780, 7:2107, 8:1568}

The chosen ambient orders exhaust possible supports: an $m$-edge graph has at most $2m$ nonisolated vertices, and one covered by two vertices has at most $m+2$. The table and polynomial identities can also be checked by direct enumeration of all labeled graphs on at most seven vertices.

### 4.3. Eventual evasiveness at each fixed threshold

The invariant $\mu(G)=|E|+\tau(G)$ is monotone under adding edges. An edge-minimal graph satisfying $\mu\ge k$ has at most $k$ edges: with more than $k$, deleting any edge would still leave at least $k$ edges and hence $\mu\ge k$. Removing isolated vertices leaves a fixed finite family of minimal witnesses, each with an edge. A graph satisfies $\mu\ge k$ exactly when it contains a member of this family. Shi's theorem proves eventual evasiveness for its containment property. The threshold $k$ is fixed before $n$ grows.

### 4.4. Randomized queries at a fixed threshold

**Proposition.** Fix $k\ge1$, $n\ge\max(2,k)$, and an error bound $0\le\varepsilon<1/2$. Any randomized adjacency-query algorithm deciding $\mu(G)\ge k$ with worst-case error at most $\varepsilon$ and a worst-case query cap $q$ satisfies
$$
q\ge(1-2\varepsilon)\left(\binom n2-\max(0,k-2)\right).
$$
In particular the bounded-error randomized query complexity is $\Omega(n^2)$ for each fixed $k$.

For $k=1,2$, take the empty graph as a negative base. For $k\ge3$, take a star with $k-2$ edges on the first $k-1$ vertices, leaving the other vertices isolated. Its cost is $(k-2)+1=k-1$. Every absent edge raises the cost to at least $k$, since the edge count rises and the cover number cannot fall. Give the algorithm the base graph for free. Under the distribution that supplies the base with probability $1/2$ and otherwise adds one uniformly random absent edge, a deterministic $q$-query algorithm misses the added edge with probability at least $1-q/M$, where $M=\binom n2-\max(0,k-2)$. If it says yes on the base its distributional error is at least $1/2$; otherwise its error is at least $(1-q/M)/2$. The same lower bound holds after averaging over random coins. Worst-case error at most $\varepsilon$ forces the displayed inequality.

### 4.5. A dual theorem near maximum cost

The exact formula also controls thresholds that grow quadratically with the order. Write
$$
T(n)=\mu(K_n)=\binom n2+n-1
$$
for $n\ge2$, and let $H$ be the graph of missing edges, so $G=K_n\setminus H$. Since independent sets of $G$ are cliques of $H$,
$$
\mu(G)=T(n)-\bigl(|E(H)|+\omega(H)-1\bigr),
$$
where $\omega(H)$ is the clique number (equal to one for an edgeless graph on at least one vertex).

**Theorem.** Fix a nonnegative deficit $j$. Among nontrivial threshold properties $\mu(G)\ge T(n)-j$, at most $\max(0,2j-2)$ integer orders $n\ge2$ can fail evasiveness. For $j\le4$, there are no nontrivial exceptional orders.

Indeed, in missing-edge coordinates the positive graphs form the downward-closed complex
$$
\mathcal C_{j,n}=\{H\subseteq K_n:|E(H)|+\omega(H)\le j+1\}.
$$
For $j\ge1$, every nonempty member has $\omega(H)\ge2$, hence at most $j-1$ edges and at most $2j-2$ nonisolated vertices. For $j=0$, only the empty graph occurs. Its signed Euler sum
$$
Q_j(n)=\sum_{H\in\mathcal C_{j,n}}(-1)^{|E(H)|}
$$
is a polynomial in $n$ of degree at most $\max(0,2j-2)$ and has $Q_j(0)=1$. A non-evasive property would make this complex collapsible and its signed sum zero. Therefore at most $\max(0,2j-2)$ integer orders can escape this Euler certificate.

For $j=0,1$, the property is completeness. For $j=2,3$, it permits at most one or two missing edges, respectively; these are ordinary edge-count thresholds and are evasive at every nontrivial order. At $j=4$, the positive missing-edge graphs have at most two edges, or have three edges without a triangle. Thus, with $N=\binom n2$,
$$
Q_4(n)=1-N+\binom N2-\binom N3+\binom n3
=-\frac{(n-2)(n^2-3n-2)(n^3+2n^2-3n-12)}{48}.
$$
It equals one at $n=3$, and for $n\ge4$ both nonconstant factors after $(n-2)$ are positive, so it never vanishes at a nontrivial order. This proves the final assertion.

The same complement picture gives a near-full randomized lower bound. Fix $j\ge0$, $n\ge\max(3,j)$, and error $\varepsilon<1/2$. Any randomized algorithm with worst-case query cap $q$ deciding $\mu(G)\ge T(n)-j$ satisfies
$$
q\ge(1-2\varepsilon)\left(\binom n2-\max(0,j-1)\right).
$$
For $j=0,1$, take the complete graph as a positive base. For $j\ge2$, let its missing-edge graph be a star of $j-1$ edges; the base has cost exactly $T(n)-j$. Deleting any further edge from the base lowers the cost below the threshold. Reveal the base for free and then either leave it unchanged or delete one uniformly random other edge. The argument from Section 4.4, with yes and no interchanged, proves the bound.

The two finite-support theorems address opposite ends of the cost scale: one holds with a fixed absolute threshold $k$, the other with a fixed deficit below the maximum. Neither proves evasiveness at every intermediate threshold.

## 5. What the apolar Hilbert function forgets

Let $A_G$ be the apolar algebra of the graph cubic $F_G$, formed using contraction by differential operators (equivalently Hasse derivatives here, since every monomial of $F_G$ is squarefree). Assume $G$ has no isolated vertices, $v$ vertices, and $m$ edges.

**Proposition.** Over every field, $A_G$ has Hilbert vector
$$
(1,\ v+m,\ v+m,\ 1).
$$
Its multiplication cost is $m+\tau(G)=v+m-\alpha(G)$, where $\alpha(G)$ is the independence number. Consequently the apolar Hilbert vector does not determine multiplication cost, and the difference can grow without bound even among graph cubics of trees.

**Proof.** The first derivatives with respect to the $z_e$ variables are the $m$ distinct monomials $x_ix_j$. The first derivatives with respect to the $x_i$ variables are the $v$ polynomials $\sum_{e=ij}z_ex_j$. They are linearly independent: for each nonisolated $i$, a monomial $z_{ij}x_j$ occurs only in the derivative with respect to $x_i$; the $z$-bearing polynomials are also independent of the $x_ix_j$. Thus the first derivative space has dimension $v+m$.

Second derivatives contain all $m$ edge variables $z_{ij}$, by differentiating in $x_i,x_j$, and all $v$ nonisolated vertex variables $x_i$, by differentiating in $z_{ij},x_j$. They span exactly these $v+m$ variables. The degree-zero and degree-three apolar pieces each have dimension one. This proves the Hilbert vector. The cost identity follows from Theorem 1 and $\alpha(G)+\tau(G)=v$.

For the unbounded separation, take the star $S_n=K_{1,n-1}$ and the path $P_n$ on $n\ge4$ vertices. Both have $n-1$ edges, so both apolar Hilbert vectors are $(1,2n-1,2n-1,1)$. But
$$
M(F_{S_n})=n,\qquad
M(F_{P_n})=n-1+\lfloor n/2\rfloor,
$$
a gap of $\lfloor n/2\rfloor-1$. Equivalently, for every tree $T$ on $n$ vertices, Kőnig's theorem gives $M(F_T)=n-1+\nu(T)$, where $\nu(T)$ is its matching number. These are the sharp minimum and maximum costs among all $n$-vertex trees: every tree has a cover of size at most $\lfloor n/2\rfloor$ by taking the smaller bipartition class, and every nonempty tree needs at least one cover vertex. In particular, identical Hilbert functions do not control this circuit cost even up to an additive constant. $\square$

The retained graph statistic is the independent-set defect $v+m-M(F_G)=\alpha(G)$: it predicts the exact amount by which multiplication cost falls below the first derivative rank. This distinguishes circuit cost from the nearest Hilbert-function summary without making a claim about other invariants of the apolar algebras.

## References

- J. Kahn, M. Saks, and D. Sturtevant, [A topological approach to evasiveness](https://doi.org/10.1007/BF02579140), *Combinatorica* **4** (1984), 297–306.
- R. Shi, [Eventual evasiveness of subgraph containment](https://hexagonmath.org/2612.02780v1), Hexagon 2612.02780v1 (2026).
