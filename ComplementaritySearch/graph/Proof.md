# A polynomial shooting algorithm despite exponentially many slopes

## 1. Target and scope

[ProofAtlas 309](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks for a polynomial bit algorithm for the rational linear complementarity problem with a promised P-matrix. Write the problem as
$$
 x\ge0,\qquad w=Mx+q\ge0,\qquad x_iw_i=0 .
$$
A P-matrix has positive principal minors. We use the classical equivalence with unique solvability for every $q$, reviewed in [Gärtner and Sprecher](https://arxiv.org/abs/1112.0217), whose scalar Hessenberg algorithm motivates the use of prefixes below.

We give two results.

* A polynomial algorithm allows a chain of scalar variables with auxiliary blocks that are themselves tractable complementarity problems. Earlier equations can depend on the next scalar variable, even through the auxiliary block. The scalar case without auxiliaries is known. The algorithm works by shooting forward and testing the terminal value, using a determinant identity to control its sign of variation.
* Even in the tractable family, the response of a single coordinate to variation of **its own** right-hand side can have exponentially many distinct affine slopes. This also happens for the rule $x_v=[1-\sum_{u\to v}x_u]_+$ with a single varying constant on unweighted oriented graphs of maximum total degree three, bounded pathwidth, arbitrarily large fixed girth and no even directed simple cycle. Here $[s]_+=\max(0,s)$.

Thus tabulating complete scalar responses can already be too expensive on inputs admitting efficient individual queries. Neither statement gives a general solution of 309.

## 2. Block algorithm

Order the variables in groups $(x_i,y_i)$ for $1\le i\le n$, with $x_i$ scalar and $y_i$ a possibly empty vector. Use $w_i$ for the slack of $x_i$ and $v_i$ for the slacks of $y_i$. Assume
$$
 w_i=f_i+a_i^T y_i+b_i x_{i+1},\qquad
 v_i=g_i+A_i y_i+c_i x_{i+1},
$$
where $f_i,g_i$ are rational affine forms in earlier groups and $x_i$. Set $x_{n+1}=0$ with a fictitious $b_n=1,c_n=0$. The full matrix is P. Suppose every $b_i\ne0$ and both local matrices
$$
 A_i,\qquad D_i=A_i-c_i a_i^T/b_i
$$
are P and admit uniform polynomial bit algorithms with arbitrary rational offsets. The first positivity condition follows from the full promise. The second is additional. If both coefficients from the future vanish at a cut, solve the two block triangular parts sequentially. When $c_i=0$ only the original local solver is needed. Arbitrarily large triangular auxiliary systems are allowed, for example.

**Theorem 1.** Given this decomposition and the indicated solvers, the full solution is computable in polynomial bit time.

**Prefix table.** For $j=1,\ldots,n$ solve the first $j$ groups with $x_{j+1}=0$. Try each possible last zero $x_p$ of this solution, with $p=0$ meaning no zero. When $p>0$ use the table entry through $p-1$ unchanged and fix $x_p=0$. This is necessary since setting $x_p=0$ removes all external dependence of that prefix. If $p=j$, solve the auxiliary problem at $j$ and check the slacks. Otherwise write $r=p+1$ and set $x_r=u$, initially arbitrary real. When $p>0$ obtain $y_p$ by solving with $A_p$ and offset $g_p+c_pu$. Defer the check of $w_p\ge0$.

For each $i=r,\ldots,j$, impose $w_i=0$ and allow the resulting $x_{i+1}$ to be real. Solve for $y_i$ by
$$
 0\le y_i\ \perp\ D_i y_i+g_i-c_if_i/b_i\ge0,\qquad
 x_{i+1}=-(f_i+a_i^T y_i)/b_i .
$$
This defines a continuous piecewise affine terminal value $T(u)=x_{j+1}$. Indeed a P-system solution as a function of its offset is affine on each fixed feasible basis region, a closed polyhedron. The finitely many regions cover the space and agree on overlaps by uniqueness. Their compositions here are continuous and piecewise affine with finitely many pieces.

**Slope sign.** On an open affine piece choose consistent active sets $S_i$ of auxiliary variables, imposing zero slacks there and zero variables elsewhere. Such a subdivision follows from the finitely many basis regions. Eliminate these active variables from the unrestricted equations for $w_r,\ldots,w_j$. Include the active variables of group $p$ if $p>0$, but exclude its primary row and column. The coefficient matrix $H$ on $x_r,\ldots,x_j$ is a Schur complement in a principal submatrix of $M$, so $\det H>0$. The auxiliary matrix eliminated is block lower triangular with diagonal blocks $A_i[S_i,S_i]$. The result is lower Hessenberg, because earlier auxiliary values can depend at most on the next scalar. The coefficient of $x_{i+1}$ in the eliminated row for $i$ is
$$
 \beta_i=b_i-a_i[S_i]^T A_i[S_i,S_i]^{-1}c_i[S_i]
 = b_i\,\frac{\det D_i[S_i,S_i]}{\det A_i[S_i,S_i]} .
$$
This applies also to the terminal column. Differentiate the eliminated equations with respect to $u=x_r$. Cramer's rule in the first coordinate of $H x'=-\beta_j e_{\rm last}T'$ gives
$$
 T'=(-1)^{j-r+1}\frac{\det H}{\prod_{i=r}^j\beta_i}.
$$
All factors $\beta_i$ retain the signs of $b_i$. Thus every piece has the same strict slope sign, even if auxiliary supports change many times. Continuity proves strict monotonicity.

**Bit cost.** Clear denominators in the whole input by a common positive scaling. For total dimension $N$ and integer magnitudes at most $H_0\ge1$, let $R=N!H_0^N$. Any feasible prefix solution has numerators and denominators bounded by $R$, by Cramer's rule on its positive support. Test for a terminal zero on $[0,R]$ by endpoint signs. Bisect until the bracket has width below $1/(4R^2)$. An exact zero encountered earlier can be tested directly. Otherwise recover the only possible fraction of denominator at most $R$ by checking continued fraction convergents of the midpoint, using the classical criterion for error below $1/(2s^2)$ at denominator $s$. Reject if there is no such fraction or it fails the exact terminal test. Verify all signs and complementarities of the candidate, including the deferred row. The correct last zero produces a candidate, and every passing candidate is correct by uniqueness.

At each trial the assigned prefix has polynomial bit length. For fixed auxiliary supports the remaining trial values solve a single linear system with the original rows, with $x_r=u$ and the assigned prefix inserted. This is a nonsingular system by the forward eliminations, whose local pivots have determinants $b_i\det D_i[S_i,S_i]$ and initially $\det A_p[S_p,S_p]$ when applicable. Cramer's rule again gives polynomial bit lengths, independent of the number of stages. Use reduced fractions. Thus even the local oracle inputs have polynomial bit length, and $O(n^3(1+\log R))$ oracle calls suffice. This proves Theorem 1.

## 3. A chain with exponentially many observable slopes

Fix $\delta=\eta=1/32$, $L\ge1$ and $s\in[0,2\delta]$. Take $a_{L+1}=0$ and impose
$$
 x_0=[s-\eta a_1]_+,\qquad
 a_i=x_{i-1}+\eta x_i,\qquad h_i=[a_i-\delta/2]_+,\qquad
 x_i=[4x_{i-1}-8h_i-\eta a_{i+1}]_+
 \quad (1\le i\le L).
$$
Each $a_i$ may equivalently have a positive-part gate. This is a P-system. In general, in equations $u=[b+Bu]_+$ with zero-diagonal $B$, suppose every directed simple cycle has negative product of its coefficients in $B$, with arcs from inputs to outputs. The principal determinant expansion of $I-B$ has a unit term and nonnegative other terms, since each disjoint cycle contributes minus its product. Here the pieces on $x_{i-1},a_i,h_i,x_i$ meet only at cut vertices. The cycles within one piece are
$$
 x_{i-1}\to a_i\to x_{i-1},\qquad
 x_i\to a_i\to h_i\to x_i,\qquad
 x_{i-1}\to x_i\to a_i\to x_{i-1},
$$
all with negative product.

Every solution satisfies $0\le x_i\le2\delta$ by the upper bound $[4x_{i-1}-8[x_{i-1}-\delta/2]_+]_+$ for $i>0$. Thus $a_i<3\delta$ and $h_i<2\delta$. Eliminate the $a_i$ by their equalities, taking a principal Schur complement, which preserves the P property by the determinant ratio for every principal restriction. This yields Theorem 1's form with scalar groups $x_0,\ldots,x_L$, auxiliaries $h_i$ at $i>0$, $c_i=0$, and future coefficient $\eta^2$ at $i<L$. Thus each rational query is solvable in polynomial bit time.

**Theorem 2.** On the specified interval the function $s\mapsto x_0(s)$ has at least $2^L$ distinct affine slopes.

First $x_0(0)=0$ and $x_0(2\delta)\ge\delta$. Suppose an interval has endpoints where $x_{i-1}$ takes respectively the values zero and at least $\delta$, in either orientation, and throughout its interior all earlier $x$ through $x_{i-1}$ are strictly positive with earlier $h$ branches fixed. Orient the interval from low to high. When $x_{i-1}=0$ or $x_{i-1}\ge\delta$, we have $x_i=0$. At either of the intermediate values
$$
 x_{i-1}=(1/2-3\eta)\delta,\qquad
 x_{i-1}=(1/2+\eta)\delta
$$
we have $x_i>\delta$. Indeed at the former $h_i=0$ and $x_i\ge(2-15\eta)\delta$, and at the latter $0<h_i\le3\eta\delta$ and $x_i\ge(2-23\eta)\delta$. Up to the first crossing of the lower intermediate value the $h_i$ branch is off. From the last crossing of the higher value onward it is on. On each side trim from the zero end to the nearest zero of $x_i$ to the chosen crossing. This gives two intervals with the inductive properties and different new branch bits. At the first step one can trim the starting interval to the last zero of $x_0$ before $2\delta$. All uses of crossing follow from continuity.

This realizes every word $(\sigma_1,\ldots,\sigma_L)$ of $h_i$ branch bits on an open interval with all $x_i$ positive. On it set $r_{L+1}=0$ and, working backwards, put
$$
 r_i=\frac{4-8\sigma_i}
 {1+8\eta\sigma_i+\mathbf1_{i<L}(\eta+\eta^2r_{i+1})}.
$$
Substitution into the differentiated equations gives $x_i'=r_i x_{i-1}'$ and
$$
 x_0'=\frac{1}{1+\eta+\eta^2 r_1}.
$$
All denominators are positive and $|r_i|\le5$ by backwards induction. The slope recovers $r_1$, its sign recovers the first bit, and the formula recovers the next ratio whenever $i<L$. Thus different words yield distinct slopes, proving Theorem 2.

## 4. The unweighted version

The same response occurs on $O_g(L)$ vertices for any fixed girth $g$. All rows but the first have constant one, and the first is $x_0=[s-\eta a_1]_+$. Replace the first constant by one as well and add an incoming private constant $1-s$ for any fixed dyadic query, with additional size linear in its bit length for fixed $g$. The whole interval concerns variation of just one right-hand side.

Use vertices with rule $v=[1-\sum_{u\to v}u]_+$. Single inputs complement and two successive complements copy. Two inputs followed by a complement give the saturated sum. For halving, complement the input $u$ first and feed that into the first vertex of an oriented triangle $a\to b\to c\to a$. The output $c=a=u/2$. This also generates dyadic constants from one by halving and adding, or by repeated $(u+b)/2$ for binary digits $b$, using complementation and halving. Use private constants. Make all fanouts via binary trees of two-complement paths with a single incoming arc at each split.

Use five halvings for $\eta$. Compute $a_i$ by saturated addition and $h_i$ by combining the complement of $a_i$ and the constant $\delta/2$ at a single vertex. Feed the complement of $4x_{i-1}$ and the sum $8h_i+\eta a_{i+1}$ to the vertex $x_i$, using repeated additions for the multiples. All additions intended to operate without saturation are below one by the bounds in §3. The clipping at the output gates for the original variables is retained. Thus this realizes the solution.

Each simple directed cycle is either a local triangle or runs through successive original variables. Indeed all other internal gates are feedforward, and a triangle entered from outside must exit at its last vertex before traversing its feedback edge. Between consecutive original variables the sign $(-1)^{\text{path length}}$ is exactly the coefficient sign used in §3, since copies and additions use even paths, subtraction uses odd paths and halving has an even path including the initial complement. A simple cycle traversing original variables visits distinct such variables. It therefore has odd length by the cycle list above. This proves the graph promise directly.

All vertices have total degree at most three and indegree and outdegree at most two. Place fresh copies on separate branches for repeated inputs. For girth at least $g$, replace each arc by a path of odd length at least $g$, with the original triangle output retained at its original vertex. In the complete equations each subdivided arc copies its input up to the last edge. Cycle parities persist, so every principal minor remains positive. The construction uses bounded pathwidth since each stage has $O_g(1)$ vertices and only consecutive stages interact. Bags containing two consecutive stages suffice, assigning each connecting path to its starting stage. This proves the claimed graph version. In fact pathwidth is bounded independently of $g$ by introducing subdivisions one path at a time while keeping the old bag.

The exponential bound concerns exact representation by explicit affine pieces. It gives no time lower bound for other representations, approximation or solving a single instance. The [finite tests](Check.py) verify determinant signs, shooting, word realization and distinct slopes at small lengths.

## 5. Combining the two algorithms

Only the solver for $A_i$ is required as an algorithmic input to Theorem 1. The extra **promise** on $D_i$ remains. Indeed $D_i$ is a rank-one change of $A_i$, so [the scalar reduction, Theorem 2](../root/Proof.md) supplies the missing solver. Every call uses the original local matrix and a changed offset. In particular the bit bound still holds by applying the single-change reduction to the polynomial-size local data of §2.

There is also a strongly polynomial version if the $A_i$ solvers are strongly polynomial affine comparison algorithms in the sense of the companion note. The rank-one reduction supplies such a solver for each $D_i$. For each trial last zero in §2 the forward computation of $T(u)$ then uses affine comparisons in $u$. Simulate it with $u$ unspecified over the real line. At each comparison whose zero lies in the current open interval, evaluate $T$ at that zero by an actual forward run. Return that trial value if $T$ vanishes. Otherwise the known strict slope sign determines on which side to continue. These comparisons retain the unique real zero because a continuous finite piecewise affine function with the same strict slope sign on every piece ranges over the real line. When simulation ends solve the last affine equation, then check the original sign and complementarity conditions. This costs at most a quadratic overhead in one forward run for each trial.

For bit growth on a fixed path, each local affine output can be written using its active principal system. When a comparison is simulated at a current group, the preceding groups have a polynomial-size affine expression in $u$ by the same nonsingular system in §2, applied to a truncated sequence of groups. The comparison therefore has polynomial-size coefficients. Its zero is used only in a fresh numerical forward run. No successive composition of different trial zeros is needed. Prefix answers are again basic solutions. This proves strongly polynomial solvability for the indicated family, in particular when the $A_i$ admit the fixed-height algorithm of [§3](../root/Proof.md) and the $D_i$ satisfy the local positivity promise.
