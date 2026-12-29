# A triple occurrence among largest centroid branches determines a tree

## Statement

For a tree $T$ on $n\ge3$ vertices, let $b$ be the largest smaller-side order of an edge split. Assume $2b<n$. Root at the unique centroid, and call the $m$ branches of order $b$ the largest branches. Each has a distinguished root at the point of attachment. Its type means its rooted isomorphism class.

**Theorem.** If even one largest branch type occurs at least three times, then the ordinary chromatic symmetric function distinguishes $T$ from every other tree. All other branch orders, types and multiplicities are arbitrary.

Thus, for example, three copies of any rooted tree attached to a new vertex suffice even with arbitrarily many additional branches of the same or smaller order. There is no depth bound. The [repeated-branch theorem](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/repeated-branches/) already treats a hub with only identical branches. Here the three copies can occur within a mixture of arbitrary other rooted types, including further types of order $b$. We use the large-component method of the [centroid notes](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/centroid-layers/).

We also prove a restriction on pairs of doubled types. For instance, suppose there are two doubled types with different numbers of rooted leaves, no other type tied with either of those numbers, and an odd total number of largest branches with leaf counts strictly between the two. Then $T$ is distinguished as well. Here a rooted leaf has no children. A single doubled type also suffices if it is a path rooted at an end or a star rooted at its center.

The triple-occurrence proof uses only the two-part terms and those terms having a part larger than $b$ in the power-sum expansion. The first discrepancy in any power sum of the branch polynomials must already occur in the $m$th power sum. This forces two monic polynomials with real roots to differ, to first relevant order near their roots, by a nonzero constant. A repeated root of multiplicity three is incompatible with that constraint.

## Recoverable data and cancellation

Write $U_A$ for the sum over spanning forests of a tree $A$, weighting each component of order $j$ by $x_j$ and multiplying over components. By [Stanley, Theorem 2.5](https://doi.org/10.1006/aima.1995.1020), a monomial with $k$ factors gives the corresponding power-sum term with sign $(-1)^{|A|-k}$. Power sums indexed by partitions form a basis over the rationals. In particular the two-part terms recover all edge splits, so a rival with the same data has the same $b$.

Orient every edge toward the side larger than half. No vertex has two outgoing edges, since those two large sides would be disjoint. There is exactly one sink by counting edges. The sink is the unique centroid, and all branches there have order at most $b$. Moving away from it strictly decreases the outward side orders, so the multiplicity of $b$ in the split list equals $m$.

For a rooted tree $A$ use the same forest sum $P_A$ with the root component omitted. Give $x_j$ weight $j$, and denote weight-$d$ parts by $[\,\cdot\,]_d$. For each child branch $B$ of order $s$ put $F_B=P_B+U_B$. Keeping or deleting the attachment edge gives

$$
P_A=\prod_B F_B,\qquad U_B=\sum_{d=0}^{s-1} x_{s-d}[P_B]_d.
$$

Every $F_B$ has constant term one and is monic linear in $x_s$, with remaining terms in the smaller variables. It is irreducible in the polynomial ring over the rationals. From a factor we can read $s$ and recover $P_B$ by retaining weights below $s$. Unique factorization and induction, with the empty product for a single vertex, show that $P_A$ determines the rooted tree.

Write $\ell=n-1-mb$ and $D=n-b-1=(m-1)b+\ell$. Every component larger than $b$ contains the centroid. Deleting its variable in the corresponding terms of $U_T$ gives $P_T$ through weight $D$, as in the centroid notes cited above. Write

$$
P_T=L\prod_{i=1}^m(x_b+V_i),\qquad
P_{T'}=M\prod_{i=1}^m(x_b+W_i)
$$

for two trees with agreeing data. Here $L,M$ are products for the smaller branches, of weight at most $\ell$. All $V_i,W_i$ have constant term one, weight at most $b$, and involve only $x_1,\ldots,x_{b-1}$, as do $L,M$. A common largest branch would allow cancellation of its factor as a formal power series with constant term one. The remaining products would agree through $D$ and have weight at most $D$, giving full equality. Hence in a nonisomorphic pair the two lists are disjoint, including when one tree has repeats. This already handles $b=1$.

## The first discrepancy

Suppose such a pair exists. Put $a_i=V_i-1$, $c_i=W_i-1$ and

$$
B_k=\sum_{i=1}^m(c_i^k-a_i^k),\qquad
\mu=\min_{k\ge1}\nu(B_k),
$$

where $\nu$ denotes least nonzero weight, infinite at zero. The minimum is finite by Newton's identities and disjointness. Since $\nu(B_k)\ge k$, the polynomial

$$
f(r)=\sum_{k=1}^{\mu}\binom rk[B_k]_\mu
$$

is nonzero by linear independence of the binomial polynomials. Its coefficients can be regarded in the field $\mathbb Q(x_1,\ldots,x_{b-1})$. It gives the weight-$\mu$ part of $\sum_i(W_i^r-V_i^r)$, with every smaller weight vanishing, including for negative integers $r$ by formal expansion. Differentiation at $r=0$ gives the same statements for $\sum_i(\log W_i-\log V_i)$ with weight-$\mu$ part $f'(0)$.

**Lemma.** $\deg f=m$. In particular $[B_m]_\mu\ne0$.

*Proof.* For $k>m$ the power sum of degree $k$ in $m$ letters is a polynomial in the first $m$ power sums, homogeneous of weight $k$ when the $j$th power sum has weight $j$, by Newton's identities. Each monomial has at least two factors. Taking differences between the two evaluations gives weight strictly greater than $\mu$ in the $x$ variables, because each difference has weight at least $\mu$ and the other factors have positive weight. This proves the upper bound.

For the lower bound, $f(0)=0$. Positive integers $r$ with $rb<\mu$ are roots by the weight bound on the $V_i,W_i$. Negative integers $-j$ with $j\ge1$ and $\mu+jb\le D$ are roots since

$$
[x_b^j]\log P_T=\frac{(-1)^{j-1}}{j}\sum_i V_i^{-j}
$$

and the two formal logarithms agree through weight $D$.

If $\mu\le\ell$, these negative roots include $-1,\ldots,-(m-1)$, enough together with zero. If $\mu>D$, zero and the positive roots alone number $\lceil\mu/b\rceil\ge m$. In the remaining case $\ell<\mu\le D$, equate the $x_b$-constant terms in the two logarithms through weight $\ell$. All branch logarithm differences sum to zero there, so $\log L$ and $\log M$ agree through weight $\ell$. Exponentiating gives $L=M$ since their weights are bounded by $\ell$. Returning to weight $\mu$ now gives $f'(0)=0$. Counting zero twice gives at least

$$
1+\lceil\mu/b\rceil+\lfloor(D-\mu)/b\rfloor
=m+\lceil\mu/b\rceil+\lfloor(\ell-\mu)/b\rfloor\ge m
$$

roots with multiplicity. This proves the lemma.

## A derivative obstruction

Consider the two polynomials in an auxiliary variable $u$

$$
A(u)=\prod_i(u-a_i),\qquad C(u)=\prod_i(u-c_i).
$$

Every coefficient of $C-A$ has weight at least $\mu$ by Newton's identities. In its constant term the only contribution of weight $\mu$ comes from the single power sum of index $m$, since each product of at least two power sums gains positive weight in its difference. Explicitly,

$$
[C(0)-A(0)]_\mu=-[B_m]_\mu/m=:K\ne0 .
$$

For example, the sign follows by taking the coefficient of $z^m$ in $\prod_i(1-a_i z)=\exp(-\sum_{k\ge1}z^k\sum_i a_i^k/k)$, and similarly for the $c_i$.

Choose real $q_j$ algebraically independent over the rationals and substitute $x_j=q_jt^j$ for $j<b$. All nonzero weighted parts preserve their orders in $t$. We write $K(q)$ for the resulting nonzero leading coefficient. At every $a_i$, which vanishes at $t=0$, we have

$$
C(a_i)=K(q)t^\mu+O(t^{\mu+1}),\qquad
(C^{(k)}-A^{(k)})(a_i)=O(t^\mu)\quad(k\ge1).
$$

Derivatives are in $u$. If $a_i$ has multiplicity at least three in $A$, then $C'(a_i)/C(a_i)$ and $C''(a_i)/C(a_i)$ both stay bounded as $t$ tends to zero through positive values. But

$$
\left(\frac{C'(a_i)}{C(a_i)}\right)^2
-\frac{C''(a_i)}{C(a_i)}
=\sum_j\frac{1}{(a_i-c_j)^2}.
$$

The differences in the denominators are nonzero for all sufficiently small positive $t$ by disjointness and the choice of $q$. Each tends to zero, and all summands are positive. This contradiction proves the theorem.

At a double root the same identity shows $C''(a_i)/C(a_i)\to-\infty$, since the first derivative ratio stays bounded. The difference between the second derivative ratios with numerators $C''(a_i)$ and $A''(a_i)$ stays bounded. Consequently every double root of $A$ has $A''(a_i)$ of sign opposite to $K(q)$ for small positive $t$. Yet

$$
A''(a_i)=2\prod_{j : \,a_j\ne a_i}(a_i-a_j).
$$

Two doubled types must therefore have an even number of other branches strictly between them in the induced real order, counting multiplicities. This holds for every such choice of $q$. The weight-one coefficient of $V_i$ for $b\ge2$ counts rooted leaves, by deleting one leaf edge. Choosing $q_1>0$ gives the stated leaf-count criterion.

There is another restriction at a double root. Set $d=\max_j\nu(a_i-c_j)$ and $J=\{j : \nu(a_i-c_j)=d\}$. The bounded ratio

$$
\frac{C'(a_i)}{C(a_i)}=\sum_j\frac{1}{a_i-c_j}
$$

has zero coefficient at $t^{-d}$. Hence

$$
\sum_{j\in J}\frac{1}{[a_i-c_j]_d}=0
$$

as an identity in the rational function field, using algebraic independence. Thus at least two rival occurrences must be tied for the latest first difference and must straddle the double root in every such real specialization. In particular no double can be an extreme type in the pooled order. A path rooted at an end uniquely minimizes the number of rooted leaves, and a star rooted at its center uniquely maximizes it. Disjointness rules out ties across the two trees for either type. This proves the additional assertion.

## Further restrictions and scope

The same calculation gives a constraint on the whole matrix of first differences. Let $d_{ij}=\nu(a_i-c_j)$. For every row and every column,

$$
\sum_j d_{ij}=\mu,\qquad \sum_i d_{ij}=\mu .
$$

Indeed evaluate $C-A$ at $a_i$ and at $c_j$ and take least weights. The leading products in each row equal $K$, and in each column the leading product of the $c_j-a_i$ equals $-K$. Each $d_{ij}\le b-1$ since the two rooted polynomials are distinct. Thus $\mu\le m(b-1)$. Also, if all entries are at least $d$, then $\mu\ge md$ and the two lists of weight-$d$ parts have matching power sums through order $m-1$. To see this, subtract the common parts below weight $d$ from every $a_i,c_j$. Binomial expansion preserves the lower bound $\mu$ on the order of each power-sum difference. Now take weight $kd<md$ in power $k$. In particular the rooted leaf-count lists always have identical moments through order $m-1$.

These are necessary conditions for a collision. They leave cases with all largest branches different, or with doubles in compatible positions, including the single largest branch case. The reduction of [Orellana and Tomba](https://arxiv.org/abs/2611.18940) to adjoining the same number of leaves at every core vertex does not automatically supply a triple occurrence. For a core with unique centroid and largest branch order $b$, adjoining $k-1$ leaves per vertex multiplies the orders of the old centroid branches by $k$ and adds singletons at the centroid. The old centroid stays unique, and the old largest rooted types are recovered by stripping the new leaves. Their multiplicities are unchanged. Thus this criterion does not settle the full tree conjecture.

## A stronger bound from the full chromatic symmetric function

**Proposition.** For a nonisomorphic pair with equal full chromatic symmetric functions the first discrepancy above satisfies

$$
m\le\mu\le b-1.
$$

In particular, in each row or column of the matrix of first differences, the average first differing weight is at most $(b-1)/m$. When $m=2$ and one list consists of a double, the two distances from it must be equal and at most $\lfloor (b-1)/2\rfloor$.

*Proof.* The lower bound follows from $[B_m]_\mu\ne0$. Suppose $\mu\ge b$. Then $B_1$ vanishes in every weight below $b$. Those weights give precisely the difference between the two sums of the rooted polynomials $P_B$ of the largest branches. Thus the sums are equal in full. The formula for $U_B$ is linear in $P_B$ at fixed order $b$, so the sums of the $U_B$ are also equal. This gives

$$
\sum_i V_i=\sum_i W_i.
$$

The row sums already give $\mu\le m(b-1)$, excluding $m=1$. For $\mu>b$ we have $\ell<\mu$, since otherwise $0,1,-1,\ldots,-(m-1)$ are roots of $f$, exceeding its degree. To cover the boundary $\mu=b$ as well, note that $f(1)=[B_1]_\mu=0$ by the full equality of sums just proved. Hence the same root count gives $\ell<\mu$ in both cases. Comparing the constant terms in $x_b$ of the formal logarithms through weight $\ell$ now gives $L=M$ as in the lemma.

Let $Q=P_T-P_{T'}$. At $x_j=p$ for all $j$, any branch of order $s$ satisfies

$$
P_B=(1+p)^{s-1},\qquad U_B=p(1+p)^{s-1},
$$

by counting deleted edges. Thus all largest factors take the same value $(1+p)^b$. Since their sums agree identically, the product rule shows the two products have identical first derivatives there. The common factor $L=M$ preserves both value and derivative agreement. In particular for indeterminates $p,z,\varepsilon$ we have

$$
Q\big((p+\varepsilon z^j)_j\big)\equiv0\pmod{\varepsilon^2}.
$$

Restoring the root variable in each forest gives the exact identity, with $x_j=p+\varepsilon z^j$,

$$
0=U_T(x)-U_{T'}(x)
=p Q(x)+\varepsilon z^n Q\big((x_j z^{-j})_j\big).
$$

Indeed a term of weight $d$ in $Q$ gains the multiplier $p+\varepsilon z^{n-d}$. Taking the coefficient of $\varepsilon$ gives $z^n Q((p z^{-j})_j)=0$.

To finish, for a rooted tree $A$ set

$$
R_A(z,p)=z^{|A|}P_A\big((p z^{-j})_j\big)
=z\prod_B \big(R_B(z,p)+p(1+p)^{|B|-1}\big).
$$

This is the rooted connected-set invariant in a change of variables. For the rooted completeness method see [Burghart](https://arxiv.org/abs/2302.08394) and the centroid notes above. Directly, each factor is monic of degree $|B|$ in $z$, reduces to $z^{|B|}$ modulo $p$, and has constant coefficient $p(1+p)^{|B|-1}$. It is Eisenstein at $p$ in $\mathbb Q[p][z]$. Removing the leading factor $z$ and using unique factorization recovers the multiset of branch factors. Their degrees recover the sizes, so subtraction recovers the $R_B$ and induction recovers the rooted tree. We have just obtained $R_T=R_{T'}$, a contradiction.

The argument also proves a general reconstruction principle. For two rooted trees of the same order with equal unrooted chromatic symmetric functions, equality of all first partial derivatives of $P$ at $x_j=p$ as polynomials in $p$ forces rooted isomorphism. The common value of $P$ at this point depends only on the order, so the same perturbation applies. The full unrooted equality is used in restoring the root variable.
