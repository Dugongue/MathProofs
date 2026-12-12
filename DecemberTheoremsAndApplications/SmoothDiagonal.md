# Smooth diagonal intersections with two polynomial sections

**Result.** For every number field $K$ with ring of integers $R$ there are a fixed matrix $B$ and vector $c$ over $R$ such that for every nonnegative integer $n$ the equations
$$
 B(y_1^2,\ldots,y_M^2)^{\mathsf T}=c+2n e_1
$$
define a smooth geometrically integral affine complete intersection of positive dimension over $K$. There are polynomial solutions over both $R[1/2][n]$ and $R[1/3][n]$. Yet the parameters admitting an $R$-point form a computably enumerable complete set under many-one reductions.

Every fiber has field points, points in each completed local ring and solutions modulo every nonzero ideal. At each prime power use the section with invertible denominator and combine by the Chinese remainder theorem. No smoothness at infinity or over residue fields is asserted. We give up the sparsity and coefficient bounds of the [original family](Sections.md).

**Inputs.** This is an informal deduction from that family and the [square test](SquareTests.md), using [OpenAI, Vojta, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf), [Garcia-Fritz, Theorem 5](https://arxiv.org/pdf/1610.05340) and [Koymans and Pagano, Theorem 1.2](https://arxiv.org/pdf/2412.01768). Compare [Poonen, Corollary 4.3](https://arxiv.org/pdf/0902.3571) for smoothing in Diophantine problems. Here the goal is to keep a fixed diagonal system, one varying constant and both sections. No priority claim is intended.

## Replacing a square constraint

Start with $Az=b+2t e_1$ from the original family where each $z_i$ must be a square $w_i^2$. Discard dependent rows over $K$, retaining the nonzero first row. The sections give consistency identically in $t$. Add a free coordinate $X_i$ per index and write $S_t$ for the resulting affine space of pairs $(z,X)$.

Take a Büchi length $L\ge3$ over $K$ as in the square test and nonzero integer shifts $u_{ij}=a_i+jh_i$, $0\le j<L$, with $h_i\ne0$. Require
$$
 s_{ij}^2=F_{ij}=z_i+u_{ij}X_i+u_{ij}^2.
$$
Division by $h_i^2$ gives square values of a monic quadratic at $L$ consecutive integers. Comparing coefficients after the square test gives $z_i=(X_i/2)^2$. If $z_i$ is integral, so is $X_i/2$ by integral closedness. Conversely use $X_i=2w_i$ and $s_{ij}=w_i+u_{ij}$.

For **each** ambient coordinate $v$ among $z,X$ choose a negative integer $c_v$ and a separate eight-variable block. Set
$$
 v=c_v+Q(r_v),\qquad Q(r)=r_1^2+r_2^2-r_3^2-r_4^2+r_5^2+r_6^2+r_7^2+r_8^2.
$$
Write $-c_v$ as four integer squares in the final slots. Use $(w_i,0,0,0)$ in the first four slots for $z_i$ and $(w_i+1,0,w_i,1)$ for $X_i$. Every old solution lifts, including both polynomial sections. Eliminating $z,X$ leaves only squares with the original first constant varying.

## Simultaneous choice of constants

Work over an algebraic closure. We want the conditions $F_{ij}=0$ and $v=c_v$ on $S_t$ to meet independently. For each subset of $q$ conditions require that its intersection be empty or of codimension $q$.

First take $t=0$ and vary all $a_i,h_i,c_v$ freely subject to the nonvanishing restrictions on shifts and steps. At a fixed point of $S_0$ the equations in the parameters cost at least $q$ dimensions if consistent. Indeed each selected $c_v$ is prescribed. Within a shift block one equation restricts $a_i+jh_i$ to the at most two roots of a fixed monic quadratic. Two equations leave finitely many choices for $(a_i,h_i)$, and three are impossible since the shifts are distinct. Different blocks use disjoint parameters.

Thus for parameter space of dimension $d$ the incidence has dimension at most $d+\dim S_0-q$. By the fiber dimension theorem the desired property holds on a dense open, since the equations on $S_0$ are affine linear. Intersect these opens for all finitely many subsets. The grid of integral shifts and steps and negative integer constants is Zariski dense, and one can search it by rank tests.

Fix such a choice. For a subset with dependent gradients on $S_t$ the equations are inconsistent at zero. Those gradients are constant in $t$, and consistency is affine linear in $t$ by elimination. Hence there is at most one exceptional value for that subset. Choose an integer $T\ge0$ beyond all exceptional nonnegative integers and set $t=n+T$. Removing a finite prefix preserves many-one completeness. The finitely many prefix answers can be hardcoded and sent to fixed yes and no instances of the tail, which both exist by undecidability.

## Smoothness and irreducibility

Keep $S_t$ temporarily. In the Jacobian of $s_{ij}^2=F_{ij}$ and $Q(r_v)=v-c_v$, each row has its own block of variables. Its derivatives there can all vanish only at $s_{ij}=0$ or $r_v=0$ respectively. The remaining rows needing a pivot on $S_t$ therefore correspond to simultaneous conditions from the arrangement just constructed. Their gradients are independent. This proves smoothness and the expected codimension. Eliminating the graph coordinates preserves both since each removes one variable and one defining equation.

Each $F_{ij}$ is nonconstant by the free $X_i$ coordinate. Their zero hyperplanes are distinct by the intersection property. Valuation at each hyperplane shows that the $F_{ij}$ have independent square classes in the function field. Thus adjoining all the square roots there gives a field of full degree by elementary multiquadratic theory. The same adjunction to the coordinate ring is free with squarefree monomial basis, so it injects into that field.

Now add the $Q$ equations one block at a time. Over the fraction field each defining polynomial is irreducible since factoring into two linear factors would give a quadratic part of rank at most two. Monicity in the first coordinate ensures injection into the corresponding quotient over the fraction field. This proves geometric integrality. Each block adds seven dimensions and adjoining square roots preserves dimension, completing the proof.
