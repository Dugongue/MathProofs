# Ambiguity, field descent and smart queries

Use $k=\mathbb F_q$, $q=p^f$, and the parameters $n,N,t,M$ of [the section theorem](Slice.md), with $N$ the dense input bit length. All conclusions apply to ordinary and special-linear comparison. First pass to concise supports, dropping any determinant requirement on a site with unused dimensions, since the determinant can be chosen arbitrarily there by extending the map. Incompatible dimensions and zero tensors can be handled directly. For positive comparisons the parameters agree on both sides.

## 1. Polynomial time with quasipolynomial ambiguity

There is an all-input polynomial-time verifier with zero accepting strings on negatives and on positives at least one and at most
$$
 \begin{cases}
       n^3 M^t & p>M^t,\\
       q^{5t} & p\le M^t .
 \end{cases}
$$
On a promise of smooth ordinary stabilizers one may use the first bound for every $q$. More generally this works with a uniquely verified ordinary geometric dimension on positives, in particular with a polynomial bound on the local nilpotence exponent at the identity. In these statements the first bound uses the prior [identity-component verifier](../TensorAmbiguityAndWidths/Certificates.md) and hence its finite Lie group frame and section lemmas. The second bound uses only the [three-adjoint verifier](../TensorAmbiguityAndWidths/Dimension.md) and its linear and arithmetic subroutines.

Indeed for $p>M^t$ smoothness is automatic by the section theorem. The first verifier charges at most the number of rationally fixed geometric components of the constrained group. This is at most $n^3M^t$. In the other case the second verifier charges at most the index in the ordinary rational group of the product of the three slot kernels. That product contains $L(k)$, giving the second bound. Both decision procedures here are nondeterministic verifiers with polynomial clocks, even when their bounds are large. The branch in the all-input algorithm is chosen deterministically.

**Consequences.** If $t$ and $f$ are bounded by fixed powers of $\log(N+2)$ then the number of witnesses is at most
$$
                 2^{O((1+t+ft^2)\log(n+2))}.
$$
This includes every prime field, even of unbounded bit length, when the smallest flattening rank is polylogarithmic. For smooth ordinary stabilizers the restriction on $f$ disappears and the exponent is $O((1+t)\log(n+2))$. Thus for example at smallest rank $O(\sqrt{\log N})$ the smooth case takes at most $2^{O(\log^2 N)}$ words. Over arbitrary prime fields the same last exponent follows already at rank $O((\log N)^{1/4})$. In each case time **per word** is polynomial, which would not follow just from a quasipolynomial deterministic search. A smaller bound such as $t\log q=O(\log N)$ gives FewP by the rational estimate alone.

For an example with three unbounded ranks take the direct sum of $s$ copies of the rectangular matrix multiplication form $\operatorname{tr}(XYZ)$ with $X$ of size $1$ by $m$, $Y$ of size $m$ by $m$, $Z$ of size $m$ by $1$. An off-diagonal transferable block vanishes by testing inputs supported on different summands and using concision. Within a block the equation $a(X)Y=Xb(Y)$ gives $a(X)=Xb(I)$ and $b(Y)=b(I)Y$. The first pair algebra is full on each row space, the commutant has dimension $s$, the double centralizer equals the pair algebra and $t\le s^2$. All three ranks grow with $m$. This example illustrates the parameter and is not a lower bound on the difficulty of comparison.

## 2. A separate descent for long extensions

Take a specified subfield $k_0\subseteq k$, $s=[k:k_0]$ and $\sigma:x\mapsto x^{|k_0|}$. Suppose the two tensors, each compared with its own $\sigma$-twist, admit comparisons with identity on the first site under the restrictions in use. This includes tensors whose entries belong to $k_0$ and permits additional changes of coordinates on the other two sites within their prescribed groups. Test the two conditions using [fixed projective slices](../TensorComparisonBySliceRankAndSymmetry/Projective.md) or the fixed-map calculation below. Suppose also
$$
                 \gcd(s,|\mathrm{GL}_r(k)|)=1 .
$$
Then at most $|k_0|^{r^2}$ accepting words suffice on positives. This does not require smoothness.

In fact the set of first maps attainable over $k$ is either empty or a coset under the projected rational homogeneous group. Composing the two twist comparisons shows that entrywise $\sigma$ stabilizes this set. Its cardinality is prime to $s$ when nonempty. For a composite $s$ the fixed point argument uses the coset structure. The fixed set under a subgroup of prime order $\ell\mid s$ is nonempty by orbit counting. It is a coset under the fixed subgroup of the projected group, so its cardinality still divides that of the original group. Induct on the quotient of the cyclic group. Thus some attainable first matrix has entries in $k_0$. Guess only this matrix and test its lift **over $k$**. For a fixed first matrix the two remaining maps form a module isomorphism problem. An isomorphism, if present, has all others obtained by ordered pair units. Determinants of these units are products of norms on the simple factors with multiplicities read off from radical layers. The simultaneous image test is a monomial system. These are the [fixed-record arithmetic procedures](../TensorAmbiguityAndWidths/Dimension.md), with sorted factorizations giving one computation per answer. One can also fix the first matrix by including the basis slices in order with no scalar freedom. No uniqueness is demanded of the actual two matrices. This proves the bound. It suffices as a promise that $s$ be prime to the projected homogeneous group order itself.

## 3. A short list of possible maximal scores

There is a deterministic polynomial-time list of candidate ordinary dimensions containing $g$, of length
$$
                 O\left(1+\frac{t\log(n+2)}{\log(N+2)}\right).
$$
Use $p^s$ the largest power at most $N+2$ when $p\le N+2$, and $s=1$ otherwise. In the first case $\log p^s\ge\frac12\log(N+2)$. Compute $r_s$ by the [jet algorithm and descent](../PrimeFieldsAndTensorStabilizerOrders/Dimension.md), or by the tangent equations when $s=1$. By monotonicity and the section theorem,
$$
               0\le r_s-g\le \frac{t\log M}{s\log p}.
$$
Use integer power comparisons or round the bound outwards. If smoothness is promised the tangent dimension alone suffices.

**Smart reduction.** Using the earlier [full-order construction](../TensorUniqueMaxima/FullOrder.md) and [successive determinant theorem](../DisconnectedStabilizersAndTensorComparison/counting.md), either decision takes at most
$$
 O\left((1+t\log(n+2))\left(1+\frac{t\log(n+2)}{\log(N+2)}\right)\right)
$$
smart Unique-SAT queries with at most one affirmative answer. This bound is independent of the field size apart from the displayed input length. With a known dimension omit the second factor. In particular the bound is polylogarithmic when $t$ is polylogarithmic, with **no** restriction on $p,f$ or smoothness. The same argument applies to any polynomial list of determinant products on concise inputs. Smart means that each formula actually reached has zero or one satisfying assignment.

Choose the polynomially bounded prime extension degree $\ell$ of [one-extension descent](../PrimeFieldsAndTensorStabilizerOrders/Base.md), increasing the search threshold so $Q=q^\ell\ge8(n+1)$. Let $h_\ell=|\mathcal G(\mathbb F_Q)|$. For the connected group the rational point count is between $Q^g/2$ and $2Q^g$ by the [finite-group order formula](../PrimeFieldsAndTensorStabilizerOrders/Polynomial.md). The component bound gives
$$
                 Q^g/2\le h_\ell\le 2 M^t Q^g .
$$
For each candidate dimension list the binary logarithm floors in this interval. Take the union and inspect in decreasing order. Only the indicated number of levels is needed. A fixed field model is given by the unique arithmetic convention in the descent theorem.

At each level require an ordinary extension-field source record reporting an order with that logarithm floor. Convert the report to a putative ground-field order by the descent calculation. From this order certify the successive homogeneous determinant kernels on the ground-field source. At each step the prior span test on the trivial character plus a power of the new determinant character determines whether that power is trivial on the preceding group. Strip factors of $q-1$ to get the image order and divide the preceding order by it. Require a final comparison certificate against the **original target with all requested conditions**, regardless of previous guesses. Reject malformed arithmetic and enforce polynomial clocks. Use deterministic gate equivalences for a parsimonious conversion to CNF.

A false comparison cannot pass that final check at any level. On a true comparison no record passes above the actual level, and a proper divisor of $h_\ell$ is at most $h_\ell/2$. Exactly one full record is therefore possible at the actual level. Exact descent gives the true ground-field order and all subsequent records and outputs are unique there. Stop on the first affirmative, never asking a lower question on a positive input. Complementing the deterministic decision gives the other answer. The proof requires uniqueness **only** at the full order. It does not assume that suboptimal records are recognizable.

The frame and arithmetic lemmas behind these verifiers are substantial research inputs. The bounds above are deductions using them, without an independent verification of the entire structural construction here.
