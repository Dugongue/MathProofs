# Transcendence for two deterministic channel states

A sender uses a finite input alphabet. A receiver sees either the first or the second of two deterministic outputs at every position, with the state fixed throughout the block and known to the receiver. Both output words must determine the message. Write $M_n$ for the largest zero-error code and $C=\lim M_n^{1/n}$ for its capacity in multiplicative units. This is a [compound channel with informed decoder](https://scl.ece.ucsb.edu/sites/default/files/publications/d05_1_0.pdf). It requires one common code for two graphs.

We give an exact formula for every block length, a classification under real Schanuel, and an unconditional finite list containing a transcendental value.

## 1. Decomposition and exact finite lengths

Make a bipartite graph with the two output sets as shores, joining two outputs if an input produces that pair. Drop unused outputs. Duplicate inputs for the same pair are immaterial. Then $M_n$ is the maximum matching size in the bipartite tensor power, where adjacency is required coordinatewise.

In the remaining graph choose a nonempty set $A_i$ of left vertices maximizing $|A_i|/|N(A_i)|$. Put $B_i=N(A_i)$ and remove both sets. Write

$$
a_i=|A_i|,\qquad b_i=|B_i|,\qquad r_i=a_i/b_i.
$$

The remaining left vertices have no isolates, since adding one to the chosen set would improve its ratio. No remaining right vertex lost a neighbor. The ratios are nonincreasing, since adjoining a later set of larger residual ratio to the previous maximizing set would improve that maximum. Every original edge goes from some $A_i$ to $B_j$ with $j\le i$.

For a string $s$ of block indices put $a_s=\prod_k a_{s_k}$ and likewise for $b_s,r_s$.

**Theorem 1.** For every $n\ge1$,

$$
M_n=\sum_{|s|=n}\min(a_s,b_s),\qquad
C=\min_{0\le t\le1}\sum_i a_i^t b_i^{1-t}.
$$

**Proof.** Within $A_i,B_i$ every subset $S$ of $A_i$ satisfies $|S|/a_i\le |N(S)|/b_i$ by the choice of $A_i$. There is a distribution on the internal edges with uniform marginals. Replace each left vertex by $b_i$ copies and each right vertex by $a_i$ copies, join all copies across each edge, and use Hall's theorem. Tensor the distributions for each fixed string. Uniform marginals imply a matching saturating the smaller side by Hall's theorem again. Different strings use disjoint left and right sets.

For the reverse bound cover all left words with $r_s\le1$ and all right words with $r_s>1$. On each edge the product ratio on the right is at least that on the left, so this covers every edge. The cover size equals the claimed sum.

Write $Z(t)=\sum_i b_i r_i^t$. The inequality $\min(a_s,b_s)\le a_s^t b_s^{1-t}$ gives the upper bound. At a minimizer draw indices independently with probabilities $b_i r_i^t/Z(t)$. The mean of $\log r_i$ is zero at an interior minimum, nonnegative at zero, nonpositive at one. With probability tending to one the sum of these logs differs from its mean by at most $n^{2/3}$. On this event $\min(a_s,b_s)\ge e^{-n^{2/3}}a_s^t b_s^{1-t}$, by the indicated signs. Sum and take roots. $\square$

## 2. Arithmetic classification

The rank $k$ of the ratios is the dimension of the rational span of the $\log r_i$. If some ratio differs from one, $Z$ is strictly convex and has a unique minimizer $t_*$.

**Theorem 2.** Assume real Schanuel as stated in [Balance](Balance.md). The capacity is transcendental exactly when

* $k\ge2$, and
* the minimizer $t_*$ is irrational.

In particular this implies an interior minimum. All cases giving algebraicity hold without Schanuel. More generally the numerical theorem holds for $Z(t)=\sum b_i r_i^t$ with arbitrary positive real algebraic $b_i,r_i$.

**Proof.** For rational $t_*$ the assertion of algebraicity is immediate. In rank zero $Z$ is constant. In rank one take an algebraic base $u>1$ with integral powers giving every ratio, by clearing denominators in rational multiples of a generating logarithm. The minimum is that of a Laurent polynomial with algebraic coefficients on $[1,u]$, hence algebraic.

Now let $k\ge2$ and $t=t_*$ irrational. After clearing denominators write $\log r_i=m_i\cdot z$ with $m_i\in\mathbb Z^k$ spanning $\mathbb Q^k$ and $z_j$ rationally independent real logarithms of positive algebraic numbers. Real Schanuel makes $z_1,\dots,z_k$ algebraically independent. Put $x_j=e^{tz_j}$ and $P(X)=\sum_i b_i X^{m_i}$. Then $C=P(x)$.

We first show

$$
\operatorname{trdeg}_{\overline{\mathbb Q}(z)}\overline{\mathbb Q}(z,x)\ge k-1.
$$

If $z,tz$ are rationally independent, Schanuel gives at least $2k$ degrees among $z,t,x$, which proves the claim. Otherwise $t=A(z)/B(z)$ for nonproportional rational linear forms. Any second relation gives a formal identity $AB'=A'B$ by independence of $z$. Coprimality implies proportionality of the two relations. Thus $z,tz$ have rational rank $2k-1$ and $t$ already belongs to $\mathbb Q(z)$. Apply Schanuel to a rational basis selected from the tuple. This proves the same lower bound.

Suppose $C$ algebraic. The nonconstant equation $P(x)=C$ forces the transcendence degree of $x$ alone to be at most $k-1$. Equality must hold and the $z_j$ must remain algebraically independent over $\overline{\mathbb Q}(x)$ by the tower law. Stationarity gives

$$
0=Z'(t)=\sum_{j=1}^k z_j x_j\,\partial_j P(x).
$$

Thus every $x_j\partial_j P(x)$ vanishes. But the Hessian in logarithmic coordinates is

$$
\sum_i b_i x^{m_i}m_i m_i^{\mathsf T},
$$

positive definite since the $m_i$ span. The logarithmic gradient has at most one positive zero by strict convexity in log coordinates. That zero is specified by Laurent polynomial equations and positivity over the real algebraic numbers. By real closed field transfer it has algebraic coordinates, contradicting $k-1>0$. $\square$

**A finite rationality test for the integer data.** Use the prime valuations of the $r_i$ as exponents in $P$ with variables indexed by the occurring primes. These exponent vectors may be dependent. Let $W$ be their real span. A rational interior minimizer forces every logarithmic derivative to vanish at $x_j=p_j^t$ by the linear independence of logarithms of distinct primes over algebraic numbers (Baker's theorem). Equivalently,

$$
\sum_i b_i m_i y_i=0,\qquad y_i=x^{m_i}.
$$

The positive $y$ attainable here are unique if they exist. Indeed restrict the logarithmic variables to $W$, where the Hessian is positive definite, and discard the orthogonal complement which leaves $y$ unchanged. They are therefore algebraic by the same transfer argument. Choose $i$ with $r_i\ne1$. If $t=u/v$ is reduced, the degree $D_i$ of $y_i=r_i^{u/v}$ satisfies $v\mid D_i\,\operatorname{ord}_p(r_i)$ for each prime $p$, by taking field norms of $y_i^v=r_i^u$. A nonzero valuation bounds $v$, leaving finitely many candidates. Test each by the displayed vector equation. The endpoint signs are comparisons of products of rational powers after clearing the integral weights. This test needs no conjecture for deciding whether the optimizer is rational.

## 3. Five inputs and an unconditional three-member list

Take $m$ disjoint stars with two left vertices and one right vertex and $n$ disjoint stars with one left vertex and three right vertices. An edge is an input. The component label is visible in either state. With $p=\log3/\log6$ and $q=1-p$, Theorem 1 gives

$$
C_{m,n}=\min_{0\le t\le1}\big(m\,2^t+3n\,3^{-t}\big)
=\left(\frac{m}{p}\right)^p\left(\frac{3n}{q}\right)^q
$$

whenever $p/(2q)<m/n<3p/q$, by differentiating. This range contains $1,2,5/2$ since $1<\log3/\log2<2$.

**Unconditionally, at least one of $C_{1,1},C_{2,1},C_{5,2}$ is transcendental.** If all were algebraic then $2^p$ and $(5/2)^p$ would be algebraic by taking ratios and dividing by the second multiplicity. Also $6^p=3$. Apply the six exponentials theorem to $1,p$ and $\log6,\log2,\log(5/2)$. Independence follows from prime factorizations. The three models have respectively five, seven and sixteen inputs.

**Under real Schanuel all three are algebraically independent**, even over the field generated by logarithms of positive algebraic numbers and all algebraic numbers. This is [Theorem 3 of Balance](Balance.md) with $a=d=1,c=2,b=3$. The two perturbation logarithms are independent modulo $\mathbb Q\log6$. Varying the multiplicities yields arbitrarily large algebraically independent lists. In particular the five-input example alone has transcendental capacity under Schanuel.

## 4. Why this does not give an ordinary graph

For one use two inputs conflict if they share either output. In this example their conflict graph is a disjoint union of $m+n$ cliques. Its ordinary capacity is $m+n$ by selecting one input per clique and using the clique labels as an upper bound in every power.

Already at two uses the two models differ. For the five-input example, choose the first star and then the second. Two words can differ in their left outputs only at position one and in their right outputs only at position two. Both fixed states decode them, although the words are confusable in the strong square of the one-use conflict graph. Theorem 1 gives six messages at length two, while that square allows four. Establishing a mixed-product lower bound for a single graph construction remains a separate problem.
