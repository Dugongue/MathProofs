# Every valuation and almost every reduction over a surface field

**Research note.** This written proof proposal has not undergone independent review or formal verification and makes no priority claim.

## Theorem

Let $K=\overline{\mathbb Q}(s,t)$. Existence of a rational point on smooth projective hypersurfaces over $K$ with coefficients in $\mathbb Z[s,t]$ is undecidable even under all of the following simultaneous promises.

1. The ambient dimension and degree are fixed, the canonical bundle is ample, and there are closed points of degrees two and three.
2. There is a line over the henselization at **every nontrivial valuation** of $K$, including those of positive residue characteristic. There is a line over the completion for every nontrivial absolute value.
3. For all but finitely many rational primes $p$, the reduction is smooth and contains a line over $\overline{\mathbb F}_p(s,t)$. The finite exceptional set here may depend on the input.

Indeed, every computably enumerable set can be encoded, with fixed dimension and degree for each set. Rational-point and rational-line existence give the same answer on the resulting inputs. The arithmetic of the two named variables is essential.

We start with the construction in *Everywhere locally soluble smooth hypersurfaces over complex surface fields* [S]. Its conics address valuations with low-transcendence residue fields. We add a fixed projective scheme with no global point whose positive-characteristic witnesses come from Frobenius. Smoothness of a larger ambient hypersurface in bad residue characteristics is never needed for the henselian assertion.

## 1. A fixed projective scheme

Write $E:y^2=f(x)=x^3+x+1$. Let $E_s,E_t$ be the smooth complete twists $f(s)Y^2=f(X)$ and $f(t)Y^2=f(X)$. Their generic generators are $G_s=(s,1)$ and $G_t=(t,1)$. In the field
$$
L=K(\sqrt{f(s)},\sqrt{f(t)})=\overline{\mathbb Q}(E\times E)
$$
identify the twists with $E$ and write $P,Q$ for the respective generic generators. A $K$-point of either twist has the form $[a]P+T$ or $[a]Q+T$ with $a$ an integer and $T$ of order dividing two by the odd-map calculation of [S].

For three points $A,M$ on the first twist and $B$ on the second, use $C(A,B,M)$ for the closed requirement with projective witnesses
$$
x(M+B)Y^2+x(A+Q)Z^2=W^2
\tag{1}
$$
over $L$, imposing the cleared homogeneous equation at infinity as in [P, Section 1]. Weil restrict the conic incidence and its plane witnesses to $K$. All data descend from $\mathbb Q(s,t)$ via the two indicated square roots. By [P, Section 1], if $A,B,M$ have integer coefficients $a,b,m$ respectively in the odd-map description, (1) forces $m=ba$. The possible two-torsion translations do not affect the conclusion. In detail, if $m-ba\ne0$, the graph $A+Q=(0,1)$ gives order one for the second coefficient, while the first coefficient reduces to the $x$-coordinate of multiplication by $m-ba$ followed by translation on $E$. Its simple zeros make it a nonsquare, contradicting reduction of a primitive conic vector.

Take eight triples $A_i,B_i,M_i$ for $0\le i\le7$ and impose
$$
C(G_s,B_i,A_i),\qquad C(A_i,B_i,M_i),\qquad
G_s+\sum_{i=0}^7 M_i=O,
\tag{2}
$$
with the final equation in the first twist. These are closed projective incidences. Denote the resulting projective scheme by $Y$. A global point would give $a_i=b_i$ and $m_i=a_i^2$, so the last equation would imply $1+\sum_i a_i^2=0$ in $\mathbb Z$. Hence $Y(K)$ is empty.

## 2. Positive-characteristic witnesses

Take $p>5$ with $p\ne31$, and suppose the residues $\bar s,\bar t$ are algebraically independent over $k_p=\overline{\mathbb F}_p$. The curve $E$ has good reduction over $\mathbb F_p$ since its discriminant is $-16\cdot31$. Let $\pi$ be its $p$-power Frobenius, $a$ its Frobenius trace, and $d=4p-a^2>0$. The positivity follows from Hasse's bound and the fact that $p$ is prime. The Frobenius equation [Si] gives
$$
(2\pi-[a])^2=[-d].
$$
There exist eight **nonzero** endomorphisms $\lambda_i$ of this reduced curve satisfying
$$
[1]+\sum_{i=0}^7\lambda_i^2=0 .
$$
Take $\lambda_0=[5]\big(2\pi-[a]\big)$. To express $25d-1$ as seven nonzero squares, represent $25d-22\ge0$ by four squares using Lagrange's theorem. Discard zeros and add a representation of 21 by the needed number of nonzero squares, between three and seven. The respective tuples are
$$
(1,2,4),\quad (2,2,2,3),\quad (1,1,1,3,3),\quad
(1,2,2,2,2,2),\quad(1,1,1,1,2,2,3).
$$
Use the resulting seven integers as multiplication endomorphisms. Multiplication by a nonzero integer remains a nonconstant isogeny in positive characteristic, even when inseparable.

Over $k_p(\bar s,\bar t)$ take the twist points given by
$$
A_i=\lambda_i(P),\qquad B_i=\lambda_i(Q),\qquad
M_i=\lambda_i^2(P),
$$
where here $P,Q$ denote the reduced generic points after adjoining the two square roots. These expressions descend because homomorphisms commute with negation. The sum equation holds. For the first conic in (2) the two arguments of $x$ are $\lambda_i(P+Q)$ and $P+Q$. For the second they are $\lambda_i(\lambda_i(P)+Q)$ and $\lambda_i(P)+Q$. Each pair is defined over the function field of a single elliptic curve over $k_p$, generated by its second argument. Both coefficients are finite and nonzero since all endomorphisms used are nonconstant and the second arguments are generic points. Tsen's theorem supplies a projective point on each of these smooth conics. This constructs witnesses for the reduced equations.

## 3. Lifting at valuations over a rational prime

Let $v$ be a valuation of $K$ of residue characteristic $p>5$, $p\ne31$, under the independence assumption of Section 2, and let $R$ be its henselian valuation ring after henselization. Its residue field contains $k_p$ as the residue of $\overline{\mathbb Q}$. Both $s,t$ and $f(s),f(t)$ are units. The twists are smooth elliptic schemes over $R$. Lift all the reduced $A_i,B_i$ and the first seven $M_i$ arbitrarily to $R$-points by smoothness. Define the last $M_i$ by the sum equation. It has the required reduction. There is no need to lift the endomorphisms.

The two square roots give a finite étale algebra over $R$, a product of henselian local rings. In each residue factor the solutions of Section 2 are available by extending scalars and choosing the corresponding square roots. Each conic after substitution has smooth reduction with unit coefficients. Lift its projective point in each factor by Hensel's lemma, independently of the other conics. On taking generic fibres these are exactly the required Weil-restricted witnesses for (2). Thus $Y$ has a point over the henselization.

## 4. All remaining valuations

Use the three conics and the cubic of [S], taking the ratios
$$
u_i=\frac{s-2i}{s-(2i+1)},\qquad
v_i=\frac{t-2i}{t-(2i+1)},\qquad i=0,1,2 .
$$
The forms $X^2+u_i Y^2+v_iZ^2$ and $X^3+u_0 Y^3+v_0 Z^3$ have no $K$-point by the iterated Laurent series argument of [S]. They provide points of degrees two and three.

For residue characteristic zero the valuation is trivial on $\mathbb Q$ and hence on its algebraic closure. A nontrivial such valuation has residue field of transcendence degree at most one over $\overline{\mathbb Q}$ as in [S]. At least one pair of ratios consists of units. Its smooth reduced conic has a point by Tsen's theorem and hence a henselian lift.

In residue characteristic $p>5$ the six values in each coordinate stay distinct. If the two projective residues of $s,t$ are not independent finite elements over $k_p$, some pair of unit ratios again exists. Its residues lie in a field of transcendence degree at most one over $k_p$, since each ratio depends on one projective residue and takes the value one at infinity. Tsen and Hensel apply as before. This argument uses only the subfield generated by the coefficients of that conic.

For $p\in\{2,3,5,31\}$ put $M=2\cdot3\cdot5\cdot31$ and include two additional finite schemes
$$
Z^2-Z-Ms=0,\qquad Z^2-Z-M/s=0.
$$
Neither has a $K$-point since the respective discriminants have simple zeros. At least one of $s,1/s$ is integral, and for that choice there is a simple residue root zero. This covers all the remaining valuations.

## 5. The smooth hypersurfaces

Use the projective integer witnesses of [S] over the rational surface for the desired computably enumerable set. Adjoin $Y$ and the auxiliary curves and finite schemes of Section 4 by disjoint union. Multiply by a ruling line and use the same embeddings and transfer [T, Section 4] as in [S]. All added schemes are fixed and have no $K$-point. Thus the reduction preserves the global decision problem and the index-one property. The local witnesses just proved supply actual lines by containment. Nonarchimedean completions are henselian and archimedean completions are complex, so every nontrivial absolute value is covered as well.

Finally, for each fixed input the embedding of $Y$ times the line and its containment in the hypersurface spread to all but finitely many characteristics over the generic $(s,t)$-plane. More concretely all the projective equations, changes of charts and ideal memberships involved in the embedding and containment use finitely many rational functions in $s,t$ with rational coefficients. Clearing denominators and excluding primes at which any required nonzero polynomial vanishes identically gives the same construction over the residue function fields. The discriminant remains nonzero after excluding finitely many more primes. Section 2 supplies the desired line on every such reduction. This proves the theorem.

## 6. Keeping all degrees fixed with one algebraic input

Use the projective witnesses of [P] instead of those of [S]. Adjoin exactly the same fixed schemes from Sections 1 and 4 above. The transfer for a constant parameter gives a single integer polynomial $F(u,s,t,X)$ with the prime-isogeny locus of [P], because the added schemes have no global point. For every admissible algebraic $u$ it has all the henselian and completion properties just proved over $K$. It also has lines on the smooth reductions over $\overline{\mathbb F}_p(s,t)$ for all but finitely many finite places of its number field of coefficients, by the same spreading argument for that fixed parameter. Thus all polynomial degrees can be fixed if one algebraic constant of unbounded degree is allowed as input.

## References

* [P] *Prime isogeny degrees as the exact section locus of a single hypersurface family*, accompanying note, Section 1.
* [S] *Everywhere locally soluble smooth hypersurfaces over complex surface fields*, accompanying note.
* [Si] J. H. Silverman, *The Arithmetic of Elliptic Curves*, second edition, Springer, 2009, Chapter V.
* [T] *Undecidable rational points on smooth hypersurfaces over real function fields*, accompanying note, Section 4.
