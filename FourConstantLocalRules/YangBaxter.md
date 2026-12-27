# The straight weight forced by cancelling both double visits

A tempting route to the ordinary square-lattice connective constant is to take signed combinations of exactly solvable rhombus weights, cancelling both ways a walk can use a rhombus twice. There is just **one** ordinary positive local weight in their linear span. Its reciprocal is the growth constant of a partially directed model and is strictly below the ordinary connective constant. This remains an obstruction if coefficients across a finite collection of sites are correlated and the desired equality is an equality of full local configuration arrays.

## The span

Use [Glazman and Manolescu, equation (1)](https://arxiv.org/pdf/1708.00395). In the six coordinates empty, two types of turns, straight, two types of double passage, write $R=(D,U_1,U_2,V,W_1,W_2)$ before division by the empty weight. Set $\alpha=5\pi/8$, $z=3\theta/8$. Their formulas read
$$
\begin{aligned}
 D&=\sin(2\alpha+z)\sin(\alpha-z),\\
 U_1&=\sin(2\alpha)\sin(\alpha+z),\qquad U_2=\sin(2\alpha)\sin z,\\
 V&=-\sin(\alpha+z)\sin z,\\
 W_1&=\sin(\alpha+z)\sin(2\alpha-z),\qquad
 W_2=-\sin(3\alpha+z)\sin z.
\end{aligned}
$$
On every nonempty open subinterval of the physical range $\pi/3<\theta<2\pi/3$ the span is exactly the hyperplane
$$
 \boxed{D-W_1-W_2=(1+\sqrt2)V.}
$$
Indeed with $A=\alpha+2z$, twice the left side equals
$$
 \cos A-\cos(A-2\alpha)-\cos(A+2\alpha)+\cos(3\alpha)
 =(1-2\cos(2\alpha))(\cos A-\cos\alpha).
$$
Twice $V$ is $\cos A-\cos\alpha$. This proves necessity even at complex parameters.

For sufficiency the two turn coordinates span the first harmonics as functions of $z$. Among the remaining functions $D,V$ span $1,\cos A$ since $\cos(3\alpha)\ne\cos\alpha$. Then $W_1$ adds the $\sin A$ direction since $\sin(2\alpha)\ne0$. These five trigonometric functions are linearly independent on every open interval, proving rank five. Normalization by nonzero $D$ leaves the span unchanged. Reflections and quarter turns preserve the equation by permuting the passage types.

Thus $(1,t,t,t,0,0)$ is in the span exactly when $t=t_0=\sqrt2-1$. Allowing signs makes this algebraic match possible, but membership of a weight in a linear span does not by itself transfer any criticality statement.

## Why the forced value fails

Consider walks built by concatenating blocks consisting of one east step followed by an arbitrary monotone vertical segment, possibly empty. Their block generating function is
$$
 F(t)=t+2\sum_{k\ge1}t^{k+1}=t(1+t)/(1-t).
$$
There is one parsing, since every east step starts a block. The total series $\sum_{j\ge0}F(t)^j$ has radius $t_0$, the positive solution of $F(t)=1$.

Now also permit the block east, east, north, west, north, east. It is a strict-start bridge ending at a maximum, and the second vertical half-integer line it crosses is crossed three times. Every block crosses its initial half-integer line exactly once and has no other line crossed exactly once. Concatenations are simple by the strict-start condition, and the lines crossed just once recover all block starts. Hence the ordinary walk series dominates the series with block function $F(t)+t^6$. Its positive unit root lies strictly below $t_0$. By the root test the ordinary critical fugacity $1/\mu$ is strictly below $t_0$.

## Correlated coefficients and the exact scope

For a finite nonempty set of sites take any linear combination of products of the displayed weights with a possibly different angle at each site in each product. There is no independence assumption on the coefficient array. Applying the linear functional $D-W_1-W_2-(1+\sqrt2)V$ at any site gives zero with all other indices held fixed. This is also true in the closure of this span. An ordinary product with empty weights one and common single weight $t$, tested with all other sites empty, therefore still requires $t=t_0$.

The argument uses equality of arrays **before** restricting to globally connected configurations. Summing over internal edges can remove information tested by that functional. We do not rule out an identity after contraction, edge transformations outside the local hypotheses below, or a nonlocal transformation. The [positive-network comparison](Passages.md) treats a separate case where one allows extra positive double passages and compares growth directly.

## Edge changes of basis in the binary array

There is a stronger obstruction for local changes of basis in the binary edge-occupancy description. It applies to **independent local linear combinations** of weights, and allows different combinations and different complex invertible changes at different vertices. This is a necessary test for a proposed replacement that matches the binary arrays locally. Binary occupancy alone forgets how four occupied edges are paired, so it cannot by itself impose single-trail connectivity.

Form a multilinear polynomial by putting $x_i$ on an unoccupied port and $y_i$ on an occupied port, numbering the four ports cyclically. Its coefficient for a pair and for the complementary pair is the same, taking values $U_1,U_2,V$ with $V$ on opposite ports. The all-occupied coefficient is $W=W_1+W_2$. Every polynomial in the span is invariant under flipping the signs of all $y_i$ and under the transitive four-group of double transpositions. It satisfies $D-W=(1+\sqrt2)V$.

Let
$$
 T_t=\prod_i x_i + t\sum_{i<j}y_i y_j\prod_{k\ne i,j} x_k,\qquad t>0 .
$$
At each vertex suppose the local polynomial in the span is proportional by a nonzero factor to $T_t$ after substituting an invertible matrix $M_i$ on each column $(x_i,y_i)^{\mathsf T}$. On an internal edge require the two substitutions to be inverse transposes up to a nonzero scalar, so the usual bilinear edge contraction is unchanged up to scale. **On any patch with an internal edge this forces $t=\sqrt2-1$.**

To prove it, a singular tuple consists of four projective points at which all eight first derivatives vanish. There is a unique such tuple for $T_t$, given by $x_i=0$ at every port. Indeed, if no $x_i$ vanishes, normalize them to one. The $y_i$ derivatives force $\sum_{j\ne i}y_j=0$ for every $i$, so all $y_j$ vanish, while the polynomial is nonzero. Vanishing of all derivatives would imply zero value by homogeneity. With exactly one $x_i=0$, the derivative in any other $y_j$ is nonzero. With two zero $x_i$ the corresponding pair term is the unique nonzero term. With three zero $x_i$ differentiating in one of them leaves a nonzero term. With four, all first derivatives vanish.

Invertibility transports the unique tuple. Sign symmetry forces every projective point of the transported tuple to be a coordinate axis. Transitivity forces the same axis at all four ports. If necessary exchange the two variables everywhere at this vertex to put the singular points at $x_i=0$. The new substitutions have the form
$$
 x_i\mapsto a_i x_i,\qquad y_i\mapsto b_i x_i+c_i y_i,\qquad a_i c_i\ne0.
$$
Vanishing of single-occupation coefficients forces $\sum_{j\ne i} b_j/a_j=0$ for all $i$, so every $b_j=0$. Thus the original matrices are all diagonal or all anti-diagonal at each vertex.

In the adjusted coordinates write $r_i=c_i/a_i$. The empty coefficient is nonzero and the full coefficient zero. Pair coefficients divided by the empty coefficient are $t r_i r_j$. Equality on complementary pairs forces the four $|r_i|$ to agree, say with value $r$. The linear relation, with the sign reversed if the empty and full coefficients were exchanged, gives
$$
 t r^2=1/(1+\sqrt2).
$$
An internal edge has the same diagonal or anti-diagonal type at both ends by inverse transposition. After the simultaneous variable exchanges, if needed, the adjusted ratios at its two ends are reciprocal. Applying the displayed identity at both vertices now forces $t=\sqrt2-1$, as claimed.

This rules out that particular local change of basis even when signed and complex coefficients are available. It does not settle constructions in which one first contracts a larger network or retains auxiliary edge states.
