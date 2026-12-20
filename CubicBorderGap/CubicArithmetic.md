# Hilbert's tenth problem and split degenerations of symmetric binary cubics

Fix **any number field** $K$. Use a fixed rational basis for its elements. Let $\operatorname{H10}(K)$ be the problem of deciding solvability of a polynomial equation over $K$. Systems are equivalent, as recalled below.

**Theorem.** Each of the following decision problems on simple graphs with adjacency matrix $A$ and an input integer threshold is polynomial-time many-one equivalent to $\operatorname{H10}(K)$.

1. Is the minimum rank over $K$ after arbitrary diagonal changes at most the threshold?
2. Is $b_K(A)$ at most the threshold, allowing deletion of each vertex at unit cost in addition to the diagonal changes?
3. Does the symmetric binary array of
$$
 G_A=\sum_i x_i^3+3z\, x^\top A x+3z^2 w
$$
admit a split formal degeneration over $K$ of at most the specified length, either with ordinary simple tensors or with scalar-weighted pure cubes?

Here a split formal degeneration is as in [the field calculation](CubicFields.md), with summands over $K((e))$ and prescribed constant term after cancellation of all poles. In particular the field of definition of the individual summands matters. The reductions are for each fixed field, with constants allowed to depend on it. They are independent of the status of any proposed solution of the Diophantine decision problem. Section 7 states the undecidability consequences with their precise external inputs. Section 8 keeps the hardness even when every completion of the base field satisfies a strictly smaller threshold.

The key steps are a rational parameter on a six-row matrix, the norm-one group of a quadratic extension, and the projective family of [Poonen, Theorem 1.3](https://arxiv.org/pdf/0712.1782#page=2). The projective family keeps all the arithmetic coordinates finite without requiring an affine coordinate itself as a matrix response. We give the details.

## 1. A rationally varying response

Choose $d\in\mathbb Q^\times$ not a square in $K$. Such a choice exists since the normal closure of a number field has only finitely many intermediate fields, whereas distinct rational primes give distinct quadratic fields. Write $a^2=d$ and define
$$
 C_d(K)=\{(c,s)\in K^2:c^2-ds^2=1\}.
$$
Use the bijection from $\mathbb P^1(K)$
$$
 [u:v]\longmapsto
 \left(\frac{u^2+d v^2}{u^2-d v^2},\frac{2uv}{u^2-d v^2}\right).
$$
Indeed $[c+1:s]$ gives the inverse away from $(-1,0)$, which comes from $[0:1]$. The same formulas hold over $\mathbb Q$.

For a fixed symmetric matrix $B$ and column $h$ consider completions $B'$ by diagonal change with no deletions, of rank $b_K(B)$, with $B'y=h$. Call $h^\top y$ a response. It does not depend on the choice of solution by symmetry. Our first goal is a fixed rational $B,h$ for which the responses include
$$
 A_0+A_1 c+A_2 s,\qquad (c,s)\in C_d(K),
 \tag{1}
$$
apart from finitely many parameter points. The $A_i$ are rational and $(A_1,A_2)\ne(0,0)$.

Take the six-row matrix $B=Q(d)$ constructed in [the field calculation](CubicFields.md), of cost four over $K$. Use its notation $H$ for the invertible diagonal and $M_\pm=B\pm a H$ for the two rank-three completions. In that construction also require every two-row minor of $V=B_{[4],\{5,6\}}$ to be nonzero. This extra open condition is possible. After diagonal scaling over an algebraic closure, the corresponding cross entries are a common nonzero scalar times those of a projection onto a three-plane. For any specified two rows $i,j\le4$, project onto the span of $e_i+e_5,e_j+e_6$ and a third unused coordinate vector. This makes that minor nonzero. All the open conditions can be met simultaneously. In the reflection argument there one can choose determinant $+1$ by changing the sign of a basis vector in the initial eigenspace without changing the projection. Products of exactly twelve reflections then suffice by inserting equal pairs. Hence the conditions are nonzero rational functions on the same affine parameter space and one may choose rational parameters as there.

Write $V=(p,q)$, $b=B_{56}$, $W=\ker V^\top\subset K^4$. The leading four rows and columns of $M_\pm$ have kernel lines $k_\pm$ in $W$ after extension to $K(a)$, since the leading triple already has rank three in the entire matrix. Each line has no zero coordinate by independence of every principal triple. They are different since the two four-row blocks differ by an invertible diagonal. Choose conjugate generators and write them as $r\pm a t$, with $r,t\in\mathbb Q^4$. Since the two lines are distinct, $r,t$ form a basis of $W$. Parameterize the lines in $W$ by $k=u t+v r$, so $k_\pm$ occur at $u=\pm a v$.

For generic $k$ set the diagonal of the leading four-row block $P$ by $Pk=0$. Each diagonal entry is a linear form divided by $k_i$. Denote the first principal triple by $P_0$ and restrictions to its coordinates by primes. Define the homogeneous cubics
$$
 D=k_1 k_2 k_3\det P_0,\qquad
 N=k_1 k_2 k_3
 (p')^\top\operatorname{adj}(P_0)q'.
$$
Clearing these three denominators suffices by multilinearity of determinants. Both cubics vanish at the point with $k_4=0$. The other coordinates are then nonzero by the two-row minors of $V$, $P_0 k'=0$, and $p',q'$ annihilate $k'$. The adjugate is zero or supported on that kernel line. Divide by $k_4$ to obtain quadratics $D_2,N_2$.

At the two conjugate points $D_2\ne0$ and $N_2=bD_2$, by rank three of $M_\pm$. But $b D_2-N_2$ cannot be identically zero. Otherwise a generic rational $k$ gives a rank-three completion, since $p,q$ belong to the image of $P$ and their Schur pairing equals $b$. This contradicts $b_K(B)=4$. Consequently
$$
 bD_2-N_2=\lambda(u^2-dv^2),\qquad \lambda\in\mathbb Q^\times.
$$
For generic $k$, fill the last two diagonals so that the Schur residual on the two terminal coordinates after eliminating the nonsingular part of $P$ is
$$
 (b-N_2/D_2)\mathbf1\mathbf1^\top .
$$
This is possible because the off-diagonal is already as prescribed and both couplings are in the image. It gives rank four. For $h=(0,0,0,0,1,1)^\top$ the response is the reciprocal
$$
 \frac{D_2}{\lambda(u^2-dv^2)}.
$$
Indeed the column system reduces on the terminal pair to the rank-one residual applied to the last two unknowns giving $\mathbf1$. Their sum is the stated value. Expanding the quadratic numerator in the basis $u^2-dv^2,u^2+dv^2,2uv$ gives (1). The value is nonconstant because $D_2$ is nonzero at the two roots of the denominator.


## 2. Prescribing polynomial values on missing pairs

We now describe how private copies of $B$ can supply the desired values at a single missing off-diagonal pair in a larger table. Give the two endpoint columns of a private copy the values $h$ and $\rho h$ for a rational scalar $\rho$, with no other connections. At any of the preceding completions the Schur correction subtracted from this pair is $\rho$ times its response. The two diagonal entries are free. Thus a rational constant plus any rational linear combination of responses is available, using independent copies. All copies cost four each. A different private collection is used for every missing pair.

The points of $C_d(K)$ form a group under multiplication of $c+as$ in $K(a)$, with inverse $(c,-s)$. For $P=(c,s)$ and $T=(f,g)\in C_d(\mathbb Q)$ the linear part in (1) at $TP$ has coefficients
$$
 (A_1 f+A_2 g,\ A_2 f+d A_1 g).
$$
The map from $(f,g)$ to these coefficients is nonsingular since $dA_1^2-A_2^2\ne0$. For any finite set of points $P$, one can choose two rational rotations $T_1,T_2$ such that the coefficients are independent and neither $T_iP$ is exceptional for any point in the set. Only finitely many rational rotations are forbidden, since the conic has infinitely many rational points and each line through the origin meets it in at most two points.

It follows that **either coordinate** of any group point can be supplied with a fixed number of copies, with no exceptional inputs. First choose a rotation pair valid at the identity $O$. By solving its two rational linear equations we can realize the desired coordinate minus its value at $O$, away from a finite exceptional set. Choose a second rotation pair valid at every point of that set and also at $O$. Include both pairs of copies. Evaluate one pair at the target point and the other at $O$, using whichever pair is valid for the target. Add back the fixed value at $O$. This handles even exceptional points that are defined over $K$ but nonrational over $\mathbb Q$.

Every polynomial with rational coefficients in the coordinates of finitely many points of $C_d(K)$ can now be supplied at a missing pair. In fact if $P=(c,s)$ and $P'=(c',s')$, the first coordinates of $PP'$ and $P(P')^{-1}$ are $cc'\pm dss'$, and their second coordinates are $sc'\pm cs'$. Thus products of two coordinate functions are rational linear combinations of group coordinates, and induction handles all monomials, including repetitions. A constant number of copies with fixed rational couplings suffices for polynomials from any fixed finite list up to renaming inputs. These assertions concern existence for desired values. The reduction will never assume that arbitrary low-cost completions return only the desired values.


## 3. Bounded descriptions of rational-point questions

We reduce $\operatorname{H10}(K)$ to testing polynomial equations on points of $C_d(K)$, with a fixed finite list of equation types up to renaming. We spell out how open affine conditions enter this projective description.

First write the input by a polynomial-size arithmetic circuit with equations for individual gates. Coefficients can be built with rational integer arithmetic from $1$ and a primitive element of the fixed field. Use successive doubling for binary integers, repeated squaring for powers, equations clearing rational denominators, and the fixed basis expansion for elements of $K$. Subtraction can be written as addition with switched roles, and $0$ specified by $x+x=x$. The primitive element is constrained by its fixed irreducible polynomial over $\mathbb Q$. Every root of that polynomial in $K$ gives an automorphism of $K$ sending the original primitive element there, since the degrees are equal. Thus allowing any such root is sound. These operations take polynomial time for the usual sparse polynomial encoding with binary exponents.

For each affine gate variable use a point of $\mathbb P^1(K)$, homogenizing the gate equations separately in every projective pair. To ensure that the points are in the affine chart, use the fixed family supplied by [Poonen, Theorem 1.3](https://arxiv.org/pdf/0712.1782#page=2) for $\mathbb A^1\subset\mathbb P^1$ over $K$. There is a projective variety $Y$ with a morphism to $\mathbb P^1$ whose image on $K$-points is precisely $\mathbb A^1(K)$. Take a projective embedding of $Y$ and use fixed bihomogeneous equations for the graph in $\mathbb P^N\times\mathbb P^1$. For each gate variable require membership in this graph with a fresh witness in $\mathbb P^N$. The constants defining the graph may lie in $K$. Express them using the same primitive element as above, homogenizing after clearing denominators. The primitive element itself needs no such graph condition, since the homogenized irreducible polynomial has no point at infinity. If an automorphism changes all the graph coefficients, its inverse takes the entire system back to the intended graph. The graph and all these replacements have fixed size per gate.

Here is a direct reduction of each auxiliary $\mathbb P^N$ to a product of projective lines. For each distinct pair $i,j$ use $[a_{ij}:b_{ij}]$ for the ratio $X_i:X_j$, setting the reversed pair to $[b_{ij}:a_{ij}]$. Impose
$$
 a_{ij}a_{jk}b_{ik}=b_{ij}b_{jk}a_{ik}
$$
for distinct $i,j,k$. For every chart $j$ impose each required equation with $X_j=1,\ X_i=a_{ij}/b_{ij}$, clearing denominators by the homogeneous degree $D$ in $X$ on each $b_{ij}$. For equations involving more than one projected factor take all chart combinations. This gives multihomogeneous polynomial equations on projective lines. There is always a chart where every denominator is nonzero. Indeed declare $i$ at most $j$ when $b_{ij}\ne0$, adding reflexivity. The relation is total by projective nonvanishing and transitive by the displayed equation. A maximal element works. Hence a solution determines genuine projective points satisfying all the original equations.

Conversely take actual points $X$. Use the actual ratios on all defined pairs and set $[1:1]$ on pairs with two zeros. These obey the triple relations. For a chart $j$ with $X_j\ne0$ the cleared equations hold directly. For a zero coordinate chart, perturb every zero coordinate to a common indeterminate $\epsilon$ and keep the others unchanged. On a pair of perturbed zeros use $[1:1]$. In a chart with $X_j=0$ at least one other coordinate is originally nonzero. Its denominator contributes $\epsilon^D$, cancelling the factor $\epsilon^{-D}$ from setting the chart coordinate to one. Further factors have no poles. Thus each cleared equation is the original homogeneous equation on the perturbed tuple times a regular factor. At $\epsilon=0$ it vanishes. The argument works independently in every factor.

Finally for each multihomogeneous equation $F=0$ on pairs $[u_i:v_i]$ with degrees $D_i$, take
$$
 F^2\bigg/\prod_i (u_i^2-dv_i^2)^{D_i}=0 .
$$
Group the powers into pairs in each monomial. The three quadratic monomials divided by $u_i^2-dv_i^2$ become $(c_i+1)/2,s_i/2,(c_i-1)/(2d)$ in the order $u_i^2,u_i v_i,v_i^2$. This is a polynomial equation in the conic coordinates, and the parametrization is bijective. Include the equations $c_i^2-ds_i^2=1$. All equation patterns are fixed because the projective family, the arithmetic gates, and the field were fixed. No exponential expansion of an input polynomial is used.


## 4. Encoding the equations by rank four

We use a partial symmetric table with prescribed off-diagonal entries and a fixed finite rational alphabet. First build each fixed polynomial test of Section 3 by auxiliary scalar variables and equations $x+y=z$, $xy=z$, $x=q$ for rational constants $q$. The values of all intermediate variables can be taken to be polynomials from a fixed list in the original group coordinates. In particular there is no intermediate division by a variable.

Three lists of four anchor indices have the identity matrix prescribed between any two distinct lists. A completion of rank at most four has rank four and gives a Gram representation for a nondegenerate symmetric bilinear form on $K^4$, by taking the quotient by the radical. The first list gives a basis, the second and third must both be its dual, and their mutual matrix is the identity. Thus the basis is orthonormal and every coordinate of a new vector can be prescribed by an entry against an anchor. This argument requires no positivity over $K$.

Use a vector $(x,x,x,-1)$ for each scalar variable. Require equality of its first three coordinates by orthogonality to fixed vectors $e_1-e_2,e_2-e_3$. Introduce three vectors with first three coordinates those of $e_j$ for $1\le j\le3$ and orthogonal to the scalar vector. They must be $e_j+x e_4$. In a fresh vector with fourth coordinate $-1$, orthogonality to this last vector sets its $j$-th coordinate equal to $x$. Make fresh occurrences at every test, avoiding conflicts on any pair.

* For $x=q$ set a copied occurrence to $q$.
* For $x+y=z$ prescribe the pairing of $(x,y,z,-1)$ and $(1,1,-1,0)$ to be zero.
* For $xy=z$ prescribe the pairing of $(x,z,0,-1)$ and $(y,-1,0,-1)$ to be one.

Thus any rank-at-most-four completion gives a solution of the equations. Conversely every solution supplies a Gram completion with a special property. Every missing entry is a polynomial from a fixed finite list, up to variable names, in coordinates of points of $C_d(K)$. Indeed every vector coordinate is already such a polynomial and the ambient dimension is fixed.

## 5. Elimination and recovery

Replicate every index of the partial table five times, carrying over prescriptions on all pairs coming from distinct prescribed indices, and leaving pairs within each group unspecified. These copies are the terminals. Use the identical vectors on all copies in an affirmative Gram representation. For each missing pair of distinct terminals use Section 2 to supply the polynomial for that pairing, including when it is a repeated vector's self-pairing. Put the fixed constant term of the supply construction in that pair, install the private blocks with the appropriate couplings, and set all other connections to those blocks to zero. The resulting matrix $Q$ has all off-diagonal entries prescribed. Let $M$ count the private six-row blocks.

For an affirmative instance, complete all private blocks at rank four with no deletions so that elimination produces the required off-diagonal Gram entries. The endpoint columns are in the images so the elimination is by congruence. The terminal diagonals are free and can be chosen to give the required Gram diagonals after elimination. Thus the ordinary diagonal completion rank is at most $4M+4$.

Conversely suppose $b_K(Q)\le4M+4$. Write the retained, diagonally completed matrix as
$$
 \begin{pmatrix}A&H\\H^\top&C\end{pmatrix}
$$
with $A$ the direct sum of the retained private blocks. Their total deletion cost plus $\operatorname{rank}A$ is at least $4M$, so at most four terminals have been deleted. Take a symmetric generalized inverse $G$ blockwise by splitting each form as its nonsingular part and zero, inverting on the former. Subtract $GH$ times the private columns from the terminal columns and use the transposed row operations. The terminal block becomes $C'=C-H^\top G H$, and the remaining coupling $(I-AG)H$ has no component on the nonsingular part in the splitting bases. Consequently $\operatorname{rank} C'\le4$, since the nonsingular part of rank $\operatorname{rank}A$ splits off. Each correction is supported only on the two terminals of a missing pair. Thus every prescribed pair survives unchanged even if some columns are outside the images. Select a surviving terminal per original index. The resulting rank-at-most-four completion gives an actual solution by Section 4.

All matrix entries belong to a fixed finite rational alphabet. After clearing a common denominator, the [private triangle reduction](CubicGap.md) replaces the entries by a simple graph with $g$ triples added. Symmetric elimination there is valid over $K$. It increases $b_K$ by exactly $g$ and lifts affirmative completions without deletions. Thus the threshold $4M+4+g$ works simultaneously for the ordinary and deletion versions, with polynomial size. The [field formula](CubicFields.md) adds the graph order plus two to this threshold for either split tensor problem.

## 6. Reverse reductions

To test the ordinary matrix problem, impose a rank factorization with inner dimension the threshold and unknown diagonals. For the deletion version choose row parameters $(\alpha_i,\beta_i)\ne(0,0)$ and impose the same rank factorization on
$$
 \operatorname{diag}(\alpha) A+\operatorname{diag}(\beta).
$$
The nonzero conditions are expressed by $\alpha_i u_i+\beta_i v_i=1$. A row with $\alpha_i=0$ clears its own column at cost one, and rescaling every other row leaves exactly the retained principal diagonal completion problem. Thresholds outside the natural range are trivial. The field formula applies in both directions to the tensor problems.

These systems reduce in polynomial time to a single polynomial over $K$, even in sparse encoding. First split all arithmetic into equations $F_i=0$ with a constant number of monomials each. Fix a normalized discrete valuation of the number field at a finite prime, and an element $\pi\in K$ of valuation one. For $n$ equations use
$$
 \sum_{i=1}^n \pi^i F_i^{n+1}=0.
$$
Nonzero terms have distinct valuations modulo $n+1$, hence cannot sum to zero. Expanding each power takes polynomial size since its base has boundedly many monomials. Coefficient bit lengths stay polynomial by fixed-degree field arithmetic and multinomial bounds. This proves the claimed equivalences.




## 7. Consequences for undecidability

Whenever $\mathbb Z$ is Diophantine in $K$, all three problems are recursively enumerable complete under computable many-one reductions. Indeed the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www.mathnet.ru/eng/im1910) gives Diophantine representations over the integers of every recursively enumerable set. Impose the fixed Diophantine definition of the integers on all variables and apply the reduction above. Enumeration of field witnesses for Section 6 gives the reverse inclusion. The same completeness follows under polynomial-time many-one reductions for sets of natural numbers in binary, since each set uses a fixed Diophantine representation with only the target number as input parameter.

For $K=\mathbb Q$ this applies using [Bhargava and Burungale, Theorem A](https://arxiv.org/pdf/2611.16130#page=1). For totally real $K$ the input is also supplied by [Jaswal and Ryan, Theorem C](https://hexagonmath.org/pdf/2612.01489v2#page=3). For a general number field, [Jaswal and Ryan, Theorem A](https://hexagonmath.org/pdf/2612.01489v2#page=2) gives the corresponding implication using their cited number-field abc estimate (1.2). These are recent preprint inputs. The last application depends on that estimate, whereas the rational and totally real applications just cited do not require it. We do not give independent proofs of the external arithmetic inputs.

In particular under the rational input there can be no computable bound, as a function of graph order, on the numerator and denominator bit lengths needed for one optimal rational diagonal completion on every graph. Such a bound would give a finite search. The same holds for optimal rational completions allowing deletions.

## 8. A uniform margin at every completion of the number field

The reduction still works with the promise that over **every** completion $K_v$ the answer is affirmative even at $(1-\delta)$ times the requested threshold, with a constant $\delta>0$ depending only on $K$. For the tensor statement we may use the local Euclidean topology at infinite places and the usual valuation topology elsewhere, or use split formal degenerations over $K_v$.

Select odd rational primes $p\equiv1\bmod 8$ and $q\equiv1\bmod 8p$, both unramified in $K$. Such primes exist by Dirichlet's theorem. The three elements $p,q,pq$ are nonsquares in $K$, by their valuations at primes over $p,q$. At every completion of $\mathbb Q$ at least one is a square. Both are positive and are squares at $2$. At $p$ use $q\equiv1\bmod p$ and at $q$ use quadratic reciprocity. At every other odd prime both are units and the product of two nonsquare units is a square. This property persists over every $K_v$.

Take the direct sum of the three matrices from Section 1 for these square classes. Each admits an ordinary rational completion of rank four by a generic rational parameter in Section 1. Each has deletion cost four over $K$. At every completion at least one matrix has an ordinary completion of rank three, using $M_+$ or $M_-$. Convert the fixed sum to a graph by the triangle construction. Denote its order by $l$ and its common global ordinary and deletion cost by $c$. Both local costs are at most $c-1$ at every place.

For an output graph of order $N\ge1$ and matrix threshold $r$, first ensure $0\le r\le N$ by discarding trivial input cases or using the explicit thresholds in Section 5. Adjoin $2N$ disjoint copies of the fixed graph and increase the threshold by $2Nc$. Both matrix costs are additive on disjoint unions. At every completion the cost is at most
$$
 N+2N(c-1)\le r+2Nc-N .
$$
For tensors use the whole union with a single shared $z,w$, adding $N+2Nl+2$ to the matrix threshold as in [the field calculation](CubicFields.md). Local upper bounds follow by the same rational-function construction there, valid over all completions of a number field. The saving is at least $N$ while either threshold is at most $(4+2c+2l)N$. One may take $\delta=1/(4+2c+2l)$. The global decision remains unchanged. This is a margin between the local upper bounds and the global test threshold. It does not require a multiplicative gap between the two global decision cases.


## 9. One varying entry in fixed dimension

Assume $\mathbb Z$ is Diophantine in $K$. The preceding argument also gives a **fixed rational symmetric pencil** with only a single varying off-diagonal pair for which either matrix decision at a fixed threshold is recursively enumerable complete on rational parameter values. The associated fixed-dimensional symmetric cubic has the same property for both split lengths. Here the inputs are weighted. The binary theorem above instead uses varying graph order.

Choose a recursively enumerable complete set $S$ of positive integers with binary inputs. Then $S_2=\{n^2:n\in S\}$ is recursively enumerable. Use a fixed Diophantine representation for $S_2$ and the definition of $\mathbb Z$ in $K$, taking a distinguished field variable $x$ and testing that $x^2$ belongs to $S_2$. This is a fixed system. We may take its coefficients rational, by the primitive-element construction in Section 3. Indeed any field automorphism fixes the input integers.

Keep the projective pair encoding $x$ as one of the pairs in Section 3. Let $(c,s)$ be its conic coordinates. In the partial rank-four table of Section 4 add **one** prescription of the first coordinate of its scalar vector $(c,c,c,-1)$ against the first anchor, equal to the input parameter
$$
 t=t_n=\frac{n^2+d}{n^2-d}.
$$
The prescribed pair is free before this step, since equality of the three scalar coordinates was imposed by orthogonality tests. The points at infinity are excluded by the projective graph. On this affine chart the formula $c=(x^2+d)/(x^2-d)$ is injective as a function of $x^2$. Thus $c=t_n$ forces $x^2=n^2$ and suffices to test $n\in S$. All missing entries in affirmative instances are still the fixed polynomials of Section 4, since $c$ remains a conic coordinate. The input parameter enters only in the prescribed pair.

In Section 5 replicate only the indices of the first two lists of anchors five times, and impose the new parameter on just one pair using one copy of the first anchor. All other prescribed entries are replicated as before. No copies of the parameter pair with the other first-anchor replicas are prescribed. Their required affirmative values are the polynomial $c$, so they are supplied just like other missing pairs. In the reverse direction at most four terminals can be deleted. In $C'$ at least one copy of each of the first two lists still gives the cross identity, so $\operatorname{rank} C'\ge4$. This uses the entire surplus of four over the private costs and implies **no terminal deletion**. In particular the distinguished pair survives. The anchor representation identifies all first-anchor copies, since each is dual to the same second list. Hence the recovery still works.

Without any binary conversion, this proves the claim for a rational symmetric matrix pencil $Q_0+t(e_i e_j^\top+e_j e_i^\top)$ of fixed size. Equivalently one may use $Q_0+t vv^\top$ with $v=e_i+e_j$ because diagonal changes are free in both matrix problems. In the cubic version the parameter direction may therefore be taken to be $3z(x_i+x_j)^2$, a tangent direction to the cubic Veronese cone. A fixed invertible rational change of variables puts it in the single monomial $3z x_1^2$. Invertible substitutions preserve both split lengths. Thus even one varying symmetric coefficient of a fixed rational cubic suffices.

The parameters $t_n$ have bit length $O(1+\log n)$ and tend to $1$. Consequently the same decision hardness holds in every fixed punctured neighborhood of $1$, after omitting finitely many inputs. The values in this statement are exact rational parameters, with no rounding promise.


## 10. A pure cube suffices, with a gap of exactly one

We strengthen Section 9 to a **fixed cubic plus one pure cube with varying scalar**. In this section $\mathbb Z$ is again assumed Diophantine in $K$. There exist a rational cubic $T$, an integer $R$, and a distinguished variable $u$ such that for every positive integer $n$, both split lengths of
$$
 T+n^2 u^3
$$
are exactly $R$ if $n\in S$ and exactly $R+1$ otherwise. Thus the entire question can be encoded in one diagonal entry of a symmetric tensor of fixed dimensions.

First, in Section 9 denote by $r$ the fixed matrix threshold and set $Q(t)=Q_0+t vv^\top$ of size $m$, $v=e_i+e_j$. For every $t$ both matrix costs are at least $r$. Indeed any putative smaller cost would delete fewer than four terminals, leaving a cross identity of rank four after the private eliminations. Also both costs vary by at most one as $t$ changes, by the rank-one difference on any retained principal block. Since $S$ is nonempty, both costs at $t_n$ are therefore $r+\mathbf1_{n\notin S}$.

We use an elementary identity for two extra indices. Couple each to the old block $Q$ by the same column $h$. Prescribe the off-diagonal between the two new indices to be $\rho\ne0$, leaving diagonal entries free. The resulting deletion cost is
$$
 1+b_K(Q-\rho^{-1}hh^\top). \tag{2}
$$
The two-row completion $\rho\mathbf1\mathbf1^\top$ gives the upper bound by elimination. For the lower bound fix the retained old indices and their diagonals, restricting $h$ accordingly. On the two new indices let $A$ be the retained diagonal completion and let $j$ count deletions there. Then $j+\operatorname{rank}A\ge1$. If the retained all-ones column belongs to $\operatorname{im} A$, its Schur correction is a scalar times $hh^\top$. At cost one it must be exactly $\rho^{-1}hh^\top$. Indeed the only full rank-one completion with that column in its image is $\rho\mathbf1\mathbf1^\top$, and a single retained zero row does not contain its all-ones column in the image. At higher cost the possible difference of rank at most one is paid for. If the column is outside the image and $h\ne0$, a radical direction and one old direction split off a nonsingular two-by-two pivot after the nonsingular part of $A$. The residual on $\ker h^\top$ is the original restriction there, since the pivot entry on the radical diagonal is zero. Restoring one row and column bounds the rank of the desired corrected old matrix by this residual rank plus two. If $h=0$ the assertion is immediate. This proves (2).

The [field formula](CubicFields.md) is unchanged if the initial Fermat terms are $a_i x_i^3$ with arbitrary $a_i\in K^\times$. In the lower bound normalize the leading columns by $a_i^{-1}$. The corresponding entries of $Qy$ in the bottom row are scaled by those same nonzero factors, preserving the alternating equations. In the upper bound use $a_i(x_i+(D_{ii}/a_i)z)^3$ for the diagonal shifts. Weighted symmetric terms were allowed throughout.

Write $\ell=v^\top x$ and use two extra variables $u,y$. Consider the symmetric tensor of
$$
 \sum_{i=1}^m x_i^3+n^2u^3+3u y^2
 +3z\left(x^\top Q(1)x+2u\ell+\tfrac12 u^2+\tfrac1{2d}y^2\right)+3z^2 w .
$$
With $a=u+y/n$, $b=u-y/n$ the first binary part becomes $(n^2/2)(a^3+b^3)$. In the quadratic factor each of the two new variables couples to $x$ by $h=v/2$. Indeed the last two quadratic terms become $((a+b)^2+(n^2/d)(a-b)^2)/8$. Their mutual matrix entry is $\rho=(1-n^2/d)/8$, which is nonzero. Thus
$$
 Q(1)-\rho^{-1}hh^\top=Q(1)+\frac{2d}{n^2-d}vv^\top=Q(t_n).
$$
Apply (2) and the weighted field formula. Both lengths are exactly $m+5+r+\mathbf1_{n\notin S}$.

There is also a variant with coefficients tending to zero. Replace $n^2u^3$ by $n^{-2}u^3$, $Q(1)$ by $Q(-1)$, and the last two terms in the quadratic factor by $-u^2/2-d y^2/2$. Now use $a=u+n y$, $b=u-n y$. Then $\rho=(-1+d/n^2)/8$ and the correction adds $2n^2/(n^2-d)$ times $vv^\top$, again giving $Q(t_n)$. This yields the same two lengths along the sequence $1/n^2$.

These fixed-dimensional results concern split formal degenerations in the specified arithmetic field. They do not give undecidability for geometric border rank over the complex numbers.


