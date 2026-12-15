# Too many rational points on the universal cubic surface

## Statement and scope

ProofAtlas rank 126 in the edition of 13 December 2026 asks for a Manin asymptotic on some nonempty Zariski open subset of every smooth Fano variety over a number field. In that form the assertion is false. This phenomenon is classical. Batyrev and Tschinkel gave counterexamples using diagonal cubic bundles [1]. We give a direct argument over $\mathbb Q$ using the universal family, a matrix of linear forms and elementary counting. We make no claim of priority.

Let $P=\mathbb P^{19}$ parametrize nonzero homogeneous cubics in four variables up to scale. Set
$$
 X=\{([F],p)\in P\times\mathbb P^3\mid F(p)=0\}.
$$
For a rational projective point let $H$ be the maximum absolute coordinate in primitive integral coordinates.

**Theorem.** The variety $X$ is smooth, geometrically integral and Fano over $\mathbb Q$, with arithmetic and geometric Picard ranks two. For every nonempty Zariski open $U\subseteq X$,
$$
 \#\{([F],p)\in U(\mathbb Q)\mid H([F])^{19}H(p)\le B\}
 \ \gg_U B(\log B)^3
$$
for all sufficiently large $B$. The height is anticanonical. The ratio to $B\log B$ therefore tends to infinity. The same lower bound holds for any height comparable up to fixed positive factors.

Moreover the points supplying these bounds may all be drawn from a single Zariski dense thin subset of $X(\mathbb Q)$. This explains why the argument does not refute a formulation permitting removal of a thin set [2].

## 1. The two projections

Evaluation at a point of $\mathbb P^3$ imposes one nonzero linear condition on cubic forms. More precisely the evaluation map from the rank twenty trivial bundle to $\mathcal O(3)$ is surjective, and $X$ is the projectivization of its rank nineteen kernel. This proves smoothness and geometric integrality. By the projective bundle formula, the pullbacks of the two hyperplane classes freely generate the Picard group, also after base extension. Adjunction for a hypersurface of bidegree $(1,3)$ gives
$$
 -K_X=\mathcal O(19,1)|_X .
$$
Both degrees are positive, giving ampleness and the stated height.

The projection to $P$ has cubic surfaces as fibers. We will find a Zariski dense family of rational parameters for which each surface already supplies the asserted lower bound on every nonempty open subset. For each $U$ only one such fiber is needed, so constants need not be uniform in the parameter.

## 2. Dense cubics with an explicit inverse

Vary six linear forms in four variables $x,y,z,t$ and take
$$
 M=\begin{pmatrix}\ell_1&m_1&0\\0&\ell_2&m_2\\m_3&0&\ell_3\end{pmatrix},
 \qquad F=\det M=\ell_1\ell_2\ell_3+m_1m_2m_3.
$$
This family dominates the space of cubics. Specialize $(\ell_1,\ell_2,\ell_3)=(x,y,z)$ and $m_i=t+a_i(x+y+z)$ with distinct rational $a_i$. The differential contains every linear multiple of $xy,xz,yz$ and of $m_i m_j$ for $i\ne j$. Modulo the first three generators, $x m_i m_j$ reduces to $x(t+a_i x)(t+a_j x)$. The three binary quadrics are independent by evaluating at the three distinct roots of the factors. This supplies all cubics divisible by $x$ modulo the first generators, and likewise for $y,z$. Finally $t m_1 m_2$ supplies $t^3$. Surjectivity of the differential gives dominance in characteristic zero.

For $u=[u_1:u_2:u_3]$ form the $3\times4$ matrix $N(u)$ defined by
$$
 N(u)(x,y,z,t)^{\mathsf T}=(u^{\mathsf T}M(x,y,z,t))^{\mathsf T}.
$$
Its four signed maximal minors define a rational map $\phi$ from $\mathbb P^2$ to $\mathbb P^3$. Require $F$ smooth and $N(1,1,1)$ of rank three. These are nonempty open conditions. For smoothness use dominance and the existence of smooth cubics. For rank take $(\ell_1,\ell_2,\ell_3)=(x,y,z)$ and $m_i=t$, when the equations are $x+t=y+t=z+t=0$. Both conditions hold together on a dense open by irreducibility.

Where $N$ has rank three the map takes its kernel point, hence lands on $F=0$. On the smooth surface $M$ has rank two, since at rank at most one all cofactors and therefore all first derivatives of $F$ vanish. The left kernel recovers $u$. This proves injectivity on the indicated open and dominance onto the surface, which is geometrically integral since distinct hypersurface components would intersect and cause singularities.

At each coordinate vertex of $\mathbb P^2$ one equation of $N$ is identically zero by the zero in the corresponding row of $M$. Hence **the four cubic minors have no pure cubes**. This is the source of the extra logarithms.

## 3. A counting lemma for the minors

Clear fixed denominators in the four minors. Let $V$ be any nonempty open of the plane on which the minors define an injective map. We claim that the number of distinct images of rational points in $V$ whose image height is at most $R$ is $\gg_V R(\log R)^3$, with constants also depending on the fixed forms.

Use pairwise coprime positive integers $a,b,c,h,j,k$ and put
$$
 u=[abh:acj:bck].
$$
These three coordinates have joint gcd one. Their pairwise gcds recover $a,b,c$ and then division recovers $h,j,k$. In particular different choices give different projective points. Every cubic monomial other than a pure cube uses at least two coordinates and hence is divisible by $abc$.

Choose independent powers of two $A,D,E$ between $R^{1/100}$ and $R^{1/50}$. Write
$$
 T=\delta(RADE)^{1/3}
$$
for a sufficiently small fixed positive $\delta$. Place the six integers respectively in half-open intervals $[L,2L)$ with
$$
 L=A,\ D,\ E,\ T/(AD),\ T/(AE),\ T/(DE).
$$
The plane coordinates are less than $8T$. After division by $abc$ the image height is at most $C T^3/(ADE)=C\delta^3 R$, at most $R$ by our choice of $\delta$.

All six interval lengths tend to infinity uniformly and their product is $\delta^3 R$. A fixed positive proportion of the tuples are pairwise coprime. Indeed, for each fixed cutoff $P_0$, the limiting proportion avoiding any shared prime up to $P_0$ is, by the Chinese remainder theorem,
$$
 \prod_{p\le P_0}(1-1/p)^5(1+5/p).
$$
These products have a strictly positive lower bound since each factor is positive and differs from one by $O(p^{-2})$. In any of the intervals the proportion of multiples of a prime $p$ is $O(1/p)$ uniformly, since for $p\ge 2L$ there are none and otherwise the count is at most $L/p+1$. The union bound over pairs therefore discards at most $O(\sum_{m>P_0}m^{-2})$ for the remaining primes. Choose the cutoff large first.

The complement of $V$ lies in the zeros of some nonzero homogeneous polynomial. Substitution of the three coordinates gives a nonzero polynomial in six variables, as one sees by setting $a=b=c=1$. Its zeros occupy a vanishing proportion of the box. Indeed, for total degree $e$ on a product grid with minimum cardinality $s$, the fraction of zeros is at most $e/s$. Induct on the variables, excluding first the zeros of the leading coefficient in the last variable and then using the univariate root bound.

Thus each box supplies $\gg R$ points. Distinct triples of powers of two give disjoint choices by the half-open intervals for $a,b,c$. The number of choices is $\gg(\log R)^3$, proving the claim.

## 4. Returning to the total space

The surface projection $X\to P$ takes $U$ to a dense constructible set containing a nonempty open. By dominance the inverse image of that open in the good six-form parameter space is a nonempty open. It has rational points since the parameter space is open in affine space over an infinite field. Choose such a rational tuple. Then $U$ meets the resulting smooth surface in a nonempty open, whose inverse image meets the injectivity domain of $\phi$ in a nonempty open $V$. Apply the lemma with $R=B/H([F])^{19}$. The parameter is now fixed, proving the theorem's lower bound.

## 5. A single thin set supplies the lower bound

Require all six coefficients at $t$ to be nonzero and the first three forms pairwise nonproportional. Impose these open conditions before selecting the fiber. Normalize each form to have coefficient one at $t$, retaining the relative coefficient in
$$
 F=\ell_1\ell_2\ell_3+\lambda m_1m_2m_3,\qquad \lambda\ne0 .
$$
Normalization is used only to describe the image in $P$. The count can use the original tuple.

The normalized parameter space has dimension $6\cdot3+1=19$. Restrict to the open with smooth cubic and first three forms distinct. Its map to $P$ is dominant by Section 2 and normalization, hence generically finite. The degree exceeds one because permuting the first three forms acts faithfully over $P$.

Pull the map back to $X$ over the smooth cubic locus. The resulting total space is integral. Indeed over the normalized parameters it is a smooth family with geometrically integral fibers over a smooth integral base. Components are disjoint by smoothness and dominate by openness, so the integral generic fiber allows just one. The map to $X$ remains generically finite of the same degree by restricting first to an open where the parameter map is finite flat.

The image of rational points under this dominant generically finite map of degree greater than one is thin. All points counted on the selected fibers belong to this single image, since normalization preserves rationality. Thus a thin set can supply the lower bound on every nonempty open. Removing it can eliminate the entire contribution just exhibited. $\square$

## 6. Arbitrarily large logarithmic discrepancies

For every fixed $m\ge1$, $X^m$ has Picard rank $2m$ by iterating the projective bundle description over $(\mathbb P^3)^m$. Its anticanonical height is the product of those above. On every nonempty open the count is $\gg B(\log B)^{4m-1}$ whereas the proposed rank formula has exponent $2m-1$.

Choose a tuple of good rational parameters meeting the open by dominance as in Section 4, retaining the restrictions of Section 5. Fix one sufficiently small $\delta$ per surface at all scales. The inverse image of the given open on the product of planes contains the nonvanishing set of a nonzero multihomogeneous form inside the product of injectivity domains. Apply the count in all factors together. The one excluded polynomial on the product grid still has vanishing zero proportion, and coprimality is required only within each sextuple. No product of opens inside the given open is needed.

Take $R_i=8^{b_i}$ with $\sum b_i=L$ where $L=\lfloor\log_8(B/\prod_i H([F_i])^{19})\rfloor$. Require each $b_i\ge L/(2m)$. There are $\gg_m L^{m-1}$ such integer tuples by distributing the remaining sum. For each tuple the boxes give $\gg B(\log B)^{3m}$ images. They are disjoint across tuples. The primitive plane coordinates recover the first three integers and their dyadic intervals in each factor. With those intervals fixed, changing $b_i$ by at least one changes $T$ by a factor of at least two in one direction, giving disjoint half-open intervals for the remaining integers. This proves the bound. The witnesses again lie in a thin set by pulling back the cover of Section 5 along the first projection.

## References

1. V. V. Batyrev and Y. Tschinkel, *Rational points on some Fano cubic bundles*, 1996, arXiv:alg-geom/9602013, Theorem 3.1.
2. B. Lehmann and S. Tanimoto, *On the geometry of thin exceptional sets in Manin's conjecture*, arXiv:1607.03499, Example 5.2.
3. ProofAtlas, *Top 500 Open Math Problems*, v36, status correction 5, rank 126. The statement tested here is the open-subset formulation of this entry.
