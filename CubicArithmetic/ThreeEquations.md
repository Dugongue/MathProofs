# Three biaffine equations over the rationals

Let $x,y$ be two vector blocks of arbitrary finite lengths. Impose $m$ equations affine in each block separately, written $A(x)y=b(x)$ with affine entries, and one condition $G(x,y)\ne0$ of arbitrary degree. Products combine finitely many such conditions. Include denominators of rational output maps in $G$. Call the reduced geometric Zariski closure of the rational solutions the rational closure.

**Theorem 1.** For $m=1,2,3$ the sharp upper bounds for the number of irreducible components of the rational closure, and for the size of any finite rational image, are respectively **2, 4, 18**. For three equations and polynomial outputs the sharp finite bound is **16**. Four equations already admit a finite linear image of size at least 24.

**Theorem 2.** For three equations the following tasks are Turing equivalent.

* Decide existence under the stated nonvanishing condition.
* Determine the full rational closure, including the closures of images under specified rational maps.
* Decide rational existence on a smooth plane cubic presented by a three by three linear determinant, on an affine chart with arbitrary polynomial nonvanishings.

In particular the decision conclusion follows from the plane-curve input of [Astra, Appendix D, Proposition D.3](https://github.com/elliotglazer/astra-6-3-math/blob/cubic-surfaces-v1.0.0/cubic-surfaces/manuscript/cubic-surfaces.pdf) with its rank test, independently of the cubic surface argument. One may instead use Theorem III and [the cubic closure reduction](CubicImages.md). The equivalences and bounds do not require either decision assertion.

## One affine slice per rank

Suppose the output has finite image. At a fixed feasible $x$ it is constant on the permissible part of the affine solution fibre by density and irreducibility. Sort witnesses by $r=\operatorname{rank} A(x)$. Choose one witness for each value in a given rank. There is one rational affine slice $y=c+Ut$ with $r$ parameters meeting every selected fibre in a unique permissible point. Indeed independence of the columns of $A(x)U$ and nonvanishing at the resulting solution are open conditions on $(c,U)$. Each is attainable together for a single witness by taking its offset and a complement to the kernel. Finitely many such opens intersect. One common choice of $r$ linear combinations of the rows gives an invertible pivot at all these witnesses by the same argument.

Use the slice with that pivot required invertible and retain all equations and the guard. It can include additional solutions of higher rank, which are genuine solutions. Rank zero gives a linear system in $x$, contributing at most one value. Rank $m$ gives a graph on an open in affine space by Cramer's rule, again at most one. Rank $m-1>0$ gives a graph on the single equation

$$
F(x)=\det[\,A(x)U\ \ b(x)-A(x)c\,]=0
$$

with nonvanishings after clearing denominators. Its degree is at most $m$. The quadratic bound is two and the cubic bound is 16 by [Cubic images](CubicImages.md). This settles the first two row counts.

For $m=3,r=1$ the slice gives three linear equations in $x$ with coefficients affine in the scalar $t$. If generically inconsistent, a nonzero augmented minor of size at most three must vanish for consistency. Otherwise choose a generic pivot of size $k\le3$. Away from its at most $k$ roots the solution is a rational family with free coordinates, contributing at most one value. Each exceptional rational fibre gives at most one further value. Thus four suffice.

## Why the counts do not add independently

Suppose rank two contributes more than three values. The common slice then forces $F$ to be an irreducible cubic whose homogenization, after quotient by its translation directions, defines a smooth plane cubic with finite rational locus. This follows from the decomposition in [Cubic images](CubicImages.md).

No rank-one witness can coexist. Otherwise choose the slice also satisfying $A(x_1)U\ne0$ at one such witness. Its augmented matrix in the determinant has rank one there by consistency. In the homogenized linear matrix $D$ this gives a singular point $v$ of the cubic, hence a vertex direction since the quotient is smooth. By constant row and column changes set $D(v)=e_{11}$. The derivative along $v$ vanishes identically, so the lower right two by two block has identically zero determinant. A linear space of singular two by two matrices has a common kernel or a common left kernel. Indeed, starting with one rank-one matrix, every other rank-one matrix must share its image or kernel, and the two exclusive cases cannot coexist by taking their sum. After basis changes in the block, a row or column of that block vanishes. Expanding the full determinant along it contradicts irreducibility.

Thus at most $1+16+1=18$ values occur in this case. Otherwise at most $1+4+3+1=9$ occur.

For a polynomial output, a permissible rank-zero witness $x_0$ forces constancy. The output is constant on the entire fibre there by polynomial continuation. Join any permissible $(x,y)$ to $(x_0,y)$ by the line with $y$ fixed. The equations persist and the guard is generically nonzero, so the output is constant along that line.

It remains to consider more than three rank-two values together with a rank-three witness. The rank-three solution family is irreducible, being an affine bundle over an open, and its permissible rational points are dense by Cramer charts. Thus the polynomial is constant on that whole family. If rank three occurred anywhere on the geometric rank-two slice graph with pivot and guard open, it would occur densely there by irreducibility of $F$, forcing constancy on the graph. Consequently all maximal minors of $[A\ b]$ vanish on that graph's base, since the slice supplies consistency. Each is a constant multiple of $F$ by degree. Some maximal minor of $A$ is nonzero. Using its columns and setting other unknowns to zero gives a **constant** solution $y_*$ by Cramer's rule, valid identically in $x$. The polynomial at $(x,y_*)$ has the rank-three value everywhere by continuation. At each permitted rank-two base point the polynomial is constant on its whole fibre, including $y_*$. This contradicts the assumed distinct values. The polynomial bound follows.

Every geometric component of the rational closure has dense rational witnesses away from the others and hence is defined over $\mathbb Q$. For each component choose a polynomial $h_i$ vanishing on all the others but nonzero generically on it, by taking a product of separating equations. With the additional guard $\sum h_i\ne0$, the function $(\sum i h_i)/(\sum h_i)$ realizes exactly one distinct value per component. This proves the component bounds too.

## Sharp examples and the fourth equation

The equations $x_i y_i=0$ attain $2^m$ components for $m=1,2$. For three use

$$
D(X,Y,Z)=
\begin{pmatrix} X&Y&0\\0&X+81Z&Y\\-Z&0&X+256Z\end{pmatrix},
\qquad D(x)y=0 .
$$

The determinant defines the smooth plane cubic with exactly 16 rational points proved in [Cubic images](CubicImages.md). At each projective zero $p$ the rank is two by smoothness. The rational closure consists of the two coordinate spaces $x=0$, $y=0$ and the 16 planes $\mathbb Q p\times\ker D(p)$ after scalar extension. They are pairwise incomparable. The preceding interpolation attains 18. Instead normalize one linear functional in each block to 1, avoiding all the finitely many point and kernel directions, and eliminate one variable in each block. The same three biaffine equations now give exactly 16 points, separated by a linear output.

For four take the plane quartic

$$
X^4+Y^4+Z^4-\tfrac{13}{4}(X^2Y^2+Y^2Z^2+Z^2X^2)=0 .
$$

It contains the 24 projective signed permutations of $(1,2,4)$. At a singular point the partials would force all nonzero coordinates to have equal squares and then $2-(k-1)13/4=0$ for their number $k$, impossible. Faltings gives finiteness.

More generally let $C$ be a smooth plane curve of degree $m\ge4$ and genus $g$ with more than $2g-2$ rational points. Their evaluations span the dual canonical space by degree. Choose $g$ independent evaluations with sum of points $D$ and one further point $P$. Riemann–Roch gives $h^0(D)=1$ and therefore $h^0(D-P)=0$. The noneffective line bundle of degree $g-1$ yields a linear determinant of order $m$ over $\mathbb Q$ by [Ishitsuka, Ito and Ohshita, Theorem 2.1](https://arxiv.org/abs/1804.08863). Normalizing both blocks as above yields a finite linear image of size exactly $\#C(\mathbb Q)$. Thus a uniform finite-image bound $B_m$ would bound rational points on all such smooth plane curves by $\max(B_m,2g-2)$. This gives no undecidability assertion for four rows.

## Determining the joint closure

First determine the closure of the projection to $x$. For each feasible $x$ choose $r$ basis columns of $A(x)$. On this fibre all other $y$ coordinates are free and the pivot coordinates are affine in them. The guard restricts to a nonzero polynomial of degree at most $e=\deg_y G$ (an identically zero guard gives the empty set). By interpolation the free coordinates can be fixed in $\{0,\ldots,e\}$ without losing that $x$. Take the finite union over choices of columns and constants. Require the selected columns independent. No bound on the rank of the remaining columns is needed for soundness.

With three selected columns Cramer's rule gives an open base. With at most two, call the remaining unknowns $t$ and solve the three equations **in $x$**. Stratify by exact rank and a pivot of the coefficient matrix in $x$, imposing the same rank on the augmented matrix. All vanishing conditions in $t$ are minors of order at most three with affine entries. Substitute the rational solution with free $x$ coordinates. The pivot, independence tests and guard give opens on that product, using a finite union for alternative minors.

In at most two parameters simultaneous vanishing is elementary except for plane curves. Ignore zero polynomials, take the common curve factors and handle the residual zero-dimensional set by elimination. If no equations remain use the full parameter space. Lines, conics and singular or reducible cubics are treated as in [Cubic images](CubicImages.md). A smooth cubic component must equal one of the nonzero minors up to scalar by degree, so its linear determinant is supplied. On such a curve repeatedly query existence excluding points already found. Stop at exhaustion or at 17 distinct points, which imply density by Mazur. For each resulting closure take the product with the free coordinates, restrict to the opens, and close the rational graph and its projection. These operations are exact since the rational parameter witnesses are dense on each retained component.

To recover the joint closure descend through ranks $3,2,1,0$. Initially use the given guard. At step $r$ no higher rank remains among unrecorded witnesses. For each $r$-minor require it nonzero and obtain the projected closure by the preceding procedure. Use 1 at rank zero. Reopen the minor there. Higher minors and the consistency equations vanish by density, so over this base the entire solution fibre is given by Cramer with free coordinates. On each actual projected witness the permissible free coordinates are dense. Hence closing this whole graph records exactly the closure for that minor, by density first in the fibres and then in the base. Record the union over minors and exclude it before descending. The complement of a closed set is a finite union of opens, or one nonvanishing of a sum of squares on rational points. Any lower-rank points removed have already been accounted for. This completes the joint construction.

Rational image closures follow by graph elimination. Conversely the determinant question is the three equations $D(x)y=0$ with $y\ne0$, expressed by a sum of squares, and closure decides emptiness. This proves Theorem 2.

## Independent blocks

Take $a$ single cubic blocks and $b$ three-equation biaffine blocks with disjoint variables. Allow arbitrary joint polynomial nonvanishings. Before these opens the closure is the product by successive density in each factor. The opens discard precisely components on which they fail identically. Thus **$16^a18^b$** is a sharp bound both for components and for finite rational images, by products of the examples and interpolation. All closure decisions above persist. Shared polynomial equalities between different blocks are outside this assertion.
