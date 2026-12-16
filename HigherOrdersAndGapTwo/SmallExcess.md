# Integral additivity for a pair with total excess at most three

For an integer three-tensor $T$, let $r(T)$ be the rational dimension of the span of the matrices obtained by fixing its third index. Write $R(T)$ for tensor rank with integral factors.

**Theorem.** For any two integer three-tensors $A,B$,

$$
R(A\oplus B)\ \ge\ r(A)+r(B)+
\min\{3,\ R(A)-r(A)+R(B)-r(B)\}.
$$

Thus integral rank is additive whenever the two individual excesses sum to at most three. This includes a block of excess two paired with a block of excess one. The direct sum uses separate coordinates in all three modes. The proof does not require either block to have the same rank over the rationals as over the integers.

## Four matrix blocks

Take a decomposition of length $r(A)+r(B)+h$, discarding zero terms. We only need to treat $h\le2$. Write each first-two-factor product as

$$
\begin{pmatrix}a\\c\end{pmatrix}(b^t,\ d^t)=
\begin{pmatrix}
ab^t & ad^t\\
cb^t & cd^t
\end{pmatrix}.
$$

Call $ad^t,cb^t$ the two cross blocks. A product without a cross block belongs to one diagonal block and is called pure. The others are mixed. Write $k$ for the rational dimension of the span of the pairs of cross blocks. On every third slice the coefficients from the decomposition cancel both cross blocks. Thus the kernel $E$ of the cross-block map on the full rational coefficient space has dimension at least $r(A)+r(B)$, so $k\le h$.

There are two ways to conclude. First, a group of $m$ mixed terms can be replaced without extra cost if its two diagonal contributions, restricted to their respective third coordinates, have integral ranks summing to at most $m$. If all mixed terms are partitioned into such groups, the pure terms and the replacements decompose $A,B$ separately within the original length. Second, when $h=2$ it suffices to prove that each individual excess is at most one.

## Two elementary lattice facts

If a list of integral matrices lies in a rational space with a common one-dimensional column direction or a common one-dimensional row direction, its tensor of slices has integral rank at most the dimension of their span. Indeed the integer span has a basis of that length, and each basis member factors integrally by taking a primitive vector on the common line. Expressing the slices in this basis supplies integral third factors.

If the joint column and row dimensions are at most two, a tensor of slices of rational span dimension $s$ has integral rank at most $\min(4,s+1)$. Use bases of the intersections of the rational supports with the coordinate lattices. These saturated sublattices have bases extendible to integral bases, by Smith normal form. Thus it suffices to work on an integral two by two rectangle. For $s=0,1$ use a lattice basis and split a single matrix into at most two columns. For $s\ge3$ use the four units. For $s=2$ take a nonzero integral linear form vanishing on the slices. Unimodular row and column operations put its coefficient matrix in Smith form, giving an equation $uM_{11}+vM_{22}=0$ with $\gcd(u,v)=1$ after dividing by the content. The integral solutions are spanned by the off-diagonal units and the rank-one matrix $(v,-u)^t(1,1)$. This proves the claim.

## A coefficient argument at equality

Suppose $h=k$. The map $f$ sending a vector of $E$ to its diagonal sum is an isomorphism onto the sum of the two original slice spaces, by the dimension count above. Write $E_A$ for the preimage of the first slice space and $p_A$ for the number of its pure terms. The $p_A$ corresponding unit vectors lie in $E_A$ by support. The projection $V$ of $E_A$ to mixed coordinates therefore has dimension at most $r(A)-p_A$. It contains all actual mixed coefficient vectors on the third slices of $A$.

Assume all nonzero first cross blocks $ad^t$ are proportional, and all nonzero second cross blocks $cb^t$ share a row direction. Then $R(A)\le r(A)+1$.

To see this, let $I$ be the mixed terms with nonzero $ad^t$, zero $cb^t$ and nonzero $ab^t$. On $I$ the first diagonal products have a common column direction. On its complement in the mixed list the nonzero first diagonal products have a common row direction, since they must come from terms with $cb^t\ne0$. All first diagonal products together lie in the sum of these two spaces, so any combination has matrix rank at most two.

Let $J$ be the vectors supported on $I$ cancelling $ad^t$. They belong to $V$, since they give zero cross blocks and zero second diagonal block. Indeed $ab^t\ne0$ and $cb^t=0$ on $I$ force $c=0$. Let $K$ consist of the vectors of $V$ vanishing on $I$. Then $J\oplus K$ has codimension at most one in $V$ by projection to $I$, where $J$ imposes at most one equation.

Intersect with the integer coordinate lattice. Since $J,K$ have disjoint supports, the lattice in $J\oplus K$ is the direct sum of their lattices. It is saturated in the lattice in $V$, so bases on the two pieces extend together by at most one more vector. Each basis member from either piece gives a first diagonal matrix of rank at most one. The last vector gives an integer matrix of rank at most two, expressible with two integral outer products by Smith normal form. Expanding the actual integral coefficients in this lattice basis gives an integral decomposition of $A$ of length at most $p_A+\dim V+1\le r(A)+1$.

In particular if both cross spans have dimension one the argument applies to both summands, by swapping them.

## Exhausting cross dimensions at most two

When $k=0$ all terms are pure. If either cross span is zero, no term contributes to both diagonals, so the terms can be assigned separately. Assume both spans are nonzero.

**Both cross spans have dimension one.** For $k=2$ we have $h=k=2$ and the coefficient argument gives both excesses at most one. For $k=1$, every mixed term has both cross blocks nonzero. All its left and right directions in each diagonal block are fixed. Thus the mixed list costs at most one term per diagonal. A single mixed term has zero coefficient on every slice by cross cancellation, so the cost always fits.

**A cross span has dimension two.** Now $h=k=2$. By swapping the summands, take the second cross span to have dimension two. The projection from the pair span to this span is an isomorphism. All mixed terms have $cb^t\ne0$.

If only two distinct lines of $cb^t$ occur, partition the mixed terms by these lines. Each group has proportional cross pairs, and cancellation holds within each group since the lines are independent. A group with both cross blocks present costs at most its length by the dimension-one argument. A group with only one cross block can be assigned term by term.

Otherwise all $cb^t$ share a column direction or all share a row direction. Indeed in the span of two rank-one matrices with independent columns and independent rows, every combination using both has rank two. This proves the dichotomy.

Suppose the first cross span has dimension one. Retain only the terms with both cross blocks present, assigning the others individually. Write $m$ for the number retained. The first cross cancellation gives one nontrivial linear constraint on their coefficients if $m>0$. On the retained terms $a,d$ have fixed directions. Of $c,b$ one has fixed direction and the other spans at most two dimensions. Thus one diagonal costs at most one term and the other at most two. This fits for $m\ge3$. For $m=2$ each diagonal contribution has slice dimension at most one by the coefficient constraint, and a common column or row direction, so costs at most one. For $m=1$ the contribution is zero.

Finally suppose both cross spans have dimension two. All mixed terms have both cross blocks present. The isomorphism between cross spans preserves the number of distinct lines, so either $a$ or $d$ also has fixed direction, and the remaining factor spans at most two dimensions. Thus each diagonal contribution has both supports of dimension at most two. For the first block its mixed slice span has dimension at most $\dim V\le r(A)-p_A$ by the equality argument. The second lattice fact therefore gives $R(A)\le r(A)+1$. The same proof applies to $B$. This finishes the lower bound. Concatenating decompositions gives equality in the stated range.

## Arbitrary finite lists

For any finite list with individual excesses $\delta_i=R(T_i)-r(T_i)$ the direct sum has excess at least $\min(3,\sum_i\delta_i)$. Indeed the third flattening ranks add. Apply the pair theorem to the preceding direct sum and the next block, and use $\min(3,\min(3,x)+y)=\min(3,x+y)$ for nonnegative $x,y$. Induction from the empty sum proves the assertion. Concatenation gives equality when the total is at most three.
