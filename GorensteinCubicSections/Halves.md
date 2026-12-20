# Smoothing a Gorenstein algebra with a transverse limit

Work first over $\mathbb C$. Let

$$
B=\mathbb C\oplus X\oplus Z,\qquad xx'=Q(x,x')\in Z,
\qquad N=\dim X,\quad s=\dim Z,\quad L=1+N+s .
$$

Assume $Q$ surjective, with a nondegenerate linear combination of its forms. Form the trivial extension

$$
G=B\oplus B^*,\qquad (a,f)(b,g)=(ab,a g+b f),
\qquad \lambda(a,f)=f(1).
$$

The pairing $\lambda(uv)$ is the fixed perfect evaluation pairing. The algebra is graded Gorenstein with pieces

$$
1,\quad X\oplus Y,\quad Z\oplus X^*,\quad \mathbb C,\qquad Y=Z^*.
$$

Indeed mixed products of $X,Y$ span $X^*$ by nondegeneracy, and the pairings of complementary degrees are perfect. Write $\mathfrak m$ for the radical and $V=\mathfrak m/\mathfrak m^2$.

Assume the rank of each nonzero form $Q_y$ exceeds $2s$. Then $X$ is intrinsic in $V$. It consists of the directions where multiplication from $V$ to $\mathfrak m^2/\mathfrak m^3$ has rank at most $2s$. In the decomposition $X\oplus Y$ the matrix at $x+y$ is

$$
\begin{pmatrix}
Q_y & (Q_j x)_j\\
(Q_j x)_j^t&0
\end{pmatrix}
$$

in bases paired by the top degree. For $y=0$ the two cross blocks give the upper bound, and otherwise the leading block gives the strict lower bound.

## The intrinsic test

A half is the ideal on $L$ out of $2L$ points of a split algebra. We call a limiting half $J$ transverse when its image in $V/X$ is onto. As a proper ideal in the local algebra it lies in $\mathfrak m$. No half is supplied in the input.

**Theorem.** $B$ is smoothable if and only if some smoothing of $G$ has a transverse limiting half. Equivalently one may prescribe that the half tend to $B^*$. In the latter case one can require both complementary halves to tend to $B^*$.

For the forward direction take split products tending to $B$ and apply the extension construction. Each extended algebra is a product of $L$ dual-number algebras. In each factor replace $t^2=0$ by $t^2=\epsilon t$. The complementary ideals on the two points tend to the same dual line as $\epsilon$ tends to zero. Take $\epsilon$ small enough for each approximant in the original coordinates. This proves the strongest forward assertion.

Conversely let $\pi:G\to B^*$ be the projection. Transversality gives a vector of $J$ with leading part $x+y$ where $Q_y$ is invertible. Multiplication by all vectors of $X$ gives elements of $J\cap\mathfrak m^2$ with $X^*$ projections spanning $X^*$ by the displayed matrix. Multiplication into the top degree also puts the socle in $J$. Together with surjectivity onto $Y$, this proves that $\pi|_J$ is onto, hence an isomorphism by dimension. Thus $B\to G/J$ is an algebra isomorphism. Taking the quotients by the convergent halves now smooths $B$, since transversality to the vector space $B$ persists and the quotient products converge in this fixed complement. This step needs neither $J^2=0$ nor coincidence of the two limiting halves.

In fact every such $J$ is the graph over $B^*$ of a linear map to $B$. In the quotient its degree-one graph has no $X$ component if $J^2=0$: writing that component as $g(y)$ gives $Q_y g(y)=0$ for all $y$, hence $g=0$ by the dense set of invertible forms. The proof above avoids assuming this extra condition.

## Ensuring the rank gap

Use the auxiliary construction in [Assembly](Assembly.md) with $s=d+1$. Instead of just two translated interpolation sets use $2s+4$ disjoint translates of the same set, by distinct sufficiently spaced positive multiples of the all-ones vector. Choose weights with the same moment equations and all entries nonzero as there. Nothing in the commutator recovery changes. For every nonzero affine polynomial in the node coordinates at least one evaluation in each set is nonzero. For a stronger bound, in each translate the evaluations on the points $0,u_i,2u_i$ translated together give at least two nonzero entries if any slope is nonzero, since at most one of the three values in that direction vanishes. If all slopes vanish every entry is nonzero.

The corresponding diagonal bilinear form on the node space therefore has rank at least $4s+8$. Restriction to the orthogonal complement of the constant and the $d$ first images costs at most $2s$ in rank. Quotienting by the constant line costs nothing further since that line is in the radical of the restriction. The hard summand is orthogonal and cannot decrease rank. Thus every nonzero combination has rank greater than $2s$. The length remains polynomial. This establishes the intrinsic hypothesis uniformly, including at negative instances.

## What is still required for ordinary smoothability

Every split smoothing admits limits of halves after taking subsequences. The theorem needs at least one transverse limit in some smoothing. For example $\mathfrak m^2$ is an abstract half-dimensional square-zero ideal with zero projection to $V/X$. Its existence alone says nothing about whether it occurs as a limit. The argument establishes hardness of the transverse test and does not establish hardness of ordinary Gorenstein smoothability.