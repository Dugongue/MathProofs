# A classification of two determinant conditions by matrix pencils

Fix a finite tensor field $F=\mathbf F_q$ and a prime $p\mid q-1$. Use $k=\mathbf F_p$ for determinant exponents modulo $p$ after choosing a generator of $F^\times$. Write $P_j(p)$ for ordinary three-tensor comparison requiring the first $j$ determinants to have exponent zero modulo $p$. In particular over $\mathbf F_3$ these are the usual sign problems.

We classify an entire family in the interval
$$
 P_1(p)\le_m^p C\le_m^p P_2(p).
$$
For $p=2$ there are exactly **fifteen** types up to the affine processing defined below. For general $p$ homogeneous ideals in two variables control the remaining comparisons. All positive comparisons give deterministic polynomial many-one reductions on tensors. Necessity is restricted to the stated model.

## 1. The family

Set $V=k^2$. A problem is specified by a fixed finite list of independent slots. Slot $i$ has a space $E_i$ over $k$, a linear space of maps $\mathcal P_i\le\operatorname{Hom}(E_i,V)$, and $L_i\in\mathcal P_i$. Require that $\sum_i L_i(E_i)=V$.

The profile $D_i$ of a slot is the list of attainable determinant vectors in $E_i$ for one comparison of two bounded-order named tensor systems over $F$. Record linear combinations of determinant exponents modulo $p$. All conditions on a slot use the same profile. It is empty or $x_i+H_i$ for the corresponding automorphism image $H_i$. Reject any empty slot. Otherwise accept precisely if
$$
 \sum_i L_i x_i\in\sum_i\mathcal P_i H_i,\qquad
 \mathcal P_i H_i=\sum_{A\in\mathcal P_i}A(H_i).
 \tag{1}
$$
Equivalently, one takes the indicated relative values and allows independent corrections by images of automorphism values.

For the upper arrow use *One three-tensor carrying three arbitrary determinant characters*, lifting linear forms to integer exponents. Retain the two sums for the relative comparisons plus independent source self-comparisons for bases of the $\mathcal P_i$. The offset is well-defined modulo the correction because $L_i\in\mathcal P_i$. For the lower arrow choose any $v$ with $L_i v\ne0$. Put the single tested value along $v$ in that slot with the others fixed zero. On a rigid value only zero passes. If all values are available then zero already occurs. Free lines and marked lines realize arbitrary abstract affine profiles, by mapping their independent exponents onto the desired direction and adding a fixed offset.

An **affine reduction** in this note takes each target profile to a fixed affine sum of independent linear images of source profiles, independent linear images of their directions and fixed slack subspaces. All copies are independent and there is a single output comparison. The lower bounds test correctness on nonempty abstract profiles. This excludes branching, disjunction and inspection of tensor entries. The upper constructions retain every emptiness check by including a zero image of any otherwise unused comparison. Such sums are realized using disjointly named copies, source self-comparisons, free lines and marked lines. Copying and composing these rules keeps them in the model.

## 2. Decomposing a slot

Choose a basis of $\mathcal P$, indexed by a basis of a space $W$. Write a pair of linear maps $S,T:E\to W$ by taking the two output coordinates against that list of maps. Thus the possible corrections from a vector $v$ are
$$
 \mathcal P v=\{(b Sv,b Tv): b\in W^*\}.
$$
The offset $L$ uses one fixed $b$. In a direct sum decomposition of the matrix pair, the correction at $v$ is the sum of the corrections on the components of $v$, since $b$ ranges independently on the summands. We may therefore split the slot into independent slots by projecting copies of its profile, with the corresponding restrictions of $L$. Conversely independently given profiles are combined by direct sum. These reductions are exact even for directions that originally correlated different components.

Use [Kronecker decomposition over a field, Futorny, Rybalkina and Sergeichuk, Section 1](https://arxiv.org/pdf/1403.2645#page=3). We spell out its consequences here.

* A regular block splits for our purposes into one-dimensional input slots. Indeed those $v\ne0$ giving a line of correction are the nonzero vectors in the kernels of nonzero pencil combinations, one space per projective root. These spaces are independent as a family. To see this, over an infinite extension choose an invertible combination as first matrix and identify the other with an endomorphism. The kernels are then distinct eigenspaces. Independence descends. In bases of these subspaces followed by a complementary basis, a vector within a single such kernel has its prescribed line. A vector using different kernels or with a nonzero complementary part gives $V$. This is exactly the sum of the corresponding one-coordinate corrections. Restrict $L$ to the coordinates as before. Regularity rules out a nonzero common kernel.
* A tall singular block has the two maps padding a vector by zero at opposite ends. Their images on any nonzero vector are independent, so again use individual coordinates, each giving $V$ when varied.
* A wide singular block of input dimension $n$ uses the two shifts from $k^n$ to $k^{n-1}$, deleting the last and first coordinates respectively. For $n=1$ it contributes only an ordinary nonemptiness check. For $n\ge2$ and $z=(s,t)\ne0$ put
$$
 w_n(z)=(s^{n-1},s^{n-2}t,\ldots,t^{n-1})^{\mathsf T}.
$$
The correction on nonzero multiples of $w_n(z)$ is $kz$. It is $V$ on every other nonzero vector. Indeed $tSv=sTv$ is the recurrence $t v_i=s v_{i+1}$ and its solutions are exactly $k w_n(z)$, including the endpoint cases. The distinguished map satisfies
$$
 L w_n(z)=z\,g(s,t)
$$
as a polynomial identity, with $g$ an arbitrary homogeneous form of degree $n-2$ given by the coefficients of $b$.

For $n\ge p+1$ the $p+1$ vectors obtained by choosing one representative of every projective point are independent by the Vandermonde determinant, using the last basis vector for infinity. Their lines and a complementary basis split the correction into one-coordinate slots just as for regular blocks. Keep the remaining wide blocks $2\le n\le p$ intact. We call these **shift blocks** of size $n$, specified by $(n,g)$, allowing $g=0$.

The only other required slots thus have scalar input, correction a line $\ell$ or all of $V$ on nonzero inputs, and an arbitrary distinguished vector in that correction. Ignore pure nonemptiness checks by retaining zero copies. All decompositions depend on the fixed problem data alone.

## 3. Four invariants

Take the following data for a decomposed problem.

1. $D$ is the set of lines $\mathcal P_i v$ of dimension one arising in some slot.
2. $A\subseteq D$ records those lines admitting such a vector with $L_i v\ne0$.
3. $b$ is the smallest size of a shift block, or $\infty$ if there is none.
4. $I$ is the homogeneous ideal of $k[s,t]$ generated by the $g$ of all shift blocks.

Any shift block puts every line in $D$. Its contribution to $A$ consists of the projective points where $g$ is nonzero. A common coordinate change $M\in GL(V)$ sends both sets of lines through $M$ and substitutes $M^{-1}z$ for $z$ in the ideal. Indeed $w_n(Mz)$ is obtained from $w_n(z)$ by an invertible linear map, by expansion and applying the inverse substitution. This reindexes the exceptional lines and gives the stated form change for the offsets.

**Classification theorem.** A source reduces by one affine reduction to a target exactly when, after one common coordinate change of the source, all four conditions hold.
$$
 D_s\subseteq D_t,\qquad A_s\subseteq A_t,\qquad
 b_s\ge b_t,\qquad I_s\subseteq I_t .
 \tag{2}
$$

### Necessity

For singleton inputs the test (1) has codimension two on the space of offsets. The target must therefore have zero aggregate slack, and passing at zero forces the net constant offset to vanish. Its aggregate linear offset map has the same kernel as the source map, so the two agree up to an invertible change of $V$. Apply that coordinate change. Now fix any directions and vary all offsets. Since their combined map is onto $V$, the two aggregate correction spaces must agree exactly.

In particular for one direction $kv$ in one slot all occurrences $B$ from this slot into any target slot satisfy
$$
 \mathcal P_{\rm target} Bv\subseteq\mathcal P_{\rm source} v .
 \tag{3}
$$
This includes independent direction copies. Together these images must span the right side. And the maps $L_{\rm target}B$ from relative occurrences must sum to $L_{\rm source}$, by testing singleton offsets in just this slot. This proves the two line inclusions.

For a source shift block of size $n\le p$ every map to a scalar slot is zero. On all the $w_n(z)$ except possibly one projective direction it must vanish by (3), and any $n$ of these vectors with distinct directions span by Vandermonde. For a target shift block of size $m$, write the rows of $B w_n(z)$ as homogeneous polynomials $r_i$ of degree $n-1$. Since $B w_n(z)$ must be a multiple of $w_m(z)$,
$$
 t r_i-s r_{i+1}=0
$$
on all $p+1$ projective points. The degree is $n\le p$, so each identity holds formally. Consecutive divisibility in the polynomial ring gives
$$
 B w_n(z)=Q(z)w_m(z),
 \qquad \deg Q=n-m.
 \tag{4}
$$
Only zero is possible for $m>n$. For example the identities give $r_i=(t/s)^{i-1}r_1$, so $s^{m-1}$ divides $r_1$. At least one nonzero occurrence is needed to generate a nonzero direction, proving the size condition even for zero offset.

Using the identity for the sum of the relative maps on $w_n(z)$ yields $g_{\rm source}=\sum Q g_{\rm target}$ by (4). This gives the ideal condition.

### Sufficiency

We construct all required offsets and all required directions. Contributions to the same target slot are added using independent copies. The correction of a sum of independent profiles is precisely the sum of their corrections, by linearity of every element of the correction space. Thus different source slots can be handled separately.

For a scalar source slot with correction $\ell$ and nonzero distinguished vector, choose the target vector furnished by $A_t$ and scale to match the offset. For zero distinguished vector use the direction only with the vector supplied by $D_t$. For correction equal to $V$, express the source offset vector as a sum of target offset vectors, possible since those span $V$. Use these maps on relative copies. Add direction copies to generate all of $V$ when the scalar direction is nonzero. This is possible by the same spanning assertion and $L_i\in\mathcal P_i$.

For a shift block $(n,g)$ the homogeneous ideal inclusion expresses $g$ as a sum of $Q g_j$ using target sizes $m_j\le n$ and homogeneous $Q$ of degree $n-m_j$, by taking the appropriate homogeneous parts. Each (4) defines a linear map $B$ by reading the coefficients of $Qw_{m_j}$. The resulting relative copies give exactly the required offset, with corrections contained in the required correction pointwise by (3). Indeed the exceptional vectors map into the corresponding exceptional lines and every other nonzero vector already permits $V$.

Finally select any target shift block of size $m\le n$, available by the minimum size condition. For independent direction copies use every consecutive length-$m$ window of the source vector. These are maps (4) for the monomials of degree $n-m$. The target correction on a window is the span of its consecutive coordinate pairs, by the definition of the shifts. Together the windows contain every consecutive pair of the source vector. They therefore generate exactly the required correction. Summing over a direction subspace proves the result also for that whole subspace. This completes (2).

## 4. A complete list for two signs

For $p=2$ there are just three lines and every permutation of them comes from $GL_2(k)$. The only possible shift size is two, so a nonzero shift polynomial is a unit. The following list gives each affine type once.

| Shift data | Possible $(|D|,|A|)$ | Number |
| --- | --- | --- |
| No shift | $(0,0)$, $(1,0)$, $(1,1)$, $(2,0)$, $(2,1)$, $(2,2)$, $(3,0)$, $(3,1)$, $(3,2)$, $(3,3)$ | 10 |
| Size two with zero offsets on all shifts | $(3,0)$, $(3,1)$, $(3,2)$, $(3,3)$ | 4 |
| Size two with a nonzero shift offset | $(3,3)$ | 1 |

To realize the first row, use one scalar slot for each indicated line with a nonzero offset vector precisely on the marked subset, and use two scalar slots with full correction and independent offset vectors to ensure offset span. For the next row insert a size-two shift with zero offset and the indicated active scalar lines, keeping the full correction slots. For the last row take the whole two-sign test. In comparing any two rows the inclusions for the nested sets are exactly the two cardinality inequalities, since one can send the active lines first and fill the remaining places. In addition the shift rows can only move down the displayed table or remain in their row. This gives every directed comparison in the model.

For orientation, the first row entry $(2,2)$ has the degree of two independent one-sign questions. The entry $(3,3)$ in that row has one plain sign on each projective line. The extra scalar slots with full correction are redundant in these two cases by (2). The second row permits a shared arbitrary two-sign automorphism correction even when none of the relative slots itself tests two signs. The last row alone carries the unrestricted two-sign degree in the affine model on these presentations.

## 5. Large antichains at a single prime

For any prime $p$ include all plain lines and one shift block of size $p$ with a nonzero distinguished homogeneous form of degree $p-2$. For $p>2$ we may choose the form to be the product of the linear factors vanishing on any prescribed $p-2$ distinct projective points. All such choices are equivalent by a coordinate change because their complements have size three and projective transformations are transitive on ordered triples of distinct points. This is an example of many definitions collapsing.

Instead allow all nonzero forms of that degree. The affine criterion between two of them requires proportionality after a projective change of variables, since the principal ideals have generators of the same degree. In particular this set contains an antichain of size at least
$$
 \left\lceil\frac{p^{p-1}-1}{(p-1)p(p^2-1)}\right\rceil ,
$$
by dividing the number of projective forms by the order of the projective linear group. Every one of these comparisons still reduces to two simultaneous determinant conditions on a single tensor. These counts concern templates with fixed constants, at primes available in the chosen tensor field.

In contrast with *Four subspaces and arbitrarily large intervals of determinant comparisons*, at any fixed prime the two-dimensional answer space gives only finitely many affine types. Indeed the sets of directions are finite and only the finitely many forms of degrees at most $p-2$ can generate the ideal. Neither conclusion gives a separation under arbitrary reductions on tensor entries.
