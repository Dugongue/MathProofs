# Sharp scalar periods for smooth complex determinantal nets

Let $M$ be an $n$ by $n$ matrix of linear forms in three variables over $\mathbb C$, with $n\ge4$. Suppose $F=\det M$ defines a smooth plane curve $C$. Write $S=\mathrm{SL}_n\times\mathrm{SL}_n\times\mathrm{SL}_3$ acting by changes of the two matrix bases and the variables. Define
$$
 B_M=\{t\in\mathbb C^*: tM\in S M\},\qquad
 g=\gcd(3,n),\qquad l=3n/g .
$$

**Theorem.** The scalar period group is $B_M=\mu_{le}$, where the positive integer $e$ satisfies
$$
 e\mid n-1,\quad\text{or}\quad e\mid g,\quad\text{or}\quad
 (n\equiv3\pmod4\ \text{and}\ e\mid4).
$$
In particular $e\le n-1$, sharply for every $n\ge4$. Every smooth plane curve of degree $n$ has a dense open set of determinantal classes with $e=1$. Thus even a single fixed determinant curve can give both extreme periods.

The ordinary general linear orbit consists of the scalar translates of the special linear orbit, since over $\mathbb C$ each invertible matrix is a scalar times a determinant-one matrix. Consequently $tM$ and $sM$ belong to the same special linear orbit exactly when $t^{le}=s^{le}$. This is a geometric statement about the complex smooth stratum.

## The character on the curve

Let $L$ be the cokernel on $C$ in
$$
 0\to\mathcal O_{\mathbf P^2}(-2)^n
 \xrightarrow{M}\mathcal O_{\mathbf P^2}(-1)^n
 \to i_*L\to0 .
$$
Smoothness forces corank one at every point of $C$, so $L$ is a line bundle. The sequence gives $H^0(L)=H^1(L)=0$. In particular $\deg L=g_C-1$, where $g_C$ is the genus. Conversely these ineffective line bundles parametrize determinantal presentations up to constant row and column operations by [Beauville, *Determinantal hypersurfaces*, §3](https://arxiv.org/pdf/math/9910030#page=9).

Take the finite group $G_L$ of projective transformations $h$ preserving $C$ with $h^*L\simeq L$. Finiteness follows from $g_C>1$ and faithfulness of the action on the curve. For a matrix representative $H$ write $F(Hx)=\lambda F(x)$. Then
$$
 \chi(h)=(\det H)^{n/g}\lambda^{-3/g}
$$
is a well-defined character, since scalar changes of representative cancel. We claim
$$
 B_M=\{t:t^l\in\chi(G_L)^{-1}\}.
$$
Indeed $h$ lifts to $A M(Hx) B=M(x)$ with $A,B$ invertible exactly when it fixes $L$, by uniqueness of the presentation. The determinant gives $\det A\det B=\lambda^{-1}$. Dividing $A,B,H$ by roots of their respective determinants gives a special linear transformation to $tM$ with $t^l=\chi(h)^{-1}$. All $l$ choices occur by the centers of the three special linear groups. Conversely any special linear transformation to $tM$ induces such an $h$, with $\lambda=t^n$ for its determinant-one representative. This proves the claim. Thus $e=|\chi(G_L)|$.

For any nonidentity projective symmetry the fixed locus on $\operatorname{Pic}^{g_C-1}$ is proper. Otherwise the action on the Jacobian and hence on canonical differentials would be trivial. The canonical system embeds $C$ by adjunction. Removing these finitely many proper loci and the theta divisor gives the asserted dense open.

## A restriction that the curve alone does not impose

For nonidentity $h\in G_L$ choose a linearization of $L$ for its cyclic group by rescaling an isomorphism so that its order divides that of $h$. The holomorphic Lefschetz formula for a line bundle on a curve gives
$$
 0=\sum_{p\in C^h}\frac{w_p}{1-r_p},
$$
where $r_p$ is the tangent multiplier and $w_p$ a unit-modulus fibre multiplier. Indeed both cohomology groups vanish. Nontrivial finite-order automorphisms have tangent multiplier different from one at a fixed point, by local linearization. It follows that $h$ cannot have just one fixed point. With exactly two fixed points the tangent multipliers are equal or inverse, since the distances of two unit complex numbers from one coincide only in those cases. We use the classical Atiyah–Bott holomorphic Lefschetz theorem only in this form.

## Bounding the character

Choose $h$ whose character generates the image. Diagonalize its representative with roots of unity on the diagonal. Write eigenvalues additively in $\mathbb Q/\mathbb Z$ as $a,b,c$, and the eigenvalue of $F$ as $w$. The character has additive value
$$
 k=(n/g)(a+b+c)-(3/g)w.
$$
Put $q=n-1$. At a coordinate vertex of weight $a$ off the curve, $na=w$. At a vertex on the curve smoothness requires a monomial with exponent $q$ there and exponent one at another vertex of weight $b$, so $qa+b=w$. Draw an arrow to this other vertex. With three distinct weights the arrow is unique, and the tangent multiplier has weight $c-a$.

If two weights coincide normalize to $(a,0,0)$. The fixed line is not a component, hence $w=0$. At the remaining vertex either $na=0$ or $qa=0$, giving character order dividing $g$ or $q$. Identity is included.

Suppose now all weights are distinct. If all three vertices are off the curve, $gk=0$. Exactly one vertex on the curve is impossible by Lefschetz.

With two vertices on the curve normalize the other to weight zero, so $w=0$ and the two weights are $a,b$.

* If both arrows point to the zero vertex then $qa=qb=0$.
* If they point to each other, the tangent weights are $-a,-b$. Distinctness and Lefschetz give $b=-a$, so $k=0$.
* Otherwise relabel so that $a$ points to $b$ and $b$ to zero. The tangent weights $-a,a-b$ force $b=2a$ since $b\ne0$. Thus $(n+1)a=2(n-1)a=0$. The order of $a$ divides four, and cannot be one or two since $b\ne0$. This forces $n\equiv3\pmod4$.

Finally let all vertices be on the curve. A two-cycle with an incoming third arrow is impossible. Indeed normalize the vertex receiving the extra arrow to weight zero, its partner to $b$ and the third to $c$. Then $w=b=qb=qc$. A monomial supported on the latter two variables would require
$$
 (n-j)b+jc=b,\quad\text{hence}\quad b+j(c-b)=0.
$$
But $(q-1)b=0$ and $q(c-b)=0$, forcing $b=0$. With no such monomial the curve contains a line. Thus the arrows form a three-cycle. In cyclic order with weights $0,b,c$ we have $w=b$, $c=(1-q)b$ and $qc=b$, whence
$$
 gk=n(b+c)-3b=-(q^2-q+1)b=0 .
$$
These cases give the divisibility assertion. The exceptional order four can occur in this list only for $n\ge7$, so $e\le n-1$ throughout.

## Attainment

Use a diagonal with entries the $n$ linear factors of $y^n+z^n$, put $x$ on the first superdiagonal and $(-1)^{n-1}y$ in the lower left corner, and set every remaining entry to zero. Its determinant is
$$
 F=y^n+z^n+x^{n-1}y .
$$
The three partial derivatives have no common projective zero. For a primitive $(n-1)$st root $\zeta$, substituting $\zeta x$ for $x$ is conjugation by the diagonal with entries $1,\zeta^{-1},\ldots,\zeta^{-(n-1)}$. Hence the symmetry fixes the presenting bundle. Its character is $\zeta^{n/g}$ of exact order $n-1$. This proves sharpness.
