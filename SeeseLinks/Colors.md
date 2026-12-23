# Preserving terminal rank with two colors

Let $D$ be a matrix indexed on both sides by a finite set $V$, over a field of characteristic two. For disjoint $X,Y$ define
$$
 \lambda_D(X,Y)=\min_{X\subseteq S\subseteq V\setminus Y}
       \operatorname{rk}D[S,V\setminus S].
$$

**Theorem.** If $|X|=|Y|=\lambda_D(X,Y)=r$, some red and blue coloring of $V$ preserves this equality after all same-color entries of $D$ are set to zero. The coloring may depend on $X,Y$.

**Proof.** Put $I=V\setminus(X\cup Y)$. Add independent indeterminates to the internal diagonal of $D[X\cup I,Y\cup I]$. Its generic rank equals $|I|+\lambda_D(X,Y)$. Indeed, putting a fresh variable in one position increases the smaller of the ranks obtained by deleting its row or deleting its column by exactly one. For the lower bound take the complementary block of rank $a$ to rank normal form. The new variable gives rank at least $a+1$. If both borders individually increase rank, they give two pivots outside the old block, hence rank $a+2$. Deletion gives the upper bound. Applying the rule recursively deletes one row or one column per internal label, leaving precisely the minimizing cut problem.

Expand the nonzero generic determinant in the new variables. Some $J\subseteq I$ has
$$
 \det D[X\cup J,Y\cup J]\ne 0.
$$
Choose such a $J$ inclusion-minimal. Multiply each entry of this square matrix by $c_i+c_j$ for its row and column labels $i,j$. The coefficient of $\prod_{i\in X\cup J}c_i$ in the new determinant equals the old determinant.

To check this, view a permutation term as directed paths from $X$ to $Y$ and cycles on internal points. On each path the desired monomial forces the choice of every source. Each cycle gives two choices, canceling even for a loop. In the old determinant the sum of the terms with cycles is zero as well. Apply inclusion-exclusion over prescribed cycles. Each nonempty compatible collection fixes disjoint cycles and leaves the determinant for a proper subset of $J$, which vanishes. This proves the coefficient identity.

All terms have total degree $r+|J|$. Reducing by $c_i^2=c_i$ preserves this squarefree coefficient because any reduction decreases degree. A nonzero multilinear polynomial is nonzero somewhere on the Boolean cube by induction on its variables. Such a choice keeps a nonsingular minor using just different-color entries. For any separating cut delete from the minor the row of each internal label outside $S$ and the column of each internal label inside $S$. The surviving cut submatrix has rank at least $r$. Cutting at $X$ proves equality. $\square$

## From disjoint rectangles to a whole relation

Use the conventions and background results in the [overview](README.md). A supplied binary relation $M$ on a supplied set has a graph representation with one center per label, private tail and head copies attached to it, and edges from tails to heads for the entries of $M$.

**Rectangle theorem.** In a nonuniversal host, suppose the bipartite graphs of $M[A,B]$ for every disjoint pair of label sets have uniformly bounded rank-width. Then the graph representation of $M$ has uniformly bounded rank-width.

**Proof.** Clear the diagonal for now. Over $\mathbb F_2(t)$ take $D=M+tM^\top$. Cut-rank is symmetric since transposition corresponds to $t\mapsto 1/t$ and scaling. It is submodular since the rank of the span of the unit and $D$ columns with labels in $S$ equals $|S|+\rho_D(S)$, where $\rho_D$ is cut-rank. Each cut dominates both binary directional ranks, by evaluating minors at zero and using symmetry.

If there are rank trees for $D$ of bounded width, expand each leaf to its three copies. Across a cut respecting the triples the rank is at most the sum of the two directional ranks. Cuts internal to a triple cost at most three. This also permits arbitrary diagonal edges.

Otherwise there are arbitrarily large sets $W$ on which every disjoint equal-size pair has full separation rank. Here is the argument for this field. If every $k+1$ labels have a cut of rank less than the number of those labels on either side, recursively split $S$ of cut-rank at most $k$, starting at $V$. For $|S|>k$ choose $\rho_D(S)$ exterior columns $Z$ independent on $S$ and complete them to $k+1$ labels $W'$ with elements of $S$. Take the asserted cut. Neither side contains $S$ by independence of $Z$. For either side $B$, the columns in $Z\setminus B$ give $\rho_D(S\cup B)\ge |Z\setminus B|$. Hence
$$
 \rho_D(S\cap B)\le |Z\cap B|+\rho_D(B)
 \le |Z\cap B|+|W'\setminus B|-1\le k .
$$
At size at most $k$ split arbitrarily. This yields a rank tree of width at most $k$, proving the assertion by contraposition.

For any such pair $X,Y$ in $W$, use the two-color theorem and form the graph representation with monochromatic matrix entries omitted. Its rank-width is uniformly bounded by the joint width theorem applied to two disjoint rectangles and the private stars. These are supplied with unary marks, with a fixed menu even as the coloring varies.

For any cut of this graph of rank $q$ separating the indicated centers, at most $q$ centers on either side have a misplaced copy, by the identity submatrix from those centers to one such copy each. Move all copies to their centers, increasing rank by at most $4q$. The corresponding cut of the colored $D$ has rank at most $10q$ by adding the two directional matrices. Thus the graph has separation rank at least $|X|/10$. The bounded-width terminal criterion applied to the centers now implies universality, a contradiction. $\square$

The theorem only assumes control of tests on disjoint sets. In its recursive application the two arguments of $M$ refer to different roles that can occur together at a single child.
