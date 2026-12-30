# Two copies of one smooth quartic and its linear sections

Two projective cubics cannot give an empty real point test in dimensions at least two. If they meet properly, a general real projective plane cuts out a zero-dimensional intersection of length nine by Bézout. Nonreal closed points contribute even length. Moreover for a geometrically integral complete intersection of the expected dimension the plane may be chosen to miss the singular locus and meet the smooth locus transversely. This supplies a smooth real point. If there is a common hypersurface factor, either that factor or the residual common problem gives a real point by odd degree or the proper-intersection argument on the remaining odd-degree equations.

We show that degree four gives a different result even if the second hypersurface must be obtained from the first by a projective involution. There is also a version using only linear sections.

## 1. Statement

Let $W\hookrightarrow B\times\mathbf P^{d-1}$ be a projective family over a closed affine parameter scheme $B\subset\mathbb A^h$ over the rationals. Fix $l\ge2$. After enlarging the ambient projective dimension there exist a **single smooth quartic hypersurface** $Y\subset\mathbf P^{N-1}$ and a family of linear involutions $S_b$ with matrix entries affine linear in $b$. Put
$$
 X_b=Y\cap S_b(Y),\qquad
 Z_b=Y\cap\mathbf P(\ker(S_b-I)).
$$
Then the following hold.

* Over every ordered field the inclusion $Z_b\subset X_b$ induces equality on points. Both point sets are naturally in bijection with $W_b$ on rational charts. Every real point of each section is singular.
* For every rational parameter, $X_b$ is a geometrically integral terminal Fano complete intersection of type $(4,4)$, and $Z_b$ is a geometrically integral terminal Fano quartic in its prescribed linear space. On both sections and both affine cones the singular locus has codimension and minimal log discrepancy at least $l$ when nonempty.
* Over every finite completion there is a simultaneous point smooth on both sections, independent of the parameter.

In particular the linear spaces defining $Z_b$ have constant dimension and are specified by linear equations whose coefficients have degree at most one in the parameters. The second quartic defining $X_b$ has parameter degree at most four.

## 2. The fixed form and its involutions

As in [the sphere construction, §6](../SphereTerminal/README.md), a sufficiently high relative Veronese allows us to present $W$ by quadrics on a new relative projective space. We may take the coefficients affine linear in $b$. Indeed lift the coefficients to polynomials of degree at most $a$ in the ambient affine parameters. Introduce homogeneous coordinates $x_{\alpha,i}$ for $|\alpha|\le a$ with $x_{0,i}=x_i$. Impose $x_{\alpha+e_j,i}=b_j x_{\alpha,i}$ at each allowed step by multiplying each equation by every homogeneous coordinate. The linear equations are recovered on projective charts. Replace $b^\alpha x_i x_k$ by $x_{\alpha,i}x_{0,k}$. The zeroth block never vanishes simultaneously on this scheme and projection to it is inverse to the coordinate enlargement.

Let $y$ range over the vector space of symmetric matrices of the resulting coordinate size, with $p$ independent entries $y_i$. Use the two-row, two-column minors $D_j(y)$ of $y$. Linearize the equations of $W$ on $y=xx^{\mathsf T}$ to obtain a linear map $H_b$ with $k$ output coordinates, depending affine linearly on $b$. The conditions
$$
 D_j(y)=0\quad\text{for all }j,\qquad H_by=0
$$
on projective $[y]$ give precisely the Veronese image of $W_b$. The inverse takes the image line of the rank-one matrix. It is defined over the ground field by any nonzero column.

Add coordinates $z$ of size $p$, $u$ of size $k$, and two blocks $w,w'$ of size $s$ each, where
$$
 s\ge\max(32,8(2+l)).
$$
Write $P_4(v)=\sum_i v_i^4$. Define $Y$ by $F=0$ with
$$
 F=\sum_{i=1}^{p}(z_i^4+z_i y_i^3)
    +\epsilon\sum_j D_j(y)^2+P_4(u)+P_4(w)+2P_4(w').
$$
Here $N=2p+k+2s$. For $\epsilon=0$ the gradient has no geometric projective zero. Indeed in each binary block $3z_i y_i^2=4z_i^3+y_i^3=0$ forces both entries to vanish. The remaining blocks have the same property by inspection. Smoothness is open by projectivity, so choose a fixed positive rational $\epsilon$ retaining smoothness. The hypersurface is geometrically integral since two projective hypersurface components would meet and cause singularities.

Set
$$
 S_b(y,z,u,w,w')=(y,-z,-u-H_by,w',w).
$$
This squares to the identity. The key identity is
$$
 F+F\circ S_b=
 2P_4(z)+2\epsilon\sum_j D_j(y)^2+
 P_4(u)+P_4(u+H_by)+3P_4(w)+3P_4(w').
$$
Over any ordered field a common zero forces $z=u=w=w'=0$ and $D_j(y)=H_by=0$. Conversely these conditions give common zeros fixed by $S_b$. This proves both point identifications. In particular the real points of $X_b$ have opposite gradients for the two equations.

The positive eigenspace is given by $z=0$, $2u=-H_by$, $w'=w$. There $Z_b$ has the single quartic equation in $p+s$ coordinates
$$
 \epsilon\sum_j D_j(y)^2+\tfrac1{16}P_4(H_by)+3P_4(w)=0 .
$$
Its derivative vanishes at every real solution. Both singularity statements use the expected codimensions verified below.

## 3. A common smooth point at each finite completion

For every prime there is a nonzero vector $v$ of length $s$ with $P_4(v)=0$ over $\mathbb Q_p$, where here the subscript denotes the prime. For odd primes one can take a nontrivial zero modulo the prime in five variables by Chevalley–Warning, then lift at a nonzero coordinate since its derivative is a unit. For the prime two use thirty-one entries equal to one and a last entry solving $a^4=-31$. At $a=1$ the polynomial $a^4+31$ has valuation five and its derivative has valuation two, so the strong Hensel inequality holds. Pad by zeros.

Set $w=w'=v$ and $y=z=u=0$. The two gradients on the auxiliary blocks are independent because the rows of coefficients $(1,2)$ and $(2,1)$ are independent in characteristic zero. On the positive eigenspace the derivative of $3P_4(w)$ is nonzero. This proves the local assertion.

## 4. Uniform estimates for both sections

For $X_b$ let $c=2$ and $M=N$. For $Z_b$ let $c=1$ and $M=p+s$, using its positive-eigenspace coordinates. Set $D=M-c$. We prove the estimates on the affine cones. We follow the [finite-field transfer and singular-centre subtraction](../JunctionFano/README.md) with three differences for quartics.

Fix a rational parameter and a length $a\ge1$. Reduce at sufficiently large primes preserving all coefficients and invertibility of $2,3$. Let $q$ range over finite extensions of the residue field, $A=\mathbb F_q[t]/(t^a)$ and $\tau$ be its last-coefficient functional. A multiplier $\xi\in A$ has conductor $h=a-\operatorname{ord}\xi$, capping the order at $a$. For a tuple of multipliers take the largest conductor $h$. For $X_b$ the auxiliary coefficients in the scalar combination of the two rows are
$$
 \xi_1+2\xi_2,\qquad 2\xi_1+\xi_2.
$$
At least one still has conductor $h$ since the matrix is invertible. For $Z_b$ the coefficient is $3\xi_1$. Thus every nonzero tuple yields an independent block of $s$ pure fourth powers with a coefficient of conductor $h$.

For one coordinate let $S$ be the average of $\psi(\tau(\xi x^4))$ on $A$ for a nontrivial additive character $\psi$ and a coefficient of conductor $h>0$. Three successive differences by Cauchy–Schwarz bound $|S|^8$ by the probability that three independent uniform shifts $u_1,u_2,u_3$ have product zero modulo $t^h$. Indeed the coefficient of $x$ in the third difference is $24\xi u_1u_2u_3$ and the trace pairing is perfect. The orders capped at $h$ must sum to at least $h$, so this probability is at most $(h+1)^3q^{-h}$. The auxiliary variables separate completely from all the other coordinates in each scalar phase. Factoring their sums therefore bounds the full normalized sum by $O(q^{-sh/8})$, with constants allowed to depend on the length and dimensions.

There are at most $q^{ch}$ tuples at level $h$. Since $s/8\ge c+l$, character orthogonality gives the count
$$
 q^{aD}+O(q^{aD-l})
$$
for solutions over $A$. In length one, a projective relation among the gradients forces all entries in at least one active auxiliary block to vanish. Thus the deficient locus has dimension at most $M-s$, which is at most $D-l$.

For clarity, the count over splitting extensions gives a unique geometric component of dimension $aD$ by Lang–Weil, and smaller components are excluded by the equation count. Subtracting the smooth centres at length one, each with precisely $q^{(a-1)D}$ lifts, gives an upper bound $O(q^{aD-l})$ for the count over deficient centres. Lang–Weil bounds their dimension by $aD-l$. Constructibility transfers these statements to characteristic zero for each fixed length. The complete intersections are reduced since they are generically smooth and have no embedded components. The jet and contact criteria with inversion of adjunction as in [the junction proof, §3](../JunctionFano/README.md) give terminality and the stated discrepancy bounds. The punctured cones are locally products with a multiplicative group over the projective sections, so the same assertions hold there. The projective anticanonical classes are $(N-8)H$ and $(p+s-4)H$ respectively, both ample.

## 5. Arithmetic specialization

Assume the integer-definition hypothesis of [the sphere theorem, §6](../SphereTerminal/README.md). Choose its one-parameter projective test for a complete computably enumerable subset of the integers, including the constant real block without rational points. The same quartic $Y$ now supports two computably enumerable complete rational-point problems.

* Given an integer $b$, does $Y$ contain a rational point in the specified positive eigenspace?
* Given an integer $b$, do $Y$ and $S_b(Y)$ have a common rational point?

Both problems have real points and smooth points at every finite completion on every instance. All real points are singular on the corresponding sections. The ambient hypersurfaces are smooth. The equalities of point sets here concern ordered fields, with no equality of the two section schemes asserted.
