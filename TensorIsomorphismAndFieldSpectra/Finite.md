# Bounded independence inside tensor isomorphism and the size of graph reductions

Fix a finite field $F=\mathbb F_q$, a constant order $d\ge 3$, and arrays in $V=(F^n)^{\otimes d}$. Let $N=n^d$ and $a=\lceil d/2\rceil$. Use any fixed injective bit encoding of field symbols. Let $G$ be any subgroup between $\mathrm{SL}_n(q)^d$ and $\mathrm{GL}_n(q)^d$, acting by independent mode changes. Write $\mathrm{TI}_G$ for orbit equality on pairs of arrays. Here $\mathrm{AC}^0$ means nonuniform polynomial-size, constant-depth Boolean circuits with unbounded fan-in AND and OR and negations.

**Theorem 1.** There are explicit deterministic polynomial-time constructible $g\in \mathrm{SL}_n(q)^d$ for which a uniform $X\in V$ gives a pair $(X,gX)$ uniform on every set of at most $c n^a$ field entries. The same holds with probability $1-q^{-\Omega(n)}$ for uniform $g\in G$. This power of $n$ is optimal for a fixed mode change. Even the smallest number of entries admitting any bias has an exact formula in terms of the individual matrices.

**Theorem 2.** Every $\mathrm{AC}^0$ many-one reduction from $\mathrm{TI}_G$ to isomorphism of two simple graphs on $m$ vertices requires

$$
m \ \ge\ \frac{n^a}{(\log n)^C}
$$

for all sufficiently large $n$, where $C$ depends on the circuit family and fixed parameters. Both graphs may depend jointly on the two tensors. The same conclusion holds for reductions from the complement. There is no promise about the graphs or the permutations witnessing isomorphism.

For $d=3$ this is $n^2$ up to logarithms. For comparison, counting orbits only gives order $n^{3/2}$ for a map acting on each object separately, and that counting argument need not apply to a joint pair map at all.

**Theorem 3.** The same lower bound holds for the number of witness bits in any existential $\mathrm{AC}^0$ verification of $\mathrm{TI}_G$ or its complement. For the related problem of certifying $Y\ne gX$ for a single prescribed $g$ from Theorem 1, the exponent $a$ is sharp. There is a verifier using $O(n^a/\log n)$ witness bits, even when the mode matrices are supplied as part of the input.

These statements concern shallow circuits. They leave open whether unrestricted polynomial-time reductions to graph isomorphism exist over a fixed finite field. The sharp upper bound in Theorem 3 concerns failure of one proposed isomorphism.

## 1. Support under a product of linear maps

For any vector or array $A$ write $w(A)$ for the number of nonzero entries. Let $H_i$ be invertible matrices over any field, with possibly unequal dimensions $n_i$, and set $H=\bigotimes_i H_i$. Put

$$
f_M(s)=\min_{0<w(v)\le s}w(Mv).
$$

**Support lemma.** Every nonzero array $A$ admits a nonzero decomposable array $P$ such that

$$
w(P)\le w(A),\qquad w(HP)\le w(HA).
$$

In particular

$$
f_H(k)=\min_{\substack{1\le s_i\le n_i\\ \prod_i s_i\le k}}\ \prod_i f_{H_i}(s_i).
$$

The analogous support question for Fourier matrices goes back to [Meshulam](https://arxiv.org/abs/math/0312407). See also [Delvaux and Van Barel](https://doi.org/10.1016/j.laa.2007.05.009) on rank-deficient submatrices of Kronecker products and [Bonami and Ghobber](https://www.acta.hu/download.phtml?id=3238) on direct products of finite abelian groups. We give the elementary argument needed here without any Fourier hypothesis.

**Proof.** Induct on the number of modes, the one-mode case being immediate. Write $H=K\otimes H_d$. Let $s$ count the nonzero slices $A_j$ obtained by fixing the last coordinate. Form $Z=(K\otimes I)A$. The last-mode fibers of $Z$ are each supported on the same set of at most $s$ possible positions. Hence

$$
w(HA)\ge f_{H_d}(s)\,\#\{\text{nonzero last-mode fibers of } Z\}
\ \ge\ f_{H_d}(s)\,w(K A_j)
$$

for every $j$. Choose a lightest nonzero $A_j$, of weight at most $w(A)/s$. By induction replace it by a nonzero decomposable $Q$ without increasing either weight before or after $K$. Take $v$ attaining $f_{H_d}(s)$. Then $P=Q\otimes v$ works. The formula follows from the multiplicativity of weight on pure tensors and the existence of minimizing vectors in each mode. $\square$

## 2. Exact independence and the optimal power

For a prescribed $g=(g_1,\ldots,g_d)$ let $H_i=g_i^\top$. A projection of $(X,gX)$ fails to be uniform exactly when the corresponding rows of the linear map $X\mapsto(X,gX)$ are dependent. Every nonzero relation between its rows has coefficient pair $(-HA,A)$ for some $A\ne 0$. Therefore the smallest size of a nonuniform projection is exactly

$$
D(g)=\min_{A\ne0}\big(w(A)+w(HA)\big)
=\min_{1\le s_i\le n_i}
\left(\prod_i s_i+\prod_i f_{H_i}(s_i)\right).
$$

The second equality follows from the support lemma and choosing minimizing vectors. Thus the pair is exactly $(D(g)-1)$-wise independent.

Suppose now $n_i=n$ and each $H_i$ satisfies, for some constant $0<\rho<1$,

$$
\max(w(v),w(H_i v))\ge \rho n \qquad (v\ne 0).
\tag{1}
$$

In a nonzero pure tensor at least $a$ factors are heavy before transformation or at least $a$ are heavy after it. Thus $D(g)\ge(\rho n)^a$. Conversely for any invertible matrices, choose $a$ factors with input weight one and the rest with output weight one. Then $D(g)\le n^a+n^{d-a}$. This proves optimality in order of magnitude, even allowing arbitrary mode matrices.

For the probabilistic claim, choose $\rho$ so small that the number of vectors of weight at most $\rho n$ is at most $q^{n/4}$. Indeed, for $0<z<1$ the number is bounded by $z^{-\rho n}(1+(q-1)z)^n$, and one can choose $z$ first and $\rho$ second. For any fixed nonzero $v$, $H_i v$ is uniform over all nonzero vectors since the marginal group contains $\mathrm{SL}_n(q)$ and its transpose group is transitive for $n\ge 2$. A union bound over vectors and modes gives failure probability at most $d q^{n/2}/(q^n-1)$.

## 3. Explicit matrices for every fixed field

We include a construction to exhibit one prescribed change of basis for all subsequent bounds. First construct a linear code of dimension $n$, length $2n$ and minimum distance $\Omega(n)$ over $F$. Here are details for sufficiently large $n$. Put

$$
b=\lceil\log_q(2n)\rceil,\quad k=\lceil n/b\rceil,\quad
r=\lceil 5k/4\rceil,\quad \ell=\lceil 5b/4\rceil.
$$

Evaluate polynomials of degree less than $k$ over $\mathbb F_{q^b}$ on $r$ distinct elements. The field has enough elements. Nonzero polynomials give at least $r-k+1$ nonzero values. Encode each symbol by a linear map $F^b\to F^\ell$ of minimum distance at least $\delta\ell$, for a small constant $\delta>0$. Such a map is obtained by growing a subspace one basis vector at a time. If the current space has dimension $j<b$, exclude the union of balls of radius $\lfloor\delta\ell\rfloor$ around its $q^j$ members. Each ball has size at most $q^{\ell/10}$ by the preceding binomial argument for small $\delta$. The union has size less than $q^\ell$ since $b\le 4\ell/5$. A vector outside extends the basis with the claimed distance because any new word with nonzero coefficient on that vector can be rescaled to make the coefficient one.

Restrict the message space to an $n$-dimensional coordinate subspace of $F^{bk}$ and pad with zero symbols to length $2n$. This is possible since $r\ell=(25/16+o(1))n$. The distance is at least $\delta\ell(r-k+1)=\Omega(n)$. All choices are deterministic in polynomial time using fixed enumeration orders. In particular $q^\ell$ is polynomial in $n$, and a degree-$b$ irreducible defining the extension can be found by enumerating monic candidates and testing monic trial divisors through degree $\lfloor b/2\rfloor$, using the usual existence of finite fields.

Use independent code coordinates as the first $n$ positions and reparametrize the code as $(v,Pv)$. To ensure invertibility choose a diagonal matrix $E$ with entries zero or one such that every leading principal minor of $P+E$ is nonzero. At step $j$ the determinant depends affinely on $E_{jj}$ with nonzero coefficient equal to the preceding minor, starting with the empty minor one. At most one choice fails. Now

$$
w(v)+w(Pv)\le 2w(v)+w((P+E)v).
$$

Consequently $P+E$ satisfies (1) for a fixed positive $\rho$. Scaling one row to obtain determinant one preserves weight. Use the resulting matrix as each $H_i$ and take its transpose for $g_i$. Finitely many small lengths may use identity matrices with a smaller constant $\rho$. This completes Theorem 1.

## 4. Transferring the distributions to shallow tests

Write $\mathcal D_g$ for the law of $(X,gX)$ and $\mathcal U$ for independent uniform arrays. Choose any $g$ satisfying (1) in all transposed modes. For every family of Boolean circuits $C$ of fixed depth and size at most $n^B$ in the ordinary $\mathrm{AC}^0$ basis there is a constant $C_0$ such that, uniformly over circuits with these bounds,

$$
\left|\Pr_{\mathcal D_g}(C=1)-\Pr_{\mathcal U}(C=1)\right|
\le \eta_n,\qquad
\eta_n=2^{-n^a/(\log n)^{C_0}}
\tag{2}
$$

for all large $n$. This follows from [Harsha and Srinivasan, Corollary 14](https://arxiv.org/pdf/1604.08121), which gives error $\epsilon$ for size $S$, depth $h$ circuits under $(\log S)^{O(h)}\log(1/\epsilon)$-wise independence of unbiased bits. The linear dependence on $\log(1/\epsilon)$ is important here.

For completeness, arbitrary field alphabet sizes are handled as follows. For each symbol in either distribution consider $L=N$ independent blocks of $u=\lceil\log_2 q\rceil$ fair bits per symbol. Read the first block of value less than $q$, or use a fresh independent uniform symbol on exhaustion. That experiment produces a uniform field symbol. Given the actual symbol, sample the blocks conditionally on producing that symbol, independently at different positions given the symbols. Then every set of at most $D(g)-1$ positions has independent fair blocks under $\mathcal D_g$, and all positions do under $\mathcal U$. In particular any $D(g)-1$ individual bits are independent and fair under the lifted first law. A constant-depth, polynomial-size circuit can select the first successful block by OR over positions with AND tests for all earlier failures. Use a default field symbol on exhaustion. This recovers all original symbols except with probability at most $2N\,2^{-L}$ under either law. Apply the cited theorem to the augmented circuit with error $\eta_n/2$, taking $C_0$ sufficiently large that the required independence is at most $D(g)-1$. The two exhaustion errors fit within the other half. This proves (2) even in odd characteristic.

## 5. Certificates and graph size

Suppose a relation on pairs of arrays contains the support of $\mathcal D_g$ and has $\mathcal U$-probability at most $\mu$. For $\mathrm{TI}_G$ we may take

$$
\mu=|G|q^{-N}\le q^{d n^2-N},
$$

since each first tensor has at most $|G|$ possible partners. Consider an existential verifier $C(X,Y,w)$ in $\mathrm{AC}^0$. For each fixed witness $w$ it is a test to which (2) applies.

* For a sound verifier for the relation, the probability it accepts a fixed $w$ under $\mathcal U$ is at most $\mu$. The probability under $\mathcal D_g$ that any witness from a list of size $M$ succeeds is at most $M(\mu+\eta_n)$.
* For a sound verifier for the complement, the probability it accepts a fixed $w$ under $\mathcal D_g$ is zero. The probability under $\mathcal U$ that any witness from a list of size $M$ succeeds is at most $M\eta_n$.

The list may depend on the full mode change $g$, and the selection from that list may depend on the entire pair of tensors. For complete verification take the list of all possible witnesses. Then the first bound must be at least one or the second at least $1-\mu$, as appropriate. In either case $\log_2 M\ge n^a/(\log n)^C$ with $C$ sufficiently large. The same proof allows public coins with perfect soundness and constant completeness, by conditioning on the coins and then averaging. Lists may also depend on the coins.

For graph outputs, fixing a vertex bijection makes the isomorphism test a conjunction of equalities of output bits. This adds only constant depth and polynomial size, since the outputs are explicit. Taking all $m!$ bijections gives Theorem 2 by $\log_2(m!)\le m\log_2 m$ and polynomial output length. The witness-bit lower bounds in Theorem 3 follow by taking all binary strings of the allowed length. For $Y\ne gX$ apply the complement case to the relation $Y=gX$, now with $\mu=q^{-N}$. If the matrices are input, hardwire the prescribed choice to obtain the same lower bound.

## 6. Certificates for failure of one proposed change of basis

For fixed matrices move the last $d-a$ mode changes to the other side by inversion. The equality to test becomes

$$
(g_1\otimes\cdots\otimes g_a\otimes I)X
=(I\otimes g_{a+1}^{-1}\otimes\cdots\otimes g_d^{-1})Y.
$$

An unequal coordinate has two expansions with at most $n^a$ terms each. Guess the coordinate and prefix sums at boundaries of chunks of $\lfloor\log_2 n\rfloor$ consecutive terms. Each term is a product of a constant number of field elements. Each local consistency check on a chunk therefore has only $O(\log n)$ relevant input and witness bits for a fixed coordinate and can be written by a polynomial-size truth table at constant depth. Check the initial zeros and unequal final sums as well. An OR over all coordinates with tests for the guessed index gives a verifier with $O(n^a/\log n)$ witness bits.

There is a subtlety when only the forward matrices are supplied. We avoid guessing all their inverses. For the selected unequal coordinate, guess only the needed row of the inverse on each of the last $d-a$ modes. The equation $r_i g_i=e_{j_i}^{\top}$ uniquely checks row $r_i$ for coordinate $j_i$ on the promise that $g_i$ is invertible. Verify its $n$ dot products of length $n$ using the same chunk construction. The extra cost per mode is $O(n+n^2/\log n)$ witness bits, within budget since $a\ge 2$. This proves Theorem 3 for mode changes supplied as elements of the stated groups.

## 7. Two refinements

**Concise tensors.** The graph-size and witness bounds still hold with the promise that all mode flattenings of both tensors have full row rank. A uniform array fails this promise in some mode with probability at most $d q^{n-n^{d-1}}$ by testing all nonzero linear combinations of flattening rows. Marginals are uniform under both laws. Thus a fixed witness may gain at most $2d q^{n-n^{d-1}}$ probability on unpromised inputs under either law. This is absorbed into (2) by enlarging $C_0$, since $d-1\ge a$. Completeness is needed only on the promised fraction tending to one. The upper certificate construction works unchanged.

**Adaptive local computations on the full domain.** Suppose each output bit may query at most $k\ge 1$ field entries adaptively, with arbitrary computation between queries. Fix $g$ as in Theorem 1 with $t=D(g)-1$. For a fixed proposed graph bijection, consider its conjunction of equalities. On any partial assignment of at most $t$ entries this conjunction cannot hold identically if the reduction is sound for $\mathrm{TI}_G$. Indeed, some compatible $X$ would then have at least $q^{N-t}>|G|$ partners for large $n$. Pick one nonidentical equality. Each side, regarded as a bit in $F$, is a sum of indicators of accepting paths in its decision tree. Each path indicator is a polynomial of total degree at most $(q-1)k$ by using $1-(x-c)^{q-1}$ for each test of a value. The difference of the sides, reduced by $x^q=x$ in each variable, is a nonzero function of that total degree or less.

A nonzero reduced polynomial of total degree at most $(q-1)k$ is nonzero on at least a $q^{-k}$ fraction of the product space. Indeed, successively take leading coefficients in the variables, with resulting degrees $e_i\in[0,q-1]$. The univariate root bound gives a nonzero fraction at least $\prod_i(1-e_i/q)$ by induction. Concavity of $\log(1-x/q)$ gives $1-e_i/q\ge q^{-e_i/(q-1)}$, and $\sum_i e_i\le(q-1)k$.

Expose both trees using at most $2k$ new queries. As long as total queries stay within $t$, each adaptive transcript has exactly its product-law probability under $\mathcal D_g$, since it specifies a cylinder on at most $t$ entries. Each trial therefore detects failure with conditional probability at least $q^{-k}$. Repeating on the restricted conjunction gives, for any list of $M$ possible bijections, success probability at most

$$
M(1-q^{-k})^{\lfloor t/(2k)\rfloor}.
$$

This bound has no graph-size assumption. In particular for constant $k$ a correct reduction needs $m\log(2m)=\Omega(n^a)$ by taking $M=m!$. The same bound on list success holds on uniform independent arrays for reductions from the complement. In that case a partial assignment of at most $t$ entries always extends to some $(X,gX)$ by independence, so a sound conjunction cannot hold identically on the restriction.
