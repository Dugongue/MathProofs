# Integral restriction to binary tensors by rectangle avoidance

## 1. Results

Let $S$ be an integral trilinear form on free coordinate lattices $X,Y,Z$. For an integral $2\times2\times2$ tensor $T$ ask for six integral vectors satisfying
$$
                       S(x_i,y_j,z_k)=T_{ijk}.
                       \tag{1}
$$
Write $g$ for the geometric rank of $S$, the codimension over $\overline{\mathbb Q}$ of the zero locus of $S(x,y,-)$. This is symmetric in the three spaces. Indeed it equals the minimum, over nonempty rank strata of $S(x,-,-)$, of the stratum codimension in $X$ plus the matrix rank there, by taking fibers over $X$. The same argument at each vertex proves symmetry. The three support dimensions are the flattening ranks in characteristic zero.

**Theorem 1.** For every binary target $T$, integral restriction is decidable in either range

* $g\ge5$,
* $g=4$ and at least one support dimension is at least five.

For $g\ge5$ the criterion is existence modulo every positive integer. In this range, for concise targets, integral solutions are dense in the product of the solution sets over all $\mathbb Z_p$.

At $g=4$ under the stated support condition, the same approximation and local criterion apply for every concise binary target outside the $W$ orbit. For targets in that orbit there is a decision by two separate local tests, one on regular solutions and one with the second vectors confined to three canonically determined subspaces. The test must succeed everywhere on one branch. We do not assert that mixing the two tests prime by prime works.

Here concise means all three support dimensions are two. Orbits for the target in the statement are over $\mathbb Q$, and
$$
                         W=e_{112}+e_{121}+e_{211}.
$$
In particular the theorem treats the standard integral $W$ with no lower bound on individual nonzero slice ranks. The previous [general approximation argument, §§1–5](../IntegralSubrankAndTensorIsomorphism/Approximation.md) gives the threshold ten for that target. We retain its integral avoidance argument and replace its local movement step. Section 8 also gives the ordinary local criterion at rank four if one support has dimension at least seven. Theorem 4 in §9 extends decidability to every input whose order-four rectangle minors have polynomial gcd one for some ordering of the modes, including certain inputs at geometric rank three. No complexity bound is claimed.

## 2. Rectangles and integral completion

Write $\beta(x,y)=S(x,y,-)$ and place a support of dimension at least five last. Such a support exists in both ranges since $g$ is at most every support dimension. Call the first two lists free if the four vectors $\beta(x_i,y_j)$ are independent.

**Lemma 2.** In both ranges the nonfree locus has codimension at least two.

**Proof.** Fix a projective relation $\lambda$ on the four outputs. For rank one the condition is $\beta(x',y')=0$ on two surjective combinations in disjoint lists. It costs $g$ dimensions and the projective rank-one locus has dimension two.

For rank two we can change bases to write the relation as
$$
                      \beta(x_1,y_1)+\beta(x_2,y_2)=0.
$$
Stratify the first list by the rank $s$ of this linear map in the second list. The condition costs another $s$ in the second list. If $s\le3$, both individual ranks are at most $s$, costing at least $2(g-s)$ in the first list, so the total is at least five. If $s=4$ and $g>4$ the same bound suffices. If $g=s=4$, the rank-four condition still has positive codimension. Otherwise a generic pair of individual images, each generically of dimension at least four, would span only four dimensions. Fixing one generic first vector would put the images of a dense set of other vectors in its four-space and hence put the entire last support there. This is impossible. For $s\ge5$ the second list alone suffices. Allowing the three parameters of a projective invertible matrix leaves codimension at least two. $\square$

We recall how freeness is used. Fix a nonzero coefficient of one order-four minor. Outside a finite set $E$ containing its prime divisors and primes at most the total degree, a free rectangle exists modulo $p$ by the polynomial root bound. A unit minor allows arbitrary integral local completion on the last mode, in the sense of realizing any prescribed target. Include in $E$ all primes with prescribed approximation conditions and at least one prime.

Suppose at each prime of $E$ one has a local integral solution free over $\mathbb Q_p$, with any desired initial precisions. The first two lists then vary freely on a sufficiently small ball, solving for the last list by inversion on a fixed nonzero minor and keeping the other coordinates fixed. All required integral residues persist. By Lemma 2 the minors have no common polynomial factor. The [integral avoidance lemma, §4](../IntegralSubrankAndTensorIsomorphism/Approximation.md) supplies integral first lists in those balls with a unit minor at every prime outside $E$, possibly a different minor at each prime. Finally the linear equations on the last list, including any prescribed congruences, have a simultaneous integral solution by Smith normal form since they do at every prime.

For clarity, the avoidance lemma applies to any finite polynomial list with common zero locus of codimension at least two and with some nonzero evaluation modulo each prime outside $E$. Choose an integral direction where the top part of a nonconstant list member is nonzero. Enlarge $E$ for its prime divisors and small primes and choose good residues there. A translate of this line in the prescribed classes misses the geometric zero locus, since the closure of that locus plus the direction has positive codimension and the residue classes are Zariski dense. A univariate Bézout identity bounds the remaining common prime divisors by a fixed finite set. Choose the line parameter by CRT, keeping the prescribed residues and avoiding roots of the chosen polynomial at the remaining primes. Constant lists work directly.

## 3. Regular points

Call a solution over $\mathbb Q_p$ regular if the differential of the eight entries in (1) is onto in the six vectors. Every regular integral local solution for a concise target is arbitrarily close to one free over $\mathbb Q_p$.

For a concise binary tensor the determinant of a two-slice pencil is a nonzero quadratic. Otherwise two independent rank-one generators of the pencil share a row or column line, contradicting conciseness. Over the algebraic closure two distinct roots give two rank-one slices with independent factors on both sides, hence the diagonal cube. With a double root one may take slices $I,N$ with $N$ a nonzero nilpotent Jordan block, by normalizing an invertible slice and subtracting the repeated eigenvalue from the second. This is equivalent to $W$, as seen by normalizing its invertible slice. In the double-root case the operations already work over $\mathbb Q$ for rational input.

The tangent space supplied by the three binary changes of basis has dimension eight for the diagonal cube, since varying one index at a time reaches every entry. It has dimension seven at $W$. The supported entries vary independently, 111 is obtained by a shear, and the three sums of pairs among 122, 212 and 221 are independent in characteristic zero. The 222 entry is untouched. These dimensions persist under extension of scalars and changes of bases. Thus every solution in the distinct-root case is regular. At $W$ regularity is precisely nonvanishing of at least one of
$$
               S(x_2,y_2,-),\quad S(x_2,-,z_2),\quad S(-,y_2,z_2).
               \tag{2}
$$

Introduce three additional invertible binary changes near identity and require that **after** these changes the output equal $T$. At the given regular solution the equations have differential of rank eight. In the enlarged space of dimension $N$ the solution set thus contains a local analytic graph over an open ball in $N-8$ coordinates by the implicit function theorem over $\mathbb Q_p$. This applies also at $p=2$ since the pivot need only be invertible in the field.

For fixed vectors, the changes taking their output to $T$ form either the empty set or a translate of the stabilizer of $T$, of dimension at most $12-7=5$ by the tangent calculation. By Lemma 2 the nonfree part of this enlarged solution set has algebraic dimension at most
$$
                       (N-12)-2+5=N-9.
$$
It cannot contain any open subgraph, since projection would give a Zariski dense subset of an affine space of dimension $N-8$. Absorb the changes into the vectors. This preserves freeness and gives the required approximation.

## 4. What can prevent regular approximation?

Call a local solution trapped if it has a neighborhood in the local solution set containing no regular point. Integral coordinates form an open condition in the local field. We may change the target rationally to $W$ and work over the field. This is a homeomorphism of the relevant solution spaces, preserving differential ranks.

At a trapped solution all three contractions in (2) vanish. Define
$$
             V_X=\ker S(-,y_1,z_2)\cap\ker S(-,y_2,z_1).
$$
It has codimension at most two and contains $x_2$. For every $w\in V_X$ sufficiently close to $x_2$ replace $x_2$ by
$$
                     w/S(w,y_1,z_1).
$$
This preserves all entries. In particular 222 stays zero by (2). All these nearby solutions must still have all three contractions zero. By linearity on $V_X$ this proves
$$
 V_X=\{w:S(w,-,z_2)=0,\ S(w,y_2,-)=0\}.
 \tag{3}
$$
The reverse inclusion follows from the definition. The analogous formulas hold cyclically. In particular $S(x_2,-,-)$ has rank at most two by (3) for $V_Y$. Applying this to every nearby replacement shows that **every** $w\in V_X$ gives a matrix of rank at most two, since the minors vanish on an open subset. These polynomial identities also hold after algebraic closure.

The rank-stratum formula now gives $g\le4$. This proves that there are no trapped solutions at $g\ge5$. For concise targets in that range §§2–3 prove density and the local criterion. Solubility modulo every integer is equivalent to integral local solubility everywhere by compactness at each prime.

Suppose henceforth $g=4$. Each $V_X,V_Y,V_Z$ has codimension exactly two, and the generic slice on each has rank exactly two, or else the same formula would give $g\le3$. Make the indicated nearby replacement first in $X$, then in $Y$, then in $Z$, using the current subspaces each time. Each step can be taken inside the trapped neighborhood. Thus we can arrange that all three second vectors give rank-two matrices at once.

At such a point $V_X,V_Y$ are the left and right kernels of the slice at $z_2$, by (3) and dimensions. Vary $x_2$ again as above, keeping $z_2$ fixed. The new $V_Y$ must remain the same kernel. Formula (3) for $V_Y$ gives $S(w,V_Y,-)=0$ for all nearby $w\in V_X$ and hence for every such $w$ by linearity. Repeating at each pair gives
$$
          S(V_X,V_Y,Z)=S(V_X,Y,V_Z)=S(X,V_Y,V_Z)=0 .
          \tag{4}
$$
Each subspace has codimension two and contains a vector giving rank two. We call any triple satisfying these conditions an admissible triple.

## 5. Uniqueness and descent

There is at most one admissible triple over any algebraically closed extension. In the dual spaces write $A,B,C$ for the respective two-dimensional annihilators. By (4) all tensor terms have at least two indices in $A,B,C$ in adapted bases. If another triple has one equal annihilator, say $A'=A$, take a rank-two slice from the common $V_X$. Its two supports must be $B,C$ and also $B',C'$, proving equality.

Otherwise each corresponding intersection has dimension at most one. Use bases simultaneously adapted to the two subspaces in each factor by extending a basis of their intersection. Each surviving coefficient then has at least two indices in the first set of spaces and at least two in the second. Some index belongs to the corresponding intersection. This gives $g\le3$. Indeed restrict $x,y$ to annihilate the first two intersections at total cost at most two, and then $\beta(x,y)$ lies in the third intersection and can be made zero by at most one equation. This contradiction proves uniqueness.

The conditions are polynomial equations and inequations on finitely many affine Grassmannian charts with rational coefficients. One can decide existence over $\overline{\mathbb Q}$ by elimination, with the same answer over any algebraically closed extension. A unique triple is rational by Galois invariance in normalized charts, and can also be found by enumerating rational candidates once existence is known. Every trapped solution has its second vectors in that triple after normalization to $W$. Indeed the rank-two arrangements in §4 can be taken arbitrarily close to the original solution. They all give the same triple, and the subspaces are closed in the local topology.

## 6. The integral problem on the triple

Clear denominators in the three rational changes taking $T$ to $W$. This gives three nonsingular integral binary matrices taking $T$ to $kW$ for some positive integer $k$. In the new variables require each pair of vectors to lie in the image lattice of its binary matrix acting on the original pair. Membership is a congruence condition modulo some common positive integer $L$, for example the product of the absolute determinants. The same description holds locally. We now use $x_i,y_j,z_l$ for the new vectors. Scaling the target from $W$ to $kW$ amounts to scaling both vectors in a single pair, so the subspace conditions on the second vectors are unchanged.

Assume an admissible triple exists. Require the second vectors to belong to its subspaces and use the saturated integral lattices there. By (4) the equations left are
$$
     S(x_2,y_1,z_1)=S(x_1,y_2,z_1)=S(x_1,y_1,z_2)=k,
        \qquad S(x_1,y_1,z_1)=0.
        \tag{5}
$$
For the first equation take the list $F_X$ of bilinear polynomials $S(v,y_1,z_1)$ for a lattice basis $v$ in $V_X$. The list spans at least two dimensions, since the full first support has dimension at least four and passing to $V_X$ loses at most two. Its span contains a rank-two form by admissibility. That form is geometrically irreducible, since a factorization of a bilinear form requires rank one. Hence the list has no common divisor of positive degree. Likewise for $F_Y,F_Z$. Take all products of one member of each list as a single polynomial list. Its zero locus is the union of the three zero loci, of codimension at least two.

Suppose local integral solutions on the triple exist everywhere. Include in a finite set $E$ all primes dividing $kL$ and sufficiently many primes that the product list has some nonzero evaluation modulo every prime outside $E$, using a nonzero coefficient and the degree as in §2. At each prime of $E$ take the first vectors of a local solution to precision at least
$$
                    1+v_p(k)+v_p(L).
$$
Use integral avoidance to choose first vectors in these classes, making all three lists primitive outside $E$. At each exceptional prime the original second vectors still give the three values $k$ to the indicated precision. For each equation at least one new coefficient has valuation at most $v_p(k)$, since otherwise this approximation would be impossible. Adjust that coordinate of the second vector to get equality, keeping its residue modulo $L$. Outside $E$ a unit coefficient suffices.

The three independent linear equations for the second vectors therefore have integral solutions satisfying the required congruences by Smith normal form. The remaining value $m=S(x_1,y_1,z_1)$ is divisible by $kL$ by the chosen precisions. Replace $x_1$ by $x_1-(m/k)x_2$. This preserves the image lattices, kills $m$, and leaves all other entries unchanged by (4). This proves local sufficiency on the triple. The same proof matches any finite local precisions by increasing the congruence modulus for the vectors and the initial precisions accordingly.

## 7. Decision and the remaining formats

For a concise target, test for regular integral local solutions everywhere. Only the exceptional primes of §2 must be considered. Elsewhere a unit minor gives a regular solution by variation of the last pair. At each exceptional prime these are effective first-order tests over the valued field by [decidability of the $p$-adic fields](https://www.sciencedirect.com/science/article/abs/pii/S016800722200118X). If they pass, §§2–3 produce an integral solution. If the test fails at a prime, any global solution would be trapped there. Thus only the double-root case at $g=4$ with an admissible triple can remain. Any global solution then satisfies the rational subspace conditions of §5, since they hold at that prime. Test (5) with the lattice conditions locally. Outside the exceptional set in §6 one can choose first vectors making all three lists primitive, solve the three linear equations locally and use the shear since $kL$ is a unit. The finite remaining tests are again first-order. Section 6 proves sufficiency.

The zero target is immediate. For a nonzero nonconcise target choose integral unimodular bases reducing each support to its rational dimension by taking the saturated support lattice, a direct summand. The discarded output rows can always be filled by zero. Up to permutation the smaller target has format $1\times r\times r$ with $r=1$ or $2$, and last flattening rank $r$. Apply [the full-flattening case of the general approximation theorem](../IntegralSubrankAndTensorIsomorphism/Approximation.md) since $g\ge r+1$. This proves the decision and existence claims. Density for this reduction concerns the smaller format. $\square$

The proof leaves open unrestricted integral $W$, including the case of three support dimensions four at geometric rank four. In that format the rectangle determinant is a single polynomial and Lemma 2 cannot apply.

## 8. Further consequences and the limit of rectangle avoidance

**Corollary 3 (large supports at rank four).** If $g=4$ and a support has dimension at least seven, the ordinary local criterion and density hold for every concise binary target as well. In fact an admissible triple bounds each support dimension by six. On $V_X$ the slices annihilate $V_Y$ and $V_Z$, hence occupy at most the four-dimensional space of forms on $(Y/V_Y)\times(Z/V_Z)$. Only two further directions are available in $X$. Thus no trapped solution exists in this range.

**Sharpness for the method.** When both input supports have dimension at least four, codimension at least two of the nonfree locus is equivalent to $g\ge4$ and last support dimension at least five. We prove necessity and explain the role of the input dimensions. For last support less than four there are no free rectangles. At dimension four a single homogeneous determinant cuts out the bad locus. If either input support has dimension at most two, its projected pair being dependent already gives codimension at most one.

Remove input kernels, which just contribute free affine coordinates, and work over the algebraic closure. Suppose both input supports have dimension at least three but $g\le3$. A component of the zero fiber of codimension $g$ with one vector identically zero would require that space to have dimension three and $g=3$. In that special situation a zero vector cannot serve as a projective index in a generic independent frame. We therefore distinguish two statements. The following obstruction applies **when a component of codimension at most three meets the locus of two nonzero vectors**.

Choose such a component of codimension $c$. Mark a projective combination in each list and ask that the selected pair be on the component. In a chart these markings add two parameters and the incidence costs $c$, by using the combinations as the first vectors. Over a generic selected pair $x,y$ the vectors $A=\beta(x',y)$ and $B=\beta(x,y')$ for generic additional vectors are nonzero by support reduction. The selected mark is isolated in its fiber. Indeed near it the equations for other marks are
$$
                    tA+sB+ts\beta(x',y')=0.
$$
If $A,B$ are independent the linear terms suffice. Otherwise, if dependence is generic in $x',y'$, both partial images lie in one common line, and $\beta(x',y')$ is generically outside that line by the last support dimension. Then $ts=0$ forces both parameters zero. Thus the projection to rectangles has generic fiber dimension zero on this incidence component, and the bad locus has codimension at most $c-2\le1$.

Consequently for **both input supports at least four**, the conditions in Lemma 2 are necessary as well as sufficient. With a three-dimensional input the exception just identified is real, as in [the polynomial multiplication example in §7](../IntegralSubrankAndTensorIsomorphism/Approximation.md). This argument bounds only the range of the simultaneous avoidance proof.

## 9. The three-dimensional exception

**Theorem 4.** Suppose the order-four rectangle minors for some ordering of the modes have polynomial gcd one over $\mathbb Q$, with at least one nonzero minor. Then integral restriction to **every binary target** is decidable.

This condition is equivalent to codimension at least two of the nonfree locus by unique factorization and taking conjugates. It is checkable from the input. By §8 we need only consider a three-dimensional input support, say the first, and $g=3$. Indeed smaller $g$ would give a component meeting the two-nonzero locus. Work in integral bases after discarding contraction kernels, which are saturated direct summands. Thus
$$
                    \dim X=3,\qquad \dim Y\ge3,\qquad \dim Z\ge5 .
$$
The nonconcise case in §7 only needed $g\ge3$. The regular branch still works by §§2–3. We extend the trapped branch.

At a trapped point in the $W$ normalization, (3) still holds. The space $V_X$ has codimension exactly two, with generic slice rank two. Otherwise its generic slice rank $s\le2$ gives $\operatorname{codim} V_X+s\le3$, and the zero pairs over it have both vectors generically nonzero because $\dim Y>s$. This violates the incidence obstruction of §8. The same argument works for $V_Y$, using $\dim X>2$. Arrange both ranks two by nearby replacements as before. Now $V_Z$ has codimension two by (3). While varying $z_2$ in $V_Z$ as in §4, the rank-two slices at $x_2,y_2$ stay fixed. Hence $V_X,V_Y$ stay fixed as their respective kernels in those spaces. Every slice from $V_Z$ therefore factors through $(X/V_X)\times(Y/V_Y)$. Their space has dimension at least three by conciseness of the input after kernel removal. A subspace of two-by-two matrices of dimension at least three contains a rank-two matrix, since a singular subspace has a common image or kernel line. Thus the third replacement works too, and (4) follows.

For uniqueness repeat §5. If all three annihilators change, the terms with last coordinate outside $C+C'$ must have their first two coordinates in $A\cap A'$ and $B\cap B'$. Since $\dim Z\ge5$, first consider the case $\dim(C+C')=4$. Then $C\cap C'=0$, and every slice from $V_X$ lies in $B\otimes C$ but must also satisfy the second support constraint. We give a direct argument covering this case. Use the simultaneous bases from §5. When $C\cap C'=0$, every term with last coordinate in $C$ must have both first indices in $A',B'$ and every term with last coordinate in $C'$ must have both in $A,B$. For a vector in $V_X$, the resulting slice is therefore supported on $(B\cap B')\otimes C$, of first support dimension at most one, contradicting admissibility. When $\dim(C+C')\le3$, the terms outside that sum add at most one dimension to the last support, contradicting $\dim Z\ge5$. Thus the triple is unique and rational whenever it exists.

### Linear constraints from one-dimensional spaces

Use the integral normalization and congruence lattice of §6. Call a mode small here if its $V$ has dimension one. These modes are $X$ and possibly $Y$. Choose a primitive lattice generator at each such mode. The corresponding second vector must be $d$ times that generator for a signed divisor $d$ of $k$, by (5). Try the finitely many possibilities, **fixing the same integers at all primes**. With these choices the equations for small modes become
$$
                  A(y_1,z_1)=a,\qquad
                  B(x_1,z_1)=b\quad\text{if }Y\text{ is small},
$$
where $a,b$ are the corresponding quotients $k/d$. The forms on the two-dimensional quotient spaces are nonsingular by admissibility. Work in split integral bases for all three saturated subspaces. All coefficient lists $F$ from §6 depend only on the quotient coordinates of the first vectors, each of length two.

Choose a finite set $E$ containing 2, primes dividing $kL$, and all primes where any of the three spaces of two-by-two forms loses dimension or a chosen nonsingular member becomes singular. Such members exist integrally by clearing denominators. For a fixed divisor choice test local solubility of (5) with all lattice conditions at these primes. We prove this suffices.

Choose integral $z_1$ sufficiently close to the prescribed local first vectors with its two quotient coordinates primitive outside $E$, by integral avoidance. If $Y$ is not small, also require $F_Y(-,z_1)$ to have rank two over $\mathbb Q$ as a list of linear forms on the $X$ quotient. This holds generically since two independent matrices, one invertible, cannot have proportional values at every vector. The avoidance argument allows this extra open condition. In choosing the translate take its base point in the open set, then exclude the finitely many forbidden line parameters.

For this fixed $z_1$ choose integral $x_1,y_1$ subject to the displayed linear constraints, retaining sufficiently close prescribed approximations at $E$. This is possible by Smith normal form. At $E$ solve for one coordinate in each constrained vector using a nonzero coefficient, with arbitrarily small changes if $z_1$ was taken sufficiently close. Outside $E$ a unit coefficient exists by primitivity and invertibility. The integral solutions with the chosen precisions are a translate of a free lattice. Outside $E$ this parametrization reduces onto the full solution space modulo $p$, by the unit pivots and since the congruence moduli at $E$ are units there.

On this lattice we require $F_Z(x_1,y_1)$ and, when $Y$ is not small, $F_Y(x_1,z_1)$ primitive outside $E$. The latter list has common zero locus of codimension two over the rational field by the extra open condition and freedom of $x_1$. For the former, the space of forms has dimension at least three. For nonzero quotient vectors the vanishing of the list therefore permits at most one pair of projective directions. Indeed the annihilator in the space of two-by-two matrices has dimension at most one, and the outer product determines both directions. Each prescribed direction costs one dimension on a free plane or on an affine line cut out by a nonzero value of a linear functional, unless impossible. The constrained vectors cannot be zero on their quotients. A free vector being zero there costs two dimensions. Thus this list also has bad locus of codimension at least two.

Modulo each prime outside $E$ these lists can simultaneously be made nonzero. The constrained quotient vectors range over affine lines avoiding zero, each with $p$ distinct directions. For free $x_1$ the list $F_Y(-,z_1)$ has rank at least one by the chosen invertible member, excluding at most one direction. Avoid also the possible single forbidden direction for $x_1$ coming from $F_Z$. There are enough directions since $p>2$. Choose $y_1$ satisfying its equation. Integral avoidance on the lattice, using products of lists as in §6, now gives the required simultaneous primitivity.

At $E$ the initial approximations can be taken to the precisions of §6. Solve the remaining second-vector equations and perform the final shear exactly as there. The shear changes only a first vector, so all fixed second vectors retain their prescribed values. This proves sufficiency for the chosen divisor branch. Necessity for some branch follows from any global solution trapped at one prime by rational descent. This finishes the decision procedure. $\square$

### Example

Ordinary polynomial multiplication of two polynomials of degree at most two has format $3\times3\times5$ and geometric rank three, since a zero product requires a zero factor. Every nonzero input gives matrix rank three. The order-four rectangle minors have gcd one. Dependent pairs cost two dimensions. For independent pairs a relation has rank two, so the two pencils of polynomials span the same two-space up to multiplication by a nonzero rational function, by rearranging the relation as equality of ratios after a basis change. Homogenize to binary quadratics. If the first pencil has no common factor, the denominator in reduced homogeneous terms must divide both generators and hence is constant. The pencils are then equal, costing two dimensions in the product of two projective planes parametrizing pencils. Otherwise each pencil has a common linear factor, since removing the common factors gives identical reduced pencils of linear forms. Such pencils have one parameter each, again costing two dimensions. Thus Theorem 4 applies, while neither input has the minimum rank four in the earlier movement criterion.

One may precompose or postcompose this multiplication by arbitrary integral matrices invertible over $\mathbb Q$, allowing nonunit determinants. The geometric hypotheses are unchanged while the integral tests can change.
