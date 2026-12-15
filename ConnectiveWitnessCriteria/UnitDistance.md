# Finite geometric obstructions to a coloring

Fix positive integers $d,k$ and $n>k$. A proper coloring of $\mathbb R^d$ must separate points at distance one. An obstruction requires geometric feasibility and coloring **infeasibility** on the same points.

## 1. The quantifiers

For $x_1,\ldots,x_n\in\mathbb R^d$ put
$$
 f_{ij}(x)=\|x_i-x_j\|^2-1,\qquad
 F_{n,k}(x)=\sum_{\pi}\prod_{\substack{i<j\\i,j\text{ in one block of }\pi}} f_{ij}(x)^2 ,
$$
summing over partitions of the labels into at most $k$ nonempty blocks. The empty product is one.

**Theorem 1.** The following are equivalent.

1. There exists a set of at most $n$ points in $\mathbb R^d$ admitting no proper $k$-coloring.
2. $F_{n,k}$ has a real zero.
3. It has a real zero with $x_1=0$ and $\|x_i\|\le n-1$ for all $i$.
4. It has a zero over the real algebraic numbers.
5. The normalized symmetric rank-one section for $F_{n,k}=0$ has a real point.

**Proof.** Each summand is nonnegative. It vanishes precisely when the corresponding partition has a monochromatic unit pair. Repeated points cause no false obstruction, since a coloring of the image pulls back to the labels and a label coloring restricts to representatives. They allow padding a smaller witness.

Some connected component of the unit graph must itself lack a coloring, since components can be colored independently. Retain it, translate one vertex to zero and pad with copies of it. Paths of at most $n-1$ unit edges give the radius bound. The assertion over real algebraic numbers follows by transfer for real closed fields, since the finite existential formula has rational coefficients.

For the last equivalence introduce a variable for each intermediate sum or product, making all relations at most quadratic. Replace $z_i z_j$ by $Z_{ij}$ and $z_i$ by $Z_{i0}$. Impose the resulting linear constraints, $Z_{00}=1$, symmetry and the two-rowed minors. They force $Z_{ij}=Z_{i0}Z_{j0}$, and evaluation gives the inverse. $\square$

By the compactness argument of de Bruijn and Erdős, failure on the entire space is equivalent to these conditions for **some** finite $n$. The product of finite color sets over all points is compact. The condition at each unit pair is closed. If every finite point set is colorable, every finite collection of conditions holds simultaneously at some coloring, so all hold at once. Thus the graph on real algebraic points has the same chromatic number as the full graph. Finiteness follows by coloring small half-open grid cubes periodically, with cube diameter below one and separation between distinct same-colored cubes above one.

## 2. Stability with a bound on the number of points

Define
$$
 \rho_{d,k}(n)=\inf_x \max_{\pi}
 \min_{\substack{i<j\\i,j\text{ in one block of }\pi}}
 |f_{ij}(x)|.
$$
The inner sets are nonempty by $n>k$. For fixed $x$ the expression is the least tolerance $\epsilon$ for which the graph joining all pairs with $|f_{ij}|\le\epsilon$ cannot be colored with $k$ colors.

**Theorem 2.** The infimum is attained and is a nonnegative real algebraic number. It is zero exactly in Theorem 1. It is nonincreasing in $n$.

**Proof.** The coincident placement gives tolerance one. For any obstructing placement of tolerance at most one, retain a connected obstructing component, translate and pad as before. Edges have length at most $\sqrt2$, so the infimum is unchanged on the compact region of radius $(n-1)\sqrt2$. A finite maximum of finite minima of continuous functions is continuous. Hence a minimum exists. Its value is a uniquely defined real number in the first-order language of ordered fields over the rationals, so is algebraic by real closed field transfer. Padding proves monotonicity. $\square$

## 3. Why the order of limits matters

For the line with two colors and $n\ge3$ put $s=\lfloor(n-1)/2\rfloor$. Then
$$
 \boxed{\rho_{1,2}(n)=\frac{(s+1)^2-s^2}{(s+1)^2+s^2}.}
$$

Indeed a graph failing two-colorability contains a simple odd cycle, as follows by trying to color by parity of distance from a root in each component. At tolerance $\epsilon<1$ every step has absolute length between $a=\sqrt{1-\epsilon}$ and $b=\sqrt{1+\epsilon}$. In an odd cycle of length $2t+1$ with $t\le s$, one sign occurs at least $t+1$ times. Closure on the line gives $(t+1)a\le tb$ and hence $(s+1)a\le sb$. Solving yields the stated lower bound.

At equality take $s+1$ positive steps of size $a$ followed by $s$ negative steps of size $b$. The walk closes. No internal point is repeated, since $b/a=(s+1)/s$ in lowest terms forbids a shorter nonempty balanced segment. This gives the required odd cycle. Pad to $n$ if necessary.

Thus $\rho_{1,2}(n)$ tends to zero while no finite $n$ gives zero. Indeed $x\mapsto\lfloor x\rfloor\bmod 2$ colors the exact unit graph. Arbitrarily accurate approximate obstructions of increasing size therefore do not suffice even on the line. For the plane and six colors this reduction would require zero at a finite size, or a separate argument controlling size uniformly.
