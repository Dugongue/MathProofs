# Arithmetic on a single nonsplit orbit of symmetric tensors

Let $K$ be an infinite field, $L/K$ a separable quadratic field extension and $m\ge3$. Fix its product trace
$$
B(z_1,\ldots,z_m)=\operatorname{Tr}_{L/K}(z_1\cdots z_m).
$$

**Theorem.** From an affine finite-type $K$-scheme $X$ one can construct an order-$m$ symmetric tensor completion scheme, defined by the order-three minors of the one-mode flattening and individual observations on distinct indices, isomorphic to an open subscheme of $X\times\mathbb A^N$. Each fiber of this projection is a nonempty open subset of affine space with a rational point over its residue field. The equivalence of solvability holds over **every extension** of $K$.

All completions over $K$ are in a single orbit under the same invertible change of basis applied to all modes, namely that of the padded product trace. All have geometric symmetric rank and geometric border rank exactly two, and ordinary ground-field rank exactly $m$. Thus solving polynomial systems over $K$ reduces to geometric rank-two completion even with this specific prescribed core. On the class of partial arrays containing the frame below the converse reduction is immediate. All constructions are effective for effective field operations with a specified basis and multiplication table. For fixed order and extension they use linearly many indices and observations in an arithmetic circuit presentation with constants, counting each field operation as one.

For instance over $\mathbb R$ take $L=\mathbb C$. With rational observations this gives existential-real completeness on framed inputs. Polynomial systems suffice since positivity $u>0$ is expressible as $uv^2=1$, nonnegativity by a square, and finite Boolean combinations of sign tests can be encoded with Boolean selector variables and conditional equations. The frame and arithmetic below use rational structural constants in the basis $1,i$.

## Coordinates from observed entries

Fix a basis $1,t$ of $L$. Use $m+1$ disjoint blocks of indices, each a pair labeled $1,t$. On every selection of $m$ distinct blocks prescribe the core entries. This costs only a fixed number for fixed $m$. In the flattening, for any two blocks test their rows on the two columns formed from the remaining $m-1$ blocks using only ones and then replacing a single one by $t$. In each block the observed matrix is the trace pairing in the basis, invertible by separability. By expanding the order-three minors, the two columns recover row coordinates in either block basis. Identically labeled rows therefore coincide.

Expanding in each mode using a distinct block yields precisely
$$
T_{i_1\cdots i_m}=B(z_{i_1},\ldots,z_{i_m})
$$
where $z_i$ records the two row coordinates as an element of $L$. Conversely arbitrary additional coordinates give an array with vanishing minors. These statements hold over every commutative $K$-algebra $R$, with coordinates in $L\otimes_K R$. The pairing remains perfect. Pin any constant coordinate using its two test values. In what follows every trace of a product of at most $m$ factors means a single observation padded by fresh frame labels $1$ in distinct blocks. Use separate pinned indices for constant factors where needed.

## Arithmetic of nonzero wires

Pick a nonzero $a$ of trace zero and $b$ of trace one. The test $\operatorname{Tr}(a x)=0$ restricts a coordinate to the scalar line $R$, since its kernel over $K$ is that line and base change preserves this linear decomposition. For every scalar wire introduce two scalar indices $x,x'$ and require
$$
\operatorname{Tr}(bxx')=1.
$$
Thus $x$ is a unit with unique inverse $x'$. For each wire introduce a fresh $X_x$ by the tests $\operatorname{Tr}((a/b)X_x)=0$ and $\operatorname{Tr}(X_x x')=1$. They put $X_x$ on the line $bR$ and force $X_x=bx$. To impose $xy=z$ use $\operatorname{Tr}(X_x y z')=1$. To impose equality $x=y$ use $\operatorname{Tr}(bxy')=1$. Distinct equal copies handle repeated factors.

To impose $x+y=z$ on units use a fresh unrestricted coordinate $h$ and three tests
$$
\operatorname{Tr}(hx')=1,\qquad
\operatorname{Tr}(t h y')=1,\qquad
\operatorname{Tr}((1+t)h z')=1.
$$
The first two determine $h$ uniquely by perfectness, with traces $x,y$ against the basis. The third is exactly the sum constraint. These tests do not require $h$ to be invertible.

## Removing the unit restriction

Introduce circuit wires for all quantities of the original presentation, including constants and outputs. Represent each value $w$ as $u_w+v_w$ with both summands units. For fixed $w$ the free parameter $u_w$ avoids $0,w$, and $v_w=w-u_w$.

Each gate equality becomes a signed sum of units equal to zero. In a multiplication gate first generate the four pairwise products of the two input pairs, themselves units. A nonzero constant can be pinned as a unit and a zero constant simply omitted from a sum. For a signed sum with terms $c_1,\ldots,c_s$ including their signs, introduce an offset $p$ and successive unit wires
$$
p_j=p+\sum_{i=1}^j c_i,\qquad p_0=p,\qquad p_s=p_0.
$$
Implement a negative term by moving it to the other side of the addition equation. For a given splitting the only exclusions on $p$ are finitely many values.

Consequently over $X$ the free parameters are exactly the splitting choices and the offsets, with finitely many polynomial nonvanishing conditions. All auxiliary variables, including inverses, are regular functions on this open set. Conversely the wire sums, splitting choices and offsets are read from array entries by linear operations. The circuit gates determine the remaining original values uniquely. This proves the scheme statement. At any point its residue field is infinite, so one may first choose splittings and then the offsets successively. This also proves the assertion on extension fields.

## Ordinary and geometric rank

The coordinate matrix contains the identity, so it is completed to a basis of the ambient vector space. Thus each array is a simultaneous transform of the zero-padded core, proving the orbit assertion. Over an algebraic closure the two embeddings express the trace as a sum of two powers, and the invertible pivot excludes border rank one. Conversely every geometric border-rank-two array satisfies the flattening minors by closedness. This proves the equivalence on framed inputs.

Here is a direct ground-field rank argument. For each $0\ne c\in L$ the order-$n$ form $\operatorname{Tr}(cz_1\cdots z_n)$ has rank at least $n$. Start with a nonzero linear form. In any simple decomposition at order $n>1$ evaluate the first input at a nonzero element killing the first summand. This reduces the length by at least one and replaces $c$ by a nonzero multiple, proving the induction.

For the upper bound choose $m-1$ nonzero elements $u_i$ of $L$ on distinct $K$-lines such that
$$
\operatorname{Tr}\left(u_i\prod_{j=1}^{m-1}u_j\right)\ne0
\quad(1\le i<m).
$$
Each condition excludes a proper polynomial zero set. Indeed after fixing all factors except one with index different from $i$ to one, it is a nonzero trace functional. Infinitude gives a simultaneous choice. Take $u_m$ spanning the kernel of $z\mapsto\operatorname{Tr}(z\prod_{j<m}u_j)$, on a new line by construction.

For each $i$ choose a nonzero linear form $\ell_i$ killing $u_i$. The $m$ powers $\ell_i^{\otimes m}$ are independent. To isolate the $i$th coefficient evaluate on the $m-1$ vectors $u_j$ with $j\ne i$ and one more input off the $i$th line. All powers lie in the hyperplane of symmetric arrays vanishing on $(u_1,\ldots,u_m)$. This evaluation is nonzero as a functional, since a linear form avoiding all the lines exists. Symmetric binary arrays have dimension $m+1$ in any characteristic, by counting entries by weight. Thus the powers span the hyperplane, which contains the product trace. This proves rank $m$, also allowing only scalar multiples of symmetric powers.

