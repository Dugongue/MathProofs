# The exact order of Gromov–Hausdorff distortion with few distances

Let $\mathcal D_m$ consist of all isometry classes of nonempty finite metric spaces with at most $m$ distinct positive distances, equipped with Gromov–Hausdorff distance. The cardinalities need not be bounded. For $m\ge1$,

$$
\boxed{\quad c m/q\le c_q(\mathcal D_m)\le C m\qquad (1\le q<\infty).\quad}
$$

Here $c_q$ is least distortion into $L_q$. In particular the Hilbert distortion is of order $m$. The same bounds hold if every space is required to have diameter exactly one. For the lower bound at sufficiently large $m$ all spaces used can even have the same number of points, at most $\exp(Cm)$.

The upper bound is [the nested threshold theorem](QuadraticGH.md) followed by the isometric embedding of a separable Hilbert space into $L_q$ by normalized Gaussian linear functionals. For the lower bound we use a finite metric realization that keeps the number of distinct distances under control. For comparison with the different problem of bounding the number of points, see [Zava](https://doi.org/10.2140/agt.2025.25.5153) and [finite Gromov–Hausdorff geometry](FiniteGromovHausdorff.md).

## 1. A distance-preserving construction

Suppose a finite metric space $(M,d)$ with $N\ge2$ points has diameter $D$ and $l$ distinct positive distances. It embeds **isometrically** into $\mathcal D_{l+2}$, with each image space of cardinality $N+5$ and diameter $16D$.

Use a tree on $N+5$ vertices formed by joining three paths of lengths $1,2,N+1$ at one common endpoint. It has no nonidentity automorphism, since its unique branch point is fixed and all arm lengths are distinct. Index $N$ distinct tree edges by the elements of $M$. For $x\in M$ define the space $X_x$ on the vertices by assigning the following distances to distinct vertices.

* On the edge indexed by $v\in M$ use $8D+2d(x,v)$.
* On other tree edges use $8D$.
* On every nonedge use $16D$.

These arrays are metrics since every nonzero entry belongs to $[8D,16D]$. They have exactly the asserted common diameter and at most $l+2$ positive distance values.

The identity correspondence between $X_x$ and $X_y$ has distortion exactly

$$
2\max_{v\in M}|d(x,v)-d(y,v)|=2d(x,y),
$$

by the triangle inequality and evaluation at $v=x$. A correspondence failing to be bijective identifies two distinct vertices on one side, incurring distortion at least $8D$. A nonidentity bijection must send a tree edge to a nonedge, incurring distortion at least $6D$. Since Gromov–Hausdorff distance is half the minimum correspondence distortion, the claimed isometry follows. Rescaling every array by the same factor gives diameter one while preserving distortion of the embedded metric.

## 2. A metric with few distances and linear distortion

Take a large integer $r=m-2$. As in [finite subgroup witnesses, Sections 2 and 3](FiniteTorusWitnesses.md), choose a binary linear code $C_0$ of dimension $\lfloor r/2\rfloor$ whose dual has minimum nonzero weight at least $\eta r$ for an absolute $\eta>0$. Indeed the probability of any fixed nonzero vector belonging to a uniformly random dual code is at most $2^{-\lfloor r/2\rfloor}$, and the number of words of weight at most $\eta r$ is at most $2^{r/4}$ for small $\eta$.

Give $M=\mathbb F_2^r/C_0$ the quotient Hamming metric. There are at most $r$ positive distances, since distances are integers from zero to $r$. The same binomial estimate shows that independent uniform points have distance at least $\eta r$ with probability at least half. The coordinate walk has spectral gap at least $2\eta$, since on a character indexed by $w\in C_0^\perp$ its eigenvalue is $1-2\operatorname{wt}(w)/r$. The median and level-set estimate in the cited proof bounds the $L_q$ mean pair separation of every $L_q$ map by $Cq$ times the $L_q$ mean coordinate-step separation. A noncontracting map therefore has Lipschitz constant at least $c r/q$. Section 1 places this metric, up to a common scale, inside the diameter-one subspace of $\mathcal D_m$ on at most $2^r+5$ points per space.

For bounded $m$ the lower bound follows from distortion at least one. At $m=1$ the diameter-one spaces are the equilateral spaces of distinct cardinalities at least two. They are mutually at distance $1/2$. In particular a finite-dimensional Euclidean target cannot work for this unrestricted-cardinality theorem, already at $m=1$.

