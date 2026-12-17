# Arbitrarily large closed-orbit collisions and affine schemes

This uses [the characteristic-two orbit description](Fibers.md). Take an even $b\ge4$, let $A$ be adjacency of the path on $b$ vertices and let $C=E_{12}$. In the ordering by the first factor set

$$
 D=\begin{pmatrix} A&C\\ C^t&0\end{pmatrix},\qquad (a,b,c)=(2,b,b+2).
$$

The field has characteristic two. All statements on closedness concern geometric orbits for the reduced bilinear isometry groups.

## A whole fiber of closed orbits

The alternating matrix $A$ is nonsingular by expanding the determinant from the endpoint twice and inducting on even size. Its inverse is alternating by congruence. Thus $C^t A^{-1} C=0$ and $D$ has rank $b$ with radical $K$ of dimension $b$.

The first partial trace is $A$ and the second is $A^2+P$ for $P=E_{11}+E_{22}$. Now $PA(I-P)AP=E_{22}$, giving $E_{11}$ as well. Powers of $A$ on the first endpoint span by triangularity. Thus the partial traces generate all matrices. In the other ordering the blocks at $(2,3)$ and $(1,2)$ are $E_{11}$ and $E_{11}+E_{12}$ of size two. Their transposes are available too, so both generation tests hold.

For the augmented Gram in [Fibers](Fibers.md) the rank remains $b$ and the dimension of the ambient symplectic space is $b+2$. The marked nonzero vector forces exactly one radical dimension to survive. Consequently **every orbit in this trace fiber is closed**, and the orbit set is parametrized by the affine $b$-space $K^*$. All polynomial invariants take the same values on the whole fiber. To realize $D$, split off a hyperbolic plane containing the canonical vector $w$ for the alternating form $I+ww^t$. Map a nonsingular complement of $K$ isometrically onto the symplectic complement of that plane and map $x\in K$ to $f(x)w$. The ordinary Gram is then also $D$. This gives a section defined over the base field. Distinct parameters remain inequivalent over every extension. Thus over a finite field of size $q$ the section gives $q^b$ pairwise geometrically distinct closed orbits already over the ground field.

## Prescribed affine sections with no identifications

Let $X$ be any affine scheme of finite type over the ground field. Present it by equations of degree at most two in $p$ coordinates, introducing variables for intermediate products and retaining all defining relations. Each added graph equation eliminates the added variable over any test ring, so this preserves nilpotents. Choose $b$ even and sufficiently large.

There is an affine linear family of tensors in this format on which the condition **ordinary Gram equal to this fixed matrix** cuts out precisely $X$ as a scheme. Its geometric points are pairwise inequivalent closed orbits sharing all polynomial invariant values. Here the slice uses Gram entries in a chosen basis, stronger constraints than tracing the Gram. We do not assert that traces impose those same scheme equations on this slice.

To prove it write each equation as $u(x)v(x)+l(x)=0$, with $u$ a row and $v$ a column of linear forms, and $l$ affine linear. For each equation of inner length $s$, reserve $s+2$ positions in a Lagrangian half of the nonsingular complement. Choose $b$ so their sum is at most $b/2$ and $p\le b$. In the chosen hyperbolic coordinates replace the fixed isometry there by a block diagonal map with blocks $P,Q$ on the two dual halves, using
$$
 P=\begin{pmatrix}1&u&0\\0&I_s&v\\0&0&1\end{pmatrix},
 \qquad Q^t=\begin{pmatrix}1&u&l\\0&I_s&v\\0&0&1\end{pmatrix}.
$$
Use the identity on unused positions. The Gram condition is $Q^tP=I$, exactly the stated equation by characteristic two. Independently send the first $p$ basis vectors of $K$ to $x_i w$, and the rest to zero. These entries are orthogonal to the complement and each other. They make the family an affine linear embedding of parameter space. The orbit coordinate $f$ reads off every $x_i$, which proves the assertion.

In particular for every finite extension the number of geometric orbit classes represented by solutions over it equals the point count of $X$ over that extension. In contrast with [the projective construction](Universal.md), there is no scalar quotient of the parameters, and all the orbits are closed.
## Exact descent over finite fields

For a tensor over the ground finite field with these trace values, the normalized domain aligner exists over the algebraic closure and is unique by [Fibers](Fibers.md). Frobenius therefore fixes it. The aligned augmented kernel and its graph functional $f$ are rational. Two aligned rational maps with that same kernel give an isometry of their image subspaces, carrying $w$ to itself. Completing symplectic bases over the ground field extends the isometry. This proves that the **entire** trace fiber has precisely $q^{br}$ rational orbits over the degree-$r$ extension, each geometrically closed. Its orbit-counting zeta function is $1/(1-q^b z)$.
