# A circuit in a fixed list of determinant coefficients

Over $\mathbb C$, let $C(X,r)$ be any division-free arithmetic circuit with scalar constants, visible inputs $X$ and $m$ additional inputs $r$. Consider the polynomial
$$
 P(a,w,X,z,b)=\prod_{\epsilon\in\{\pm1\}^m}
 (b-w\cdot(\epsilon\sqrt a)-z C(X,\epsilon\sqrt a)).
$$
Here roots and signs are componentwise. Independent sign changes give polynomiality, and $P$ is irreducible by transitivity over the field of the visible parameters other than $b$. The $w_i$ distinguish all roots generically, and the polynomial is monic in $b$.

**Claim.** The hypersurface $P=0$ is exactly an injective affine slice of a closed monomial coefficient projection of the order-$k$ determinant orbit closure. If $S$ counts circuit inputs, constants and gates including the $m$ root inputs, we can take $k=O(\sqrt{S+1})$. The projection is fixed for the circuit. Every positive input lifts to the actual orbit. For rational data the construction is uniform with polynomial bit cost. One may include unused inputs.

## Stable arithmetic by partial pairings

Use the frame and moving zero of [the coefficient projection proof](Projection.md). The available traceless rows number $(k-1)^2-1$. We need only the first three positive frame slots and pin all other slots to zero. We prescribe selected row coordinates by frame pairings, and selected dot products by pair entries, with the same known pencil corrections as in that proof. Repeated uses of one row cost no new pins. Fresh rows are used in each gadget unless a previously constructed value is explicitly read.

Store a scalar $x$ as $A(x)=(1,0,x)$. Pin visible inputs and constants directly. Start each root by prescribing its row square $1+a_i$, giving both choices exactly. All root rows remain bounded under convergent observations because the quadratic leading coefficient tends to one. The operations below solve only linear systems for each new row in succession with nonsingular limiting matrices. A zero pairing means the residual dot product after removing the pencil correction.

1. Copy to $B(\pm x)=(0,1,\pm x)$. Make $(-x,\mp x,1)$ by zero pairings with $A(x)$ and $(1,\mp1,0)$, then impose its zero pairing with the new $B$ row. Interchanging the first two coordinates gives the reverse copy.
2. Pair $( *,*,1)$ to zero with $A(x),B(y)$ to get $D(x,y)=(-x,-y,1)$. A new $(1,1,*)$ orthogonal to it has last entry $x+y$. Convert this to $A(x+y)$ by pairing the sum row and $(0,1,0)$ to zero against $(*,*,1)$, then pairing the latter to zero against the new $A$ row.
3. Pair $(*,1,0)$ to zero with $D(1,-y)$ to get $(y,1,0)$. Pair $(*,*,1)$ to zero with $A(x)$ and $(y,1,0)$ to get $(-x,xy,1)$. Pair to zero against a fresh $B$ row and reverse copy with sign change to obtain $A(xy)$.

All pins not designated by stars or computed outputs are constants or visible entries. The unknowns are solved in the displayed order with pivots of absolute value one in the limit. Consequently the proof with a varying inverse frame matrix in [Projection](Projection.md) applies verbatim by induction after passing to a convergent subsequence of the root rows. Compute $w\cdot r+z C(X,r)$ and observe the last coordinate of its output row as $b$. The required row count is $O(S+1)$, so choose $k\ge4$ accordingly. The frame pins, root diagonals and terminal pin recover all visible inputs. Conversely every consistent computation gives a shear adding the row data in the frame directions, proving the claim.

## One coefficient gives a Boolean sum

At $w=0,a_i=1,b=1$ the coefficient of $z$ in $P$ is
$$
 -\sum_{\epsilon}C(X,\epsilon).
$$
Thus a circuit for this single irreducible slice equation gives one for the sum with linear overhead, including for coefficientwise limits. This covers arbitrary VNP presentations by polynomial-size verifier circuits, converting signs to bits by $(1+r_i)/2$. The norm itself can have exponential degree.

For greater robustness assume $C$ is homogeneous of degree $h>0$ in $X$. Use the exterior point with the preceding pins and $X=z=0$. Every equation separating this point from the projected variety restricts to $P Q$ with $Q$ nonzero there. If its restricted total degree is less than $\deg P+h$, then $\deg Q<h$. After the pins, substituting $vX$ and taking $[zv^h]$ recovers the same negative sum times the nonzero value at the exterior point. Truncate at $z^2,v^{h+1}$ at each gate. This works with arbitrary reuse, cancellation and coefficientwise limits, at overhead polynomial in $h$. Homogenizing the verifier in visible variables by one extra variable permits polynomial $h$ whenever its visible degree is polynomial, using homogeneous components at the gates.

In particular take $C=\prod_j r_j\prod_i(\sum_j X_{ij}r_j)$ for a square matrix of order $\ell$, using $\ell$ roots for these products. Add $\ell^2$ further roots independent of $C$ with their own $a,w$ coordinates. Then $m=\ell^2+\ell$, $k=\Theta(\ell)$, and the sum is $2^m$ times the permanent by sign cancellation. In this example $\deg P=(2\ell+1)2^m$. Indeed giving each radical weight one half bounds the degree by this number, and the full product of the $zC$ terms realizes it.

The same fixed slice contains the counting inputs of [Counting and permanent extraction](Tangent.md) at $z=0,X=0,a_i=1$. Membership is NP-complete there and computing multiplicity **in the reduced slice** is #P-complete by exactly the local factor argument there. Unused positions can be forced out by weights larger than the subset target. Every separator of any exterior point on the slice has degree at least $(2\ell+1)2^m$, hence exponential formula and affine-label branching program size even in the border model. For restricted degree less than $(2\ell+1)2^m+\ell$ the distinguished point also gives the permanent transfer above. There is no assertion that an equation of the entire projected variety attains the minimum degree of the slice equation.

For context, signed radical products occur in [Nie, Parrilo and Sturmfels on the $k$-ellipse](https://arxiv.org/abs/math/0702005). The feature used here is that the circuit inside each factor can be selected before fixing a list of observed coefficients, with a converse valid on the entire closed image.
