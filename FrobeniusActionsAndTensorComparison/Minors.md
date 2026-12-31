# Recovering tensor coordinates from contraction minors

## 1. A total result for single three-tensors

Fix an integer $r\ge3$. The inputs are ordinary dense three-tensors over an explicitly presented finite field $k=\mathbb F_q$, with three independent changes of bases. In each of the three spaces, allow arbitrary geometric bases partitioned into corresponding blocks of the same respective sizes. Within a block of size $n$ use cyclic indices in $\mathbb Z/n$ and put

$$
               T_n=\sum_{i\in\mathbb Z/n}\ \sum_{t=0}^{r-1}
                        a_{i,t}\,u_i\otimes v_{i+t}\otimes w_{i+2t},
                     \qquad a_{i,t}\ne 0.                      \tag{1}
$$

Use $n\ge 2(r+1)^3$. For $r=4$ we also admit every $n\ge49$. Allow a direct sum of any number of such blocks of different or equal sizes. The condition is over $\bar k$ on the given $k$-tensor. No bases, blocks, symmetries or decomposition are given. In particular Frobenius can permute blocks. The coefficients can be arbitrary subject to existence of the stated presentation.

**Theorem 1.** Membership in this family and the exact counts for both ordinary and special-linear isomorphism have total unambiguous polynomial-time algorithms, with zero returned for counts outside the family. They are deterministic polynomial time at polynomially bounded characteristic. The same holds with simultaneous prescriptions on products of determinant powers. Thus the languages of pairs in the family admitting comparison belong to $\mathsf{UP}\cap\mathsf{coUP}$. A member can be compared against an arbitrary input.

In particular no smoothness, arithmetic or Frobenius cycle hypotheses are needed. All tensors in this family are concise. For odd $n$ in a single block, every connected geometric torus of the ordinary stabilizer acts by scalars in each space. The recognition argument applies even when the finite rational symmetry group does not separate lines. Compare the special choice of coefficients in [Finite rational symmetries, Section 6](Counting.md).

The key point is a linear span identity for the **formal polynomials** given by minors. Merely knowing the set of low-rank contractions over the closure would not give the algorithm. We use degree $r+1$ itself, with no radical computation, no lower bound on the characteristic, and no assumption that the low-rank lines are rational.

## 2. The minors span every mixed monomial

Contract the first mode by a covector with coordinates $x_i$ on a block. Write $M(x)$ for the resulting matrix in the other two modes. Its only entries in row $j$ are in columns $j+t$ for $0\le t<r$, and the entry there is $a_{j-t,t}x_{j-t}$. A singleton contraction has rank $r$. The supported pairs of positions determine the third uniquely, since $2(r-1)<n$. Thus all three flattenings have disjoint nonempty slice supports, proving conciseness also for sums of blocks.

**Proposition 2.** Within one block the $l$-rowed minors span all homogeneous polynomials of degree $l$ for $1\le l\le r$. The $(r+1)$-rowed minors span precisely the degree $r+1$ polynomials with all pure powers absent. For a direct sum the latter assertion holds in all the variables together.

**Proof.** We work with monomials, specifying an $l$-element multiset of cyclic positions, and excluding a constant multiset when $l=r+1$. Cut the cyclic list across a largest gap. Lift the positions in order to integers

$$
                  x_1'\le\cdots\le x_l',\qquad
                     x_1'+n-x_l'\ge n/l .
$$

Here the primes distinguish integer positions from polynomial variables. For $l=1$ the claim follows from the individual entries. For $2\le l\le r$ use steps $t_j=j-1$. For $l=r+1$ list the steps $0,1,\ldots,r-1$ in order, repeating just one step so that the repeated pair occurs at a strict increase of the $x_j'$. Such an increase exists by the exclusion. Select the rows and columns

$$
                   b_j=x_j'+t_j,\qquad d_j=x_j'+2t_j .
$$

Both lists increase strictly. Reducing modulo $n$ keeps all their entries distinct within each list, since the gap exceeds $2(r-1)$. Use these orders in the minor. The diagonal product is our monomial times a nonzero coefficient. For any contributing permutation $\pi$, each difference $d_{\pi(j)}-b_j$ must already be in $[0,r-1]$ as an integer. Indeed the span of the positions is at most $n-n/l$ and the discarded gap exceeds $2(r-1)$, ruling out a nonzero wrap by $n$. The new integer positions in the product are

$$
                          z_j=2b_j-d_{\pi(j)} .
$$

Each moves by at most $r-1$ from $x_j'$, and the sum is unchanged. After sorting the new positions, every prefix sum weakly decreases. For a prefix of size $i$ the smallest $i$ new values sum to at most $\sum_{j\le i}(2b_j-d_{\pi(j)})$, which is at most $\sum_{j\le i} x_j'$ since the first $i$ selected columns are the smallest. At a nonidentity permutation some prefix of columns is changed as a set, giving a strict decrease there. Also the new positions remain within an interval of length less than $n$. A nonconstant multiset cannot become constant, since the smallest value cannot increase and the largest cannot decrease. Thus every other nonzero term is an allowed monomial of the same degree.

### Why cyclic cuts cannot lead back to an earlier monomial

We give a termination argument, since the next largest gap need not be at the original cut. Use the sorted doubly infinite sequence of integer positions with $x_{i+l}'=x_i'+n$. Choose an initial sequence of real numbers $B_i$, periodic with period $l$, satisfying

$$
             x_{i+1}'-x_i'=\frac nl+B_{i+1}-2B_i+B_{i-1}.       \tag{2}
$$

It exists since the gap list minus its mean sums to zero. Take a periodic first primitive and adjust its mean to zero, then take its periodic primitive. Add a common constant to make every $B_i$ nonnegative.

For each move, use a run of $l$ consecutive positions after the chosen gap, repeating the move periodically. No element crosses the cut because the gap exceeds twice the maximum displacement. Let $p_i$ be the drop of the prefix sum ending at index $i$ in this run, extended periodically, with drop zero at the end of the run. The new sorted positions satisfy $x_i''=x_i'-p_i+p_{i-1}$. Hence (2) persists on replacing $B_i$ by $B_i-p_i$. All $p_i$ are nonnegative integers and at least one per period is positive.

If the old gap at $i$ exceeds $2(r-1)$, then $p_i=0$. In fact no column from beyond that gap can be used on an earlier row since its difference from the row is greater than $r-1$. The prefix is therefore permuted into itself, and the displacement bound keeps the new prefix separated from the suffix. In general $p_i\le l(r-1)$ by the displacement bound, which still holds between sorted lists. Whenever $p_i>0$ and all old $B_j\ge0$, (2) now gives

$$
            B_i\ \ge\ \frac{n/l-2(r-1)}2\ \ge\ l(r-1)
$$

by $l\le r+1$ and $n\ge2(r+1)^3$. The updated $B_i$ are nonnegative. Their sum over one period decreases by at least one, so every sequence of moves is finite.

### The smaller bound for four steps

When $r=4$ and $n\ge49$, the cut gap is at least $49/5>6$. In any contributing permutation the initial steps zero are forced, starting at the first column, since all later rows exceed it. Likewise the final steps three are forced, starting at the last column, since all earlier rows are too far from it. There remain at most three positions with steps in $\{1,2\}$. If three remain the steps are $1,1,2$ or $1,2,2$, and the last input position exceeds the first by at least one because of the repeated step. The first row cannot use the last column (difference at least four), and the last row cannot use the first column (difference negative). Hence every nondiagonal term exchanges just two adjacent positions.

For equal steps this exchange requires an input gap of one. It moves the two input positions apart by one on each side. For steps $1,2$ the exchange requires equal input positions and moves them apart by two on each side. These assertions follow by imposing both column differences in $[0,3]$ and using $z_j=2b_j-d_{\pi(j)}$. Consequently every prefix drop is at most two. A gap greater than four still has drop zero because the exchanged pair does not straddle it and cannot cross it on sorting. Thus for a positive drop (2) gives $B_i\ge(49/5-4)/2>2$. This completes the termination argument also in this range.

There are finitely many monomials in the stated degree. A directed cycle of the moves could be repeated indefinitely using the periodic indexing just described. Hence the relation is acyclic. Starting with monomials having no further moves, solve each determinant expansion for its diagonal monomial using the previously obtained terms. This works over every characteristic as its coefficient is nonzero. For $l=r+1$ pure powers are absent from every minor by the singleton rank calculation. Finally a mixed monomial on multiple blocks of total degree $r+1$ uses at most $r$ positions with multiplicity in each occupied block. Apply the lower-degree statement within each block and take products, which are block diagonal minors. This proves Proposition 2. $\square$

## 3. Recovering all three frames

Let $U$ be the first mode and $d=r+1$. In the given bases find the span $J$ of all $d$-rowed minors as formal polynomials on $U^*$. For fixed $d$ the numbers of minors, terms per determinant and degree-$d$ monomials are polynomial in the input length. The span is intrinsic because changing the other two bases mixes minors by the exterior power matrices, and changing the first induces a change of variables.

Take the annihilator $L$ of $J$ in $(\operatorname{Sym}^d U)^*$. Regard this dual as a subspace of $(U^*)^{\otimes d}$ via the dual of the quotient map to the symmetric power. This inclusion does not divide by $d!$. By Proposition 2, over the closure $L$ is precisely the span of the pure powers $\xi_i^{\otimes d}$ of the first dual basis, with $i$ now ranging over all blocks. Compute the linear space

$$
     \mathcal D=\{D\in\operatorname{End}(U^*):
                  (D\otimes I^{\otimes(d-1)})z=
                   (I\otimes D\otimes I^{\otimes(d-2)})z
                    \ \text{for every }z\in L\}.
$$

It is exactly the algebra of matrices diagonal in the recovered dual basis. Indeed evaluation on each separate pure power forces $D\xi_i$ proportional to $\xi_i$, and the converse is immediate.

Check that this is a unital commutative algebra of dimension $\dim U$ with squarefree minimal polynomial on every chosen basis member. Simultaneous diagonalization over the closure and the dimension then force one-dimensional common eigenspaces and the full diagonal algebra. Recover the lines and their dual frame by [Finite rational symmetries, Section 2](Counting.md), using just the field and eigenspace steps there. One may also check the description of $L$ directly. Take the unique vector with first nonzero entry one on each recovered covector line. Over a valid input its contraction has rank $r$. Record the two image subspaces of each such matrix, in the second and third spaces respectively.

Within one block these image subspaces are spanned respectively by the sets

$$
               \{v_i,\ldots,v_{i+r-1}\},\qquad
               \{w_i,w_{i+2},\ldots,w_{i+2(r-1)}\}.
$$

All one-dimensional intersections of pairs in either family are coordinate lines, and every line occurs by shifting the start by $r-1$ or $2(r-1)$ respectively. The size bounds prevent extra intersections in these particular pairs. Different blocks have zero intersection. Use these one-dimensional intersections to recover the full second and third frames. Require independent complete line sets. The procedures commute with all true comparisons, and the line sets are Frobenius-stable. Individual lines have degree at most the dimension of their mode. The pair intersections need only the compositum of two individual fields, of degree at most their product. To evaluate one tensor entry in the recovered frames use at most the product of the three mode dimensions as field degree, with compatible fields as in [Selection, Section 4](../TensorStabilizersByFlagsAndWeights/Selection.md). All entries can thus be read without a common splitting field of the blocks.

### Checking the support

In the first family of image subspaces, join indices when the intersection has dimension $r-1$. For (1) this recovers one ordinary cycle of length $n$ per block. Check the sizes and cycle property. Choose a cyclic listing on each component. There are only $2n$ possible listings of an $n$-cycle. For each listing, the second and third coordinate lines are forced by the singleton intersections just described. In detail the second line at $j$ comes from the subspaces at $j$ and $j-(r-1)$, and the third line at $j$ from those at $j$ and $j-2(r-1)$. Check for bijective line lists in those blocks and the precise conditional pattern of nonzero entries in (1). Also check that components use disjoint sets of second and third lines, cover all of them and have no cross terms. These latter checks may first use the unions of image supports of each component, independent of listing. Thus components can be checked independently. No equality test on the nonzero coefficients is needed for recognition. A successful check exhibits the required geometric presentation. Conversely the recovery and intersection arguments prove that every member passes. Invalid formats and any failed test give the negative membership output.

## 4. Counting comparisons

Every comparison must permute the computed lines. A permutation commuting with Frobenius lifts exactly when its line scalings satisfy the coefficient equations and $t_{\tau i}=t_i^q$ in normalized frames. Build the colored incidence graph using a vertex for each nonzero coefficient and one for each line, specifying the three modes. Include the directed Frobenius arrows. Before arrows each line has degree $r$, and the arrows add bounded degree. Use the component comparison and assembly in [Selection, Sections 2 and 8](../TensorStabilizersByFlagsAndWeights/Selection.md), with the multiplicative test of [Compression, Sections 3–5](../TensorComparisonBeyondBoundedIncidence/Compression.md). For clarity, each connected component after arrows is closed under Frobenius and its scalar equations are independent of those in other components. Compare each pair, retaining the coset of feasible permutations. Equal component types may be permuted freely, with independent internal maps. Representatives of pairwise comparisons, internal generators and exchanges between equivalent components give the entire coset before imposing determinants.

In this example one may even enumerate the unweighted matches on **one connected component after arrows** in polynomial time. Its geometric blocks make one orbit under Frobenius. Choose the image block of the first one and the image cyclic listing among at most twice the block size, with second and third lines forced. Commutation with Frobenius now determines every other image. Verify the resulting map, including consistency on return to the first block. This bounds the list by twice the number of first lines in that component. For each permutation the scalar feasibility test is the saturated monomial image test of Compression.

Impose the global determinant prescriptions after component assembly by the abelian homomorphism there, including the frame determinants and permutation signs. Compute the scalar multiplicity by the prime-to-characteristic part of the product of the nonzero Smith entries of the **unsaturated** matrix including arrows and determinant rows. The arrows ensure full column rank. The result times the order of the successful permutation subgroup is the exact count on success, with zero on failure. Here there is no connected-group correction. All rational maps were already forced to respect the recovered lines. Sorted complete field factorizations can be verified with one accepting transcript, deterministically at polynomially bounded characteristic as in Selection. This proves Theorem 1. $\square$

For the assertion about tori, a connected torus must fix each recovered line because its action on the finite line sets is constant. In a single block write the diagonal scales as $a_i',b_i',c_i'$. The equations from $t=0,1$ imply $b_i'c_i'c_{i+1}'$ is constant and $a_i'$ is proportional to $c_{i+1}'$. The equation for $t=2$ then gives $c_{i+1}'c_{i+4}'=c_{i+2}'c_{i+3}'$. Successive ratios of $c_i'$ have period two. For odd $n$ they are constant and their common value is an $n$-th root of unity. On a connected torus this value is one, leaving only scalars in all three spaces.

The proof uses the support in (1), not the specific coefficients or the assumption that Frobenius acts by one long shift. Taking bases permuted cyclically by Frobenius in each mode and unit coefficients, as obtained by splitting the degree-$n$ extension, gives rational examples of unbounded cycle length. Arbitrarily many copies give unbounded multiplicities too.
