# Reduced Boolean fibres of diagonal completion with a fixed entry alphabet

We refine the six-index gadget from [A free diagonal and the border rank of a complete cubic](../CubicBorderGap/CubicDiagonal.md). One uniform finite rational alphabet suffices to preserve the entire Boolean solution set as a reduced scheme. The gadget also rules out solutions at infinity in the coordinatewise support convention.

For a symmetric matrix $Q$ of size $m$ and integer $b$ use the affine scheme of diagonal matrices $D$ defined by all size-$(b+1)$ minors of $Q-D$. A deletion solution means a subset $S$ and a diagonal on $S$ with $m-|S|+\operatorname{rank}(Q_{SS}-D_S)\le b$.

**Theorem.** In polynomial time from a Boolean NAND circuit with designated output one constructs a symmetric zero-diagonal $Q$ and a threshold $b$ with these properties.

* The matrix order is linear in the circuit size counting input and wire occurrences, and all entries belong to one fixed finite rational alphabet.
* The diagonal scheme over $\mathbb C$ is a disjoint union of rational reduced points, one for each accepting input. All their diagonals also use one finite alphabet. There are no proper deletion solutions. Every solution has rank exactly $b$, and its kernel is nonzero on every coordinate in the sense of full collective support.
* In each of the two choices in every Boolean block, the diagonal entries on the five old positions differ from their values in the opposite choice by one in absolute value.

In particular the counting problem on this family is parsimoniously as hard as counting accepting circuit inputs. Common scaling by a fixed positive integer permits integral input entries.

## Scheme rigidity of the six-index gadget

Use the rows $u_i=(1,i,i^3)$ at $1\le i\le6$ and the orthogonal projection $P$ onto their three columns. As proved in the linked note, with the off-diagonal entries fixed the only completions of rank at most three are $P$ and $P-I$, and deleting $j>0$ indices cannot lower the rank to $3-j$. We need rigidity over nonreduced rings too.

At a rank-three symmetric point, an infinitesimal symmetric perturbation tangent to the rank-at-most-three scheme restricts as a bilinear form to zero on the kernel. Indeed in a basis separating the kernel, differentiate the Schur complement of an invertible leading block. At $P-I$ a diagonal perturbation must therefore vanish since the six row squares $u_i^t u_i$ are linearly independent. The exponents in their evaluations are $0,1,2,3,4,6$ and the monic polynomial with roots $1,\ldots,6$ has nonzero degree-five coefficient.

At $P$ let $g(t)=\prod_{i=1}^6(t-i)$ and $s=1+\cdots+6$. A basis of the kernel is given by evaluating
$$
 1,\quad t,\quad t^3-st^2
$$
at the nodes and multiplying each row by $1/g'(i)$. Indeed Lagrange interpolation identifies the sum of these weighted evaluations of any polynomial with the degree-five coefficient of its remainder modulo $g$. Multiplying the three displayed polynomials by $1,t,t^3$ gives zero for that coefficient. Their pair products span all polynomials of degree at most four together with $(t^3-st^2)^2$. This space contains no nonzero multiple of $g$ since $-2s\ne-s$. Thus these six row squares too are independent, and there is no diagonal tangent at $P$. By Nakayama the two local rings are fields. In particular on any local complex test algebra reducing to either point, the six entries are forced exactly.

## Many probes at once

Take $k$ independent copies of the leading five-index block of $P$ and write $v=P_{[5],6}$ and $\lambda=P_{66}$. Use $p$ additional probe coordinates. Specify the columns of probes against block $i$ by the matrix $v a_i^t$ with a prescribed nonzero rational column $a_i$ of length $p$. Between old blocks put zeros. Within the probe block specify off-diagonal entries
$$
 Q_{jl}=\lambda\sum_i a_{ij}a_{il}-c_{jl}\quad(j<l),
$$
where $a_{ij}$ denotes component $j$ of $a_i$. Reset every diagonal entry of $Q$ to zero. At $b=3k$, completions correspond exactly to bits $\beta_i$ solving
$$
 \sum_i a_{ij}a_{il}\beta_i=c_{jl}\quad(j<l).
$$

Indeed each five-index block already costs three including deletions, by treating its missing sixth index as one deletion in the six-index result. Thus all probes remain and each old block meets its bound. Its retained part of $v$ must be in the old column space since some probe coefficient is nonzero and adjoining the probes does not increase rank. Completing by this column and its forced Schur diagonal gives a six-index solution with precisely the old deletions. Hence there were none, and the completed block is $P-\beta_i I$ with sixth diagonal $\lambda-\beta_i$. Schur complementation now forces the entire probe block to equal
$$
 \sum_i(\lambda-\beta_i)a_i a_i^t.
$$
Conversely this extension of the indicated old blocks works for any solution of the pair equations.

For scheme equality, localize at a solution and take three invertible principal pivots per old block, available since the rank there is three. All remaining entries satisfy the Schur identities over the local ring by the minors. In particular each column $v$ lies in the image of its block there, by dividing a nonzero probe coefficient. Completing it using the pivots again gives a six-index point over this ring. Scheme rigidity fixes the old block identically. All probe diagonal entries then follow from the same Schur identity. This proves reducedness and excludes extra choices.

The kernel projects onto every probe coordinate by the Schur identity. On each old block the kernel of the five-index matrix remains in the full kernel by the column-space condition. In either choice that five-index matrix has an invertible principal triple avoiding any given coordinate. For $P$ use the independence of every three rows of the original matrix and the real positive definite metric. For $I-P$ use that a vector in the column space of $P$ supported on a triple vanishes by the independence of the complementary triple. Thus no old coordinate vanishes identically on the kernel.

## Parsimonious circuits

Introduce Boolean variables for wires. For a gate on inputs $x,y$ with output $z$, use four new Boolean variables $t_{00},t_{01},t_{10},t_{11}$ with sum one, and impose
$$
 x=t_{10}+t_{11},\qquad y=t_{01}+t_{11},\qquad z=t_{00}+t_{01}+t_{10}.
$$
Require the final output one. The new variables are uniquely determined by the input, and the constraints express exactly the circuit. To include an unused free input introduce a fresh bit $y$ and the row $x+y=1$. This retains the free input and forces its complement. Gate output wires are fresh and every single row uses distinct variables, even for repeated gate inputs, which occur in separate rows.

Give every occurrence in these rows a fresh bit. Link the copies of each variable in a path by new pairwise equality rows. Thus every row has at most four occurrences, each copy belongs to at most three rows, and two different rows share at most one copy. All nonzero coefficients are signs. Write the resulting system as $A\beta=b'$.

Use one common probe $X$ and one probe $Y_j$ per row. For each copy use a block with coefficient vector $(1,A_{\cdot i})$ in this probe order. Set $c_{X,Y_j}=b'_j$. Whenever rows $j,l$ share copy $i$, add a block with coefficients only at $Y_j,Y_l$, equal respectively to $1$ and $\sigma=A_{ji}A_{li}$. Set $c_{Y_j,Y_l}=\sigma$. That pair equation now says that the new bit is precisely $1-\beta_i$. All other row pairs have target zero and give identities. This proves parsimony.

Each copy participates in at most three row pairs. Every off-diagonal sum uses at most four nonzero terms. Each row probe also meets only boundedly many blocks. The common probe diagonal would need care if left as constructed. The following optional balancing makes even the solution diagonals bounded without changing the count.

First for each copy append a fresh bit and one additional row equating the sum of these two bits to one, before assigning the probe vectors. This preserves the intersection restriction, with at most four rows per copy. All new row-pair fillers still have zero common component. Thus if there were $N$ original copies, the contribution to the completed common diagonal from the $2N$ copy blocks is $N(2\lambda-1)$.

Write $\lambda=a/d$ with $0<a<d$ integers, possible since both complementary projections have nonzero sixth diagonal. For each original copy adjoin a further $2d-2$ bits with singleton rows prescribing exactly $2a-1$ ones and all others zero. Each of these further bits uses a block of common coefficient one and its own unit row coefficient. The common diagonal is now exactly zero, since the total number of common blocks is $2dN$ and their total number of ones is $2aN$. No other diagonal grows and all counts remain linear. This establishes all assertions. $\square$
