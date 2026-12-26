# Sharp equivariant recovery over every field without root extraction

**Theorem.** Suppose a symmetric bilinear observation on a direct sum of site spaces differs from a symmetric rank-at-most-$r$ ideal, $r\ge1$, by arbitrary diagonal errors, at most $p$ wholly corrupted sites, and off-diagonal errors on a $d$-degenerate graph of the remaining sites. For output rank at most $r+k$, $k\ge0$, the optimal worst-case principal loss under site permutations and independent changes of basis is
$$
 \Theta\left(r(d+1)+p+\frac{rp+r^2d}{k+1}\right).
$$
The deterministic upper bound uses $f(r,p,d)N^{O(1)}$ field operations, equality tests and ordinary discrete bit operations on the explicit input. This holds over **any field**, including imperfect fields. There is no field cardinality or local dimension parameter, no root oracle and no bit-growth assertion for general infinite fields. A single output works for all explanations with their own exceptional sets. The lower bound holds for scalars over each field.

[Intrinsic compression](../IntrinsicDimensionCompression/README.md) and [polynomial voting](../SharpDegenerateTradeoff/README.md) prove the perfect-field version. The latter method produces algebraically specified votes. In positive characteristic an individually specified value could require an inseparable root. We show that on the long rectangle entire rows of votes can instead be recovered by ordinary linear algebra, at the cost of only $O(rd)$ omissions per trial. On the bounded square a different argument descends by formal bilinearity. The lower bound is the [star-grid theorem](../DegeneracySymmetryGap/README.md).

## 1. Setup and prior ingredients

For $d=0$ use [the diagonal theorem](../DiagonalRankFrontier/README.md). Assume $d\ge1$ and put $z=p+r(d+1)$. By Section 2 of intrinsic compression it suffices to work with site dimensions at most $2r$, with a possible factor ten increase in degeneracy and $O(z)$ additional loss. Use $d$ for the bound in this reduced instance. That reduction already works over arbitrary fields.

We recall precisely the parts of Sections 1–3 of polynomial voting used here, over the algebraic closure $K$ of the input field $F$.

- The sites split intrinsically into $C,H$, with $|C|$ parameter-bounded. On the principal square of $H$ we have a symmetric equivariant $F$-valued estimate $P$ agreeing with each ideal off $O(z)$ sites. This follows from continuous-weight recovery and fractional sparsity testing, with no algebraic extension needed.
- The long rectangle $C\times H$ has a parameter-bounded intrinsic exceptional column set $J$. Put $W=H\setminus J$. The choices for the rectangle $C\times W$ are a subset $E\subseteq C$ omitting at most $p+2dr$ sites, and an integer $0\le s\le r$. For each choice take the space of matrices $V$ over $K$ on the scalar rows of $E$, with $s$ columns, which retain full column rank after any at most $2d$ site deletions and against which every observed column block on $W$ fits on all but $d$ row sites. The unique fits define a predicted rectangle $Q(V)$ on $E\times W$ of rank at most $s$. The observation is denoted by $A$.

- At least one choice is feasible. Each choice has a bounded formula for its parameter set, despite the length of $W$. In brief, the fit conditions are products of augmented minor equations over possible error locations since the restricted bases always have full rank. One retains a basis of these equations in the bounded-dimensional space of coefficient polynomials. In obtaining $J$, infeasibility is witnessed by the columns supplying a basis, giving bounded branching to list all minimal column deletions within budget $p+d|C|$. Their union is $J$. All these tests are truth tests over $K$ using only $F$-arithmetic, as detailed in the polynomial voting proof.

For each feasible choice separately use the dimension vote of Section 1 there, with zero fallback. Write $B$ for this conceptual vote on $E\times W$. We never compute it as a matrix over an extension. For any proposed block $Y$ over $F$ we can test $B_{ij}=Y$: test qualification by dimensions of polynomial evaluation spans, or, for zero, also allow the absence of any qualifying value over $K$. Both are bounded first-order formulas over $K$ and hence decidable by the univariate elimination procedure there. In particular there is no need to extract the root of a polynomial having exactly one distinct root.

## 2. A common row set for the vote and a prediction

Fix a feasible choice and any $V_0$ in its parameter set. Write $Q_0=Q(V_0)$. For every $V$, the difference $Q(V)-Q_0$ has rank at most $2r$ and each column block is nonzero on at most $2d$ row sites. It is therefore supported on at most $4rd$ row sites in total: choose a basis of scalar columns and take the union of their row supports.

Consequently $B$ agrees with $Q_0$ on all but at most $32rd$ **whole rows of sites**, simultaneously on every column of $W$. Indeed choose any evaluation basis at the degree of the vote and charge the $4rd$ exceptions per basis point to row sites alone. At most $32rd$ sites are charged at a fraction at least $1/8$ of the basis. At every other site each block value of $Q_0$ qualifies because over three quarters of the evaluation basis gives that value. This argument does not require $Q_0$ to have coefficients in $F$.

## 3. An intrinsic test recovering rows over the ground field

Try every $R\subseteq E$. A column site $j\in W$ is called clean on $R$ if $A[R,j]=B[R,j]$, tested block by block as above. In the direct sum of the row coordinates on $R$ form the $F$-span $U_R$ of the scalar columns of all these clean blocks. Make the following tests.

1. Require dimension at most $r$ and injectivity of projection on $U_R$ after deleting any at most $2d$ row sites.
2. For every $j\in W$ find a block with columns in $U_R$ matching $A[R,j]$ off at most $d$ row sites. Try every allowed error set in the bounded row set and solve by linear algebra. Require success. The block is unique by the first test.
3. Require that each resulting block equals $B[R,j]$ by the truth tests of Section 1.

Take the union of all successful $R$. On their overlaps the solutions agree. Return the recovered rows on this union, and zero rows elsewhere in $C$. These operations are intrinsic: a column basis change preserves cleanliness and the span construction, row basis changes transport the subspace, and the recovered block is unique. No test ranges over subsets of the long column set.

To see the size guarantee, start with the rows in Section 2 where $B=Q_0$. Take a basis of scalar columns of $Q_0$ restricted there. Delete the errors against $A$ of the entire column sites supplying these basis columns, at most $rd$ row sites. The projected basis still spans and comes from clean columns. While the resulting column span over $K$ has a nonzero vector supported on at most $2d$ sites, remove such a support. This costs at most $2rd$ sites since each step drops dimension and projected clean columns continue to span. Call the result $R$.

Every clean observed column on $R$ is a column of $Q_0$ there and conversely clean observed columns span its column space. Thus $U_R$ extended to $K$ is exactly that space. The first test holds. For every other column, fitting with the error set of $Q_0$ gives a consistent system over $F$ because it has a solution over $K$. Its unique answer after extension is precisely the desired block of $Q_0$. Both remaining tests therefore hold as well. The successful union misses at most $35rd$ sites of $E$. This proves descent on all required rows, even if the conceptual vote has other entries outside $F$.

For each explanation, $Q_0$ agrees with its ideal rectangle outside $O(z)$ sites. Ignore corruptions. The difference has rank at most $2r$ and the union of the error supports has at most $2du$ edges on any $u$ sites by the column condition and degeneracy. The matching argument of Section 2 of polynomial voting gives a cover by at most $4r(8d+1)$ sites. Including the omissions from $C$ and the row losses just proved still costs only $O(z)$. Take a strict majority of the recovered rectangles over all feasible choices $(E,s)$, zero otherwise. If each trial is correct outside $u$ labels, at most $8u$ labels are exceptional in at least one eighth of the trials. Every pair of other labels has a correct majority. Thus the whole rectangle is recovered equivariantly over $F$ with $O(z)$ loss.

## 4. A bounded square by generic contractions

Put $D=C\cup J$, a parameter-bounded set. For each site $i$ take two independent formal vectors $x_i,y_i$ of distinct indeterminates in its local space. Form the scalar array
$$ T_{ij}=x_i^{\mathsf T} A_{ij} y_j $$
over the rational function field in all these variables. Use its symmetric dilation with zero diagonal quadrants and cross blocks $T,T^{\mathsf T}$. The ideal dilation has rank at most $2r$. Ignore the two copies of each corrupted site. A degeneracy order on the original graph, placing the two copies together, gives at most $d+1$ later erroneous neighbors per copy, counting the possible same-site cross error.

Apply [deterministic scalar recovery over arbitrary fields](../FieldIndependentRecovery/README.md) at bounds $2r,2p,d+1$. Keep the predicted cross quadrant. At each position use the coefficient matrix of the returned rational function if it is exactly a bilinear polynomial in $x_i,y_j$ alone. Use zero otherwise. This is tested by clearing the denominator and comparing polynomial coefficients, or solving the resulting linear system for the bilinear coefficients. Keep the two reflected answers if transposes of each other and zero both if inconsistent, applying the same symmetry test on the diagonal.

For every explanation, after $O(z)$ site deletions the returned scalar functions on the square are the exact ideal contractions, by projecting the exceptional copies to their labels. Bilinear extraction is faithful even in characteristic two since the two sets of variables are distinct. Thus this square prediction has the same order of loss.

For any fixed site order the procedure commutes with independent basis changes. Indeed such changes act by invertible linear substitutions within the $x_i$ and $y_i$ variables. The cited scalar algorithm uses only field operations, equality tests and discrete choices independent of field encodings, so the substitutions commute with its result. The space of bilinear polynomials at each position is preserved and the extracted coefficients transform by the correct local changes. Run over all orders of $D$ with the copies in a fixed convention and take the same strict block majorities. This restores site permutation equivariance with $O(z)$ loss. The number of variables, scalar operation count and therefore symbolic degrees in numerator and denominator are parameter-bounded. Naive polynomial arithmetic suffices. No specialization or finite-field sampling is required.

## 5. Assembly

Keep the square on $D$, the rectangle on $C\times W$ and its transpose, and the preliminary $P$ on $W\times W$ and between $J,W$. The union of the three loss sets has size at most $u=O(z)$ with a computable bound from the cited estimates. Hence some deletion of at most $u$ sites leaves rank at most $r$. Apply [rank-loss rounding](../RobustTensorWidth/README.md) to all inclusion-minimal such deletions. They can be listed by branching at nonsingular minors of order $r+1$ and checking minimality. Remove the labels appearing with frequency at least $(k+1)/(2(r+k+1))$ and zero all blocks touching them. This costs at most $2u(r+k+1)/(k+1)$ sites. A remaining nonsingular minor of order $r+k+1$ would lose in expectation fewer than $k+1$ of its scalar rows and columns under a random listed deletion, contrary to the required rank drop.

The resulting loss is $O(z+rz/(k+1))$, giving the claimed form since $d\ge1$. All bounded-set enumerations, polynomial formulas and variable counts depend only on $r,p,d$ after compression. Processing the long columns, rank tests and all other global steps use an absolute polynomial exponent. This proves the theorem. $\square$
