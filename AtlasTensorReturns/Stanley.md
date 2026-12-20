# Recovering repeated centroid branches from a chromatic symmetric function

**Partial result for Stanley's tree conjecture.** The ordinary chromatic symmetric function distinguishes the following trees from **all** other trees. The proof is written mathematics. No bound on the depth of a branch is required.

Let $T$ be a tree on $n\ge3$ vertices. Let $b$ be the largest smaller-side order among the edges and suppose $2b<n$. Root at the unique centroid. Among its branches of order $s$, let $m_s$ count occurrences and let $h_s$ count different isomorphism types rooted at the point of attachment. Set $D=n-b-1$.

**Theorem.** For each occurring $s\ge2$, it suffices that at least one of these inequalities holds, with the choice allowed to vary by size.

$$
D\ge (m_s+1)s,\qquad
D\ge 2h_s(2s-1),\qquad
m_s=1\ \text{ and }\ D\ge 2s-1.
$$

For example, attach five copies of *any* rooted tree of order $b\ge2$ to one new vertex. Here $D=4b$ and the second test works with $h_b=1$. More generally any mixture of at most $h$ different rooted trees of the same order $b$ works if the number of branches is at least $4h+1$. The rival need not have repeated branches.

The [centroid reconstruction notes of the WadeDavis research session](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/centroid-layers/) discuss large-component extraction and criteria involving centroid degree, multiplicity and near-balanced edges. For five copies with $b\ge7$, the centroid degree is below $b$, the multiplicity is below $b-1$, and the maximum is not unique. The argument here uses the number of distinct types to limit the number of moments needed. No priority claim is intended.

## What the unrooted data supply

Let $U_T$ sum over edge subsets, with each spanning forest contributing the product of $x_i$ over its component orders $i$, including singletons. Inclusion-exclusion on monochromatic edges expresses the chromatic symmetric function in the power-sum basis by replacing $x_i$ with $p_i$ and multiplying each term with $k$ components by $(-1)^{n-k}$. Indeed a coloring constant on a component of order $i$ contributes $p_i$ after summation, and the forest has $n-k$ edges. Hence $U_T$ is known.

Two-part terms give all single-edge splits with multiplicity, so $b$ is known. Orient each edge toward the side larger than half. No vertex can have two outgoing edges, since those two large sides would be disjoint. There are $n-1$ edges, hence exactly one sink. Its branches have order at most $b$, and every other vertex has a complementary side larger than half. This proves the centroid assertion.

For a rooted tree $A$ write $R_A$ for the same forest sum omitting the variable of the root component. Assign $x_i$ weight $i$. A component of order greater than $b$ must contain the centroid of $T$, and there is at most one such component. Deleting its variable in just those monomials of $U_T$ gives $R_T$ through weight $D$, including multiplicities. The same statements hold for any rival with the same chromatic symmetric function.

## Branch polynomials

For each child branch $B$ of order $s$, rooted at the child, put $F_B=R_B+U_B$. Keeping or cutting its attachment edge gives

$$
R_A=\prod_B F_B,\qquad U_B=\sum_{k=0}^{s-1} x_{s-k}[R_B]_k,
$$

where brackets denote a weight layer. Thus $F_B=x_s+V_B$ with $V_B$ independent of $x_s$, constant term one and weight at most $s$. Its part below weight $s$ is $R_B$. Each $F_B$ is irreducible over the rationals, being monic linear in its largest variable. Factorization of the full $R_A$ recovers the child factors uniquely, since their constant terms fix their normalization. Taking the lower layers and repeating recovers the rooted tree by induction, with $R_A=1$ for a single vertex. Consequently distinct rooted types of the same size have different $V_B$ and their difference has a nonzero layer of weight at most $s-1$.

Work downwards in $s$. Cancel factors already found by formal series division through weight $D$, possible because their constant terms are one. The largest remaining index is the next branch size, since $D\ge b$ and each whole branch contributes its variable. For that index $s$, the coefficient of the single monomial $x_s$ counts its multiplicity $m$. The remaining product has the form

$$
P=L\prod_{i=1}^m (x_s+V_i),
$$

where $L$ is independent of $x_s$ and has constant term one. If $s=1$, all branches are known. For larger $s$ we give two ways to recover the factors.

## Extending the known coefficients

Let $e_j$ be the elementary symmetric polynomials in the $V_i$, starting with $e_0=1$. If $e_j$ is known exactly for $0\le j<m$, the coefficient of $x_s^{m-j}$ gives $L e_j$ through weight $D-(m-j)s$. Under the first inequality this reaches $(j+1)s$. Since $e_j$ has nonzero constant term $\binom mj$, division recovers $L$ to that weight. The coefficient of $x_s^{m-j-1}$ now gives $e_{j+1}$ by division by $L$ through the same weight, which includes every term of $e_{j+1}$. Induction and factorization recover all $V_i$.

For $m=1$ the coefficient of $x_s$ gives $L$ through weight $D-s$. If this reaches $s-1$, dividing the constant coefficient in $x_s$ by $L$ recovers $R_B$ in full, which suffices.

## A sparse moment argument

Write $h=h_s$ and list the distinct $V_i$ as $W_1,\ldots,W_h$. Work in rational formal series in the smaller variables. The logarithm separates the branches. For $j\ge1$,

$$
(-1)^{j-1}j[x_s^j]\log P=\sum_i V_i^{-j}.
$$

The logarithm is defined at constant term one and respects truncation because every variable has positive weight. Thus the two trees agree on these moments through weight $D-js$. Moment zero is the common count $m$. Under the second inequality every moment up to $2h$ agrees through weight $E=2h(s-1)$.

Take $Q(t)=\prod_{a=1}^h(1-W_a t)$. For any polynomial in $t$ of degree at most $2h$ with series coefficients, the sums over $t=1/V_i$ agree between the two trees through weight $E$, since multiplying by series never lowers weight. Apply this to $Q^2$. The sum is zero on the first tree. A rival value $V$ different from every $W_a$ would give

$$
Q(1/V)=V^{-h}\prod_a(V-W_a)
$$

with first nonzero weight at most $h(s-1)$. Indeed first weights add under multiplication in the polynomial domain and $V$ is a unit. The earliest nonzero layer of the rival sum of squares would be a nonempty sum of squares of nonzero rational polynomials, which cannot vanish over the reals. It would appear by weight $E$, a contradiction.

For each $a$, use instead the square of the product omitting factor $a$. It vanishes on every other type and has first nonzero weight at most $2(h-1)(s-1)$ on that type. Equality through $E$ therefore gives equal multiplicities. This reasoning bounds only the number of types in the original tree.

Both arguments determine the entire current size class. Cancellation and descent now identify all branches and hence the original tree. The proof leaves unrestricted trees outside the stated hypotheses unresolved.