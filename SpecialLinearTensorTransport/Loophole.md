# Recovering random decompositions up to nearly twice the side over fixed finite fields

Let $k=\mathbb F_q$ be any fixed finite field. Use natural actions on $X,Y,Z$ of dimension $n$. Fix $\delta>0$ and put $p=\lfloor(\log_2 n)/10\rfloor$. Consider
$$
 (1+\delta)n\le R\le 2n-2n/p,\qquad
 T=\sum_{i=1}^R x_i\otimes y_i\otimes z_i,
 \tag{1}
$$
where the $3R$ vectors are independent uniform choices in their spaces. We consider sufficiently large $n$. None of the vectors are given to the algorithm. Arbitrary basis changes are allowed.

**Theorem.** With probability $1-q^{-\Omega_{q,\delta}(n/\log^2 n)}$ over the source vectors the following hold.

1. The rank is $R$ and the decomposition is unique even over the algebraic closure, up to order and rescaling individual factors with product one. A randomized polynomial-time algorithm recovers the unordered summands from $T$ alone, without an oracle.
2. For any target, a randomized polynomial-time reduction with at most $1+R^2$ **nonadaptive ordinary TI decisions over $k$** gives witnesses and exact counts at every joint determinant triple. Thus it handles the special-linear test of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). All three spaces have dimension $n$, including $n$ divisible by $q-1$.
3. In every mode every nonzero rational contraction has matrix rank $\Omega_{q,\delta}(n)$. Over the algebraic closure the lower bound is $\Omega_{q,\delta}(n/\log n)$.

In 1 and 2 the algorithm can decline. Conditional on the stated source event the chance of declining is at most $q^{-n}$ for any fixed target, including one chosen after seeing the source. On arbitrary inputs a returned decomposition is verified and unique among rational decompositions of minimum length, and the comparison procedure never returns an incorrect answer. The value $R$ can be supplied, or guessed from the attained flattening rank with the same checks. The distribution in (1) samples the summands independently.

**Method.** We use projected exterior flattenings in the tradition of [Kothari, Moitra and Wein, §§2–3](https://arxiv.org/pdf/2411.14344#page=11). Their generic-component arguments do not give the probability estimate here for a fixed small field. We take wedge products of elements of **large kernels** from multiple projections, thereby producing the entire quadratic ideal in degree two of a hidden list of points. To prove spanning, we let one projection coordinate tend to zero while two groups of coordinates survive on disjoint sets of summands. This is an elementary filtered specialization, related in motivation to the distinction between rank before and after specialization in [OpenAI, *Adelic comparison for tensors and Hodge filtrations*, introduction](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf). No arithmetic comparison theorem is invoked. Both the large kernels and the extrinsic projections take this method outside [Crossing](Crossing.md). All the rational directions here can have linear rank.

## 1. What to read from a projection

Put
$$
 t=R-n,\quad U=k^{2p+1},\quad D=\bigwedge^p U,\quad
 d=\binom{2p+1}p,\quad b=\binom{2p}p.
$$
In particular $d\le 2n^{1/5}$. Write $X_0,Y_0,Z_0$ for the $n$-by-$R$ matrices of the three lists and require full row rank. A check matrix $H_Y$ is a $t$-by-$R$ matrix whose rows form a basis of $\ker Y_0$, transposed to rows. Write $h_i$ for its columns. Thus the lists of values of linear functionals on the $y_i$ are exactly the code $\ker H_Y$. Use analogous notation on the other modes.

For a projection $\phi:X\to U$ over an extension field put $u_i=\phi x_i$. Form the matrix
$$
 F_\phi:D\otimes Y^*\longrightarrow\bigwedge^{p+1}U\otimes Z,
 \qquad L\longmapsto\sum_i (u_i\wedge L(y_i))\otimes z_i.
 \tag{2}
$$
It is computed directly from $T$. Each summand has rank at most $b$. For $u_i\ne0$ put $A_i=u_i\wedge\bigwedge^{p-1}U\le D$, of codimension $b$. For nonzero labels the following condition on each of $Y$ and $Z$ gives rank $bR$,
$$
                 \sum_i A_i\otimes h_i=D\otimes k^t ,
 \tag{3}
$$
where all spaces are extended to the field in use. We shall arrange that (3) holds even after dropping any one term.

Indeed, sending $L$ to the list $L(y_i)\bmod A_i$ is surjective exactly under (3). Representatives of arbitrary prescribed residues can be corrected by elements of $A_i$ to satisfy the check equations. Equivalently $D^R$ is the sum of the code of all evaluation lists and $\bigoplus A_i$. Pair $\bigwedge^{p+1}U$ with $D$ by the top wedge. The local bilinear form $(v,w)\mapsto u_i\wedge v\wedge w$ on $D$ has radical $A_i$ on both sides. Thus (2) factors through the paired residue spaces for $Y$ and $Z$. Full rank $bR$ is equivalent to all $u_i$ nonzero and both residue maps surjective. At this rank the right kernel and its left analogue are
$$
 K_Y(\phi)=\{L:Y\to D : L(y_i)\in A_i\ \forall i\},\qquad K_Z(\phi)
 \text{ defined with }Z .
 \tag{4}
$$
If (3) survives deletion of $i$, the values of $K_Y(\phi)$ at $y_i$ fill $A_i$, by correcting with the other terms. The same holds on $Z$.

Take the coordinates of all formal quadratics
$$
                y\longmapsto L(y)\wedge M(y),\qquad L,M\in K_Y(\phi).
 \tag{5}
$$
Use pairs of basis elements, including equal ones. These quadratics vanish on all $y_i$, since two elements of $A_i$ share a wedge factor. Use the same procedure on $Z$. Characteristic two causes no change. We will show that the span over all full-rank projections over $\bar k$ gives **all** quadratics vanishing on the respective lists.

## 2. A rank estimate for a filtered specialization

Fix a partition of the $R$ positions into $I,J,B$ of sizes differing by at most a constant from
$$
                  \frac{pR}{2p+1},\quad
                  \frac{pR}{2p+1},\quad
                  \frac{R}{2p+1}.
 \tag{6}
$$
We will use all partitions obtained from a single rounded partition by moving at most four positions. There are polynomially many. Split
$$
                   U=U_I\oplus U_J\oplus k e,\qquad
                   \dim U_I=\dim U_J=p.
$$
Our goal for this partition is a limiting list of projective labels, with labels in $U_I$ on $I$, in $U_J$ on $J$, and $e$ on $B$, satisfying both (3) with any one term deleted. We first prove a probabilistic estimate.

Take independent uniform $u_i\in U_I$ on $I$, and independent uniform $u_i\in U_J$ on $J$. On $B$ take $u_i=e$. At this stage zero columns are allowed, contributing zero to (3). Take an independent uniformly random $t$-by-$R$ matrix of check columns $h_i$. With probability $1-q^{-\Omega(n/p^2)}$ the sum in (3) is full even after one deletion.

To prove this, for each nonzero subspace $S\le D^*$ of dimension $r$ put
$$
 \rho_S(u)=\operatorname{rank}(\iota_u:S\to\bigwedge^{p-1}U^*),
$$
using interior multiplication. This is the dimension of the restrictions to $u\wedge\bigwedge^{p-1}U$. For every basis $(v_a)$ of $U$,
$$
                       \sum_a \rho_S(v_a)\ge pr.
 \tag{7}
$$
Choose $r$ coordinate $p$-subsets on which the coordinate forms are independent on $S$. For each $a$, all the chosen coordinates containing $a$ are read by contraction with $v_a$. Count incidences. Now average (7) over independent uniform bases within $U_I,U_J$ and the fixed last vector $e$. A uniform vector within a group is zero with probability $q^{-p}$ and otherwise uniform nonzero. By (6),
$$
 \mathbb E\sum_i \rho_S(u_i)\ \ge\
 \left((1-q^{-p})\frac{pR}{2p+1}-O(1)\right)r
 \ \ge\ (t+c n/p)r
 \tag{8}
$$
for some absolute $c>0$ at large $n$. The final inequality uses $n-(p+1)R/(2p+1)\ge n/(2p+1)$ and $q^{-p}=o(1/p)$.

The summands are independent in $[0,r]$. Hoeffding's inequality and a union bound over at most $q^{O(d^2)}$ subspaces show that, except with probability $q^{-\Omega(n/p^2)}$, every such sum after any one deletion is at least $(t+c n/(3p))r$. Here $d^2=O(n^{2/5})$ is important.

Condition on these labels. A nonzero functional killing (3) is a linear map $C:k^t\to D^*$ of some rank $r>0$, with image $S$, for which $C h_i$ vanishes on $A_i$ at all retained positions. Its probability for a fixed $C$ is $q^{-\sum_i\rho_S(u_i)}$ on those positions, since the $C h_i$ are independent uniform in $S$. For each $S$ there are at most $q^{tr}$ such maps. Another union bound over the subspaces and deletions proves the estimate. Conditioning the check matrix to have full row rank costs a bounded factor. Hence it applies to $H_Y,H_Z$ simultaneously, since conditional on full row rank of $Y_0,Z_0$ their kernels are independent uniform subspaces. The choice of basis for the checks is immaterial.


## 3. Realizing the limit and separating the quadratics

For each of our partitions, the restrictions of all three check matrices to $I$ and $J$ have full row rank after deletion of any one column, with failure probability $q^{-\Omega(n/p)}$ in total. Indeed each group has size at least $t+\Omega(n/p)$ by (8), and the probability that a fixed nonzero row combination of a random check matrix vanishes on $s$ positions is $q^{-s}$. Full row rank of the three original matrices fails with probability $O(q^{-t})$. We also assume their columns nonzero, with exponentially small failure.

The labels of Section 2 on $I$ can be sampled using only rows in the code of $X_0$ supported on $I$. Conditional on full rank of the check restriction, this shortened code in $k^I$ is a uniform subspace of dimension $|I|-t$. The shortened code on $J$ is independent of it under the corresponding conditioning, by using independent random check columns in the two groups and conditioning each group on full rank. With these events the whole check matrix is automatically full rank. Choose $p$ independent rows uniformly inside each shortened code. Marginally these are two independent uniform full-row-rank arrays of the indicated sizes. This is the sampling of Section 2 conditioned on the two arrays having full row rank, at bounded cost. In particular, except with the stated failure probability over the hidden matrices there **exist** such row choices satisfying the spanning tests. The auxiliary choices need never be found. Take a union bound over the partitions.

Over $\bar k$ we may perturb these rows inside the shortened codes so that every column on its own group is nonzero, preserving all the spanning tests. Nonvanishing is a nonempty open condition at every position by the deletion condition for $H_X$. The finite intersection of these opens with the rank opens is nonempty in the affine space of row choices.

Take the corresponding linear maps from $X$ into $U_I,U_J$, zero on the other positions, and add $\lambda e\ell$ with $\ell\in X^*$ over $\bar k$ nonzero on every $x_i$. For $\lambda\ne0$ this gives actual projected labels. At the positions of $B$ divide the labels by $\lambda\ell(x_i)$, which leaves the spaces $A_i$ unchanged. The resulting labels specialize at $\lambda=0$ to the list of Section 2, now all nonzero. The spanning tests there imply full rank for generic $\lambda$.

The quadratics of (5) calculated with the limiting conditions (4) belong to the span from actual full-rank projections. To justify this, use the linear equations $u_i\wedge L(y_i)=0$ with the rescaled labels. At the limit their combined rank is $bR$ by (3), the maximum possible. A nonvanishing minor gives a kernel basis regular there, so every pair of limiting kernel elements lifts to such a pair along the curve. Any linear functional killing the quadratics at generic parameters also kills their specialized values. This proves the assertion without evaluating (2) on a tensor with any summands deleted.

Let $C_I$ denote the linear forms on $Y$ whose values on the list vanish outside $I$. Define $C_J$ similarly. In (4) at the limit we may take
$$
 L(y)=f(y)\omega_I,\qquad M(y)=g(y)\omega_J,
 \qquad f\in C_I,\ g\in C_J,
$$
where $\omega_I,\omega_J$ are top exterior vectors on $U_I,U_J$. Their wedge is nonzero and each is divisible by every nonzero vector of its own group. Hence (5) supplies every product $fg$ for this partition.

We prove that these products over our small variations of the partition span the required quadratic ideal in degree two. Take the original groups $I,J,B$. Choose $t$ positions $E\subset I$ forming a basis of check columns for $H_Y$. Then the other $n$ columns of $Y_0$ form a basis of $Y$. Indeed a relation among them would be a row combination of $H_Y$ vanishing on $E$. In these coordinates write
$$
                   Y_0=[\,I_n\mid W\,],
$$
ordering $E$ last. The rows $w_a$ of $W$ are indexed by the $n$ basis positions. A linear form with coefficient vector $v$ takes values $v$ on the basis and $W^tv$ on $E$. The rows on $J$ still span $k^t$ after one deletion, since a check matrix in these coordinates is $[-W^t\mid I_t]$.

A functional on the space of quadratics is a symmetric bilinear pairing on linear forms, represented by a symmetric matrix $P$ even in characteristic two. Assume it kills all our products. For any basis position $a$ take $v=e_a$, supported in values on $\{a\}\cup E$. It pairs to zero with every $v'$ satisfying $v'_a=0$ and $W^tv'=0$. In fact such $v'$ are spanned by corrections of individual coordinates $b\ne a$ using a basis of rows on $J\setminus\{a\}$. For each correction move $a$ to $I$ and $b$ to $J$ as necessary. The two forms are supported on these disjoint groups, so the claimed pairing vanishes.

Thus row $a$ of $P$ agrees off the diagonal with a linear combination of the rows of $W^t$. After subtracting a diagonal matrix we have a symmetric matrix of the form $L W^t$. Its image lies in the image of $W$ by symmetry, and $W$ has full column rank. It follows that
$$
                     P=\Delta+W S W^t,\qquad S=S^t
$$
with $\Delta$ diagonal. To show $S$ diagonal fix an extra position $c\in E$. The vectors $v$ satisfying $(W^t v)_c=0$ are spanned by such vectors supported on at most two basis positions, by solving one equation using a pivot. For each such $v$ choose $v'$ supported on $J$ off these two positions with $W^t v'=e_c$. This is possible by the check condition after two deletions, included by moving the two positions out of $J$. Move the support of $v$ into $I$ and $c$ into $J$. Again the two forms are supported in values on disjoint groups, so
$$
                       (W^tv)^t S e_c=0.
$$
Since $W^t$ is surjective this forces $S e_c\in k e_c$. The resulting $\Delta$ and diagonal $S$ express $P$ as a linear combination of the point evaluations at the $y_i$. Conversely all those evaluations kill the products. They are independent, since if $W S W^t$ is diagonal, its off-diagonal entries pairing any row against the spanning rows in $J$ other than itself give $W S=0$. This proves the spanning assertion and the codimension $R$. The same reasoning applies to $Z$.

## 4. Sampling and recovering the lists

On the event just proved, full rank of (2) is a nonempty open condition on the projection. Moreover the spanning tests after one deletion on both modes hold generically, since they held at the normalized limit and hence along the curve away from zero. The $x_i$ are pairwise nonproportional except with exponentially small probability, so the $u_i$ are generically pairwise nonproportional too. The spaces $A_i$ then distinguish the indices, since
$$
                 \{u\in U:u\wedge A_i=0\}=\langle u_i\rangle.
$$
For a vector independent of $u_i$, extend the two to a basis and take a $p$-fold wedge containing $u_i$ but omitting that vector.

Write $s=\binom{n+1}2$. Sample $2s+1$ independent projection matrices over a finite extension of size at least $q^{2n}$. Impose rank $bR$ on each and use the last one for matching. Compute the quadratic spans on both sides from all the samples. They attain dimension $s-R$ and the final projection satisfies the generic conditions above with failure probability at most $\operatorname{poly}(n)q^{-2n}$.

Here are the polynomial identity details. The two spans over $\bar k$ admit bases using at most $2s$ projections in total. At such a witnessing tuple choose nonzero $bR$ minors for kernel coordinates. Multiplying the resulting kernel vectors by these pivot determinants makes their entries polynomials of degree at most $bR$ in projection entries. The quadratics then have coefficients of degree at most $2bR$. Nonvanishing of chosen span minors, pivot minors and the final projection tests is witnessed by a nonzero product of polynomial degree $\operatorname{poly}(n)$, since $d$ is polynomial and the deletion tests are ordinary minors of matrices with columns $(u_i\wedge w)\otimes h_i$. Apply the polynomial zero bound. On a failed pivot one may choose any new pivots in the computation, since success concerns the entire spans. The witnesses are for the probability argument only.

All extension arithmetic is polynomial in $n$ for fixed $q$. For example the field of sufficiently large size may be built by a tower of quadratic extensions of total degree between $2n$ and $4n$. In odd characteristic test random elements for nonsquareness by powering, with a polynomial trial limit and negligible failure. In even characteristic choose an element of absolute trace one by linear algebra and adjoin a root of $x^2+x+a$ for that element $a$.

Take the annihilators of the quadratic spans, interpreting their elements as symmetric pairings on linear forms as in Section 3. Restrict to matrices over $k$ by expanding the equations over $k$. On the success event these spaces are
$$
                   M_Y=\langle y_i y_i^t\rangle,\qquad
                   M_Z=\langle z_i z_i^t\rangle .
$$
We need their rational rank-one lines. The following elementary high-probability properties will be useful for all three lists.

* Every subset of $m$ columns has rank at least $\min(m,n)-C\sqrt n$, and all subsets of at most $4C\sqrt n$ columns are independent.
* Every nonzero functional is nonzero on at least $\eta n$ columns for some constant $\eta=\eta(q,\delta)>0$.

Indeed the first rank failure on a fixed subset has probability at most $O_q(1)q^{-C^2 n}$ by counting kernels of dimension at least $C\sqrt n$ on the shorter side. Take a union bound with $C$ sufficiently large. For small subsets use direct independence probabilities and $q^{o(n)}$ subsets. For the second property a union bound gives at most
$$
                 q^{n-R}\sum_{j\le\eta n}\binom Rj(q-1)^j
$$
for the failure probability, exponentially small by taking $\eta$ sufficiently small. The minimum support assertion persists over $\bar k$ because the ranks of all submatrices persist.

For any nonempty set of $m$ indices, let $P_1,P_2$ be the corresponding column submatrices in any two lists, possibly the same. For nonzero coefficients on this support, even over the algebraic closure,
$$
 \operatorname{rank}(P_1\operatorname{diag}(c_i)P_2^t)
                  \ge\operatorname{rank}P_1+\operatorname{rank}P_2-m .
 \tag{9}
$$
This is $m$ for $m\le4C\sqrt n$ and at least $\min(m,2n-m)-2C\sqrt n$ otherwise. Thus the only geometric rank-one lines of $M_Y,M_Z$ are the indicated lines. Also the $y_i\otimes z_i$ are independent. Formula (9) proves the geometric contraction estimate in the theorem by taking $m\ge\eta n$. For a rational nonzero functional in one mode, conditional on its $m$ nonzero positions and values, the other two submatrices are independent uniform. Except with probability $q^{-\Omega(n^2)}$ the first has rank at least $\min(m,n)/2$ for $m\ge\eta n$. Conditional on it, the product has $n$ independent uniform columns in its image, so has rank at least $\min(m,n)/4$ with the same failure bound. Take a union bound over rational functionals in all three modes.

For polynomial-time listing, $M_Y$ satisfies
$$
          \dim(M_Y\cap(Y\otimes W'))\le 4\dim W'\qquad(W'\le Y).
 \tag{10}
$$
Indeed let the indicated intersection correspond to a coefficient subspace of dimension $l>0$. Choose $l$ pivot positions and prescribe nonzero values on $\lceil l/2\rceil$ of them and zero on the rest. The resulting support size satisfies $l/2\le m\le R-\lfloor l/2\rfloor$, so $\min(m,2n-m)\ge l/2$. If this minimum is at least $4C\sqrt n$, (9) gives rank at least $l/4$. Otherwise $m<4C\sqrt n$ since $2n-R\ge2n/p$, and the rank is $m$. As the row space is in $W'$, this proves (10).

Use [Uncover, Section 1](Uncover.md) with density bound four, on each space. To recall the procedure, fix a coordinate contraction $P$ on the first factor where the desired first factor is normalized to one. At a subspace $L$ repeatedly replace it with $L\cap(Y\otimes PL)$ until stable. For each other coordinate contraction $Q$ in turn, branch over $a\in k$ by imposing $(Q-aP)L=0$ on the child and stabilizing again. This preserves every sought rank-one matrix in its proper branch. Discard zero children. If two stabilized children have dimensions $d_i,d_j$, their parent has dimension at least $d_i+d_j/4$ by considering $Q-a_iP$, whose image on the second child is $P L_j$ with dimension at least $d_j/4$ by (10). Thus for $h=4(q-1)$ the sum of the $h$th powers of child dimensions is bounded by the parent's $h$th power. Indeed for the largest and second largest dimensions $a,b$ use $(a+b/4)^h-a^h\ge(q-1)b^h$. This bounds the work at each depth. Leaves determine first factor lines, hence the symmetric rank-one lines. Use this size bound as a cutoff and decline on overflow, even without verifying (10). Without overflow the listing is exact on arbitrary inputs.

## 5. Certifying the answer and matching summands

Require $R$ distinct lines on each side. For the final projection in Section 4 compute the evaluation spaces of its two kernels on the recovered lines. Require nonzero spaces of dimension $d-b$, distinct within each list and matched bijectively by equality across the lists. Choose rational representative vectors $y_i,z_i$ in matching order, require the $y_i\otimes z_i$ independent, and solve linearly for $x_i$ in (1). Require an exact decomposition with nonzero $x_i$. These tests pass on the success event.

On any input passing the tests, rank $bR$ in (2) rules out a shorter decomposition. In any rational length $R$ decomposition, all second and third factors must occur among the listed lines by (4)–(5) for every sampled projection. In the final projection, evaluation on such a line must give exactly the associated $A_i$ of that decomposition, by containment and the checked dimensions. A repeated second factor line would force equal $A_i$ at two indices. The residue map for those two positions could then never be surjective, contradicting rank $bR$. The same holds on the third mode. Hence every listed line occurs exactly once, the matching is forced, and linear independence forces the remaining factors with the indicated normalization. On the source event (9) excludes extra lines even over the algebraic closure, so the same reasoning proves geometric uniqueness there.

For comparison, run the recovery on both inputs. Request the unmarked ordinary TI decision regardless of the tests, returning a negative answer if that decision is negative. On success of both recoveries also request, in parallel, all $R^2$ tests specifying the image of **one second-mode line** from the first list to one from the second. These are ordinary TI decisions over $k$ by adjoining an inclusion of a moving line and using [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). If the unmarked answer is positive but recovery failed, decline.

Every comparison must send the unique unordered summands to one another. Require the positive line answers to specify a single permutation. On each mode solve the homogeneous linear equations carrying its vectors into the corresponding target lines. Require each solution space to be a line with invertible generator. Try all nonzero scalar multiples of the three generators, retaining the triples carrying the original tensor to the target and recording their determinants. This is exhaustive on passing inputs. On a failed requirement decline. A nonisomorphic target never necessitates a decline. An isomorphic target inherits every structural property of the source and the same sampling bounds by change of bases.

## 6. Why the matching is unique with high probability

The pointwise linear test on each list holds already by the rank and minimum support properties in Section 4. An operator preserving every column line is diagonal in a basis drawn from the columns. If nonscalar it induces a partition into two nonempty groups whose ranks sum to $n$, by grouping eigenspaces. For a part of size below $4C\sqrt n$ the complement spans by the minimum support bound. Otherwise, when both parts have size at least $4C\sqrt n$, their ranks sum to at least
$$
                  n+\min(t,4C\sqrt n)-2C\sqrt n>n .
$$
This also proves the pointwise assertion over the algebraic closure.

It remains to rule out nontrivial rational permutations on the second mode. Any permutation of the $y_i$ up to scalings induced by a linear change gives a monomial map preserving $\ker Y_0$. On its row basis this yields a projective symmetry of the columns of $H_Y$ with the same permutation or its inverse. It suffices to treat $R$ independent uniform vectors of dimension $t$, conditioning on full row rank at bounded cost. Zero columns have exponentially small probability.

For $G\in\mathrm{GL}_t(k)$ write $s_0=t-\max_{\lambda\in k}\dim\ker(G-\lambda I)$. The number of choices at fixed $s_0$ is at most $O_q(q^{2ts_0-s_0^2})$ by counting matrices of rank $s_0$ after subtracting a scalar. Fix a permutation moving $m\ge2$ positions. Along each cycle of length $a>1$, once the first nonzero vector is chosen, each of the next $a-1$ has at most $q-1$ choices. These cycles cost a probability factor at most $q^{-tm/2+O_q(m)}$. At a fixed position the nonzero vector must lie in an eigenspace. For $s_0\le t/4$ this has probability at most
$$
                q^{-s_0}(1+q^{1+2s_0-t}),
$$
since all other eigenspaces have dimension at most $s_0$. In general use $q^{1-s_0}$.

Including the matrix count, the main exponent is
$$
       -(R-2t)s_0-s_0^2 + m(s_0-t/2).
$$
For $s_0\le t/4$ it is at most $-mt/4$ and the additional fixed-position factor is bounded. For $t/4<s_0\le t/2$ it is at most $-t^2/16$. For $s_0>t/2$ use $m\le R$ to bound it by $t^2-Rt/2$. Since $t\ge\delta n$ and $R-2t=2n-R\ge2n/p$, these bounds absorb the $R^m$ possible permutations and all additional factors, giving exponentially small total failure. Thus the line queries specify a unique permutation with the claimed probability.

The sampling and rank estimates prove the theorem. The argument uses the slack in (8) and (9) as $R$ approaches $2n$. It gives no corresponding recovery guarantee for uniformly random entries of a full cube or for arbitrary high-rank tensors.
