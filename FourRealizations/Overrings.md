# Simultaneous optimality after inverting any prime

The pencil in [Independent arithmetic of rank and subrank in one tensor entry](Tensors.md) can satisfy one more condition. For **every** subring
$$
\mathbb Z\subsetneq D\subseteq\mathbb Q
$$
and every nonempty list of inputs the grouped product has rank $r^k$ and subrank $n^k$ over $D$. All conclusions of the theorem there persist, including the two independent computably enumerable predicates over $\mathbb Z$. The argument uses the ternary representation theorem twice, avoiding a separate approximation theorem.

## An extra choice in each system

Write $Q(x,y,z,w)=x^2+y^2+3z^2+3w^2$ here for a quadratic form. In **each** system introduce fresh variables $H,X,Y,Z,U$ and impose

$$
H^2=3H,\qquad Q(X,Y,Z,H+2U)=3H.
$$

Multiply that system's polynomial test, including its two linear escape factors, by $3-H$. Keep all original storage equations unchanged. Apply the selector rules to the enlarged systems, including the requirement that all inactive inputs vanish.

Over the rationals either $H=0$ and the entire new tuple is zero by positivity, or $H=3$ and

$$
Q(X/3,Y/3,Z/3,1+2U/3)=1.
$$

All four arguments are integral at three. Indeed the valuation of each sum of two squares is the minimum of its two term valuations, and the factor three makes the two groups have different valuation parity when nonzero. Hence $X,Y,Z,U$ are all divisible by three in $\mathbb Z_{(3)}$. This preserves the fixed residues in the first system. For an integral tuple the four arguments would therefore be integral with the fourth odd, contradicting the equation. Thus the new choice never changes integral feasibility.

For **every** prime $p\ge5$, the integer $p^2-3$ is positive and one modulo three. By [Blackwell, Durham, Thompson and Treece, Theorem 1(b)](https://arxiv.org/pdf/1508.02694) write

$$
p^2-3=x^2+y^2+3z^2.
$$

Take $H=3$ and

$$
(X,Y,Z,U)=\left(\frac{3x}{p},\frac{3y}{p},\frac{3z}{p},\frac{3(1-p)}{2p}\right).
$$

These lie in $\mathbb Z[1/p]$ since $p$ is odd, and the fourth argument of the normalized form is $1/p$. Set original unknowns to zero, with the original first-system storage lifts of zero. This gives both normalized products. At $p=2$ use the old escape factors and set both new tuples to zero. At $p=3$ the old second system still works, so full subrank already follows everywhere.

## A simultaneous basis at three

In addition to the three final copies for the second system, include three distinct final copies $i_A,l_A,l'_A$ of
$$
T^K,\quad T^K,\quad T^{K-1},
$$
where $T$ is the stored coordinate $3t$ in the first system. As before, first compute the required powers successively and give the final copies no further uses. Choose $K\ge2$ large enough for both constructions. More explicitly, on the first branch with other unknowns zero, original storage lifts of zero for those unknowns and new tuple zero, take the maximum total degree of original wire values in the four stored coordinates for $t$. On the second branch with the new tuple zero use the previous degree bound. Taking the larger bound before adjoining either power list suffices.

In the first system take the two solutions $t=1/p$ at $p=2,5$ from Section 1 of the companion proof, with new tuple zero. Both normalized vectors become integral after multiplication by $p^K$, since each stored coordinate for $t$ has denominator dividing $p$. The products of the scaled vectors have coefficients at $\alpha,M_{i_A l_A},M_{i_A l'_A}$ equal to
$$
(p^{2K},\,3^{2K},\,3^{2K-1}p)^t.
$$

The first two and the first and third rows of this pair of columns have absolute minors
$$
3^{2K}(5^{2K}-2^{2K}),\qquad
3^{2K-1}\,10(5^{2K-1}-2^{2K-1}).
$$
Their gcd is a power of three. The first difference is prime to ten, and the gcd of the two consecutive differences divides $3\cdot5^{2K-1}$ by subtracting twice the preceding difference. Thus the same Bézout completion by a simple matrix on row $i_A$ gives determinant a unit over $\mathbb Z[1/3]$.

Perform both three-column replacements together, this one in place of $D_a$ and its two designated units, and the original second-system replacement in place of $D_b$ and its two units. Their six replacement coefficients form two diagonal blocks because the inactive coordinates vanish, the copied powers have positive exponents, and each normalized product has zero opposite pivot. The other coefficients are absorbed by retained basis vectors. This supplies a simple basis over $\mathbb Z[1/3]$, although a normalized first solution there would have to be integral by the valuation argument.

Over the integers the second-system replacement alone still gives the simple basis of $\ker\alpha$. The extra power wires have fixed residues on the first branch. All new computations use the same gate conventions, so the splitness, cancellation and polynomial degeneration proofs apply unchanged.

Finally, any subring as stated contains $1/p$ for some prime $p$. Indeed a reduced fraction of denominator $m>1$ in the ring gives $1/m$ by Bézout. Tensoring the witnesses and using the split flattenings gives the assertions over every such ring.
