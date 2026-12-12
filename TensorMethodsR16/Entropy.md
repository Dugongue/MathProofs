# Exact real realization by binary partial matrices of rank two

**Theorem.** Given an affine polynomial system over the integers presented by arithmetic circuits, construct a rectangular partial matrix with only zeros and ones prescribed and a specified identity minor of size two. Over **every ordered field**, projection onto designated entries is a bijection from its rank-at-most-two completions to the solution set of the polynomial system. The inverse uses rational functions with denominators nowhere zero on that set. The numbers of rows, columns and prescribed entries are linear in circuit size.

In particular, over the reals the entire completion space is semialgebraically homeomorphic to the input algebraic set. No extra choices of signs or auxiliary parameters remain. Over the rationals the very same construction gives a bijection on rational points. This is a statement about points over ordered fields, without an assertion of scheme isomorphism over the integers.

## Binary arithmetic on nonzero coordinates

In a rank-two completion, assign each row its two entries in the anchor columns and each column its two entries in the anchor rows. The identity minor forces every entry to equal the dot product of its row and column coordinates. Conversely such a representation with the standard anchors yields a completion. Thus a prescribed coordinate equal to zero or one uses only an anchor entry.

Fix a row and column $(1,1)$. A column with first coordinate one and dot product zero against the fixed row is $(1,-1)$. For each nonzero register $x$ introduce row $(x,1)$ and column $(a,0)$ with product one, enforcing $a=x^{-1}$. A fresh row with product one against $(a,0)$ and zero against $(1,-1)$ must be $(x,x)$. A column with first entry zero and product one against $(x,x)$ then equals $(0,x^{-1})$.

These two inverse columns allow assembly of any row containing $x$ in either position by requiring a dot product of one. Use fresh rows and columns for each operation so the specifications never conflict.

* For $x+y=z$, assemble $(x,y)$, $(z,0)$ and $(0,z)$. A fresh column having dot product one with the latter two is $(z^{-1},z^{-1})$. Its product with the first row must be one.
* For $xy=z$, assemble $(1,y)$ and $(x,z)$. A column with first entry one and product zero against the former is $(1,-y^{-1})$. Require product zero against the latter.
* Equality $x=y$ uses the product of $(x,1)$ and $(y^{-1},0)$, required to be one. Pin the unit constant by fixing its first row coordinate.

Each operation has unique auxiliary coordinates once its nonzero registers are given.

## A canonical representation that works even at zero

For every original wire $x$, including the inputs, use two nonzero registers $a,b$ subject to

$$
b+2ab=1+a^2+b^2.
$$

Interpret $x=a-b$, directly readable from a fresh row $(a,b)$ against the fixed column $(1,-1)$. Rearrangement forces

$$
b=1+x^2,\qquad a=1+x+x^2.
$$

Both values are strictly positive over an ordered field, since $1+x+x^2=(x+1/2)^2+3/4$. Conversely these values always satisfy the displayed equation. All products and partial sums used to enforce the equation by the preceding operations are also positive. This gives a unique way to represent every field element using only nonzero registers.

With $x=a_x-b_x$ and similarly for the other wires, implement addition and multiplication using

$$
a_x+a_y+b_z=b_x+b_y+a_z,\qquad
a_xa_y+b_xb_y+b_z=a_xb_y+b_xa_y+a_z.
$$

All intermediates are positive. Equality is handled by moving the two negative terms to opposite sides, and zero and one by $a=b$ and $a=b+1$. Negative constants can be supplied by additive equations. Form powers and integer constants by squaring and doubling for binary input. Each solution determines its circuit wires, their positive representations, every auxiliary register and each completed entry uniquely. Conversely every completion determines a solution. All constructions in this inverse direction from solutions to matrices involve only arithmetic and inverses of positive registers.

## Consequences

* Real feasibility is complete for the existential theory of the reals. The usual conversion of inequalities to equations with additional square and inverse witnesses suffices for decision. The bijection above starts from polynomial equations.
* Binary completion in rank two over $\mathbb Q$ and existential polynomial feasibility over $\mathbb Q$ reduce to each other. This gives no decision algorithm for the latter.
* Constant-size labels can force exponentially many bits in a rational witness. The circuit $x_0=2$, $x_{i+1}=x_i^2$ for $i<k$ gives a unique real completion, rational, containing the entry $2^{2^k}$. Even though all specifications are binary, the displayed entry alone requires $2^k+1$ bits.

**Context.** See [Shitov on tensor rank and matrix completion](https://arxiv.org/abs/1611.01559), [recent low-rank completion results](https://drops.dagstuhl.de/storage/00lipics/lipics-vol345-mfcs2025/LIPIcs.MFCS.2025.37/LIPIcs.MFCS.2025.37.pdf), and [the general-ring width-three construction](https://hexagonmath.org/pdf/2612.00860v1#page=170). The inverses here explain why this reduction does not extend directly to integer completions. Priority is unverified.
