# Changing the background before correcting the signs

A term in a determinant can have the wrong sign even when every
matching is feasible. We use the freedom to replace a whole family
of completions by different multiplicities. We require this to work
for **all boundary deletions simultaneously**. This changes the
scope of the exterior algebra method from [Algebra](Algebra.md).
The unmarked graph here can contain arbitrarily large complete
bipartite subgraphs. There is no bound on its crossing rank, embedding
genus or number of exposed faces.

## An exact criterion for a simultaneous replacement

Fix separate linear orders on rows and columns. An unmarked entry
offers a finite set $S_{ij}$ of nonnegative integer costs. The empty
set means absence. For equally sized row and column sets $I,J$, let
$S(I,J)$ be the costs attainable by a bijection between them, choosing
one offer per used entry. Costs add. Ask for a polynomial matrix $B$
with nonnegative integer coefficients such that **every** square minor
in the indicated orders has nonnegative coefficients and support
exactly $S(I,J)$. This is a coefficientwise version of total
nonnegativity with a prescribed combinatorial support.

**Theorem.** Such a matrix exists exactly when

$$
 S_{il}+S_{jk}\ \subseteq\ S_{ik}+S_{jl}
 \qquad (i<j,\ k<l).                                          \tag{1}
$$

The plus signs denote set addition. The condition includes missing
entries. For singleton offers, a feasible inversion must have a
feasible straight alternative with exactly the same total cost.

Necessity follows already from the two by two minor. Every degree of
the negative product must occur in the positive product, since the
one by one minors prescribe the entry supports. For sufficiency,
let the matrix have side $n$ with indices starting at one, put
$H=\max(1,\max_{ij}|S_{ij}|)$, and take

$$
 T=1+n!H^n,\qquad B_{ij}(z)=T^{ij}\sum_{a\in S_{ij}}z^a .
$$

In a term of a minor an inversion uses $il,jk$ as in (1). Switching
to the straight alternative preserves its cost and increases the
exponent of $T$ by $(j-i)(l-k)>0$. Repeating reaches the increasing
bijection. Thus for every attainable cost the increasing bijection
supplies a positive term of highest exponent $w$, and all negative
terms have exponent at most $w-1$. Their total absolute weight is at
most $n!H^n T^{w-1}<T^w$. Impossible costs have no terms. This proves
the theorem with polynomial bit length per scalar. The empty minor
is one. Rectangular matrices use the same proof with the larger
dimension in the bound.

## Adding arbitrary exceptional offers

Add a second table of offers $F_{ij}$, called marked. Both tables
can be nonempty at the same entry. For target $k$, ask for a perfect
matching of that cost with precisely $s$ marked choices. Under (1)
this takes deterministic time

$$
                 7^s\operatorname{poly}(n,k,\text{input length}).
$$

In particular the degree dependence is polynomial for red and blue
edges. The bound with $s$ replaced by $p$ also handles at most $p$
marked choices by summing the geometric time bounds. One may allow
each successful matching to be counted with any positive weight.

In the even exterior algebra of dimension parameter $2s$ set
$v(a)=(1,a,\ldots,a^{2s-1})^T$. Add to $B_{ij}$ the entry

$$
 (-1)^{i+j}\big(v(i)\wedge v(n+j)\big)\sum_{a\in F_{ij}}z^a .
$$

Take the top exterior coefficient of the determinant and multiply by
$(-1)^{s(s-1)/2}$. For $s=0$ omit the added entries. To see what
survives, fix the marked rows $R$, columns $C$ and their bijection
$\sigma$ in increasing index coordinates. Only $|R|=|C|=s$ matters.
Laplace expansion introduces
$(-1)^{\sum R+\sum C}\operatorname{sgn}(\sigma)$.
The entry factors cancel the first sign. Moving all marked row
vectors before the column vectors and sorting the latter contributes
$(-1)^{s(s-1)/2}\operatorname{sgn}(\sigma)$, canceling the other
signs. The remaining top coefficient is a positive Vandermonde
determinant on the sorted endpoint positions. Thus the contribution
of this partial bijection is that positive factor times

$$
 \det B_{\bar R,\bar C}\prod_{i\in R}
       \left(\sum_{a\in F_{i,\sigma(i)}}z^a\right),
$$

where $\sigma(i)$ here denotes the actual column. By the simultaneous
replacement theorem this is coefficientwise nonnegative and its
support is exactly right. This proves the decision rule.

For recovery, delete marked choices one at a time while the answer
stays positive. This leaves all marked choices forced and preserves
(1) since the ordinary table did not change. For the remaining
rows and columns the increasing bijection suffices. Split the
remaining cost along that bijection by recording the attainable
prefix sums through $k$. Deleting individual unmarked edges could
destroy (1) and is unnecessary.

## Faster arithmetic by a temporary change of algebra

The factor $7^s$ applies also to the $9^s$ exterior cost in Algebra.
We use [Włodarczyk's Clifford algebra approach](https://arxiv.org/abs/1609.07134)
to alternating subset convolution, also discussed in
[Extensor-Coding](https://arxiv.org/abs/1804.09448). We spell out the
coordinate changes and the cost with elementary fast matrix multiplication.

Use matrices of order $2^s$ over the Gaussian rationals. Put

$$
 X=\begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad
 Y=\begin{pmatrix}0&-\mathrm i\\\mathrm i&0\end{pmatrix},\qquad
 Z=\begin{pmatrix}1&0\\0&-1\end{pmatrix}.
$$

For each of the $s$ tensor positions take the two matrices having
$Z$ in all previous positions, $X$ or $Y$ at this one and identity
afterwards. These $2s$ generators square to identity and anticommute
pairwise, by the first differing active position. Write $G_A$ for
the increasing product on a subset $A$.

These products are orthogonal in the trace inner product. Indeed,
every nonempty product anticommutes with a generator, one in the
product for even size or outside it for odd size. Its trace therefore
vanishes. Distinct products have adjoint product proportional to a
nonempty product, and each product is unitary. Thus coordinates are
recovered by trace pairing and division by $2^s$.

For two homogeneous exterior inputs of grades $a,b$, replace basis
wedges by the corresponding matrices, multiply, and keep only
coordinates of grade $a+b$. A repeated index lowers the output
grade by two, and disjoint supports give precisely the exterior
sign. This reconstructs one exterior multiplication. Sum over the
polynomially many grade pairs. Only this temporary multiplication
uses matrices. The determinant recurrence itself takes place in
the commutative even exterior algebra.

For a faster change of coordinates, index the matrix basis by
binary strings of length $s$. Each product is of the form
$$
 G_A e_x=\xi_A (-1)^{b\cdot x} e_{x+a},
 \qquad \xi_A\in\{1,-1,\mathrm i,-\mathrm i\}
$$
for some binary strings $a,b$. This follows by composition from
the generators, and the data for one product take polynomial work
in $s$. Two different subsets cannot give the same $(a,b)$ by
orthogonality. There are exactly $4^s$ possibilities on each side,
so this reindexes all coordinates. For fixed $a$, the entries
indexed by $(x+a,x)$ are the binary Fourier transform in $b$ of the
rephased coefficients. Taking sums and differences along successive
bits inverts the transform too, after division by $2^s$. Both changes
therefore take $O(s4^s)$ operations apart from indexing.

Use Strassen's seven-product identity for the matrix multiplication.
For clarity, to multiply block matrices with rows $(a,b),(c,d)$
and $(e,f),(g,h)$ take
$$
\begin{aligned}
 P_1&=(a+d)(e+h), &P_2&=(c+d)e,\\
 P_3&=a(f-h), &P_4&=d(g-e),\\
 P_5&=(a+b)h, &P_6&=(c-a)(e+f),\\
 P_7&=(b-d)(g+h).
\end{aligned}
$$
Expansion gives the product rows
$(P_1+P_4-P_5+P_7,P_3+P_5)$ and
$(P_2+P_4,P_1-P_2+P_3+P_6)$. Recursing on halves gives
$O(7^s)$ scalar operations with only $O(s)$ extra bits for sums
at the recursive levels within a multiplication. With truncation
through $z^k$ and the determinant recurrence in Algebra this proves
the stated cost. All scalar bit sizes stay polynomial. For example
the powers of $T$ contribute at most $n^3\log_2 T$ bits per product
of at most $n$ entries. Exterior powers of endpoint coordinates,
sums of terms and the intermediate matrix transforms add polynomial
bit lengths. Division by $2^s$ recovers exact exterior coefficients.

## Finding a background without guessing the exceptions

Return to a simple red and blue graph with the two orders fixed.
An edge kept in the background has its original color. A background
$U$ must obey (1), including the presence of both straight edges.
Deleting edges can expose new violations. It is not enough to hit
only the originally visible conflicts.

**Closure lemma.** Given edges $A$ that must stay in the background,
either there is a valid background containing $A$, or at most **six**
edges of $A$ already preclude one. Edges outside $A$ are free to stay
or leave. The full original graph remains fixed.

First forget colors and missing edges. In the complete grid close
$A$ under the operation taking two inverted positions to both
straight positions. Write $\overline A$ for the least such superset.
A position $(i,j)$ belongs to $\overline A$ exactly when

1. row $i$ and column $j$ are each incident with $A$,
2. $A$ has a point in each of the two closed quadrants
   $\{(a,b):a\le i,\ b\ge j\}$ and $\{(a,b):a\ge i,\ b\le j\}$.

Indeed, every new position has the original two inputs on opposite
sides in this weak order, so these conditions persist by transitivity.
For sufficiency assume $(i,j)$ is absent and choose $(i,b),(a,j)$
from $A$. If $b>j$ and $a>i$, or $b<j$ and $a<i$, they already
force it. If $b<j$ and $a>i$, take a witness $(p,q)$ with
$p\le i,\ q\ge j$. If $p=i$ or $q=j$ the wanted edge is present or
forced in one step. Otherwise straighten $(p,q),(i,b)$ to obtain
$(i,q)$, then use $(a,j)$. The final case follows by reversing both
orders. This proves the description, with at most three original
edges forcing each position.

A missing position of the original graph in $\overline A$ therefore
gives a conflict of size at most three. If there is none, any
violation of (1) in the closure is a pair of inverted positions with
the wrong sum of colors after straightening. Each is forced by at
most three edges of $A$. The straight positions are mandatory and
their colors fixed, so these at most six edges are a conflict even
if all other edges may be added. With neither kind of conflict,
$\overline A$ itself is a valid background. This proves the lemma.

**Load theorem.** Let $\mathcal P$ be any nonempty rational polytope
of nonnegative edge vectors containing the incidence vectors of all
target matchings and having a supplied polynomial size linear
description, possibly extended. One can use the fractional assignment
slice of Algebra. Write
$$
 B_*=\min_{U\text{ valid}}\ \max_{x\in\mathcal P}
                      \sum_{e\notin U}x_e .
$$
In polynomial time find a valid background with load at most $6B_*$.
Consequently a logarithmic bound on $B_*$ suffices for deterministic
polynomial time, including recovery, with no background supplied.

List the subsets of at most six edges which the closure lemma
certifies as conflicts. For $0\le z_e\le1$ impose
$\sum_{e\in C} z_e\ge1$ for every listed conflict $C$. Minimize
$b$ under these constraints and
$\max_{x\in\mathcal P} z^Tx\le b$, using ordinary LP duality for
the last inequality. A marking complementary to any valid background
meets all conflicts, so the minimum is at most $B_*$. Require all
edges with $z_e<1/6$ to stay. They contain no listed conflict, hence
their closure is valid. Every edge outside it has $z_e\ge1/6$.
Nonnegativity of $x$ proves the bound. Use at most
$\min(n,\lfloor 6b\rfloor)$ exceptional choices in the exterior test.
This rounding respects the target even if the fractional relaxation
also contains points unrelated to any target matching.

## Examples and limits

* If the blue graph alone has the straightening property in the
  supplied orders, arbitrary red edges can be used with the bound
  $7^k\operatorname{poly}(n)$. For example the blue graph can have
  row neighbourhoods that are intervals with both left and right
  endpoints nondecreasing. An inversion forces both straight edges
  by these endpoint inequalities. Overlapping long intervals allow
  dense graphs. Swapping the colors gives the corresponding other
  end. With offers, an entire complete rectangle with identical
  nonempty cost set at every position also satisfies (1).
* For $n$ divisible by four, consider a complete bipartite graph
  with both sides split into halves. Red means equal half labels.
  Every rectangle on rows of different labels and columns of
  different labels has opposite sums zero and two. At least one
  of its inverted positions must be marked for **any** two orders.
  There are $n^4/16$ such rectangles and an edge belongs to at most
  $n^2/4$ of them, forcing at least $n^2/4$ marks. At target $n/2$
  the uniform fractional point $x_e=1/n$ is the mean of actual target
  matchings by symmetry within each half. Hence even the true maximum
  load is at least $n/4$ in every order. This instance is easy by
  direct block counts. It rules out a universal logarithmic load
  proof from (1) alone.

The theorem changes multiplicities only after separating marked from
unmarked edges. Applying a positive reweighting to individual
determinant terms cannot by itself correct a negative sign. The
increasing completion supplies the positive surplus separately for
each attainable cost **and each fixed set of marked endpoints**.
