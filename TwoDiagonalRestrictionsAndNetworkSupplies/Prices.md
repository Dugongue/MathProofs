# A uniform rate for arbitrary direct sums on four vertices

Use the [comparison conventions](Duality.md). Let $T=\bigoplus_{i=1}^m G_i$ on just four legs, with $G_i$ any products of wires, allowing arbitrary dimensions, missing edges, parallel edges and repeated summands. Let $S$ consist of the two independent diagonal wires $aa'$ and $bb'$, possibly unequal. The choice of summand is a common label on all four legs.

**Theorem.** Suppose $S\preceq_M T$. Then
$$
 \rho(S,T)\le(3-2\sqrt2)\log_2 m .
$$
Furthermore every fraction below $(2+\sqrt2)/4$ of the target rate is attainable under exact asymptotic restriction, without a positive copy exponent. More precisely, for positive integers $p,q$ with $p/q\le(2+\sqrt2)/4$,
$$
                       S^{\otimes p}\lesssim T^{\otimes q}.
$$
The loss bound is per supply tensor. Thus if $S^{\otimes N}\preceq_M\bigoplus_{i\le m_N}G_{i,N}$ with $\log m_N=o(N)$, the exact copy exponent for this comparison is $o(N)$. These are two successive asymptotic statements, first at fixed $N$. Applying the result to ordinary powers of a fixed direct sum by expanding all words would generally have exponential label count.

The proof identifies a normalization issue remaining even in this family. Related projective results and limiting rates for lists of large-alphabet graph products appear in [Houlberg, Theorems 1 and 3](https://aixiv.online/pdf/2612.06599).

## 1. Plane contraction preserving the two pairs

For an ordinary rational Strassen spectral point $\phi$, put $d_{ij}=\log_2\phi({\rm EPR}_2(i,j))$. Arbitrary wire dimensions have log value $d_{ij}\log_2 d$ for dimension $d$, by multiplicativity, monotonicity and comparing powers with powers of two. These six distances form a pseudometric realized in a CAT(0) space by [Arithmetic tensor geometry, Sections 3–4](https://mathcommunity.github.io/oai-math-revised/papers/Arithmetic-tensor-geometry-December-11-2026/paper.pdf#page=9).

There is a planar placement preserving both diagonal lengths and decreasing or preserving every cross distance. One way to see this is the planar-plus-pendant representation in Houlberg's Theorem 1. Move the pendant endpoint directly away from its mate by the pendant length, using any direction if coincident. Here is an independent argument.

Write $A=d_{aa'}$, $B=d_{bb'}$. In Euclidean space with these two prescribed lengths, the possible vectors of four **squared** cross distances form a convex set by orthogonal direct sum with square-root weights. Any such configuration can be projected to the span of the two segment directions without changing either prescribed length or increasing other distances. The upward closure of the squared-distance set is closed by compactness after fixing one endpoint and bounding all the distances.

By separation it suffices for each nonnegative weighting of the four entries of sum one to attain a Euclidean weighted sum no larger than the given sum. View the weighting as the joint law of two bits $I,J$ choosing the endpoints, with means $p,q$ and covariance $z$. For independent bits the given mean squared distance is at least
$$
                     p(1-p)A^2+q(1-q)B^2,
$$
by applying squared-distance convexity along the two geodesics successively. The change for the joint law is $z$ times the alternating sum of the four squared distances. That alternating sum has absolute value at most $2AB$. Indeed the CAT(0) quadrilateral inequality in two orderings bounds it by $A^2+B^2$. Subdivide the two segments into $r,s$ equal pieces and telescope over all small rectangles to obtain $(s/r)A^2+(r/s)B^2$. Optimize by rational approximation, with zero lengths immediate. Thus the given mean is at least the displayed expression minus $2|z|AB$. This last bound is attained on a line by using endpoint positions $(I-p)A$ and $\pm(J-q)B$ with the appropriate sign. This proves separation and the placement assertion.

## 2. Controlling the normalization

For the contracted planar placement write $W$ for half the perimeter of the convex hull, with the length convention for a segment. We claim
$$
                         W\le C_4=4-2\sqrt2 .
$$
Indeed [Zhou, Lemma 5.1, equation (8)](https://arxiv.org/pdf/2610.34273v3#page=46) gives $4\sum_{i<j}\lambda_i\lambda_jd_{ij}\le1$ for every probability vector. This still holds for the contracted distances. [Grenfell, Proposition 3.2](https://hexagonmath.org/pdf/2612.03435v2#page=5) bounds the perimeter of a planar $s$-gon by $s^2\sin^2(\pi/(2s))$ times the maximum of that quadratic expression on its vertices. For $s\le4$ this yields the claim. Segments have length at most one directly.

## 3. Transferring the comparison

Let $D$ be the log price of $S$ and $q_i$ the log prices of $G_i$ at $\phi$. For the plane placement the corresponding unnormalized wire costs are $D$ and $q_i'\le q_i$. If $D=0$ there is nothing to prove. Otherwise $W>0$. A modular spectral plane exists by [Arithmetic tensor geometry, Theorem 5.8](https://mathcommunity.github.io/oai-math-revised/papers/Arithmetic-tensor-geometry-December-11-2026/paper.pdf#page=16). On the four labeled sites, normalizing by $W$ gives a modular spectral point, including repeated sites via grouping. See also [Eto, Theorems 3.4 and 3.9](https://arxiv.org/pdf/2612.39031#page=12). Thus
$$
 D\le W\log_2\sum_i 2^{q_i'/W}
   \le g(W),\qquad
 g(w)=w\log_2\sum_i 2^{q_i/w}.
$$
If sites coincide one can equally take limits through distinct placements. The finite entropy identity gives
$g(w)=\max_\pi(\sum_i\pi_i q_i+w\mathcal H(\pi))$.
Since $q_i\ge0$ and entropy is between zero and $\log_2 m$,
$$
 D\le g(1)+(C_4-1)\log_2 m,\qquad
 D\le C_4 g(1), \qquad g(1)=\log_2\phi(T).
$$
For any $p,q$ in the theorem, apply Strassen duality over the rationals to the second inequality. For the first one apply it to $S^{\otimes n}$ and $\lceil m^{(C_4-1)n}\rceil$ copies of $T^{\otimes n}$ for fixed $n$, then take the infimum in the exact exponent. See [Eto, Theorem 2.10 and Proposition 4.14](https://arxiv.org/pdf/2612.39031#page=25). $\square$

In particular, every ordinary spectral obstruction to (QX) in this family would have to forbid **all** such contractions with $W\le1$. It would also require
$$
  g(1)< D\le \max_\pi\left(\sum_i\pi_iq_i'+W\mathcal H(\pi)\right)
$$
for every contracted configuration. The projective distance cone alone leaves this entropy difference unresolved.

## 4. Shared labels and nested expressions

The multiplicative rate bound extends further. Allow arbitrary finite expressions on the four sites generated by wires, common labels on any subsets, products and direct sums on subsets. In a sum on $A$ each operand is supported on $A$ with trivial factors elsewhere, and each site of $A$ gets the summand label. The same rate fraction $(2+\sqrt2)/4$ works for all these supplies. If every common label and every direct sum uses at most three sites, the fraction improves to $8/9$.

Indeed let $\delta(A)$ denote the log price at $\phi$ of a binary common label on $A$, and $W(A)$ the half perimeter after the same planar contraction. For positive $\delta(A)$, restriction to $A$ normalizes to a spectral point after dividing log prices by $\delta(A)$, by [Arithmetic tensor geometry, Section 3.2](https://mathcommunity.github.io/oai-math-revised/papers/Arithmetic-tensor-geometry-December-11-2026/paper.pdf#page=8). Hence
$$
 W(A)\le C_s\delta(A),\qquad
 C_s=\tfrac12 s^2\sin^2(\pi/(2s)),\qquad s=|A|\ge2,
$$
by the same Zhou and Grenfell inequalities on that subset. In particular $C_2=1$, $C_3=9/8$. At scale zero both configurations collapse on $A$ and all log prices there vanish. Singletons also cost zero.

With $C$ the largest relevant constant, every expression has planar log price at most $C$ times its ordinary log price at $\phi$. The claim starts with the common labels, adds under products, and follows at each sum by maximizing the average child price plus the scale of that sum times the entropy. This uses the same probability vector to compare the two expressions and the separate scale inequality for each subset. Binary wires are unchanged in the demand pairs. Modular monotonicity and duality therefore give the claimed fractions. This argument uses only the listed expression operations. An arbitrary restriction of an expression need not inherit its lower price bound.
