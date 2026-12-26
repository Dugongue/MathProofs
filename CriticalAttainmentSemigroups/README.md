# Arbitrary two-generator attainment semigroups for inner rank

Fix an infinite field $k$. For a matrix $M$ over $R=k[x,y]/(x,y)^h$ let
$$
\beta(M)=\lim_{l\to\infty}\frac{\operatorname{irank}(M^{\oplus l})}{l},
$$
where inner rank is least free factorization size. The limit exists by subadditivity. Repetitions attaining the limiting average, together with zero, form an additive submonoid of the nonnegative integers.

**Theorem.** Given any coprime integers $d,e\ge2$, there are $h$ and a block diagonal matrix $M$ over $R$ such that $\beta(M)$ is an integer and for every positive $l$,
$$
\operatorname{irank}(M^{\oplus l})=
l\beta(M)+
\begin{cases}
0 & l\in d\mathbb Z_{\ge0}+e\mathbb Z_{\ge0},\\
1 & \text{otherwise}.
\end{cases}
$$
One can take any $h\ge5$ with $d\mid h+2$ and $e\mid h+1$. All blocks have size three, inner rank three and identical directional Smith orders $3,h-1$.

In particular an integer asymptotic rank can first be attained arbitrarily late, and an attaining repetition can be followed by failures. The entire gap sequence here is prescribed by the chosen numerical semigroup.

## 1. Rank formulas used

Write $D=h+2$, $p=2D-1$, $N=p-1$, and $S_j=k[x,y]_j$. We use the [three-by-three critical matrices](../HeterogeneousSmithRanks/README.md) associated with functionals $\ell:S_N\to k$ for which the pairing $(u,v)\mapsto\ell(uv)$ on $S_{D-1}$ is nondegenerate. For clarity, take a basis $P,Q$ of the degree-$D$ forms annihilating $S_{D-2}$ under this pairing with $\ell$. Write them as $x^3B_{i2}-y^3B_{i1}$ for $i=1,2$. The block has first row $(x^3,y^3,x^2y^2)$ and remaining rows $(B_{i1},B_{i2},0)$. We also use its transpose.

For types in one orientation let $m(I)$ be the sum of the multiplicities on a subset $I$. For integer $x$ between $D$ and $p$ put
$$
f_I(x)=\dim_k\operatorname{span}\{\ell_i(u\,\cdot): i\in I,\ u\in S_{p-x}\}
$$
as a space of functionals on $S_{x-1}$, with linear interpolation between consecutive integers. We recall these consequences of the [mixture formula](../CriticalQuotientMixtures/README.md), [ceiling theorem](../ConcaveCriticalRanks/README.md) and [mean-degree formula](../CriticalRankPeriods/README.md).

* Each copy contributes a base cost two. The asymptotic excess of one orientation is the least real $q$ such that some point $x\in[D,p]$ satisfies $q f_I(x)\ge m(I)$ for every $I$. At repetition $l$ the excess is exactly $\lceil lq\rceil$.
* The asymptotic excesses of the two orientations add. At any repetition the actual excess is at least the ceiling of their scaled sum and at most the sum of the two ceilings.
* The actual excess is the minimum number of units of three kinds. A private unit assigned to one orientation at integer $x\in[D+1,p]$ supplies capacity $f_I(x)$ on a subset $I$ of that orientation. A common unit supplies $D$ on the pair of subsets together. The sum of the capacities must cover the demand of every pair $I,J$, one subset from each orientation, including empty subsets. Demand scales by $l$ at repetition $l$.

In particular a private unit supplies at most $p$ on the entire orientation. On a single type it supplies at most $D$, since the functional space is an image of $S_{p-x}$ with $p-x+1\le D$.

## 2. Two adjacent rational slopes

Choose $a$ with $1\le a<d$ and $ae\equiv1\pmod d$. Put $b=(ae-1)/d$ and
$$
\alpha=a/d,\qquad \lambda=b/e.
$$
Then $0<\lambda<\alpha<1$ and $ae-bd=1$. By the Chinese remainder theorem we may choose any sufficiently large $D$ satisfying $d\mid D$ and $e\mid D-1$. In fact all such $D\ge7$ work.

Take an integer $K$ large enough that, writing
$$
u=K+\alpha,\qquad v=K+\lambda,\qquad
\Delta=(D-1)(\alpha-\lambda),
$$
we have $u-\Delta\ge1$ and $v\ge1$. Define positive integers
$$
m=Du+(D-1)v,\qquad w=Du-(D-1)v=u+\Delta,
\qquad n=D(1-\alpha).
$$
These are integral by the divisibility choices. Also $m=pu-\Delta$.

On the first side use $m$ copies with one type of multiplicity $w$ and the remaining $m-w$ copies of distinct types, each used once. Choose their functionals so any at most $p$ distinct ones are independent and all have nondegenerate middle pairing. Such a list exists over any infinite field. The required determinants for all $p$-subsets and individual middle pairings are nonzero polynomials in the coordinates, separately, since a basis exists and the middle coefficient functional gives an invertible pairing. Their product is nonzero and has a nonvanishing specialization. The list has at least $p$ types since $m-w=2(D-1)v$.

On the other side use $n$ copies of the transpose of a single block. This specifies $M$.


## 3. An integer asymptotic value

The first orientation has asymptotic excess $u$. Indeed the full dimension is bounded above by $x$, while the single repeated type has dimension at most $2D-x$ by its parameter space of multiplier forms. Adding the two inequalities gives $2Dq\ge m+w=2Du$.

For the reverse bound take $x=p-\Delta/u$. This belongs to the final unit interval. Any nonempty subset of $j<p$ types has $f_I(p)=j$ and $f_I(p-1)\ge2$. The latter follows since contraction by both variables on any one functional gives independent functionals. A nonzero linear form annihilating the entire complementary degree would contradict nondegeneracy of the middle pairing after multiplying that form by a nonzero form of degree $D-2$. Consequently
$$
u f_I(x)\ge (u-\Delta)j+2\Delta
=w+(u-\Delta)(j-1)\ge w+j-1.
$$
This covers the demand. For $j\ge p$ the functionals span all of $S_N^*$ and their contractions span the full space at the previous degree. Thus $u f_I(x)=ux=m$, also sufficient.

The other orientation has excess $n/D=1-\alpha$, using the middle degree. The mixed asymptotic excess is exactly $K+1$. In particular
$$
\beta(M)=2(m+n)+K+1.
$$
At every repetition the excess differs from its asymptotic total by at most one, by the two ceiling bounds.

## 4. Exact attainment

Suppose repetition $l$ attains the limiting average. Let $j$ count the private units of the first orientation among the $l(K+1)$ units of excess. The second side can receive at most $D$ from each remaining unit, whence
$$
j\le l(K+1)-ln/D=lu.
$$
For the full pair of sets each non-first-private unit supplies at most $D$, since the second side has only one type. Thus
$$
l(m+n)\le pj+D(l(K+1)-j).
$$
Substituting the definitions and $p-D=D-1$ gives $j\ge lv$. Therefore some integer $j-lK$ lies between $l\lambda$ and $l\alpha$ inclusive.

Writing $c=j-lK$, this means that
$$
ec-bl\ge0,\qquad al-dc\ge0 .
$$
Both are integers and
$$
d(ec-bl)+e(al-dc)=l
$$
by the adjacent-slope identity. Hence every attaining repetition belongs to the specified semigroup.

Conversely repetition $d$ attains since $du$ and $d(1-\alpha)$ are both integers. To attain at $e$, give the first orientation $ev$ private units at $x=p$ and take $e(1-\lambda)$ common units. The number of units is $e(K+1)$ and both counts are integral. Reserve capacity $en$ from the common units for the second side. This leaves
$$
eD(\alpha-\lambda)
$$
of common capacity for the first side. On any nonempty subset of $j<p$ types the available first-side capacity is
$$
evj+eD(\alpha-\lambda)=e(w+v(j-1))\ge e(w+j-1).
$$
For $j\ge p$ the same expression at $p$ gives $em$, as required. Thus every pair of subset constraints holds. Direct sums of attaining repetitions again attain, proving sufficiency and the theorem. $\square$

For instance, taking $d=h+2$, $e=h+1$ gives a family with integer limiting rank in which the last failure occurs at $(h+2)(h+1)-(h+2)-(h+1)$. Indeed in each residue modulo $d$ the least representable number is $je$ with $0\le j<d$ in that residue. The largest predecessor is $(d-1)e-d$.
