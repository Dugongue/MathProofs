# Sharp column sparsity thresholds for marked retractions

Fix $k\ge1$, put $n=k+2$, and consider finite zero-one matrices with disjoint marked identity blocks of size $n$. Suppose each column has at most $s$ zeros. A marked column already needs $k+1$ zeros, so assume $s\ge k+1$. On the expected-cost sublevel $Y_t$ consider the degree spectrum of retractions onto the first disjoint-support sphere, as in [Spectra.md](Spectra.md).

For $0\le t<1/n$ put

$$
D=\left\lfloor\frac{s}{1-t}\right\rfloor-1.
$$

**Theorem.** At each fixed such level the possible spectra in $\mathbb Z^m$ are exactly the following.

| Condition | Possible spectra |
|---|---|
| $D=k$ | Only $\mathbb Z^m$ |
| $k+1\le D<2k$ | Empty or any affine lattice |
| $D\ge 2k$, $k$ even | Every computably enumerable subset |
| $D\ge 2k$, $k=1,3,7$ | Empty or any affine lattice |
| $D\ge 2k$, all other odd $k$ | Empty or any translate of a union of cosets of $2L$ inside a subgroup $L\le\mathbb Z^m$ |

All realizations can additionally have a bound on zeros per row depending only on $k$. At $t\ge1/n$ the answer is always empty, without any sparsity restriction.

For even $k$ and fixed rational $0\le t<1/n$, deciding existence is polynomial-time solvable when $D<2k$ and undecidable when $D\ge2k$. Thus the least column budget giving undecidability is

$$
\left\lceil (2k+1)(1-t)\right\rceil=
\begin{cases}
2k+1&0\le t<1/(2k+1),\\
2k&1/(2k+1)\le t<1/(k+2).
\end{cases}
$$

In particular for the two-sphere the budget drops from five zeros per column to four at $t=1/5$, before retractions disappear entirely at $1/4$.

## Necessity

The row complex of [Games.md](Games.md) has dimension at most $D$. Indeed uniform mass on any set of $r$ rows costs at least $1-s/r$ against every column. By [Spectra.md](Spectra.md) the spectra are obtained by taking maps of this complex to $S^k$ and fixing the target coordinate to degree one.

In dimension $k$ arbitrary prescribed sphere maps on the disjoint marks extend cell by cell by $(k-1)$-connectivity. For dimension below $2k$, the full degree vectors before taking the slice form a subgroup. Negation is by postcomposition. To add two vectors, pair the maps into $S^k\times S^k$ and apply cellular approximation. With the standard two-cell structure on each sphere the $(2k-1)$-skeleton of the product is the wedge. Folding that wedge adds the degrees, since its degree-$k$ class restricts to the generator on each summand. The degree-one slice is therefore empty or an affine lattice. All higher-dimensional restrictions follow from [Spectra.md](Spectra.md).

## Keeping the dimension and local size under control

The unrestricted constructions impose linear equations by $(k+1)$-cells, and the quadratic constructions additionally use $2k$-cells. We justify that the required finite simplicial models can be made with exactly these upper dimension bounds and with bounded local incidence.

Use arithmetic gates of bounded arity and coefficients. Large integral constants can be built from the target degree one by repeated addition and sign. Introduce separate copies for occurrences of any repeatedly used variable and impose equality along a chain of copies, retaining one original for any observed variable. The number of equations using any single sphere is now bounded by an absolute constant. In the purely linear case all new equations remain linear. For a parity condition use the quadratic gates modulo two from [Spectra.md](Spectra.md), with the copies still equated integrally.

Use disjoint simplex boundaries as spheres. Connect the participating basepoints of each equation to a fresh vertex by a star of edges. Cycles in this graph cause no extra degree conditions. For sufficiency send the graph to the basepoint. For necessity each equation's attaching map uses only its own star and participating spheres. The star is a tree, so the restriction to that local piece gives the original obstruction. This also works for linear equations on circles by reading a word in the loops. Isolated spheres cause no difficulty.

For each attaching map choose a fixed piecewise linear representative $f:S^{d-1}\to W$ into its local piece, where $d=k+1$ or $2k$. Use a mapping cylinder and cone. Here one must avoid increasing the dimension by taking unnecessarily large joins. A concrete model for the cylinder, with domain and target in separate coordinate spaces, is the compact semialgebraic image

$$
\{(u,ux,(1-u)f(x)):0\le u\le1,\ x\in S^{d-1}\}
\ \cup\ \{(0,0,y): y\in W\}.
$$

At zero the identifications are exactly those of the mapping cylinder. The dimension is at most $d$, since the parametrization for positive $u$ has dimension $d$ and the target has dimension at most $d$. The cone at the domain end has dimension $d$ as well.

For precision about the shared target triangulations one can equivalently use a piecewise linear mapping cylinder directly. For a simplicial $f$ order the domain vertices so their images are nondecreasing in the target order, breaking ties consistently. Over a domain simplex with ordered vertices $v_0,\ldots,v_b$ take the simplices on

$$
\{f(v_0),\ldots,f(v_j),v_j,\ldots,v_b\},\qquad 0\le j\le b,
$$

deleting repeated target vertices and using disjoint copies of source and target vertices. Take their faces and the original target. This finite complex has dimension at most $b+1$ over the simplex, hence at most $d$ overall. It suffices that the inclusion of the domain is homotopic to $f$ and the complex retracts to the target. Both follow by moving domain vertices one at a time in increasing order to their images. At each move the old and new images of every simplex together span a simplex, by the displayed rule, so linear interpolation gives the homotopy. The target remains fixed. A map of the target therefore extends across the attached cone precisely when its composite with $f$ is null. This model leaves every shared target simplex unchanged. Simplicial approximation of the attaching map requires only subdivision of its domain.

Use the latter finite construction for each local equation. There are only finitely many templates up to relabeling of the bounded number of variables and equation types, for fixed $k$. Each sphere participates in boundedly many templates. The resulting dimension bound is $k+1$ for linear constructions and $2k$ when quadratic gates are used. The number of simplices through any vertex is bounded in terms of $k$. Subdivide relative to the original sphere boundaries as in [Marked.md](Marked.md). Dimension and bounded incidence persist. Every nonface now contains a nonface pair or the full $n$ vertices of one marked or auxiliary sphere. Call the resulting complex $K$.

## Truncating the columns

Use rows for vertices but include as columns only nonempty faces of size at most $s$. Use cost zero for incidence and one otherwise. The marked facets are retained since $s\ge k+1$. The number of zeros per row is bounded by the incidence bound.

Every nonface of $K$ has game value at least $1/n$ by uniform mass on a small nonface. For a face $A$ of size $r$ the value is exactly $\max(0,1-s/r)$. Uniform mass gives the lower bound. For the upper bound choose a uniform subset of $A$ of size $\min(s,r)$ as the column. Each row of $A$ has the requisite expected cost. Consequently the row complex at $t$ is exactly $K$ whenever $\dim K\le D$. This proves all claimed realizations using [Spectra.md](Spectra.md). In the first row of the classification table just use disjoint marked spheres.

## Decision boundary

For fixed $k\ge2$ in the range $D<2k$ enumerate row faces of size at most $2k$. Their game values are rational linear-programming values. The row complex is therefore given in polynomial size and can be constructed in polynomial time. Retraction is equivalent to extending the identity on the marked row sphere to this complex. Use the stable-range polynomial-time extension theorem summarized by [Čadek, Krčál, Matoušek, Vokřínek and Wagner](https://arxiv.org/abs/1302.2370), with $(k-1)$-connected target and dimension at most $2k-1$.

For even $k$ and $D\ge2k$, directly encode an arbitrary integer polynomial equation in the bounded templates above and use only the target as a required mark. Feasibility is equivalent to the existence of an integer solution, which is undecidable by the negative solution of Hilbert's tenth problem. The templates can be fixed once for each dimension, and every assembly operation on them is finite and effective. This proves the decision boundary with both the column budget and the additional row bound.
