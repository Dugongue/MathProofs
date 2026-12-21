# Three distinct inputs suffice without binary tests

In [BooleanArithmetic.md](BooleanArithmetic.md), the binary row of the predicate table can be removed. Thus feasibility is complete for the existential theory of the reals using only complementary pairs of tests on **exactly three distinct Boolean sites** at threshold $1/2$. The only gate required before taking complements is

$$
C=(1-AB)Z,
$$

with the second bit optionally negated. The forbidden patterns, in the displayed literal coordinates, are $(0,0,1)$ for $C$ and $(1,1,0)$ for $1-C$. The conclusion holds under both input threshold conventions.

To force a site probability to equal one, take four distinct fresh sites with full-center probabilities $a,b,c,z$. Use complementary pairs imposing

$$
(1-ab)z=(1-a(1-b))z=1/2,
\qquad
(1-zc)a=(1-z(1-c))a=1/2.
$$

All four equations involve three distinct sites. Necessarily $a,z\ge1/2$, so subtraction gives $b=c=1/2$. Hence $z(2-a)=a(2-z)=1$, implying $z=a$ and $(1-a)^2=0$. The unique solution is $a=z=1$, $b=c=1/2$. These values satisfy the sufficient conditions in [BooleanArithmetic.md](BooleanArithmetic.md), including strict comparisons at every relevant face. In particular each last argument is strictly above $1/2$.

Replace each binary equation $(1-u)w=1/2$ of the previous reduction by $(1-ua)w=1/2$ with such a fresh pinned site $a$. This is identical on full centers. Conversely the same all-one choices of full-center labels work at every face by the sufficient conditions, because the additional site is positive and the last argument is unchanged. The number of tests grows by a bounded factor and membership follows from [Endpoint.md](Endpoint.md).
