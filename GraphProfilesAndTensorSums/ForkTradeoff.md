# When the optimized Weisfeiler–Leman bound costs one more dimension

Use the three parameters of [Kalampakas, Sections 6–7](https://arxiv.org/abs/2610.10800), with notation as in [Exact possibilities for rank-width and minimum fork load](ForkLoad.md). Thus
$$
 k=\min_D w(D),\qquad L=\min_D\ell(D),\qquad
 d^\star=\min_D\max\{\ell(D)+1,2w(D)+2\},
$$
where $w$ is the largest binary cut rank and $\ell$ the largest sum of the three incident cut ranks. All minima range over rank decompositions of the graph. Here $d^\star$ is an upper bound from a specific method for identification by Weisfeiler–Leman refinement. We classify this numerical bound, without asserting that the actual dimension attains it.

**Theorem.** For every possible pair $(k,L)$ the complete list of values of $d^\star$ is as follows.

* If $L=2k$, then $d^\star=L+2$.
* If $L>2k$, then $d^\star=L+1$ is always realizable. The other value $L+2$ is realizable exactly when
$$
 L=4r,\qquad r\ge2,\qquad 4r/3<k<2r
$$
for an integer $r$.

All triples occur on connected graphs. In particular even knowing both minimum width and minimum load does not determine the optimized bound. The smallest ambiguous pair is $(3,8)$.

## 1. Necessity

The inequalities $2w(D)\le\ell(D)\le3w(D)$ give $L+1\le d^\star\le L+2$. When $L=2k$, every tree has $2w(D)+2\ge L+2$. When $L>2k$, the simultaneous minimizers constructed in the [fork load note](ForkLoad.md) give examples with $d^\star=L+1$.

Suppose now $L>2k$ but $d^\star=L+2$. Every load-minimizer must then have width exactly $h=L/2$, an integer, since a smaller width would give the other value. We have $k<h$ and $3k>L$, the latter because otherwise a width-minimizer would also minimize load.

The rotation argument of Section 1 of the fork load note applies with $h$ in place of $k$, even though the graph has smaller rank-width. Namely, suppress the root and choose among load-minimizers one with the fewest rank-$h$ edges. Around such an edge each pair of hanging branch ranks sums to $h$ by subadditivity and the load cap. Regrouping the two smaller branches against the two larger ones still has load at most $2h$. Hence the middle rank must stay $h$, forcing all four hanging ranks to be $h/2$. Consequently $h=2r$, and $r\ge2$ follows already from $4r/3<k<2r$ with $k$ integral.

## 2. A binary vector configuration

For each $r\ge2$ and each integer
$$
 \left\lceil\frac{r+1}{3}\right\rceil\le s\le r-1
$$
choose a set $X$ of nonzero vectors of $\mathbf F_2^r$ containing a basis and its sum, with
$$
 \min_{X=X_1\sqcup X_2\sqcup X_3}\max_i u_i=s,
 \qquad u_i=\dim\langle X_i\rangle .
 \tag{1}
$$
Parts may be empty. To see existence, start with the indicated $r+1$ vectors. Every proper subset is independent, giving the lower endpoint by equalizing the part sizes up to one. Add the remaining nonzero vectors one at a time. The minimum cannot decrease and rises by at most one per step. For the full set the minimum is $r-1$. Three hyperplanes through a common codimension-two space cover the vector space by projection to the binary plane. Three subspaces of dimension at most $r-2$ cannot cover all nonzero vectors by cardinality.

In every partition with all $u_i<r$ one has
$$
 \sum_i u_i>r.
 \tag{2}
$$
Indeed equality would mean the three spans form a direct sum. The minimal dependence of the basis and its sum would then be entirely in one part, forcing that part to span.

## 3. The graph and the two decompositions

Take three paths $A,B_1,B_2$ of common odd order $m>4(4r+1)(r+2)$. Label their vertices periodically by the $r$ standard basis vectors in order along each path. Use $X$ as a fourth part, with each vector labeling a vertex and no edges within it. Between the parts in the row $(A,X)$ and the parts in the column $(B_1,B_2)$ use the binary bilinear pairings given by the block matrix
$$
 \begin{pmatrix}
 I&I\\ I&S
 \end{pmatrix},
$$
where $S$ and $I+S$ are invertible. For instance use multiplication by a field element outside $\mathbf F_2$ in $\mathbf F_{2^r}$. Add no other edges. The graph is connected because the paths are connected and every label of $X$ has a nonzero pairing with some basis vector of $B_1$.

On the level of the four label spaces every two-against-two crossing matrix is invertible. For the displayed grouping this follows by block subtraction. For either mixed grouping it uses the invertibility of the two relevant individual blocks. In particular, using a full label space and a subspace of dimension $u$ on one side against the two other full label spaces on the opposite side gives rank $r+u$.

First group $(A,X)$ against $(B_1,B_2)$ at a central edge. Use consecutive combs for the three paths and any comb for $X$. Whole parts have rank $r$. A prefix of a path has rank at most $r+1$ by the one extra crossing path edge. Subsets of $X$ have rank at most $r$. Thus the largest load within any comb is at most $2r+3\le4r$. The central edge has rank $2r$ and the maximum load is $4r$.

For a second decomposition take a partition from (1). Make three branches at one vertex, each comprising a different whole path and one $X_i$, with combs as before. Empty parts need no branch of their own. The cut of each branch has rank at most $r+u_i$ by its row labels. All other edges have rank at most $r+1$, so this tree has width at most $r+s<2r$.

## 4. Why no tree attains both minima

Consider any decomposition of width less than $2r$. At every cut, on each path there are at most $4r$ changes of side. Indeed the crossing edges of that path form a forest of paths with a matching of at least half their edge count. The corresponding square crossing submatrix has full rank because a forest has at most one perfect matching. Thus a side holding at least one quarter of a path contains an interval of length at least $r+2$. In particular it contains all basis labels represented by vertices **with both path neighbors on that same side**. Using these representatives also when the path occurs on both sides makes every internal path entry across the cut zero in our selected submatrices.

Choose a centroid in the decomposition tree for the leaves of each path, so that no branch there holds more than half of those leaves. Take the median $v$ of the three centroids, allowing coincidences. It is an internal vertex. Each branch at $v$ contains at most one of the centroids strictly inside it. Mark the branch toward a centroid different from $v$ for its path. That branch holds a strict majority of the path by oddness. For a path with centroid equal to $v$, mark **all** branches holding at least one quarter of the path. At least two branches are then marked for that path, and the complement of each branch holds a strict majority of that path.

Write $X_i$ for the vertices of $X$ in branch $i$, with $u_i$ as in (1). Every branch with a mark has cut rank at least $r+u_i$. Indeed choose a marked path, taking the one with centroid strictly inside if there is one. The other two paths have strict majorities on the opposite side. The chosen path and $X_i$ against those other two paths give the claimed rank by Section 3.

We show that every branch has a mark. Otherwise the other two branches each carry a mark for every path centered at $v$, and each contains at most one of the other centroids. Thus both carry at least two marks. Consider the edge cut of one of these two branches. On each side at least two of the three paths have a full set of available basis representatives. Together the two sides account for all three paths.

* If $B_1,B_2$ are both available on the same side, call it the first side. Some $B_j$ is also available on the other side. Write $u,u'$ for the ranks of the $X$ portions on the first and second sides. If $A$ is available on the second side, the two first-side $B$ parts give rank $r+u'$ against $A$ and the second-side $X$ portion. The first-side $X$ portion gives another $u$ against the available second-side $B_j$. The ranks add because the $B$-to-$B$ and $X$-to-$(A,X)$ entries vanish on these representatives. If $A$ is available only on the first side, its rows together with the first-side $X$ rows instead give rank $r+u$ against **both** opposite $B$ parts if available. When only one opposite $B$ part is available, this case cannot arise, since the second side needs at least two available paths. The two first-side $B$ parts then give another $u'$ against the opposite $X$. In all cases the total is at least $r+u+u'\ge2r$.
* Otherwise $A$ occurs on both sides together with a different $B$ part on each side. The two opposite $A$-to-$B$ pairings give rank $2r$, since the selected $A$-to-$A$ and $B$-to-$B$ blocks vanish.

Both cases contradict the width assumption. Thus all three branches are marked. Their inequalities give
$$
 w(D)\ge r+\max_i u_i\ge r+s,\qquad
 \ell(D)\ge3r+\sum_i u_i>4r,
$$
where $u_i<r$ follows from the assumed width, so (2) applies.

Every tree of width at least $2r$ already has load at least $4r$. Together with Section 3 this proves
$$
 (k,L,d^\star)=(r+s,4r,4r+2).
$$
As $s$ ranges through (1) this realizes exactly the remaining triples.
