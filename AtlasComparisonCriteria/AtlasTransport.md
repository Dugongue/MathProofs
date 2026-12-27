# An integral obstruction and a growth criterion for increasing hyperfinite unions

Let $X$ be a standard Borel space, $E_1\subseteq E_2\subseteq\cdots$ hyperfinite Borel equivalence relations on $X$, and $E=\bigcup_n E_n$. Here hyperfinite means an increasing union of Borel equivalence relations with finite classes. This note gives an exact obstruction to hyperfiniteness of $E$, and proves its vanishing under a joint bound on displacement, local multiplicity and change of scale. Unconditional vanishing remains open here.

The construction uses the following aspect of synthetic comparison. In OpenAI, *Synthetic arithmetic cohomology II. Comparison to Galois cohomology* (December 25, 2026), local conditions become kernels after enlargement of the coefficient object. Here one enlarges integer coordinates to sequences, allowing a finite initial error on each pair. The image of a specific cocycle, rather than a rank or a separate invariant of each level, detects the global obstruction. All cohomology used below is elementary Borel cochain cohomology.

## 1. The comparison class

For each $E_n$ choose an integer Borel cocycle $c_n$ separating points on classes. Thus

$$
c_n(x,z)=c_n(x,y)+c_n(y,z),\qquad c_n(x,y)=0\ \Longrightarrow\ x=y
$$

on its domain. To see existence, use the classical characterization of hyperfinite countable Borel relations by Borel linear orders on their classes of finite or integer type. Take signed interval length, positive when $x<y$, counting the half-open interval $[x,y)$. Borelness follows by countable Borel enumeration.

For degree $j$ take all Borel maps from $(j+1)$-tuples in a single $E$-class to $\mathbb Z^{\mathbb N}$, modulo those taking values in the direct sum. Use the alternating deletion differential. In particular $(db)_n(x,y)=b_n(y)-b_n(x)$. This quotient is taken on **cochains**. No selector on a quotient of sequence space is assumed. Extend each $c_n$ by zero off $E_n$. The resulting sequence is a cocycle in this complex, since every fixed triple is eventually in one $E_n$-class. Write $\eta(c)$ for its degree-one class.

**Theorem 1.** The following conditions are equivalent.

1. $E$ is hyperfinite.
2. $\eta(c)=0$.
3. There are Borel integer functions $b_n$ such that $r_n=c_n-db_n$ on $E_n$ vanishes eventually on each pair in $E$, with every class of the zero relation of $r_n$ on $E_n$ finite.

In particular vanishing is independent of the chosen separating cocycles. In condition 2 even vanishing of a single nonzero integer multiple of the class suffices.

**Proof.** Suppose $E$ is exhausted by increasing finite relations $L_n$. For $D_n=L_n\cap E_n$ take a Borel choice $s_n$ constant on each class and lying in it, such as the least member in a fixed Borel linear order. Put $b_n(x)=c_n(s_n(x),x)$. On $E_n$ the remainder equals $c_n(s_n(x),s_n(y))$, with zero relation exactly $D_n$. This proves 3, which implies 2.

Suppose $a\eta(c)=0$ for an integer $a\ne0$. Choose cochains witnessing this equality. Define

$$
H_m=\{(x,y)\in E_m\mid \forall n\ge m,\ a c_n(x,y)=b_n(y)-b_n(x)\}.
$$

These are increasing Borel equivalence relations covering $E$. On every $H_m$-class the single integer function $b_m$ is injective by separation. Thus each $H_m$ is smooth, with a Borel transversal obtained by choosing the first available value in an enumeration of the integers. The countable hypersmooth theorem of Dougherty, Jackson and Kechris gives hyperfiniteness of $E$. This proves the claim.

For any countable list of such comparison classes, possibly from different increasing presentations of the same $E$, the proof from $L_n$ gives a common schedule. At step $n$ intersect $L_n$ with the first $k$ relations at level $n$, for a **fixed** $k$, to trivialize the first $k$ cocycles simultaneously. To allow $k$ to grow, on each $L_n$-class take the largest $0\le k\le n$ for which that class lies inside each of those $k$ level relations. This latter rule alone need not tend to infinity as the classes grow. Instead exhaust $E$ by the finite relations $L_j$ and, for each $x,n$, take the largest $j\le n$ for which $[x]_{L_j}$ lies in a single class of each of the first $j$ level-$n$ relations, adjoining $L_0$ equal to the diagonal. The chosen $L_j$-classes partition $X$ since a larger eligible class containing any member would contain all its members. They increase with $n$ and exhaust $E$ by finiteness of each fixed $L_j$-class. On each chosen class one representative therefore works simultaneously for all eligible cocycles. For an ineligible cocycle use singleton representatives on that class. Each fixed pair and each fixed finite list eventually uses the common representative.

## 2. Vanishing with growing, nonzero errors

Let $\gamma$ be the positive root in $(0,1)$ of $(1-\gamma)^3=4\gamma$. Choose Borel integer functions $b_n$, and again write $r_n=c_n-db_n$ on $E_n$. Allow arbitrary Borel scales $h_n:X\to[0,\infty)$. Write

$$
M_n(x)=|\{y\in[x]_{E_n}:r_n(x,y)=0\}|
$$

with infinity allowed. This is a Borel extended integer function by countable Borel enumeration.

**Theorem 2.** Suppose every pair $xEy$, including the diagonal, has a constant $K\ge1$ such that eventually

$$
\begin{aligned}
|h_n(x)-h_n(y)|&\le K,\\
|r_n(x,y)|+M_n(x)+M_n(y)
&\le K\exp\big(K(1+\min(h_n(x),h_n(y)))^\gamma\big).
\end{aligned}
$$

Then $E$ is hyperfinite and $\eta(c)=0$. Both the constant and starting index may depend on the pair. No upper bound in terms of $n$ is required on the scales. Conversely if $E$ is hyperfinite such data exist for every choice of $c_n$.

**Proof.** Join distinct $xE_m y$ in $G_m$ if both inequalities hold with $K=m$ for **all** $n\ge m$. The graphs increase and cover all off-diagonal pairs of $E$. Fix $m$, a nonisolated $x$ and an integer radius $R\ge1$. Along a path of length at most $R$ starting at $x$, every scale at level $m$ is at most $h_m(x)+mR$. Put

$$
B=m\exp\big(m(1+h_m(x)+mR)^\gamma\big).
$$

Every edge has level-$m$ remainder of absolute value at most $B$. Every vertex on these paths has multiplicity at most $B$, since the initial vertex is nonisolated. By additivity $r_m(x,y)$ ranges over at most $2RB+1$ integers on the ball. Each value has at most $B$ preimages because equality of values is precisely zero remainder between the endpoints. The ball therefore has size at most $(2RB+1)B$, which is $\exp(O_{m,x}(R^\gamma))$. In particular each graph is locally finite. The increasing-union theorem of Grebík, Marks, Rozhoň and Shinko applies, giving hyperfiniteness. Theorem 1 now gives exact vanishing, possibly with a different cochain.

Conversely use Theorem 1(3) and take $h_n(x)=(\log M_n(x))^{1/\gamma}$. Along any fixed pair the remainders eventually vanish, so the multiplicities coincide and the inequalities hold with $K=2$.

## 3. A criterion using balls in the individual levels

Here is a way of checking the hypothesis without first guessing scales. Choose increasing Borel graphs $Q_m$ with edges inside $E_m$ whose union generates $E$. Fix positive finite Borel demands $u_n(x)$, with

$$
u_n(x)\ge1+\log\left(1+M_n(x)+
\sup_{y\mid xQ_n y}|r_n(x,y)|\right),
$$

where the empty supremum is zero. Suppose for every $n,x$

$$
\sup_{R\in\mathbb N}\left[
\sup_{d_{Q_n}(x,z)\le R}u_n(z)^{1/\gamma}-R
\right]<\infty.
$$

Then $E$ is hyperfinite. Indeed the displayed quantity defines $h_n(x)$, a Borel function by countability, bounding $u_n(x)^{1/\gamma}$ and changing by at most one on each edge by the triangle inequality. For a fixed pair in $E$, a fixed finite path joins it in all sufficiently large $Q_n$. Summing the remainder along that path and using $(a+b)^\gamma\le a^\gamma+b^\gamma$ for nonnegative $a,b$ gives both bounds of Theorem 2 with a constant depending only on path length. Each $Q_n$ is locally finite since the demand bound gives finite multiplicities and finitely many possible integer values at each vertex.

More generally the same argument works with a common finite Lipschitz constant in place of one. The relevant bound controls changes of the required scale across a component. It places no restriction on how rapidly the scale at its starting point increases between successive orders.

## 4. An application to arbitrarily many successive scales

Take Borel real coordinates $v_{n,i}(x)$, $i\ge1$. Suppose each pair $xEy$ admits a positive integer $k$ such that for all sufficiently large $n$

$$
\begin{aligned}
|v_{n,i}(y)-v_{n,i}(x)|
 &\le k\left(1+\sum_{j<i}|v_{n,j}(x)|\right)
 &&(1\le i\le k),\\
|c_n(x,y)|&\le k\left(1+\sum_{i\le k}|v_{n,i}(x)|\right).
\end{aligned}
$$

Require the same estimates in both directions, and require the first estimate for every $i>k$ with the same constant $k$, also in both directions. Then the union is hyperfinite. The coordinates can depend on both level and point. They need not be bounded or invariant.

Indeed, form increasing graphs as in Theorem 2 by testing both inequalities in both directions with $k=m$ at every $n\ge m$, retaining the first inequality at every index. The all-index requirement makes the tests monotone in $m$. In the radius-$R$ ball of such a graph at $x$, the level-$m$ coordinate of index $i\le m$ is $O_{x,m}((1+R)^i)$ in absolute value. For $i=1$ this follows by bounded increments, and each successive bound follows by summing the preceding ones along a path. Hence the integer displacement $c_m$ from $x$ has absolute value $O_{x,m}((1+R)^{m+1})$. It separates endpoints, so the ball has polynomial size. The same increasing-union theorem applies.

For example the inequalities permit transition matrices which are lower unitriangular with entries bounded separately for each pair, plus bounded translations. Both the matrices and translations may change at every level, provided the bounds hold in both directions. The triangular condition permits successive polynomial increases in displacement, without requiring a single uniform polynomial degree for the union.

## References and scope

* S. Gao and M. Xiao, [An order analysis of hyperfinite Borel equivalence relations](https://arxiv.org/html/2404.17516v3), Problem 2.12, for the Union Problem and the order viewpoint.
* R. Dougherty, S. Jackson and A. S. Kechris, *The structure of hyperfinite Borel equivalence relations*, Transactions of the American Mathematical Society 341 (1994), 193–225, for hyperfinite orders and countable hypersmooth relations.
* J. Grebík, A. S. Marks, V. Rozhoň and F. Shinko, [Borel dimension growth and hyperfiniteness](https://arxiv.org/abs/2608.22565), August 2026 preprint, for the pointwise growth theorem used in the forward direction of Theorem 2.

The first theorem converts the general problem into an exact cochain question. The second gives a sufficient estimate under which an approximate comparison can be corrected to an exact one modulo finite initial errors. Neither theorem supplies the estimate for an arbitrary tower.
