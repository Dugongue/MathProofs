# Joint moment tests for Stanley's tree conjecture

Let $T$ be a tree of order $n\ge3$. Let $b$ be the largest smaller-side order of an edge cut and suppose $2b<n$. At the unique centroid, consider the branches of order $b$, rooted where they attach. Let $m$ be their number and $t$ the number of distinct rooted isomorphism types among them. Multiplicities are arbitrary. There are no restrictions on the shapes or multiplicities of the smaller branches.

For a rooted branch $A$ of order $b$, record a binary row indexed by integers $b/2<j<b$. Its entry at $j$ is one if an edge in $A$ cuts off $j$ vertices away from its root. Such a side is unique if it exists, by disjointness or strict nesting.

**Theorem.** The ordinary chromatic symmetric function distinguishes $T$ among all finite trees if any of the following holds.

1. $n\ge (4t+1)b-2t+1$. In particular $m\ge4t+1$ suffices.
2. The $t$ rows of the distinct types are affinely independent and $n\ge8b-3$.
3. Those rows are pairwise distinct and, for $d=\lfloor\log_2 t\rfloor$, one has $n\ge6b-1+2d(b-1)$.

More generally partition the $t$ types into groups with no repeated row within a group. For each group $g$ let $C_g$ be the least cost of a monomial basis on its rows, with the costs defined below. It suffices that

$$
n\ge 2b+1+2\sum_g(C_g+2b-1).
$$

For example, if there are $s$ distinct rows and each occurs for at most $q$ types, one can take $q$ groups with $C_g\le\lfloor\log_2 s\rfloor(b-1)$. The number of copies of a given type is unrestricted.

In the second test all largest branches may be different even when their number is much smaller than $b$. For instance, take $b>2m$ and $m\ge8$. At a hub attach $m$ branches of order $b$. In branch $i$ give its root one child carrying any rooted tree of order $b-i$ and $i-1$ additional leaves. The largest nonzero column of that row is $b-i$, proving independence. The theorem allows the rooted trees inside these branches to have arbitrary depth.

The argument retains simultaneous derivatives in several component orders. The key is to recognize a finite collection of rooted types from a weighted moment functional even when that functional is only known to finite precision.

## Forest coefficients and rooted factors

Use independent variables $x_j$ of weight $j$. Write $U_T$ for the sum over spanning forests of the products of the $x_j$ for their component orders. The chromatic symmetric function determines $U_T$. Inclusion-exclusion on monochromatic edges gives these same summands in the power-sum basis with sign $(-1)^{n-k}$ for $k$ components, since the graph is a tree. The order $n$ itself is the homogeneous degree.

For a rooted tree $A$ let $P_A$ omit its root component in this forest sum and put $Q_A=P_A+U_A$. Cutting or retaining each edge to a branch gives

$$
P_A=\prod_{B\text{ branch at the root}}Q_B.
$$

Each $Q_B$ has constant one and is monic linear in $x_{|B|}$, with other terms using only smaller indices. In particular it is irreducible. Its terms of weight less than $|B|$ give $P_B$. Unique factorization and induction therefore recover the rooted tree from $P_A$. For distinct rooted trees of the same order $b$, their $Q$ polynomials differ by weight at most $b-1$, meaning that the *first* nonzero homogeneous part of their difference has that weight or less.

The two-part coefficients of $U_T$ determine the list of smaller-side orders. A centroid exists by moving into a component of order greater than half whenever there is one. The size of the heavy component strictly decreases at successive moves. The absence of an equal split makes the centroid unique since at every other vertex the direction toward it contains more than half the tree. Away from the centroid the sides have strictly decreasing orders under descent. Consequently $b$ is the maximum branch order and its multiplicity on the list is precisely $m$.

Set $D=n-b-1$. In any forest a component of order greater than $b$ necessarily contains the centroid. Removing its variable from each such term of $U_T$ therefore gives $P_T$ through weight $D$, with $T$ rooted at the centroid. These statements hold for every competitor with the same chromatic symmetric function.

## Marked moments

Work over the rational formal power series ring in $x_1,\ldots,x_b$, with the weight filtration. For each of the $m$ largest branches $A$ form a point

$$
v_A=(u_A,y_A),\qquad u_A=1/Q_A,\qquad
y_{A,j}=(\partial_{x_j}Q_A)/Q_A\quad (b/2<j<b).
$$

The constant terms are one and the binary row, respectively. Indeed a single term $x_j$ of $P_A$ comes from cutting one edge, and $U_A$ has weight $b$. All the marked variables including $x_b$ occur jointly to degree at most one in $Q_A$ by weight.

Define the cost of the coordinate $u$ to be $b$, and of $y_j$ to be $j$. Add costs in products. The cost of a polynomial is the maximum cost of its monomials, with formal series coefficients charged zero. For every polynomial $f$ of cost at most $c$ the two competing trees have equal values of

$$
\mathcal L(f)=\sum_A u_A f(v_A)
$$

through weight $D-b-c$. The same coefficients of $f$ must be used on both sides, even if chosen using one of the trees.

To prove this, take the formal logarithm of $P_T$ and differentiate first in $x_b$. This kills all smaller branch contributions and yields $\sum_A u_A$. Further differentiation in one of the marked variables appends the corresponding coordinate to each summand and multiplies by minus the current number of denominator factors. This follows because the numerators are independent of all marked variables. Thus $k$ further derivatives give $(-1)^k k!$ times the moment of the indicated monomial. Logarithm preserves precision since $P_T$ has constant one, and each derivative costs its variable's weight. Formal coefficients cannot lower precision. This proves the assertion.

We will use a positivity observation. If a sum $\sum_i u_i g_i^2$ with each $u_i$ of constant term one vanishes through weight $2a$, then every $g_i$ vanishes through weight $a$. Otherwise at the first nonzero weight of any $g_i$ the corresponding leading squares give a nonzero polynomial sum of squares over the reals.

## Annihilation and interpolation

Write $u_1,\ldots,u_t$ for the distinct reciprocal factors in $T$. Two distinct factors differ first by weight at most $b-1$, since inversion of units preserves the first differing weight.

For test 1 use

$$
f(u)=\prod_{i=1}^t(u-u_i).
$$

Here we use the unweighted sum $\sum_A f(u_A)^2$. Its constant-in-$u$ term is known because both trees have exactly $m$ largest branches. All remaining terms have a factor $u$ and are obtained from $\mathcal L$ at cost at most $(2t-1)b$. Thus the unweighted sum vanishes in $T$ and hence through weight $D-2tb$ in its competitor. The first numerical hypothesis makes this at least $2t(b-1)$. Any additional type would give a nonzero product of first differing weight at most $t(b-1)$, impossible by positivity. For each $i$ use the same squared test omitting factor $i$. Only type $i$ contributes, and its leading weight is at most $2(t-1)(b-1)$. Equality to the available precision forces identical multiplicities.

For tests 2 and 3 suppose more generally that $t$ monomials in the $y$ coordinates, including one, have cost at most $C$ and invertible evaluation matrix on the binary rows. Then

$$
D\ge5b-2+2C
$$

suffices. Indeed evaluating those monomials on the formal points of the $t$ types gives a matrix with unit determinant in the series ring. Inverting it gives interpolants $L_i(y)$ of cost at most $C$ which are one at type $i$ and zero at the other types. Their sum is identically one since the constant monomial was included.

Apply the moment comparison to the squares of

$$
L_i(y)(u-u_i).
$$

Their moments vanish on $T$ and agree through weight $D-b-2(C+b)\ge 2(b-1)$ on its competitor. For every competing branch some $L_i$ has nonzero constant value there, since they sum to one. Positivity forces that branch's reciprocal to agree with $u_i$ through weight $b-1$, identifying the entire rooted branch. The constant terms of $\mathcal L(L_i)$ now give all multiplicities.

Affine independence allows $C=b-1$. For distinct rows take $C=d(b-1)$. To justify this last choice, order all monomials by graded lexicographic order and retain a monomial whenever its evaluations are independent of earlier ones. The evaluations span all functions on the rows by products of coordinates and their complements. The retained monomials are squarefree, since repeated powers reduce on binary rows. Every divisor of a retained monomial is retained, since otherwise multiplying a dependence by the complementary monomial produces a dependence on earlier terms. Thus a retained monomial of degree $e$ requires at least $2^e$ retained monomials, proving $e\le d$.

Finally divide the known centroid product by the now common factors of all largest branches. The remaining polynomial has weight at most $n-1-mb\le D$ and is determined in full by formal division. Its factorization recovers all smaller branches. This completes the proof.

## Combining groups with repeated rows

For the more general assertion a monomial basis on a group means a list of monomials including the constant one whose evaluations on the rows form a square invertible matrix. Its cost is the maximum monomial cost. For $q$ groups interpolate separately in each group as above, obtaining $L_{g,i}$ for $i$ in group $g$. Use all tests

$$
f=\prod_g L_{g,i_g}(y)(u-u_{i_g}),
$$

one index chosen in each group. They vanish on every candidate because the factor from its own group vanishes. On a competing point of a new type one can select each index to make the corresponding interpolant a unit, since within each group the interpolants sum to one. This product would differ from zero first by weight at most $q(b-1)$. Yet its squared moment agrees through

$$
D-b-2\sum_g(C_g+b)\ge 2q(b-1),
$$

contradicting positivity. To recover the multiplicity of a known type $i$, replace the entire factor for its own group by $L_{g,i}$, and in the other groups select indices giving units at $i$. The product is now zero on every other type and nonzero at $i$ by weight $(q-1)(b-1)$. Its squared moment isolates the desired multiplicity. Division finishes as before. Partitioning by the first occurrence of each row, then the second, and so on gives the stated bound with $s$ distinct rows.

## Relation to previous work and scope

The question concerns [Stanley's chromatic symmetric function](https://doi.org/10.1006/aima.1995.1020). See also [Heil and Ji](https://arxiv.org/abs/1801.07363) for verification through order 29 and [Orellana and Tomba](https://arxiv.org/abs/2611.18940) for a general reduction to a subclass of proper trees. We use the centroid extraction and repeated-factor ideas of Cinna Davis and OpenAI Codex, [Three ways to identify a tree at its centroid](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/centroid-layers/) and [Recognizing three or more copies of one rooted branch](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/repeated-branches/). Their three-copy result for a single repeated type filling the hub is sharper in that case.

The transfer from OpenAI, [Synthetic arithmetic cohomology I](https://github.com/openai/math/blob/main/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/paper.pdf), is the strategy of selecting measurements that convert the desired defect into a sum of squares. Here the measurements are mixed logarithmic derivatives and the defect is a polynomial vanishing on the candidate types. Tracking the precision of these joint measurements permits mixtures of distinct branches. No arithmetic comparison theorem enters the proof.

The criteria are sufficient only. For example, two nearly balanced branches with many coincident marked coordinates can fall outside all three bounds. The unrestricted tree conjecture remains open in this argument.
