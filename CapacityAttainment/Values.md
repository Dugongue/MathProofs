# Linear realizations and large denominators for Shannon capacity

Write $\alpha(G)$ for the independence number of a finite nonempty simple graph. Use disjoint union for addition and strong product for multiplication. We use multiplicative units for Shannon capacity,

$$
\Theta(G)=\lim_{n\to\infty}\alpha(G^n)^{1/n}.
$$

Two distinct words in a code must have distinct nonadjacent symbols in some common position. Concatenation makes the logarithms of the maximum code sizes superadditive, so the limit exists and equals the supremum.

## Results

**Theorem 1.** Let $p$ be an integer and $t$ a rational with $4608\le t\le p$ and $pt$ integral. There are complementary graphs $P,D$ on $pt$ vertices such that

$$
\alpha(P)=\Theta(P)=p,\qquad
\Theta(P+D)=p+t.
$$

All the graphs $P+D$ so obtained can be combined by arbitrary disjoint unions and strong products, with capacity given by the same arithmetic expression. Isolated letters are allowed as well.

In particular, for each $k\ge4609$, **every rational of denominator $k$ at least $k+4608$ occurs**, on at most $\lfloor r\rfloor+9217 k$ vertices for target $r$. Take $p=k$, $t=4608+\{r\}$ and add isolated vertices. For smaller $k$ one can take the least multiple $p$ of $k$ exceeding 4608. Thus $r\ge k+9216$ works for every $k$, on $O(r)$ vertices. For any factorization into pairwise coprime integers $k=\prod_i k_i$, $k_i\ge 2$, the sufficient threshold can also be taken to be $\sum_i(k_i+9217)$, still on $O(r)$ vertices. Indeed the Chinese remainder theorem expresses any residue modulo one with denominator dividing $k$ as a sum of residues of denominators dividing the $k_i$. Apply the construction to each, then pad the integral difference.

**Theorem 2.** For every sufficiently large order $N$, at least

$$
\exp\big(\Omega(\sqrt{N\log N})\big)
$$

distinct rational capacities in one unit interval occur on connected diameter-two graphs of that order with one common independence number and one common squarefree reduced denominator. The denominator itself is at least this large.

**Theorem 3.** For every sufficiently large $R$, the interval $(\lfloor R\rfloor-1,\lfloor R\rfloor]$ contains at least

$$
\exp\big(\Omega(\sqrt{R\log R}\,\log R)\big)
$$

different rational capacities sharing a reduced denominator at least this large. The same interval contains at least $\exp(\Omega(\sqrt{R/\log R}\,\log\log R))$ different reduced denominators of rational capacities.

The argument uses the binary rank bound of [Haemers](https://doi.org/10.1109/TIT.1979.1056027) and complementary graph pairing as in [Mergen's work on antiflag graphs](https://www.gokhanmergen.com/agentic-information-theory/papers/shannon-union-antiflag.html). The main construction lets the ratio of the order to the binary rank vary in increments of $1/p$. The key is to couple random orthonormal bases across shared coordinates.

## 1. Local freedom in dimensions seven and eight

Take $q=7$ or $8$. On $\mathbb F_2^q$ use the standard bilinear dot product. Let $V_q$ be the odd-weight vectors, omitting the all-ones vector $\mathbf 1$ if present. Their counts $n_q$ are 63 and 128. For a random orthonormal basis write $X$ for its real zero-one incidence vector on $V_q$. No such basis can include $\mathbf 1$ since every norm-one vector has dot product one with it.

**Lemma 1.** Define $b$ on $V_q$ by

$$
b_v=\begin{cases}
1/2 & v\text{ is a coordinate vector},\\
q/(2(n_q-q)) & \text{otherwise}.
\end{cases}
$$

If $\sum_v z_v=q$ and $|z_v-b_v|\le 1/4608$ everywhere, then there is a distribution on orthonormal bases with $\mathbb E X=z$.

**Proof.** We first justify which pairs occur in a basis. A nonsingular symmetric bilinear space over $\mathbb F_2$ that is nonalternating has an orthonormal basis. Split off norm-one lines until an alternating remainder is reached. A nonsingular alternating space splits into hyperbolic planes by repeatedly taking two vectors with pairing one and passing to their orthogonal complement. A norm-one line with vector $e$ and an orthogonal hyperbolic plane with basis $a,b$ can be replaced by the three orthonormal vectors $e+a,e+b,e+a+b$. This absorbs all planes.

An orthonormal list of one or two vectors in our ambient space extends precisely when its orthogonal complement is nonalternating, since the complement has positive dimension here. As $x\cdot x=x\cdot\mathbf 1$, the obstruction is exactly $\mathbf 1$ belonging to the span of the list. Thus all vectors in $V_q$ extend. Orthogonal pairs extend except for complementary pairs in dimension eight. Mapping one completed ordered basis to another gives transitivity on vertices and on extendible ordered pairs.

Let $A$ be the adjacency matrix of the extendible pairs. With the uniform law on orthonormal bases, write $S=\mathbb E[XX^\top]$. Transitivity and the fixed basis size give

$$
S=\frac q{n_q}\left(I+\frac{q-1}{d}A\right)
$$

where $d$ is the common degree. We claim $S\succeq I/72$ over the reals.

* For $q=7$, orthogonality gives $d=32$ and $A^2=16I+16J$, with $J$ the all-ones matrix. Indeed two distinct labels and $\mathbf 1$ are linearly independent by parity and the exclusion of $\mathbf 1$. The two orthogonality conditions and odd parity therefore leave 16 possibilities. The excluded vector could not satisfy orthogonality. The least eigenvalue of $A$ is at least $-4$, giving the claim.
* For $q=8$, let $U$ count all orthogonal pairs and $K$ be the permutation matrix interchanging complementary labels. Then $A=U-K$, $d=63$ and

$$
U^2=32J+32(I-K).
$$

Here $U$ has degree 64. Complementary vectors have no common odd orthogonal vector, while other distinct labels impose independent conditions together with odd parity. Also $UK=KU=J-U$. On the $+1$ eigenspace of $K$ perpendicular to constants, $U$ vanishes. On the $-1$ eigenspace $U^2=64 I$. Thus $A$ has least eigenvalue at least $-7$, giving $(8/128)(1-49/63)=1/72$ as a lower bound for $S$.

The vector $b$ is the mean of the mixture giving weight $\lambda=n_q/(2(n_q-q))$ to the uniform law and the remaining weight to the coordinate basis. Put $\delta=z-b$ and $h=S^{-1}\delta$. Replace the uniform part's density $\lambda$ relative to the uniform law by $\lambda+X^\top h$. This changes the mean by $Sh=\delta$. It preserves total mass since

$$
q\mathbb E[X^\top h]=\mathbf 1^\top Sh=0.
$$

Finally

$$
|X^\top h|\le 72\sqrt{q n_q}/4608\le 1/2<\lambda.
$$

All weights remain nonnegative. This proves the lemma. $\square$

## 2. A chain of bases with exact uniform coverage

**Lemma 2.** For every integer $p\ge31$ and real $t\ge4608$ with $pt$ integral, there is a list of $pt$ labeled odd vectors in $\mathbb F_2^p$, allowing repetitions, and a random orthonormal basis drawn from this list that contains each label with probability $1/t$.

**Proof.** Write $p-1=6a+7b$ with nonnegative integers $a,b$. Indeed take $b$ between 0 and 5 congruent to $p-1$ modulo 6. For each such residue $7b$ is at most the least integer of that residue at least 30. Use $a$ blocks of size seven and $b$ of size eight in a chain. Consecutive blocks share one coordinate, with different coordinates on the two sides of an internal block. Other coordinates are private. This uses $p$ coordinates.

For each block $i$ of dimension $q_i$ let $s_i$ be the number of shared coordinates, $w_i=q_i-s_i/2$. Then $\sum_i w_i=p$. In block $i$ reserve each shared coordinate vector as a temporary symbol. All other labels of $V_{q_i}$ are permanent types. The target masses $b_v$ on permanent types sum to $w_i$.

Round the cumulative masses $t\sum_{j\le i} w_j$ to nearest integers $L_i$, using $\lfloor x+1/2\rfloor$. Write $\varepsilon_i=L_i-t\sum_{j\le i}w_j$, taking $L_0=\varepsilon_0=0$. The last error is zero. The permanent multiplicities $m_{iv}$ in block $i$ can be chosen as floors or ceilings of $t b_v$ with sum $L_i-L_{i-1}$. Indeed this integer differs from $tw_i$ by strictly less than one and so is either its floor or its ceiling. Both are attainable by rounding the individual terms.

Set $z_v=m_{iv}/t$ on permanent types. On a temporary left or right symbol respectively prescribe

$$
z_{\rm left}=\tfrac12+\varepsilon_{i-1}/t,\qquad
z_{\rm right}=\tfrac12-\varepsilon_i/t
$$

whenever that symbol exists. The total in each block is $q_i$, every change from $b$ is at most $1/t$, and the two probabilities at each common coordinate sum to one.

Take the local laws from Lemma 1. Draw the first basis and proceed along the chain, drawing each successive basis from its law conditional on its left symbol being present exactly when the preceding right symbol was absent. These conditioning events have positive probability. The complementary marginals ensure inductively that each block retains its prescribed law.

Delete the temporary symbols. At every shared coordinate exactly one basis contained its temporary vector. All remaining vectors on that side have entry zero there by orthogonality. Hence all vectors remaining after deletion, embedded by zero extension, are mutually orthogonal and have norm one. There are $\sum_i q_i$ minus the number of links, exactly $p$. Whenever a permanent type is selected, choose one of its $m_{iv}$ copies uniformly. This gives probability $1/t$ to every labeled copy among the $\sum_i(L_i-L_{i-1})=pt$ copies. $\square$

## 3. A common upper bound and exact lower codes

Make two distinct labels adjacent in $P$ precisely when the corresponding vectors have dot product one. Write $D=\overline P$. Any basis from Lemma 2 is independent in $P$ and a clique in $D$.

In arbitrary products, assign weight $p$ to $P$ and $t$ to $D$, using the relevant parameters in each position. A code has size at most the product of these weights. Indeed the binary Gram matrix on $P$ has rank at most $p$, diagonal one and zeros on distinct nonneighbors. The tensor product of such matrices restricts to an identity matrix on a code. For $D$ positions first select independent random cliques as above and keep only words passing every clique test. Survivors project injectively to a code on the $P$ positions. Taking expectations gives the asserted bound including all $D$ factors.

Disjoint unions obey the sum upper bound by splitting words according to their component choices. Thus the bounds are compatible in arbitrary sums and products, with an isolated letter assigned weight one. In particular $\Theta(P)=p$ by the basis lower bound.

One $P$ and one $D$ from the same list have a code of size $pt$ in their product by repeating a common label in both positions. In $(P+D)^n$ pair each $D$ with a separate $P$ whenever there are enough $P$ positions. In unused $P$ positions choose from a basis. Different component patterns are automatically distinguished. Summing gives at least

$$
(p+t)^n\Pr\{\operatorname{Bin}(n,t/(p+t))\le n/2\}
$$

words. For $t\le p$ the probability is at least $1/2$ by comparison with the fair binomial. This proves equality of capacity and upper bound.

More generally let $d_i$ be nonnegative integers of finite support for $i\ge1$, and put

$$
F=P+\sum_{i\ge1}d_i D^i,\qquad
W=p+\sum_{i\ge1}d_i t^i .
$$

We have the useful implication

$$
\sum_{i\ge1} i d_i t^i < p\quad\Longrightarrow\quad \Theta(F)=W.
$$

Indeed draw each position's summand independently with probability proportional to its weight, distinguishing each copy. The surplus of available $P$ positions over the number of individual $D$ factors has positive mean per position. The weak law of large numbers gives a nonnegative surplus with probability tending to one. On each such pattern pairing attains the full product weight exactly, giving the lower bound $(1-o(1))W^n$.

For completeness, when two graphs attain these compatible bounds their product does by concatenation of the corresponding codes in parallel. Their disjoint union does too. For a graph of capacity $s$ and any $0<u<s$, its code sizes at all lengths $j\ge0$ are at least $c u^j$ for some $c>0$ by convergence of the roots, taking the length-zero size as one. Use this estimate for both graphs and sum over component patterns to get the binomial lower bound $c_1 c_2(u_1+u_2)^n$. Taking roots and letting the $u_i$ increase to their respective capacities proves the assertion. This finishes Theorem 1 and establishes the combination rule for the graphs $F$ as well.

## 4. Counting values at fixed order

Use the primes in $(x,2x]$ for a sufficiently large real $x$. By the [prime number theorem](https://mathworld.wolfram.com/PrimeNumberTheorem.html) their number $h$ is of order $x/\log x$. At each prime $p$ choose any $1\le u_p<p$ and use Theorem 1 with $t_p=4608+u_p/p$. The disjoint union has capacity

$$
\sum_p(p+4608)+\sum_p u_p/p .
$$

For $K=\prod_p p$, multiplication by $K$ gives numerator congruent to $u_p K/p$ modulo $p$. Thus all $\prod_p(p-1)$ choices give different residues modulo one with reduced denominator $K$. Both counts $\prod_p(p-1)$ and $K$ are $\exp(\Omega(x))$.

Add at most $h$ isolated letters to make the integer parts equal to $\sum_p(p+4608)+h$. The orders are $O(\sum_p p)=O(x^2/\log x)$. Choose $x=c\sqrt{N\log N}$ for a sufficiently small fixed $c>0$ so all orders are strictly less than $N$. Add universal vertices, adjacent also to one another, to reach $N$. Replacing these letters in a code by any fixed old symbol loses no distinguishing coordinate, so every code size is preserved. Each graph now has diameter two because some old pair remains nonadjacent. Pigeonholing the independence number costs a factor of at most $N$, absorbed into the exponential bound. This proves Theorem 2.

**A limitation of this particular method.** If a rational answer is certified as an integer plus $\sum_j M_j/p_j$ for positive integers with $\sum_j p_j\le N$, its reduced denominator divides $\operatorname{lcm}_j p_j$. The logarithm of this least common multiple is $O(\sqrt{N\log N})$. To see this, assign each maximal prime power to one divisible $p_j$. The powers assigned to any one integer are coprime in pairs and their sum is at most their product, hence at most $p_j$. Powers above $y$ therefore contribute at most $(N/y)\log N$ to the logarithm. Those at most $y$ contribute at most $\pi(y)\log y=O(y)$. Take $y=\sqrt{N\log N}$. Thus the denominator scale in Theorem 2 matches this restriction. This argument gives no upper bound of that scale for arbitrary graphs.

## 5. Counting values at fixed capacity

Use primes in the same interval and set

$$
t_p=4608+1/p,\qquad
m_p=\left\lfloor\frac{\log p}{4\log 4609}\right\rfloor .
$$

For each $p$ choose integers $0\le d_i\le\lfloor p^{1/4}\rfloor$ independently for $1\le i\le m_p$. For large $p$,

$$
\sum_{i=1}^{m_p} i d_i t_p^i
\le m_p^2 p^{1/2}=o(p).
$$

Section 3 therefore realizes $p+\sum_i d_i t_p^i$ as an exact capacity below $2p$.

Different digit lists have different residues modulo one. If they last differ at position $j$, multiply the difference by $p^j$ and reduce modulo $p$. The result is the nonzero digit difference modulo $p$ since $pt_p\equiv1\bmod p$. Likewise a highest nonzero digit at position $j$ gives reduced denominator $p^j$. All-zero digits give denominator one.

Take $x=c\sqrt{R\log R}$ with $c>0$ small enough that $\sum_p 2p<\lfloor R\rfloor-1$. Add the graphs for distinct primes and pad by isolated letters into the desired interval. Distinct local residues cannot cancel across primes since the respective denominators are coprime. Requiring $d_{m_p}\ne0$ gives $\exp(\Omega((\log x)^2))$ choices at each prime, all yielding the same local denominator $p^{m_p}$. The product of these denominators and the total number of local-choice lists both have logarithm $\Omega(x\log x)$. Allowing the highest nonzero position to vary, including the option of all digits zero, yields at least $\prod_p(m_p+1)$ distinct reduced denominators, whose count has logarithm $\Omega((x/\log x)\log\log x)$. This proves Theorem 3.

The powers $D^i$ in this last construction can have order $\exp(O((\log R)^2))$. Theorem 3 counts values under a capacity constraint alone. Neither theorem proves that all large rationals above a single absolute threshold occur, or that any finite graph has transcendental capacity.
