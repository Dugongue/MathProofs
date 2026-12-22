# A fixed border rank test on shifted-prime counts

We combine the prime pools of [Indistinguishable prime sets, Theorem A](../TomovTensorCrossings/Primes.md) with [the one-unit pencil](Fillings.md). The rank test acts on the **raw nonnegative table**. There is no subtraction before the test. The allowed tables are restricted by integer linear equations and lower bounds. The unbounded search over scales is essential.

Fix a rational $0<\delta<1/6$. At integer scale $X$ put $D=X^\delta$. For a set $S$ of primes in $(X,2X]$ let $C_S(d)$ count those with $d\mid p+2$. Choose three disjoint ordered lists of primes in $(D^{1/3},2D^{1/3}]$, all of length $2n$. Write

$$
 T_S(i,j,k)=C_S(u_i v_j w_k).
$$

Symmetry refers to the displayed ordering of the three lists. The probes on different axes are different primes.

## 1. A common baseline without losing the rank gap

**Theorem 1.** Given a fixed integral polynomial $P$ in $q$ variables, there exist $n,R$ and an integral affine pencil of symmetric three-tensors $B(h,x)$ of side $2n$ with these properties.

* Its parameters have an integral affine left inverse on the image. Each two-dimensional margin (summing out one index) is constant with entries $2nh$.
* At every $h>0$ and real $x$, ordinary and symmetric border ranks, over either field $\mathbb R$ or $\mathbb C$, are all $R$ if $P(x)=0$ and $R+1$ otherwise.
* For every sufficiently large integer $X$ there are fixed probes and an integer $h$ of order $X/(D\log^2 X)$ for which all integer points $\|x\|_\infty\le c h$ are realized by tables $T_{S_x}=B(h,x)$ with exactly the same $C_{S_x}(d)$ for every $d\le D$. Here $c>0$ is fixed. All entries lie between $h/2$ and $3h/2$. The sets may share primes.

**Proof.** Apply the one-polynomial construction of [Fillings, Theorem 1](Fillings.md) in degree three, taking integral edge labels and unit weights, without the optional scaling for smoothness. Use the original three added powers per basis letter of [Cubic secant sections](../CubicSectionsAndQuadraticFlows/Sections.md). Denote the resulting symmetric tensor by $G(x)$ of side $n$. Each parameter is read by subtracting the fixed powers and inspecting a core entry of the symmetric matrix, since the construction includes the blocks with diagonal entry $x_j$. These are integral linear readings plus constants in the original letter basis.

Write $e$ for the all-ones vector in dimension $2n$ and $J$ for the map taking coordinate vectors to successive disjoint differences $e_{2i-1}-e_{2i}$. Put

$$
 B(h,x)=h e^{\otimes3}+J^{\otimes3}G(x).
$$

Summation in any direction kills the second term. The mean of the two entries obtained by switching the first index within its pair gives $h$. In fact an integral affine reading of $h$ is possible by using a fixed entry of $G$. For example a pure added letter cubed has a known constant coefficient. Read the odd-index corner corresponding to that entry and subtract the constant. The all-odd subtable recovers $G$ after subtraction of $h$. These readings prove the stated inverse.

The first summand increases the two border ranks by exactly one. Indeed the three-space projection in the exterior flattening of the cited cubic rank proof extends from $J\mathbb C^n$ to take $e$ to any nonzero vector, since $e$ lies outside that subspace. In the other two slots the new term uses an independent line, so the flattening gains a disjoint rank-two block. The original flattening already had twice the old border rank. Subadditivity gives the matching upper bound, also over the reals. This uses no general direct-sum conjecture.

By the cited prime-pool theorem for three axes choose lists with at least $M=\lfloor c_0 X/(D\log^2 X)\rfloor$ available primes per cell. The pools are disjoint and their members have no small prime factors in the residual quotient of $p+2$. Take $h=\lfloor M/2\rfloor$. Since $G$ is a fixed affine pencil, the indicated bounds on entries follow for sufficiently small $c$ and large $h$. Take the required number from each pool separately for each table. Every full probe product exceeds $D$ and the counts through $D$ are proper margins or zero, as in Theorem A. Thus the common margins suffice. $\square$

## 2. One varying linear measurement

**Theorem 2.** There is a fixed format and a fixed finite list of integral affine equalities and inequalities on the entries of $T_S$, including a designated integral affine measurement, with the following properties. Only the value $m\ge0$ of that measurement is input.

1. At every sufficiently large scale there are admissible tables of rank $R+1$ for input $m$.
2. Existence at any integer scale of an admissible table of border rank at most $R$ is many-one complete for the computably enumerable sets. The same problem results from asking for such a table at every sufficiently large scale.
3. On positive instances both ranks occur at every sufficiently large scale with common probes and identical divisor counts through $D$, even though all entries are within a factor three of one another. The same statements hold with any of the four rank conventions in Theorem 1.

In particular there is no total computable bound in $m$ for the least witnessing scale on positive instances.

**Proof.** By the Davis–Putnam–Robinson–Matiyasevich theorem take an integral polynomial $F(m,y)$ for a fixed many-one complete computably enumerable set, with existential variables $y$ over nonnegative integers. Use

$$
 P(m,y,z)=F(m,y)^2+z^2 .
$$

In the table of Theorem 1 read $h,m,y,z$ by the integral affine left inverse. Impose $h\ge1$, nonnegativity of all remaining parameters, the specified value of $m$, and equality of the whole table to the pencil evaluated on these readings. Impose also the entry bounds of Theorem 1 after clearing denominators. These are fixed linear tests except for the one right-hand side. No multiplication of readings is involved.

At any scale a passing table has integer parameters, so low rank gives a witness. Conversely a fixed witness with $z=0$ fits the growing box eventually. The unconditional choice $y=0,z=1$ gives the higher rank. Theorem 1 then provides the common record. Finite scales can be searched exhaustively in principle, since the probes and prime sets are finite and one can check the polynomial on the recovered integers. Thus existence is enumerable and a computable bound would decide the chosen complete set. $\square$

This is an undecidability theorem for existence of a constrained record across scales. Without the rank condition the designated input is always feasible at sufficiently large scales. The argument does not assert undecidability of evaluating rank on an individual finite table.
