# A block permanent bound with no restriction on the block count

Let $A$ be a complex Hermitian positive semidefinite matrix partitioned into $m$ blocks of size $d$. Write $P=\operatorname{per}$. We use the unit symmetric tensors $f_i$, their one-slot marginal density matrices $\rho_i$, the span projections $\Pi_i$, and $F(I)$ from [Blocks, Sections 1 and 8](Blocks.md).

**Theorem.** There is an absolute $d_0$ such that for every $d\ge d_0$ and every $m$, the following condition suffices for the strong modulus Marcus inequality:
$$
                    \rho_i\succeq e^{-d/1000}\Pi_i
                              \quad(1\le i\le m).                 \tag{1}
$$
The conclusion is
$$
               P(A)\ \ge\ P\big((|P(A_{ij})|)_{i,j=1}^m\big).    \tag{2}
$$
It permits arbitrary ranks for the whole matrix and singular blocks. For the subgroup $S_d\wr Q$ it implies Lieb's comparison for every $Q\le S_m$ and every character factoring through $Q$, by taking absolute values after each sum over the base group.

There is also a version requiring only the pairwise conditions
$$
       c_{ij}:=\operatorname{Tr}(\rho_i\rho_j)
                     \ \ge\ e^{-d/500} w_{ij}^{2/d},
 \qquad w_{ij}=\frac{|P(A_{ij})|}{\sqrt{P(A_{ii})P(A_{jj})}}
 \quad(i\ne j).                                                    \tag{3}
$$
Indeed $w_{ij}=|\langle f_i,f_j\rangle|\le\|\Pi_i\Pi_j\|^d$, so (1) implies (3) by taking traces. We prove (2) under (3).

A zero Gram vector gives zero on both sides of (2), so we work with unit vectors by positive diagonal scaling. The two normalizations in (3) are invariant under this scaling. Condition (1) includes mixtures of different block ranks. For example, if each block consists of repetitions of orthogonal directions, its positive one-slot eigenvalues are their multiplicities divided by $d$, hence at least $1/d$. This follows by symmetrizing in the orthonormal basis of those directions. For related results see [diagonal principal blocks](https://hexagonmath.org/pdf/2612.01991v1), [rank-one principal blocks](https://hexagonmath.org/pdf/2612.01706v1) and [Tubbenhauer's size-dependent bounds](https://arxiv.org/pdf/2611.22058). We do not claim a small explicit $d_0$.

## 1. Two weighted graphs

Put $S=\log F([m])\ge0$. For $i\ne j$ take the two symmetric edge weights
$$
             c_{ij},\qquad h_{ij}=w_{ij}^{2/d},
$$
and set both diagonals to zero. Both weights are in $[0,1]$. For either weighting, define the core number of a vertex to be the maximum, over induced sets containing it, of the minimum weighted degree inside the set. Denote the numbers by $\lambda_i,\mu_i$ respectively, and set
$$
     L_i=\max(1,\lambda_i/e^2),\qquad
     M_i=\max(1,\mu_i/(e^2 d)).
$$
Any vertex of core number $t$ has degree at least $t$ among vertices of core number at least $t$, by a witnessing set. Removing a minimum degree vertex successively and orienting edges towards later vertices gives outward degree at most the core number. In particular any induced set of $s$ vertices of core number at most $t$ has total undirected weight at most $st$.

We claim
$$
           \sum_i \log L_i\le S,\qquad d\sum_i\log M_i\le S .     \tag{4}
$$
For the first estimate use the set $I$ where $L_i>1$. Section 6 of [Blocks](Blocks.md), with independent one-slot replacements of covariance $\rho_i$, gives
$$
 e^S\ge F(I)\ge\mathbb E_g\prod_{i\in I}(g^*\rho_i g),
$$
where $g$ is standard circular complex Gaussian on the Gram space. Change to covariance $C=1+\sum_{i\in I}\rho_i$, with $1$ denoting the identity. The expected logarithm of the density ratio costs at most $\operatorname{Tr}(C-1)=|I|$ since $\log\det C\ge0$. A positive Gaussian quadratic form has expected logarithm at least its log mean minus Euler's constant $\gamma<1$. Indeed diagonalize and use concavity of the logarithm on a convex combination of mean-one exponential variables. The new means are $\operatorname{Tr}(\rho_i C)\ge\lambda_i$. Jensen's inequality therefore gives the first bound.

For the second take $I$ where $M_i>1$ and $C=1+\sum_{i\in I}\Pi_i$. The cost is at most $d|I|$. Use the original Gaussian formula for $F(I)$, whose integrand is
$$
 \prod_{i\in I}\frac{\prod_{a=1}^d|v_{ia}^*g|^2}{P_i},
     \qquad P_i=P(A_{ii}).
$$
The geometric mean of the $d$ variances in block $i$ is at least
$$
 \sum_{j\in I\setminus\{i\}}
      \left(\prod_a\|\Pi_j v_{ia}\|^2\right)^{1/d}
   \ge (P_i/d!)^{1/d}\sum_{j\in I\setminus\{i\}} h_{ij}.
$$
The first step is Hölder. For the second, project each vector of the unsymmetrized product onto block $j$ before pairing with $f_j$. The normalization of $f_i$ costs $\sqrt{d!/P_i}$. The sum of weights is at least $\mu_i$. Taking expected logarithms, subtracting $\sum_{i\in I}\log P_i$, and using $d!\le d^d$ proves (4). Empty sets give trivial estimates.

## 2. The positive semidefinite overlap graph

We need a bound independent of both parameters,
$$
             \sup_i\sum_{j\ne i}
              \frac{c_{ij}^3}{(L_iL_j)^{3/5}}\le C_0.           \tag{5}
$$
For a fixed $i$ consider neighbors with $c_{ij}\ge s$, where $0<s\le1$. If $J$ is any subset of these neighbors and $q=|J|>0$, then
$$
       q^2 s^2\le \left\|\sum_{j\in J}\rho_j\right\|_{\rm HS}^2
        \le q+2\sum_{\{j,k\}\subseteq J}c_{jk}.
$$
This is Hilbert–Schmidt Cauchy–Schwarz with $\|\rho_i\|_{\rm HS}\le1$. Thus at most $(1+2t)/s^2$ neighbors have core number at most $t$. If there are $N$ neighbors in all and $Ns^2\ge4$, take $t=Ns^2/16$. At most $3N/8$ of the neighbors have core number at most $t$. Adjoin $i$ to the set of vertices with core number greater than $t$. Its degree there is greater than $t$, and all existing vertices already have degree greater than $t$. This gives $\lambda_i\ge t$. In all cases $N\le C L_i/s^2$ with an absolute $C$.

In the band $2^k\le L_j<2^{k+1}$ the count is at most $C'\min(2^k,L_i)/s^2$. Integrating against $3s^2\,ds$ on $[0,1]$ bounds the sum of cubes in that band by $3C'\min(2^k,L_i)$. Now sum over $k\ge0$ with weights $2^{-3k/5}$. Splitting at $2^k=L_i$ bounds the result by a constant times $L_i^{2/5}$. This proves (5).

## 3. Paying for pairs and for long cycles

Greedily match the pair of largest $\log F(\{i,j\})$ among remaining vertices until fewer than two are left. Give both endpoints half that weight, denoted by $y_i$ at vertex $i$, and assign zero to an unmatched vertex. Supermultiplicativity and the choice at the first removal of either endpoint imply
$$
 \sum_i y_i\le S,\qquad
 y_i+y_j\ge\tfrac12\log F(\{i,j\})
      \ge\tfrac12\log\big(1+\max(d^2 c_{ij},(2^d-1)w_{ij}^2)\big).
                                                               \tag{6}
$$
The two pair bounds are in [Blocks, Sections 1 and 7](Blocks.md). In particular $y_i+y_j\ge c_{ij}/4$.

Set $z_i=\frac35\log L_i+\log M_i+\frac15y_i$. By (4),
$\sum_i z_i\le(4/5+1/d)S$. Let $V$ be symmetric with zero diagonal and off-diagonal entries $w_{ij}e^{-(z_i+z_j)/2}$. For the unscaled weights $W$ with diagonal one, expansion over permutations gives
$$
                 P(W)\le e^{\sum z_i} P(I+V).                   \tag{7}
$$
For all sufficiently large $d$, (6) gives, writing $w=w_{ij}$,
$$
 w e^{-(y_i+y_j)/10}
   \le 2^{-d/20}w^{9/10}
   \le e^{-d/50}\sqrt{h_{ij}}\,c_{ij}^2.                        \tag{8}
$$
Indeed $1+(2^d-1)w^2\ge2^d w^2$. The last step uses (3), $w^{9/10}\le w^{5/d}$ and $(\log 2)/20>1/50+1/250$. This is the only step using (3).

Use the orientation of the $h$ graph from Section 1. On an edge $i\to j$ the entry of $V$ is at most
$$
 e^{-d/50}\sqrt{\frac{h_{ij}}{M_i}}\,
                 \frac{c_{ij}^2}{(L_iL_j)^{3/10}}.
$$
The outgoing sum of the squared first radical is at most $e^2d$. At each receiving vertex the incoming sum of squares of the last factor is at most $C_0$ by (5). Cauchy–Schwarz on the directed edges, with a test vector on each endpoint, therefore gives
$$
                  \|V\|\le 2e^{-d/50}\sqrt{e^2dC_0}.
$$
The factor two restores the transpose. Further, $h_{ij}/M_i\le1$ and $c_{ij}\le4(y_i+y_j)$, so (5) gives
$$
     \|V\|_{\rm HS}^2
       \le4e^{-d/25}\sum_{i\ne j}
            \frac{c_{ij}^3(y_i+y_j)}{(L_iL_j)^{3/5}}
       \le8C_0 e^{-d/25} S .                                   \tag{9}
$$
For $\|V\|\le1/2$,
$$
 \log P(I+V)\le\sum_{k\ge2}\frac{\operatorname{Tr}(V^k)}k
          \le\|V\|_{\rm HS}^2.
$$
Indeed a permutation is a collection of disjoint directed simple cycles and fixed points. Dropping disjointness and using the exponential series bounds the sum by the exponential of the sum of individual cycle weights. Closed walks of length $k$ in the trace include each directed simple cycle $k$ times. Finally sum the bounds $\|V\|^{k-2}\|V\|_{\rm HS}^2/k$.

Equations (7) and (9) give $\log P(W)\le(4/5+1/d+8C_0 e^{-d/25})S\le S$ for all sufficiently large $d$. Multiplying by the block permanents yields (2).

## 4. Why the pair hypothesis matters

For orthogonal unit directions $x,y$ use a block of linear factors of $x^d+t y^d$ and a second block representing $y^d$, with $0<t<1$ and the letters also denoting the corresponding linear forms. These factors exist over $\mathbb C$. For $d\ge2$ we have $w=t/\sqrt{1+t^2}$ and $c=t^2/(1+t^2)$ by orthogonality of distinct pure powers, including after retaining one particle. Thus (3) can fail for arbitrarily small $t$ at any fixed $d$. This example concerns the hypothesis alone. Two blocks already satisfy the comparison unconditionally.
