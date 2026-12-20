# Field extensions as resources

A split smoothing can become possible after extending the ground field. The following construction assigns an exact computational meaning to independent quadratic extensions. It requires no undecidability hypothesis.

**Theorem.** Choose distinct rational primes $p_1,\ldots,p_m$. Given a monotone Boolean circuit $C$ with constants, AND and OR, construct a single rational algebra $A$ of polynomial table size such that for every characteristic-zero field $k$,

$$
A\text{ has a split formal smoothing over } k
\quad\Longleftrightarrow\quad
C\big([p_1\in k^{\times2}],\ldots,[p_m\in k^{\times2}]\big)=1.
$$

In particular for $k_S=\mathbb Q(\sqrt{p_i}:i\in S)$ the successful subsets are exactly the up-set of the circuit. Every finite antichain is the set of minimal successful subsets for one table. The construction takes polynomial size in the circuit description even when the antichain is exponentially larger.

**Proof.** Give each wire a variable $b$ with $b^2=sb$ for a homogenizing variable $s$. For input $i$ impose $y_i^2=p_i b_i^2$. Require constants and the output by homogeneous linear equations multiplied by every coordinate. Use $s c=ab$ for AND and $s c=s(a+b)-ab$ for OR. At $s=0$ every wire and then every $y_i$ vanishes. In the affine chart each input can be activated only if the corresponding square root exists. The available inputs may be left inactive. By monotonicity there is an accepting assignment precisely when the full set of available inputs accepts. Apply [the pencil](Pencil.md).

For the asserted fields, the square classes of the primes are independent by valuations. More explicitly, when adjoining $\sqrt p$ to a field without it, $(a+b\sqrt p)^2$ in the old field forces $ab=0$. Thus an old element becoming square was either square already or $p$ times a square. Induction gives the exact input set $S$. A disjunction of the conjunctions specified by the members of an antichain realizes precisely its upward closure.

For a concrete example take the condition that at least $r$ of the $m$ roots are available. Prefix thresholds satisfy

$$
T_{i,j}=T_{i-1,j}\ \lor\ (T_{i-1,j-1}\land b_i)
$$

with threshold zero always true and positive thresholds on an empty prefix false. This uses $O(mr)$ gates, yet the minimal successful sets number $\binom mr$. At $r=\lfloor m/2\rfloor$ this is at least $2^m/(m+1)$. The same thresholds hold for the [simultaneous power tensors](Powers.md).

## Composition and optimization

For arbitrary projective quadratic systems the disjoint-block construction of [Arithmetic](Arithmetic.md) realizes OR of their field-point tests. AND uses a matrix of Segre variables with all two-row minors zero. Impose the first system on each column and the second on each row. A nonzero rank-one matrix gives nonzero witnesses in both directions and conversely their outer product works. Applying the pencil realizes these operations on the smoothing predicates represented by those systems.

Even optimizing over prime sets is hard. Given a graph, use $\bigwedge_{ij\in E}(b_i\lor b_j)$ with one prime per vertex. The minimum number of adjoined roots is the minimum vertex-cover size. In fact the minimum degree of **any** number field admitting a split formal smoothing of this table is $2^{\tau(G)}$. Every accepting field contains the multiquadratic field of a cover, of degree $2^{|S|}$ by the same independence argument. Conversely a minimum cover supplies such a field. Isolated vertices do not affect the formula. Polynomial-size prime lists can be obtained by sieving using the standard bound on the $m$-th prime.