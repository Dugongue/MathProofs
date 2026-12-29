# An exponential size bound for algebraic encodings of special-linear tensor orbits

This informal proof concerns a restricted model for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). There is no degree bound on the data or on the changes of basis. The obstruction occurs on concise cubes of minimum geometric border rank.

## Statement

Let $k$ be any field with more than two elements, $n\ge289$, $V=(k^n)^{\otimes3}$ and $G=\mathrm{SL}_n^3$. A system assigns to $X$ tensors $P_j(X)$ on fixed spaces $W_l$ and their duals. Each tensor may repeat spaces. Its size is the product of its slot dimensions, counting repetitions. Equivalence uses one arbitrary invertible map per space.

Suppose the data are regular on a $G$-stable open neighborhood of zero. On this domain the changes of basis $h_l(g,X)$ are regular invertible matrices satisfying
$$
 h_l(gg',X)=h_l(g,g'X)h_l(g',X),\qquad P(gX)=h(g,X)P(X).
$$
These are algebraic identities, valid after scalar extension. This includes ordinary equivariant polynomial maps with $h_l$ independent of $X$. Assume each output tensor has size strictly below
$$
 \binom{n}{b},\qquad b=\left\lfloor\frac{n-1}{48}\right\rfloor .
$$

**Theorem.** There is a single concise cube $T$ over $k$ such that, for every $s\in k^\times$ other than one, scaling a designated coordinate of the first leg by $s$ gives a cube $T_s$ with the following properties.

* Both cubes have geometric border rank $n$ and are ordinarily equivalent.
* They are in distinct special-linear orbits even over the algebraic closure.
* Every such system is defined on both and gives ordinarily equivalent outputs over $k$.

The same conclusion holds for data and lifts regular on the whole concise locus with the identities there. Failure of conciseness in any one mode is a determinantal locus of codimension $n^2-n+1$. Entries of the data, lifts and inverse lifts extend uniquely across these loci by normality of affine space and of its product with the smooth group $G$. The identities extend by density.

One may fix the first comparison argument to $T$ and let both sides of a query depend on the second argument by such systems, with separate lifts. The answer agrees for second arguments $T$ and $T_s$, by transitivity of equivalence. This persists for adaptive choices depending only on the fixed first argument and previous answers. Branching directly on the second input or using identities only on finite rational points is outside the theorem.

## An algebra with trivial automorphism determinant

For $u=4,8$ take the commutative algebra
$$
 A_u=k[x,y]/\big((x,y)^{u+2},\,x^u-y^{u+1},\,x^{u-1}y,\,x^{u-2}y^2-y^{u+1}\big).
$$
A basis consists of all monomials of degree less than $u$, followed in degrees $u,u+1$ by those of $x$-exponent at most $u-3$. Indeed modulo the truncation the relations and their linear multiples span the ideal. The multiples kill precisely the degree $u+1$ monomials of $x$-exponent at least $u-2$. The remaining three relations eliminate three distinct degree $u$ monomials. The dimensions are 14 and 48. Powers of the radical $(x,y)$ are spanned by basis monomials of at least the corresponding degree.

Write an automorphism as $X=ax+by+\cdots$, $Y=cx+dy+\cdots$, suppressing terms of degree at least two. The $y^u$ coefficient of $X^u=Y^{u+1}$ gives $b=0$, hence $ad\ne0$. In $X^{u-1}Y=0$ every possible degree $u+1$ correction has $x$-exponent at least $u-2$ and vanishes. Thus $a^{u-1}c=0$ and $c=0$. Comparing pure $y^{u+1}$ terms gives
$$
 a^u=d^{u+1}=a^{u-2}d^2 .
$$
Every degree $u+1$ correction in the last expression still has an $x$ factor. Hence $a^2=d^2$, and evenness of $u$ gives $d=1$. The graded action is diagonal and the total $x$-exponent is $\binom{u+1}{3}+(u-2)(u-3)$, even in both cases. The automorphism determinant is one, also after any field extension.

Write $n=14r+48t+\epsilon$ with $\epsilon\in\{0,1\}$ and $0\le t\le6$. First remove the parity, divide by two and solve modulo seven. The size assumption ensures $r\ge0$. Take $R$ to be the product of $r$ copies of $A_4$, $t$ copies of $A_8$ and, if needed, one copy of $k$. There are at least $b$ nonsimple factors. Automorphisms permute the primitive idempotents, and swaps of equal local factors have positive sign since their dimensions are even. Thus every automorphism of $R$ has determinant one.

## Multiplication and its orbit

Use the displayed bases and the tensor $T$ of multiplication of $R$, dualizing the two inputs. The unit makes it concise. A stabilizer has the form $(f^{-{\mathsf T}},g^{-{\mathsf T}},h)$ with $h(xy)=f(x)g(y)$. Write $a=f(1)$, $b'=g(1)$. Both are units since multiplication by each is an invertible linear map. Then
$$
 f=L_a\phi,\qquad g=R_{b'}\phi,\qquad h=L_a R_{b'}\phi
$$
where $\phi=L_a^{-1}R_{b'}^{-1}h$ is an algebra automorphism by substitution. The determinant product is $(\det\phi)^{-1}=1$. A single coordinate twist has product $s$, so no special-linear comparison exists, even geometrically.

For border rank work over the algebraic closure. Here is a smoothing argument for any finite algebra generated by two commuting elements. Let $X,Y$ be their multiplication matrices and $e$ the unit vector. Choose a cyclic matrix $C$ commuting with $X$ by using its Jordan blocks, retaining the nilpotent part of each and giving the blocks distinct eigenvalues. Then $Y_z=Y+zC$ commutes with $X$ and is cyclic for generic $z$. A cyclic vector for $C$ gives a Krylov determinant with nonzero leading coefficient. A monomial basis evaluated at $(X,Y_z)$ on $e$ remains a basis on an open set containing zero. Evaluation on $e$ therefore identifies the commutative operator algebra with the vector space there, since an operator killing $e$ kills its spanning orbit. The transported multiplication is regular there. Generically the commutant of $Y_z$ is the polynomial algebra in $Y_z$, so the resulting algebra is monogenic. A monic polynomial defining a monogenic algebra can be deformed to one with distinct roots in the same degree, with structure constants polynomial in the coefficients. This proves the upper bound by specialization from a product of fields. Direct sums give the bound $n$ for $T$. A flattening gives the reverse inequality.

## Linearizing the changes of basis on the support

Let $L$ be the coordinate subspace spanned by the support of $T$ and $D$ the split diagonal torus of $G$. There is a cocharacter of $D$ with strictly positive weights on $L$. In each local block give the basis positions their radical degrees $d_i$ and let $\mu$ be the average there. On the input slots use weights $\mu-d_i$ and on the output use $d_i-\mu$. Every nonzero structure coefficient in a nonsimple block has weight at least $\mu>0$ by the radical filtration. If the one-dimensional simple factor occurs, choose one nonsimple block of dimension $a_0$. In the first leg subtract a small positive rational number $\eta$ from each weight on that block and add $a_0\eta$ at the simple factor. This keeps the sum zero and makes every support weight positive. Clear all denominators.

Every geometric point of $L$ specializes to zero along the torus. A stable open neighborhood of zero contains all of $L$ since its complement is closed and stable. The restrictions to $D\times L$ are consequently Laurent polynomial in torus coordinates and polynomial in the input.

For each space put $\rho(t)=h(t,0)$ and take the Laurent constant coefficient
$$
 B(X)=[t^0]\rho(t)^{-1}h(t,X).
$$
Then $B(0)=I$ and $B(vX)h(v,X)=\rho(v)B(X)$ for $v\in D$, by changing $t$ to $tv$ in the constant coefficient. This uses no division by a group order. The zero set of $\det B$ is stable and misses zero, so is empty on $L$ even geometrically. The inverse is polynomial there. Changing frames by these $B$'s turns the data on $L$ into polynomial data equivariant under the fixed actions $\rho$ of $D$. Each $\rho$ extends to a representation of $G$ by evaluation at zero.

## The missing block

A torus weight on one leg is an integer $n$-tuple modulo common shifts. In each output space every triple of weights occurs together with all its independent coordinate permutations, by the normalizer of $D$. Permuting a representative cannot add a nonzero common shift since its sum stays fixed.

For a weight on one leg let $r$ count entries outside a most frequent value. If $r\ge b$, the permutation orbit has size at least $\binom nb$. Indeed the largest multiplicity is at most $n-b$, and the product of multiplicity factorials under that cap is maximized by $n-b,b$, by moving units toward larger parts. Otherwise subtract the unique majority value. The resulting representative is supported on $r<b$ coordinates and the orbit has size at least $\binom nr$.

Discard unused spaces. For a coordinate of any one output tensor in weight bases, sum these exception counts over all its slots and all three input legs. The sum is less than $b$. Otherwise the product of the orbit bounds already reaches $\binom nb$, by taking partial counts totaling $b$ and using $\binom nx\binom ny\ge\binom n{x+y}$ for $x+y\le n$. Independent permutations across the three legs justify multiplying the three bounds within each space. Dual slots negate the normalized weights.

Every monomial with nonzero coefficient in this output coordinate has three vectors of nonnegative slice counts. Equivariance makes each equal to the sum of the corresponding signed normalized weights plus a constant vector. At least one nonsimple block misses all exceptions. On that block the three count vectors are constant. These constants coincide because each variable supported there contributes once in each leg and there are no cross-block variables. If the common value were positive, the monomial restricted to that block would have weight zero under its original blockwise degree weights, yet each variable has strictly positive weight. Thus all three constants vanish.

Consequently the normalized weights give equality of actual integer weights, including the central directions. To implement a coordinate scaling by $s$ on the first input leg, multiply each output weight space by $s$ raised to its normalized entry at that position. These are invertible maps over $k$ because $D$ is split. They transport every transformed output simultaneously. Undoing the frames proves the theorem.

For earlier work on composable lifts and degree restrictions see [Linear degree is necessary for composable lifts](../TensorPowersLocalRootsAndDeterminantConstraints/third-linear.md). The obstruction leaves arbitrary polynomial-time preprocessing of coordinates open.
