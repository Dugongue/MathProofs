# The orientation double cover and a Frobenius correction for fixed signs

Let $k=\mathbb F_3$, $F$ entrywise cubing, and $\chi$ any product of designated determinants on a diagram of based spaces. The comparison problem with a fixed sign asks for the sign of a rational transporter under the promise that every rational source automorphism has positive sign. Empty comparisons are allowed. We give an exact descent formula that also handles the absence of that promise.

Take the **reduced geometric** source stabilizer $G$, its identity component $H$, and $\Pi=G/H$, with their Frobenius actions. We work with geometric points throughout. Reduction does not change rational points over finite fields. A character of $H$ below means an algebraic homomorphism to the multiplicative group over the algebraic closure.

## Connected obstruction

The following statements are equivalent:

1. Every element of $H(k)$ has positive sign.
2. The character $\chi|_H$ is a square in the geometric character group.
3. The algebraic group
   $$
   \widehat H=\{(g,z):g\in H,\ z^2=\chi(g)\}
   $$
   is disconnected.

Indeed a square root character $\psi$ splits the cover into its two graphs. It is unique because a connected group has no nontrivial character valued in $\mu_2$. Thus it is Frobenius invariant as a character defined over $k$, so $\chi(g)=\psi(g)^2=1$ for $g\in H(k)$. Conversely this is a finite étale double cover. If disconnected, each component maps onto $H$ by finiteness, openness and connectedness, with degree one. The identity component gives a group section and hence a square root character.

If the cover is connected, [Lang's theorem](https://math.stanford.edu/~conrad/249CS13Page/handouts/langunirat.pdf) applied to it gives $(g,z)$ with
$$
(g,z)^{-1}F(g,z)=(1,-1).
$$
Thus $g\in H(k)$ and $\chi(g)=z^2=-1$. This proves the equivalence. In particular the fixed-sign promise forces a geometric square root on the entire identity component, even if it has large nonabelian simple quotients.

## Exact descent, including disconnected stabilizers

If there is no geometric isomorphism there is nothing to descend. Otherwise take **any** geometric transporter $P$ from the source to the target, both defined over $k$. For each representative $c$ of a component of $G$, put
$$
R_c=Pc,\qquad h_c=R_c^{-1}F(R_c).
$$
Keep precisely the components with $h_c\in H$. In the component group this is the equation
$$
\bar c=\overline{P^{-1}F(P)}\,F(\bar c).
$$

**Theorem.** The rational comparison is empty exactly when no component survives. If one survives and the double cover is connected, both signs occur. Otherwise the full rational sign set is
$$
\left\{\frac{\chi(R_c)}{\psi(h_c)}: h_c\in H\right\}.
$$
In the fixed-sign case any one surviving component gives the answer. The test for a negative rational automorphism is the same formula with $P=1$, so the remaining finite obstruction involves only Frobenius-fixed components.

**Proof.** A rational point of $R_cH$ requires $h_c\in H$. Conversely choose $x\in H$ with $xF(x)^{-1}=h_c$ by Lang's theorem, applied to $x^{-1}$. Then $R_c x$ is rational. Every rational point in this coset differs from it on the right by $H(k)$. In the square-root case
$$
\psi(h_c)=\psi(x)/\psi(x)^3=\chi(x)^{-1}.
$$
This proves the formula without constructing $x$. The ratio indeed squares to one since $\chi(h_c)=\chi(R_c)^2$. The construction is independent of representative choices. In the other case multiplication by a rational reversal in $H$ realizes both signs. This proves the theorem.

Two useful specializations follow.

* When $H$ is trivial, only the finite component equation remains. If $\Pi$ is supplied as a finite abelian group with Frobenius in invariant-factor coordinates, the equation is a linear congruence. The same simplification applies for nontrivial $H$ in the fixed-sign case if one can lift the resulting component. In the general square-root case the other surviving components form a translate of $\Pi^F$. Their sign ratios are a character of $\Pi^F$, since $G(k)\to\Pi^F$ is surjective by the same Lang argument and $H(k)$ has trivial sign. Thus it suffices to lift generators of $\Pi^F$ in addition to one solution.
* If the entire stabilizer is connected and a geometric transporter is defined over an odd-degree extension $E/k$, the fixed sign is simply $\operatorname{Nm}_{E/k}\chi(P)$. Indeed compare with a rational transporter, whose existence follows from the theorem. Their ratio lies in $H(E)$, where its character is a square. The norm kills this square and preserves the ground-field sign.

## Evaluating the correction without a character lattice

Under the fixed-sign promise the square root is guaranteed, and it is unnecessary to construct it as a global function in either of the following situations.

1. If $h_c$ has odd order dividing $b$, then $\psi(h_c)=\chi(h_c)^{(b+1)/2}$. In particular the correction is one on unipotent elements.
2. Suppose supplied rational curves in $H$ form a chain from the identity to $h_c$, with matrix entries given by univariate rational functions regular at both designated parameter values. Along each curve the reduced rational function $\chi$ is a square. Take either of its two rational square roots and divide its endpoint values in traversal order. The sign choice cancels. Multiplying the ratios gives $\psi(h_c)$, since the character itself supplies one of those roots on every curve. If coefficients lie in a finite field, the restriction of $\psi$ is defined over that field as well. Coprime numerator and denominator can be square-rooted after normalizing the denominator, by successive coefficient comparison after removing the lowest powers and choosing the constant square root. Characteristic three makes division by two legitimate.

These give polynomial additional arithmetic cost for explicit polynomial-size component data, polynomial-degree fields, geometric transporters and curve descriptions of polynomial total degree and length, or odd orders with polynomial bit lengths. The assumptions concern supplied or separately recoverable data. They do not establish that an ordinary decision oracle computes a geometric transporter or these curves.

## Why odd-degree descent alone fails

Take the field algebra $A=\mathbb F_{3^l}$ with odd $l\ge3$ and designate its underlying vector space. Every rational algebra automorphism belongs to a cyclic group of odd order, so its sign is positive. Yet after extension to $E=\mathbb F_{3^l}$ the algebra splits into $l$ copies of $E$. A transposition of factors is a geometric self-comparison with determinant $-1$ and norm $-1$. Rational self-comparison has sign $+1$ only. Here $H$ is trivial and Frobenius acts on $S_l$ by conjugation by an $l$-cycle. The component equation excludes the transposition. Thus the difference between rational and geometric sign can persist even over odd-degree extensions and in the fixed-sign problem.
