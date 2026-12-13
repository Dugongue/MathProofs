# Sharp witness degree over the integers

Use *Binary chains with sharp polynomial witness degree*. In the underlying integral sandwich construction take the elliptic curve
$$
 E: \quad Y^2Z=X^3+Z^3
$$
with the same origin and translation point $(0,1)$. The cohomological argument only uses a symplectic basis, regardless of extra endomorphisms. Make the fixed choices below.

**Theorem.** The minimum maximum total degree $d_{\mathbb Z}(t)$ for integral polynomial solutions satisfies
$$
 1+d_{\mathbb Z}(t)\asymp h(t)^2.
$$
Here $h(t)$ is the minimum sup norm of an integer solution of the homogeneous system with the three prescribed entries, and a missing witness has infinite cost. The estimates hold simultaneously over every subring of $\mathbb C$ containing $\mathbb Z$.

The lower bound follows from the complex one. Write $H=h(t)^2$ in a positive instance. Use the principal and auxiliary triples $F_v=(X_v,Y_v,Z_v)$ of the binary construction. We have $|v_i|\le\sqrt H$, so the coefficients in $vv^{\mathsf T}=\sum_s k_s h_s$ satisfy $|k_s|=O(H)$.

## 1. A fixed model with good reduction

Over $K=\mathbb Q(\sqrt[3]{4},\sqrt[4]{3})$ the curve has good reduction everywhere at finite places. Away from two and three use the original equation. At two put $x=\sqrt[3]{4}\,u$, $y=2w+1$ to get $w^2+w=u^3$. At three put $x=-1+\sqrt{3}\,u$, $y=3^{3/4}w$ to get $w^2=u^3-\sqrt{3}\,u^2+u$. Both are smooth at the corresponding residue characteristics. The charts glue over $\mathcal O_K$ by these changes over the overlaps.

Use the elliptic scheme and its product, with the bundle of the origin rigidified by tensoring with a line bundle from the base. The normalized cube and symmetry isomorphisms extend integrally. Indeed each generic isomorphism gives a rational trivialization of a line bundle on a regular product, with vertical divisor. Each fibre is integral, so this divisor comes from the base. Restricting to the zero section, the rigidification forces it to vanish. Thus all normalized isomorphisms for integer vectors extend by the same operations as in the integral construction.

Construct the very ample lattice basis with each $\mathcal L(h_s)$ relatively very ample on the product over $\mathcal O_K$. The same two successive large twists work since $\mathcal L(I)$ is relatively ample. Require very ampleness over $\mathbb Q$ as well. Take the schematic closure of the surface in the product, and write $\mathscr D_s$ for the restricted bundles. Use additive notation for tensor products. The generic sections $\sigma_s$ become integral after multiplication by fixed nonzero integers.

For all sufficiently large exponents $a_s$, the positive cohomology of $\sum_s a_s\mathscr D_s$ on the closure vanishes uniformly. Embed via these bundles in a product of projective spaces over the affine base, using finite generating sets. The direct image of the structure sheaf admits an arbitrarily long partial resolution by finite sums of negative diagonal twists by repeated Serre generation. After twisting by $(a_s)$, all sums in the chosen resolution are acyclic in positive degree once every $a_s$ exceeds a fixed bound. Take the length larger than the cohomological dimension, finite by a finite affine cover. Dimension shifting proves the assertion.

## 2. A rational identity with linearly bounded denominators

Write $L_v=\phi_v^*(3M)=\sum_s 3k_s\mathscr D_s$ on the closure. Here $M$ denotes the rigidified bundle on the elliptic scheme. Choose a fixed finite generating list of sections of $3M$ over $\mathcal O_K$. It generates the line bundle by fibrewise generation and cohomology and base change. The pullbacks $f'_i$ generate $L_v$ and on the generic fibre are fixed linear combinations of the three pulled-back plane sections $f_j$.

Put $m=\lceil C H\rceil$ and $\mathscr D=\sum_s\mathscr D_s$. For $C$ large the Koszul complex of this list, twisted by $m\mathscr D$, gives a surjection
$$
 \bigoplus_i H^0(m\mathscr D-L_v)\longrightarrow H^0(m\mathscr D).
$$
Indeed all terms $m\mathscr D-jL_v$ in this finite complex have sufficiently large exponents, by Section 1. Choose a fixed integer $a>0$ so each $a\sigma_s$ extends integrally. Lift $(\prod_s a\sigma_s)^m$ to sections $g'_i$. Dividing the resulting identity by this product to power $m$, and multiplying the coefficients by $\tau=\prod_s\sigma_s^{3k_s}$, gives Bézout multipliers for $F_v=(f_j/\tau)_j$ after applying the fixed linear combinations. Take normalized trace to $\mathbb Q$ to obtain rational multipliers $g_j$ on $W$. Their poles are bounded by $O(H)D$ since the only variable denominators on the generic surface are the indicated powers of the boundary sections.

Include in $N$ all primes in the fixed denominators, $a$, and $[K: \mathbb Q]$, and enlarge it before constructing the projection so that away from these primes the model and frames on $W$ agree after base change with those used above. This is possible by spreading out the generic identifications. There the multipliers are regular integrally, since the boundary sections are units in their frames and taking normalized trace preserves integrality.

At each prime dividing $N$, require in the projection construction that points of the small neighbourhood of $P$ have bounded valuations of the $\sigma_s$ in integral frames on the closure at all places of $K$ above that prime. This is an additional fixed neighbourhood condition. Indeed the section $P$ extends by properness. Choose local trivializations around its reductions. Points sufficiently close to $P$ specialize into these opens, and the values of the finitely many section functions are close to their fixed nonzero values at $P$. This works over complete extensions by the same affine coordinate estimates as for the triples. The sections $g'_i$ then have nonnegative valuation in the induced frames by integrality and properness. Thus the traced multipliers have valuation bounded below by $-O(H)$ there, accounting for all conjugates, fixed coefficients and the exponents $m,k_s$.

Let $x_0,y_0$ be the scaled projection coordinates of the integral construction with these conditions, and $\mathcal B_0$ the corresponding integral closure. Its Gauss valuation argument now gives, for $L=\lceil C' H\rceil$ sufficiently large,
$$
 F_v\in\mathcal B_0^3,\qquad Y_v-1\in p\mathcal B_0\ (p\mid N),\qquad
 N^L g_j\in\mathcal B_0 .
$$
In fact the bounds hold for every extension of the respective Gauss valuation at the generic point. Taking characteristic polynomial coefficients gives integrality as in Section 5 of the integral sandwich proof.

## 3. Removing the denominators without increasing the order of the pole bound

Make one final fixed change $x_0=Nx,\ y_0=Ny$, and use the integral closure $\mathcal B$ over $\mathbb Z[x,y]$ for the actual binary reduction. Then $\mathcal B_0\subseteq\mathcal B$. In $\mathcal B_0/N^L\mathcal B_0$ the element $Y_v$ is a unit, since $Y_v-1$ is nilpotent there.

For $i=1,3$ represent $N^L g_i/Y_v$ in that quotient by an element of $\mathcal B_0$, expanded in fixed module generators over $\mathbb Z[x_0,y_0]$. Discard every monomial of total degree at least $L$ from its coefficients. Call the result $b_i$. All discarded terms belong to $N^L\mathcal B$ after the change of coordinates. Thus
$$
 b_i Y_v\equiv N^L g_i\pmod{N^L\mathcal B}.
$$
The $b_i$ have poles bounded by $O(L)D$ on the generic surface, because the generators and projection functions are fixed. Set
$$
 g_i^*=g_i-b_iY_v/N^L\quad(i=1,3),\qquad
 g_2^*=g_2+(b_1X_v+b_3Z_v)/N^L.
$$
This preserves the identity $\sum g_i^* F_{v,i}=1$ and gives $g_1^*,g_3^*\in\mathcal B$. The middle multiplier lies in $N^{-L}\mathcal B$ and its product with $Y_v$ lies in $\mathcal B$. Invertibility modulo $N^L$ gives $g_2^*\in\mathcal B$ as well. All poles remain bounded by $O(H)D$. The extra fixed scaling is what makes truncation possible even if the initial expression for the inverse has very large degree.

## 4. Integral polynomial representatives

For a fixed polynomial matrix over $\mathbb Z[x,y]$, a vector of degree $l$ in its image admits a preimage of degree $O(l+1)$. In a degree-compatible module order, the submodule generated by all leading terms of image vectors, including their coefficients, is finitely generated by such terms by Noetherianity. Fix corresponding vectors and their preimages. To cancel a leading term use an integral combination of the matching monomial multiples of these vectors, by taking the coefficient at that module monomial in a leading-term representation. This strictly lowers the leading monomial without increasing total degree. Repeating and recording preimages gives the bound.

To apply this to elements of $\mathcal B$ themselves, choose a field basis of $\mathbb Q(W)$ over $\mathbb Q(x,y)$ from $\mathcal B$ and use the vector of traces of products against the basis. This is injective by separability and takes values in $\mathbb Z[x,y]$ by integrality and normality. An element with pole bound $O(H)D$ has trace vector of degree $O(H)$ by the complex section-module argument in the binary proof, since each fixed module generator has a fixed trace vector. Apply the integral matrix observation to the matrix of these vectors. Injectivity gives integral representatives of degree $O(H)$.

Finally the ideal membership multipliers and relation witnesses exist integrally by the integral construction. Apply the same integral matrix observation to their fixed matrices, block by block, using the representatives just obtained. Bounded circuit depth within each block preserves the order of the bound. This proves the theorem.

*Status.* Written proof using the integral sandwich and binary chain constructions. The estimate concerns total degree, with no bound on coefficient size asserted.

