# An exact threshold for sums of cubes with a fixed vanishing condition

Let $B$ be any commutative unital associative algebra of length $L$ over the complex numbers. Use variables $x\in B$, $y\in B^*$ and set

$$
F_B(x,y)=3y(x^2),\qquad Y_0=0\oplus B^* .
$$

This is the full cubic $\lambda(u^3)$ of the [trivial extension](Halves.md). The factor 3 fixes the polarization convention.

For a cubic on a $2L$-space with a fixed $L$-plane $Y_0$, let $\mathcal C_{p,q}$ denote the reduced closure of sums of $p$ cubes of arbitrary linear forms and $q$ cubes of forms vanishing on $Y_0$. This is a fixed algebraic locus independent of the input algebra. All cubic coefficients are specified. The condition is on the summands used before taking the limit.

**Theorem.** The following conditions are equivalent.

1. $B$ is smoothable.
2. $F_B\in\mathcal C_{L,L}$.
3. $F_B\in\mathcal C_{L,q}$ for some finite $q$.
4. The tensor of polarizations with first argument restricted to $Y_0$ and other two arguments restricted to $B$ has ordinary border rank $L$.

Moreover $F_B$ has ordinary and symmetric border rank at least $2L$. Thus on positive instances the constrained construction attains the unrestricted lower bound.

**Proof.** Split products give a sum of $L$ binary terms $3m_j(y)\ell_j(x)^2$. Use the limits

$$
3m_j\ell_j^2=\lim_{t\to0}
\frac{(\ell_j+t m_j)^3-\ell_j^3}{t}.
$$

The second cube in each pair vanishes on $Y_0$. Complex scalars are absorbed by cube roots. Passing to limits of split products gives condition 2, which implies 3.

Polarization as in condition 4 kills all $q$ constrained terms, leaving at most $L$ simple tensors. The mixed polarization is $y(xx')$, the multiplication tensor. Its unit gives flattening rank $L$. Conversely any length-$L$ border approximation to this tensor gives smoothability by the normalization proof in [Powers](Powers.md). Finally polarization of the full cubic at the unit of the trivial extension gives the perfect pairing, so the full flattening rank is $2L$.

This proves a polynomial reduction from ordinary smoothability to a two-class sum of cubes with a fixed vanishing plane. In particular the decision is NP-hard using [the pencil](Pencil.md) and the Boolean encoding below. Even allowing every polynomial in the $x$ variables of degree three as an arbitrary homogeneous correction leaves the test unchanged, since such cubics are spanned by cubes. No completion of the input coefficients is involved.

## Exact section ideals

Let $\mu(t)$ be any affine-linear family of the products in [Sections](Sections.md) with unit fixed. The same affine-linear embedding $t\mapsto F_{\mu(t)}$ pulls the ideal of $\mathcal C_{L,L}$ back to the prescribed ideal $I$, including nilpotents.

Indeed the linear polynomial assignment from products to $3y(x^2)$ sends the split orbit into $\mathcal C_{L,L}$, so the pullback ideal is contained in $I$. Conversely mixed polarization sends all of $\mathcal C_{L,L}$ into the reduced ordinary border-rank-$L$ locus. On this family its composite is precisely the multiplication table. The pulled-back ideal from that border locus equals $I$ by [Powers](Powers.md), giving the reverse inclusion. The same argument works for any fixed $q\ge L$. Thus exponential separating-degree and contact examples transfer unchanged.

For Gorenstein tables themselves there is also a marked section statement. In the product of multiplication-table space with the Grassmannian take the reduced closure of split tables of length $2L$ with a chosen half. Pull back by $B\mapsto(G,B^*)$. Every split $B$ gives a point in this closure by the dual-number degeneration, giving one ideal inclusion. On the open chart of ideals complementary to $B$ as a vector space the quotient multiplication on $B$ is regular by graph projection. It sends the closure into the reduced length-$L$ smoothable locus, giving the opposite inclusion as above. This proves exact scheme sections for the marked closure with a fixed plane and Gorenstein input tables.

## Boolean and arithmetic scope

For an explicit NP-hard input take Boolean coordinates $x_i$ with $x_i^2=sx_i$ and NAND constraints $s c=s^2-ab$ on the input wires $a,b$ and output $c$. Force the terminal value to equal $s$ by multiplying the linear constraint by every coordinate. At $s=0$ all wires vanish. Otherwise rescale to $s=1$. This embeds satisfiability in the projective pencil. Its table entries, the extension table, and the cubic coefficients are affine-linear in the pencil coefficients.

Over characteristic-zero ground fields use split formal approximations with scalar weights on cubes. Mixed polarization and the difference formula prove the same decision statements with these weights by [Descent](Descent.md) and [Powers](Powers.md). In fact the binary difference formula can be used without weights by replacing $t$ by $t^3$ and absorbing $t^{-3}$ and its negative into the two forms. Iterated parameters are combined as in the descent proof. This transfers the fixed-family and extension-field statements in [Arithmetic](Arithmetic.md) and [Frontiers](Frontiers.md) to this constrained cubic problem.

## Why the unrestricted question differs

With $2L$ unrestricted cubes, mixed polarization can leave $2L$ terms. Ordinary symmetric border rank $2L$ of $F_B$ is equivalent to ordinary smoothability of $G$. Indeed a smoothing gives weighted cubes by applying the fixed functional to the varying triple products. In the other direction identify the last argument of the polar form with its dual by the perfect pairing at the unit. This yields the multiplication tensor of $G$, to which the normalization argument applies. The equivalence proved here for $\mathcal C_{L,L}$ gives no implication from ordinary smoothability of $G$ to smoothability of $B$.