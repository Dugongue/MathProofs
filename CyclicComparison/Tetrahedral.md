# Cyclic comparison in dimension six with tetrahedral three-faces

**Theorem.** Let $P$ be a convex six-polytope whose three-faces are tetrahedra. If it has at least as many facets as the cyclic polytope $C(6,n)$, $n\ge 7$, then it has at least as many faces in each dimension as $C(6,n)$.

This is a restricted case of Kalai's generalized upper bound conjecture [1, Conjecture 4.2]. The proof also works for finite Eulerian lattices of rank seven whose three-faces are tetrahedra, provided that in every facet $H$ each vertex figure of $H$ with $a$ vertices has at least $4a-10$ edges. In particular this includes all simplicial Eulerian lattices in that rank. It does not treat arbitrary Eulerian lattices as in [1, Conjecture 4.3].

## A facet estimate

The extra condition holds for the polytope in the theorem by the lower bound theorem for edges of a four-polytope with triangular two-faces. Indeed, Whiteley's rigidity theorem [2] gives infinitesimal rigidity of its graph in four dimensions, so the rigidity matrix has rank $4a-10$.

Write $v,e,t,u,m$ for the face numbers in dimensions zero to four in a facet $H$. Write $I$ for the number of vertex to four-face incidences within $H$. Euler's relation in $H$ and its vertex figures gives
$$
v-e+t-u+m=2,\qquad 2e-3t+4u-I=0.
$$
Hence $I-4m=t-2e+4v-8$. Summing the edge bounds for the vertex figures gives $3t\ge 8e-10v$. Each vertex figure has at least five vertices and $v\ge 6$, so $e\ge 5v/2\ge 2v+3$. Thus $t\ge 2e-2v+2$ and
$$
I-4m\ge 2v-6.
$$
The minimum vertex counts used here also follow for Eulerian lattices by induction on rank. Every interval is atomistic by the Möbius crosscut formula, so a coatom has an atom outside it.

## The global inequality

Use $f_i$ for the face numbers of $P$, $J_i$ for its number of vertex to $i$-face incidences and $B=f_1-f_0$. Summing the facet estimate, since each four-face lies in exactly two facets, gives
$$
J_4-4f_4\ge J_5-3f_5 .
$$
Euler's relations globally and at vertices are
$$
f_3=f_2-B+f_4-f_5,\qquad 2f_0=2f_1-3f_2+4f_3-J_4+J_5 .
$$
Substitution yields
$$
f_2\ge f_5+2B,\qquad f_4\ge 3f_5,\qquad f_3\ge 3f_5+B,
$$
where the second inequality counts at least six four-faces per facet. All three are equalities for simplicial six-polytopes.

## A triangle estimate

For a simple graph of minimum degree at least six with $B$ edges in excess of its number of vertices, define $x\ge 7$ by $B=\binom x2-x$. We claim its number of triangles is at most $\binom x3$.

First suppose it is connected. Fix a vertex $z$. While some vertex is not adjacent to $z$ (other than $z$ itself), choose a neighbor $w$ of $z$ with neighbors outside the closed neighborhood of $z$. Transfer all edges from $w$ to those outside neighbors to $z$ instead. The graph stays connected. Every lost triangle through $w$ gives a distinct new triangle through $z$ on the same other two vertices. This ends with $z$ universal. Deleting it leaves $B+1=\binom{x-1}2$ edges, hence at most $\binom{x-1}3$ triangles by the Lovász form of the Kruskal–Katona theorem. The triangles through $z$ add $B+1$, proving the claim.

For several components add the bounds obtained separately. Indeed the ratio
$$
\frac{\binom x3}{\binom x2-x}=\frac13\left(x+\frac{2}{x-3}\right)
$$
is increasing on $x\ge 7$, and $B$ is additive.

## Comparison

The graph of $P$ has minimum degree at least six. Distinct triangular two-faces give distinct graph triangles since a face is determined by its vertices. Consequently
$$
f_5\le \binom x3-2B = x(x-4)(x-5)/6.
$$
The right hand side is strictly increasing on $x\ge 7$. For $C(6,n)$ it is attained at $x=n$ by neighborliness and the simplicial equalities. Thus $x\ge n$ and $B\ge\binom n2-n$. Also $f_0\ge x$ by the simple graph edge bound, and $f_1=B+f_0\ge\binom n2$. The other comparisons now follow from the global inequalities.

## References

1. J. Hinman, *Face Numbers of Shellable CW Balls and Spheres*, arXiv 2409.08427, Section 4.
2. W. Whiteley, *Infinitesimally rigid polyhedra. I. Statics of frameworks*, Transactions of the American Mathematical Society 285 (1984), 431–465.

The question was identified through *Solved conjectures*, issue 3342. This restricted comparison is a written proof without formal verification or a claim of priority.
