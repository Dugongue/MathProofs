# Permanent dominance from cycle lengths and small permutation bases

Let $A=(a_{ij})$ be a complex Hermitian positive semidefinite matrix of order $n$, $P(A)=\operatorname{per} A$ and $H\le S_n$. Define
$$
 w_A(g)=\prod_i |a_{i,g(i)}|,\qquad Z_H(A)=\sum_{g\in H}w_A(g).
$$
We prove the stronger, absolute form
$$
                       Z_H(A)\le P(A)                         \tag{1}
$$
in each of the following cases.

* Every orbit action of $H$ is regular after factoring out its kernel, including **every abelian group**.
* $H$ is contained in a primitive group of degree $n\ge1600$ not containing $A_n$, the alternating group.
* More generally the cycle criterion or the base criterion below holds. One may take arbitrary subgroups of direct products on disjoint point sets of groups satisfying (1).

Indeed (1) implies Lieb's generalized matrix-function inequality for any character of $H$, since $|\chi(g)|\le\chi(1)$ by unitarization. The generalized matrix function is real by pairing inverses. One may even use arbitrary coefficients of modulus at most one and take the absolute value of the sum.

The distinction from [Sra's ordinary immanant result](https://arxiv.org/pdf/2612.21528#page=2) matters. A sum over a subgroup need not be central on the symmetric group. See [Zeng](https://arxiv.org/abs/2608.21749) for the general subgroup question in order four and [the order-seven preprint](https://hexagonmath.org/pdf/2612.01250v1#page=1) for finite-order work. Our arguments use neither immanant nor finite-order certificates. The general question is [ProofAtlas 205](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json).

The [matching entropy argument](Entropy.md) and the [radial bound](Radial.md) lower the cutoff. The proof here gives a vanishing coefficient for the contribution of nonidentity elements.

## 1. A cost for each cycle

We may assume $a_{ii}=1$ by positive diagonal scaling. A zero diagonal entry forces a zero row and is immediate. All entries have modulus at most one. We use [Lieb's block permanent inequality](https://arxiv.org/pdf/2612.07595#page=1), equation (1.3) there, in its iterated form
$$
                   P(A)\ge\prod_{S\in\mathcal P}P(A[S])
$$
for any partition $\mathcal P$ of the indices into principal blocks. In particular $P(A)\ge1$. Define
$$
 c_\ell=
 \begin{cases}
 2^{\ell/2} &\ell\text{ even},\\
 3 &\ell=3,\\
 (5/2)2^{(\ell-3)/2}&\ell\text{ odd},\ \ell\ge5 .
 \end{cases}
$$
For a cycle on $\ell\ge2$ distinct points let $t$ be the product of the absolute entries on its directed edges. We claim
$$
           P(A[\text{cycle}])\ \ge\ 1+(c_\ell-1)t.           \tag{2}
$$

For a three-point block let $S$ be the sum of the squared edge moduli and $z$ the directed product. Its permanent minus one is $S+2\operatorname{Re}z$. The nonnegative determinant gives $2\operatorname{Re}z\ge S-1$. Thus, with $t=|z|$, the permanent minus one is at least
$$
          \max\{3t^{2/3}-2t,\ 6t^{2/3}-1\}\ge2t .
$$
Use the first term if $t^{1/3}\le3/4$, the second otherwise. This proves (2) for a triangle.

We also need a path of two edges in a three-point block. Let $x,y$ be the squared moduli on the path and $u=\sqrt{xy}$. Completing the square in the third modulus and also using the determinant bound give
$$
 P(A[\text{triple}])-1\ge\max\{x+y-xy,\ 2(x+y)-1\}
                 \ge\max\{2u-u^2,4u-1\}\ge 3u/2 .
$$
Use the first expression in the last maximum for $u\le1/2$.

For even $\ell$ partition the cycle alternately into pairs. For odd $\ell\ge5$ partition into one consecutive triple and $(\ell-3)/2$ consecutive pairs. Apply the block bound to every rotation of the partition and take the geometric mean. Each pair factor averages geometrically to at least $1+t^{2/\ell}$, by convexity of $\log(1+e^x)$. The path factor similarly averages to at least $1+(3/2)t^{2/\ell}$, since the product of the two consecutive moduli has geometric mean $t^{2/\ell}$. If $t=0$ the claim follows from $P\ge1$.

Multiply out the resulting bound. Its constant term is one, the coefficients are positive and every exponent of $t$ is at most one. At $t=1$ the value is $c_\ell$. This proves (2), including the two-cycle where one undirected entry is used twice.

## 2. A weighted count of moving elements

Write $C(g)$ for the product of $c_\ell$ over the nontrivial cycles of $g$, and $m(g)$ for its number of moved points. Applying (2) to the cycle partition and expanding, each nonconstant product of cycle weights is at least $w_A(g)$, because the omitted factors are at most one. Thus
$$
 P(A)-1\ge(C(g)-1)w_A(g),\qquad
 Z_H(A)\le1+(P(A)-1)\sum_{1\ne g\in H}\frac1{C(g)-1}.        \tag{3}
$$
In particular a sum at most one proves (1).

We have $c_\ell\ge\ell$ and $c_\ell\ge5^{\ell/5}$, by checking lengths two, three and five and doubling every two steps along each of the sequences starting at two and five. Since the product of integers at least two is at least their sum for two or more factors,
$$
               C(g)\ge\max\{m(g),5^{m(g)/5}\}\qquad(g\ne1).
$$
For a regular group on $n$ points there are $n-1$ nonidentity elements each moving all $n$ points. This proves (1) by (3), with the trivial case immediate. A faithful transitive abelian action is regular, since the point stabilizers coincide.

For any partition into invariant subsets, $Z_H(A)$ is bounded by the product of the absolute sums for the induced groups on the blocks. Indeed the combined restriction is injective and the terms are nonnegative. Apply the block permanent inequality. This proves the orbit assertion and the closure under subgroups of disjoint products.

## 3. Bounding the whole support distribution by a base

A base $B$ for a permutation group is a set on which the images determine the permutation. Suppose a transitive group $G$ has a base of size $b>0$, and let $H\le G$. For $0<z<1$ we claim
$$
       \sum_{g\in H} z^{m(g)}\le (1+(n-1)z^{n/b})^b .          \tag{4}
$$
Every translate $hB$ for $h\in G$ is a base and each point lies in a fraction $b/n$ of the translates, counted with multiplicities. For each $g$ the geometric mean over $h$ of
$$
                z^{(n/b)|\{i\in hB:g(i)\ne i\}|}
$$
is $z^{m(g)}$. Bound it by the arithmetic mean. On each base the sum over $g$ is at most the sum over all functions on the base with values in the full point set, because the restrictions are distinct. That sum equals the right side of (4).

A sufficient condition for (1) is
$$
              2\left[(1+(n-1)5^{-n/(5b)})^b-1\right]\le1.     \tag{5}
$$
Indeed $C(g)\ge2$ yields $1/(C(g)-1)\le2/C(g)$ and we can use (4) with $z=5^{-1/5}$. The left side of (5) also bounds the coefficient of $P(A)-1$ in (3).

By [Halasi, Liebeck and Maróti, Corollary 1.3](https://arxiv.org/pdf/1802.06972#page=2), a primitive group $G$ not containing $A_n$ has a base of size at most $\max\{\sqrt n,25\}$. For $n\ge1600$, put $r=\sqrt n\ge40$. Then
$$
 b(n-1)5^{-n/(5b)}\le r^3 5^{-r/5}\le 40^3/5^8<1/4
$$
by monotonicity. Thus the expression inside square brackets in (5) is at most $e^{1/4}-1<1/2$. In fact it tends to zero uniformly as $n$ grows. In this primitive range the contribution from **all** nonidentity elements in absolute value is $o(1)$ times $P(A)-1$ for correlation matrices.

## 4. Limits of the absolute approach

Even without the base theorem, (3) proves (1) whenever every nonidentity element moves at least $5\log_5|H|$ points. These estimates do not handle arbitrary subgroups. Take three unit vectors with all pairwise inner products $-1/2$. Their Gram matrix is positive semidefinite, with eigenvalues $0,3/2,3/2$. Its permanent is $3/2$, whereas the sum of the absolute permutation weights for $S_3$ is $2$. This also shows why removing phases cannot prove the entire conjecture.
