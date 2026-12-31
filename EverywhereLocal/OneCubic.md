# One cubic, one unipotent orbit and an undecidable primitive pairing

A rational subspace in a space with a lattice carries the intersection lattice. Asking a given integral linear form to take the value one on that lattice is a primitive pairing condition. We give a fixed geometric example in which **even the existence of global rational subobjects giving values 4 and 9 does not decide whether some subobject gives 1**.

The same question can be phrased using mixed Hodge structures, Galois representations at all primes together, or lines on a smooth projective hypersurface. Only one integral parameter varies. The underlying varieties, lattices and ranks are fixed.

## 1. The statement

Given any computably enumerable set $A\subset\mathbb N$, there is a smooth rational geometrically factorial affine cubic $C/\mathbb Q$ with the following data. Write $V$ for its first positive rational Betti homology, with a Tate twist normalizing the two weights to $-2,0$. Use the integral Betti lattice with the corresponding twist. Write $B_\mathbb Z$ for the intersection with the bottom weight and $h$ for a fixed positive integer. Choose an integral primitive covector $\varphi$ on $B_\mathbb Z$ and a fixed integral unipotent automorphism $U$ with $(U-I)^3=0$. Set $\varphi_t=\varphi U^t$. This is a family of tests on the lattice. The automorphism need not extend to a Hodge automorphism of $V$.

Consider rational mixed Hodge substructures $P\subset V$ of dimensions $1,h$ on the bottom and top weights. Set

$$
m_t(P)\mathbb Z=\varphi_t(P\cap B_\mathbb Z),\qquad m_t(P)\ge0 .
$$

For every $t\in\mathbb N$ the following assertions hold.

* There are $P_2,P_3$ with $m_t(P_2)=4$ and $m_t(P_3)=9$.
* There exists $P$ with $m_t(P)=1$ **if and only if** $t\in A$.
* Exactly the same statements hold if one requires in addition that the Betti subspace transported to étale homology be Galois invariant at every coefficient prime. Alternatively one may replace the Hodge condition by Galois invariance of the transported rational subspace at just one prime, keeping the two graded dimensions.

In particular the existence question over the integral lattice can be undecidable, even though a global rational subobject with primitive pairing over $\mathbb Z[1/2]$ and another over $\mathbb Z[1/3]$ always exist. At each $\ell$ one even has a global Galois-stable saturated lattice in the subobject giving a primitive pairing over $\mathbb Z_\ell$, by taking the intersection with integral étale homology. The witnesses may differ between primes. Over $\mathbb Z$ one asks for **one** rational subobject that passes at all primes.

One may take a single example representing a universal enumerable set of pairs under a fixed effective pairing of natural numbers. Then each enumerable set is obtained by restricting the integer parameter via its corresponding pairing map. The endomorphism algebra of the entire rational mixed Hodge structure is just $\mathbb Q$, as is the global Galois endomorphism algebra at each prime, even after finite extension of the number field. The first positive degree may be taken arbitrarily large.

## 2. A rational parameter variety with two permanent witnesses

By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www.scholarpedia.org/article/Matiyasevich_theorem), choose an integral polynomial $P_0(n,y)$ such that

$$
t\in A\quad\Longleftrightarrow\quad
P_0(t,y)=0\text{ for some integral tuple }y .
$$

To pass from nonnegative to integer unknowns, substitute a sum of four squares for each nonnegative unknown by Lagrange's theorem. Set

$$
D=P_0(n,y)(2w-1)(3w-1)
$$

and use the affine equation

$$
(1+D^2)(1-2s)=1 .
\tag{1}
$$

Over $\mathbb Q$ the affine scheme is a smooth geometrically integral rational variety. It is the graph of $s=D^2/(2(1+D^2))$ on the open $1+D^2\ne0$ of affine space. On integers (1) forces $D=s=0$, since the first factor is a positive integer dividing one. The factors involving $w$ never vanish at integers. Thus its integral fiber at $n=t$ is nonempty exactly for $t\in A$. Yet $y=0$, $s=0$ and either $w=1/2$ or $w=1/3$ give rational points of exact denominators two and three in every such fiber.

Take the projective closure $Y$ over $\mathbb Q$ in the coordinates of this affine presentation. Write $z_0$ for the homogenizing coordinate and $z_1$ for the coordinate of $n$. Embed $Y$ by **all** quadratic monomials, with one copy of each unordered pair, and denote the image by $X\subset\mathbb P(B_0)$. Equip $B_0$ with its coordinate lattice. A rational point has a primitive integral representative $z$ before this embedding, unique up to sign. After embedding its vector $v(z)=(z_i z_j)_{i\le j}$ is already primitive, since its entries include every square.

On this latter lattice take the linear functional with evaluation

$$
\varphi_t(v(z))=z_0^2+2(z_1-tz_0)^2 .
\tag{2}
$$

It is the orbit of the fixed primitive functional for $t=0$ under the integral transformation induced on monomial coordinates by $z_1\mapsto z_1-z_0$. Its third difference vanishes because the entries of its powers are polynomials of degree at most two. In particular $(U-I)^3=0$.

The value on the right of (2) is one precisely when $z_0=\pm1$ and $z_1=tz_0$. This excludes all points at infinity and makes every remaining affine coordinate integral. Conversely any integral affine solution with $n=t$ has this value. Clearing the two permanent denominators gives the values $4,9$ exactly. This proves the desired alternative on a fixed geometrically integral rational projective variety. The square and the factor two impose the integrality and the prescribed fiber with a single primitive test, without allowing points at infinity to supply false witnesses.

## 3. Transfer to a fixed cubic

Apply [Sections 1–8 of the cubic construction](Cubics.md) to this $X$, choosing any common degree for its homogeneous equations and preserving its given embedding. Dualizing the cohomological formula of Section 3 there and twisting by $-b-s'-1$, where $s'$ is the number of equations in the final flag, gives the relative homology extension

$$
0\longrightarrow B(1)\longrightarrow V
\longrightarrow (W\otimes A_0')\oplus T_0\longrightarrow0 .
$$

Here $A_0'$ denotes the whole arrow source of that construction and $h=\dim W$. The bottom lattice is exactly the torus loop lattice $\mathbb Z^b(1)$. Indeed the cochain identifications of [Sections 4–5 of the geometric construction](../ProjectiveSchemesAndLimits/Cubics.md) use integral Thom classes and the same normal frames in the comparison of flags. On complex points the affine bundle comparisons and the relative Thom isomorphisms work with $\mathbb Z$ coefficients. The diagonal into two copies has free cokernel identified by subtraction. The degree-zero combinations of marked points in relative homology form a free quotient, so the loop lattice is saturated. The use of rational averages in decomposing the quotient does not change the bottom lattice.

The original $B_0$ is a coordinate summand of $B$. Extend the functional by zero and the transformation by the identity on the complementary coordinates. Section 8 of the cubic construction identifies the rational Hodge subobjects of these graded dimensions with $X(\mathbb Q)$. Crucially the bottom line of the object for $z$ is the **original column line** $\mathbb Q v(z)$ in that coordinate summand. Thus its intersection lattice is generated by $v(z)$, with the common Tate generator understood.

In the path splitting, the same subspaces are stable at all primes. Indeed their top part is the full augmentation representation tensored with the solution line in the arrow source, and the common arrows take it into the bottom line. The path and root comparison in Section 7 there identifies these coordinates across realizations. Conversely stability at one prime forces the projectors and every arrow of Section 8 to preserve the subspace after scalar extension. These are rational linear conditions in those Betti coordinates, so the original rational subspace satisfies them as well and is a Hodge subobject. This uses the explicit roots and arrows alone. The general density statement for simultaneous realizations is unnecessary. The endomorphism assertions follow from Section 6 there. Equation (2) proves the theorem.

## 4. The same primitive test on projective lines

There is a fixed smooth projective hypersurface $H/\mathbb Q$ giving the same test in ordinary projective geometry. Use [Theorem 1 and Corollary 6 of the curve construction](Curves.md) with $S=X\times\mathbb P^1$ in its Segre embedding, using the existing quadratic embedding of $Y$. It contains no line in the $X$ factor because the hyperplane bundle is a square. All geometric lines on $H$ are the fibers, and their parameter scheme is $X$.

Use the ambient coordinate lattice containing the coordinate summand $B_{0,\mathbb Z}\otimes\mathbb Z^2$. For a rational projective line on $H$ take the saturated rank-two lattice of its vector plane. Its image under $\varphi_t\otimes 1_{\mathbb Z^2}$, extended by zero on the extra coordinates, is

$$
\big(z_0^2+2(z_1-tz_0)^2\big)\mathbb Z^2 .
$$

Indeed the plane lattice equals $v(z)\otimes\mathbb Z^2$ by primitivity. Hence two lines always have images $4\mathbb Z^2$ and $9\mathbb Z^2$. Existence of a line mapping onto the entire lattice is equivalent to $t\in A$. The integral structure here is the fixed ambient coordinate lattice. No good-reduction assumption on a projective model is needed.
