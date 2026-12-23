# When ambiguity itself interprets a matroid

All graphs are finite and simple. MSO quantifies over vertices and vertex subsets. Vector spaces are binary, and a word is identified with its support.

## A sufficient condition

Let a fixed MSO formula with finitely many unary parameters define a relation $C$ on subsets of two disjoint marked sets $X,Y$ in input graphs. Suppose that on a sequence of intended assignments, for binary matrices $D$ with rows $Y$ and columns $X$ and subspaces $K$ on $Y$, one has

$$
 C=\{(x,Dx+k): x\in\mathbb F_2^X,\ k\in K\}.
$$

Neither $D$ nor a basis of $K$ has to be supplied to the logic. Write $C_0$ for the graph of $D$. For a code $L$ let $b(L)$ be the branch-width of its binary matroid of dependencies, minus one. For positive integers $h$ put

$$
 s_h(K)=\dim\langle k\in K:|\operatorname{supp}k|<2h\rangle .
$$

**Theorem.** Ordinary MSO on the ambient input class is undecidable if along a sequence of intended assignments and choices of $h$ the quantity

$$
 \frac{b(C_0)-s_h(K)}{1+|Y|/h}
$$

is unbounded above. In fact this quotient is at most $\max(b(C),b(K))$. We take both ground sets for width computations to have at least two elements.

In particular suppose $|Y|$ tends to infinity and $b(C_0)\ge c|Y|$ for a fixed $c>0$. It suffices that for every fixed $h$ the rank $s_h(K)$ is $o(|Y|)$. This follows by taking $h$ successively larger and choosing a sufficiently late instance for each. Diverging minimum nonzero weight in $K$ suffices, even without an a priori bound on its dimension. The zero code has infinite minimum nonzero weight.

## Proof

For each code $L$ on $E$ take any matrix of kernel $L$ and its column matroid. A set is dependent exactly when it contains a nonzero word of $L$. Thus an MSO definition of code membership gives the dependence predicate in matroid MSO. Guard all assignments by requiring disjoint marked domains, zero membership and closure under symmetric difference, expressible by set quantification and pointwise Boolean operations. Both $C$ and $K=\{y:(0,y)\in C\}$ then always yield binary matroids. Even unintended assignments are safe. A common theory query on all resulting matroids translates by universal quantification over guarded assignments, relativizing all variables to the ground set. By [Hliněný's decidability converse for representable matroids](https://www.fi.muni.cz/~hlineny/papers/matr-mso-decid3.pdf), decidability on the input class therefore bounds both widths uniformly. No restriction to a potentially undefinable witness subclass is used.

For $A\subseteq E$ write $L[A]$ for the subcode supported inside $A$. The cut connectivity without the additive one is

$$
 \lambda_L(A)=\dim L-\dim L[A]-\dim L[E\setminus A].
$$

Indeed the rank on $A$ is $|A|-\dim L[A]$. The width $b(L)$ minimizes the maximum connectivity over edge cuts of a subcubic tree with leaves $E$. If $L_0\subseteq L$ has codimension $r$, then $\lambda_L(A)\ge\lambda_{L_0}(A)-r$ since on each side the supported subspace gains at most $r$ dimensions. Thus $b(C_0)\le b(C)+\dim K$.

Root a minimizing tree for $K$ by subdividing an edge. Working upwards, detach a residual subtree as soon as it has at least $h$ original leaves, unless already at the root. For $h\ge2$ the two residual children have fewer than $h$ leaves each. For $h=1$ each original leaf is detached separately. Every piece including the final remainder thus has fewer than $2h$ original leaves. At most $|Y|/h$ edges were cut. For each such original split $A,Y\setminus A$, impose on a word of $K$ that its two restrictions extended by zero belong to $K$. This costs at most $b(K)$ dimensions by the connectivity formula.

There is a subtlety with multiple splits. For any one piece, the sides facing away from it at its incident cut edges are pairwise disjoint and cover all leaves outside the piece. Subtracting the corresponding restrictions from the word leaves its restriction to the piece, still in $K$. Hence the intersection of all imposed subspaces lies in the span of the short words. Consequently

$$
 \dim K\le s_h(K)+ b(K)|Y|/h.
$$

Combining gives the claimed bound and the theorem. $\square$

## Circle targets

Take any connected graph $F$ with a spanning tree $Y$, and let $X$ consist of its other edges. The tree-path matrix $D$ has a one at $(y,x)$ exactly when the tree path joining the ends of $x$ uses $y$. Then $C_0$ is the cycle space of $F$. Each column together with its indexing edge gives a fundamental cycle, and subtracting these from an even subgraph leaves an even forest, necessarily empty.

This $D$ occurs as the cross adjacency of a circle graph. Root the tree and place one small arc per vertex in preorder, leaving gaps. Each tree edge specifies the interval occupied by its descendant subtree. Place a chord cutting off exactly that interval of vertex arcs. Nested or disjoint intervals admit nested or disjoint cuts by separating coincident ends in containment order. Draw each remaining edge as a chord with ends inside the corresponding vertex arcs, all endpoints distinct. A crossing with a tree chord is exactly separation by the tree edge. Crossings between remaining chords do not matter.

For example take $F=K_n$. Then $b(C_0)$ grows linearly in $|Y|=n-1$. Indeed some edge of any decomposition tree splits the $m=\binom n2$ leaves into parts each of size at least $m/3$, by moving toward any side larger than $2m/3$ until none exists and choosing a largest incident part. A simple graphic edge set of rank $r$ has at most $\binom{r+1}2$ edges by summing the component bounds. Both parts thus have rank at least $n/\sqrt 3-O(1)$, giving connectivity at least $(2/\sqrt 3-1)n-O(1)$.

The [vertex-minor theorem of Geelen, Kwon, McCarty and Wollan](https://arxiv.org/abs/1909.08113) guarantees these targets in classes of unbounded rank-width. To apply the theorem with an MSO-definable linear enclosure of the original adjacency graph space, guess the local invertible two-bit maps witnessing a vertex-minor, impose zero first coordinates off $X$, and project the second coordinates to $Y$. Indeed a local complementation at $v$ with current adjacency $A$ and $a=Ae_v$ takes $(x,y)$ to $(x+e_v y_v,y+\operatorname{diag}(a)x)$, which by multiplication sends $y=Ax$ to the graph of $A+aa^\top+\operatorname{diag}(a)$. Deletions can be postponed to the end. The composite maps are selected from six possibilities per vertex using unary colors. The projected relation contains $C_0$, so linearity gives exactly the required cosets of its zero fiber.

The unresolved point is control of short ambiguities. For example the full relation has $K=\mathbb F_2^Y$ and all ambiguity is generated by singletons. Existence of a circle vertex-minor alone supplies no short-word estimate for a specified enclosure.
