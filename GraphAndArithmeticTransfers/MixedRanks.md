# Mixed tensor ranks and relations among discriminants

Combine the [rank formula](ArithmeticRank.md) with the [independent specialization theorem](IndependentFields.md). Only the final existence result uses the uniform arithmetic input specified in the latter note.

## Detecting relations

Over a characteristic-zero field $K$, take a finite list $T_i$ of concise geometrically diagonal tensors of common order $k\ge3$, in dimensions $d_i\ge5$. Suppose the Galois group on each intrinsic set $\Omega_i$ is $S_{d_i}$ and the joint image contains $\prod_i A_{d_i}$. Let $\Delta_i\in K^\times/K^{\times2}$ be the discriminant class of the corresponding étale algebra. Its square root transforms by the sign of the permutation of the $i$-th set, by the Vandermonde product of the distinct conjugate values of a primitive element.

Let $R$ be the ordinary $K$-rank of the product of the Kronecker powers with exponents $m_i\ge0$, not all zero, omitting factors of exponent zero. Write $D=\prod_i d_i^{m_i}$ and

$$
u_i=\sum_{j=0}^{d_i} S(m_i,j),\qquad
v_i=S(m_i,d_i-1)+S(m_i,d_i),
$$

where $S(m,j)$ counts partitions of $m$ positions into $j$ nonempty parts, including $S(0,0)=1$. Put $\mathcal C=\{J: \prod_{i\in J}\Delta_i=1\}$, including the empty set. Then

$$
\boxed{\displaystyle
\frac{(k-1)D-R}{k-2}=
\sum_{J\in\mathcal C}\prod_{i\in J}v_i\prod_{i\notin J}u_i .}
$$

Thus mixed ordinary ranks recover **exactly** the binary relation space of the discriminants. Only choices $m_i\in\{0,d_i-1\}$ are needed. A relation makes no contribution until every exponent on its support reaches $d_i-1$.


### Proof

Let $S=\prod_i S_{d_i}$ and $H$ be the joint group. The sign image of $H$ has annihilator $\mathcal C$ in the binary character group, by the transformation rule for square roots. Since $\prod_i A_{d_i}\le H$, we have

$$
[S:H]\,1_H(g)=\sum_{J\in\mathcal C}\prod_{i\in J}\operatorname{sgn}(g_i)
\qquad(g\in S).
$$

Indeed the sum vanishes off $H$ by pairing terms and equals the index on $H$. Average the product of the fixed-point counts on $\Omega_i^{m_i}$ against this identity. The left side gives the orbit count needed in the mixed form of (1) of the rank note. On the right ordinary averaging gives $u_i$, one orbit per equality pattern. Sign-weighted averaging gives one per pattern whose point stabilizer consists only of even permutations, and zero otherwise. To see this, sum over tuples first and then average sign over their stabilizers. A tuple using $j$ letters leaves a symmetric group on $d_i-j$ unused letters, giving precisely $v_i$. This proves the formula.

For recovery take exponents $d_i-1$ on a nonempty subset $I$ and zero elsewhere. Divide the left side by $\prod_i u_i$. Each $J\subseteq I$ in $\mathcal C$ contributes the known positive weight $\prod_{i\in J}1/u_i$. Subtract contributions from proper subsets in order of increasing size, starting with one for the empty set. The remaining term is positive exactly when $I$ is a relation.

### Which relation spaces occur?

Exactly the binary linear subspaces without a word of weight one occur over characteristic-zero fields allowed to vary. Necessity follows from surjectivity onto each symmetric group. For sufficiency give each letter of each set its own independent indeterminate over $\mathbf Q$. For the desired subspace $C$, take the fixed field of the inverse image of $C^\perp$ under the sign map on $S$ acting on this rational function field. Every projection of $C^\perp$ onto one coordinate is onto, since the corresponding unit vector is absent from $C$. Hence the joint group contains the alternating product and projects onto every symmetric factor. Take for each factor the trace form of the étale algebra with the indicated indeterminates as roots. The splitting field is the rational function field itself, and the square-class relation space is $(C^\perp)^\perp=C$.

### Sharpness for a relation of arbitrary length

For a set $J$ of at least two indices take independent indeterminates for each letter of each set. In their rational function field let $K$ be the fixed field of the subgroup of $S$ on which the product of signs indexed by $J$ equals one. The individual groups are still full symmetric groups. Take the trace forms of the polynomials with the indicated roots. The relation space consists only of $\varnothing,J$. Compare with the fixed field of $S$, where it is trivial. Even knowing ranks at all exponents on all proper subcollections of $J$ cannot distinguish these situations. At the first simultaneous threshold on $J$, with no other factors present, the rank drops by exactly $k-2$.


## Simultaneous control on arithmetic progressions

For every $d\ge5$ consider the affine line of symmetric trilinear forms over $\mathbf Q$ obtained by taking the coefficient of $X^{d-1}$ modulo $X^d-X-t$ in the product of three inputs of degree less than $d$. On **every infinite rational progression** with nonzero step there is a set of indices with bounded gaps, with bound depending only on $d$, on which the formula above holds simultaneously for every finite choice of distinct parameters and every choice of exponents. In particular, as long as every exponent is at most $d-2$, the rank is always

$$
2d^{\sum_i m_i}-\prod_i u_i .
$$

At higher exponents the only possible changes from that expression are accounted for by square-class relations. Independence of the discriminants themselves is not assumed.

Indeed the geometric monodromy of the polynomial map $X\mapsto X^d-X$ is $S_d$. Its finite critical points are simple with distinct critical values $-(d-1)X/d$ at those points. Over the complex numbers the local loops there act by transpositions. They generate a transitive group since loops about the finite branch values generate the fundamental group of the punctured affine line and the covering curve there is connected. A transitive group generated by transpositions is symmetric, by connectivity of the graph of those transpositions. The arithmetic group is therefore the same and the splitting cover is regular. Its perfect residual subgroup is $A_d$.

Apply Theorem 2 of the independent specialization note over $\mathbf Q$ with trivial auxiliary extension. Each chosen field has full group and the joint action over the solvable closure is the entire product of the alternating groups. This gives exactly the hypotheses above. The tensors have the asserted Galois sets by the perfect pairing and the distinct roots at the selected values. The selection is made once, independently of the number and multiplicities of the factors.
