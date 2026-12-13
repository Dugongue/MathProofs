# A smooth Fano quartic with undecidable line chains and direct conics

**Theorem.** There is a single smooth quartic hypersurface $X/\mathbb Q$ with a computable sequence of distinct rational marks $p_w$ such that

* Rational line-chain connectivity on the marks is a universal computably enumerable equivalence relation. Connectivity to one fixed mark is computably enumerable complete. No computable function bounds shortest positive chain lengths.
* Every pair of distinct marks is joined by a smooth rational conic over $\mathbb Q$, and no single line of $X$ joins them.
* Over every completion of $\mathbb Q$ every two marks can be joined by at most two lines.

One may take $X$ in every sufficiently large ambient dimension. Thus it can be Fano of arbitrarily large index and satisfy weak approximation. No Diophantine definition of the integers in the rationals is needed.

The proof separates the geometry of lines by using their mixed fourth-degree coefficients. A sum of squares of bilinear forms then controls which lines occur. An everywhere locally soluble quartic with no rational point supplies the local paths.

## 1. A bilinear incidence relation

Use the group and projective action in Section 1 of *An exact change in rational chain connectivity at any prescribed degree*, based on [Nies–Sorbi](https://arxiv.org/abs/1609.03371) and [The line-scheme construction, Sections 25.1–25.2](https://hexagonmath.org/pdf/2612.00619v1#page=85). Recall the data. The subgroup $\Gamma\subset F\times F$ consists of pairs of free group words with equal image under a quotient $\pi : F\to G$, where equality in the finitely presented group $G$ is universal among computably enumerable equivalence relations. The finite symmetric generating list $H$ includes the identity. There is a rational linear action $g$ on a vector space $V$ and computable vectors $b_w$ whose projective $\Gamma$-orbits coincide exactly for $\pi$-equal words. The projective points $[b_w]$ are distinct for distinct reduced words.

Give the chosen coordinates on $V$ the ordinary sum-of-squares norm. Use $W=V\otimes V$ with tensor coordinates and write $T_h=g_h\otimes g_h$. The vectors

$$
 r(v)=\frac{v\otimes v}{\|v\|^2}
$$

for nonzero rational $v$ have unit norm. The projective action on their directions is the original one through the quadratic Veronese embedding.

Use two blocks

$$
 x=(x^0,x^1,u),\qquad y=((y_h)_{h\in H},v)
$$

where $x^0,x^1,y_h$ are in $W$ and $u,v$ are blocks of additional coordinates. Let $L(x,y)$ be the list of bilinear forms comprising

$$
 x^0\wedge y_h,\qquad x^1\wedge T_h y_h
 \quad(h\in H),\qquad u\otimes y,\qquad x\otimes v .
$$

When both $x$ and $y$ are nonzero, $L=0$ forces $u=v=0$. The nonzero coordinates among the $W$-blocks all then have projective directions in a single $\Gamma$-orbit. In fact any two of them are related by at most two generators, by going through a nonzero block on the opposite side.

## 2. Two smooth quartic forms

Construct a quartic form $P(x)$ with the following properties. It is positive on every nonzero real vector, defines a smooth projective hypersurface over $\mathbb C$, equals $\|x\|^4$ when $u=0$, and satisfies

$$
 [s^2t^2]P(sa+tb)\ \ge\ \|a\|^2\|b\|^2
$$

for all real vectors $a,b$. Construct $Q(y)$ with the same properties relative to $v=0$.

Here is a proof of existence. Take at least as many additional coordinates as original coordinates in each block. With original coordinates $X_i$ and additional coordinates $U_j$, perturb $\|(X,U)\|^4$ by

$$
 \delta\sum_i U_i X_i^3+P_0(U).
$$

At $U=0$ the $U_i$ derivatives include $\delta X_i^3$, giving smoothness there for $\delta\ne0$. Away from $U=0$ the quartics $P_0$ have no common zero, so characteristic-zero Bertini gives smoothness for general $P_0$. The unperturbed mixed coefficient is

$$
 2\|a\|^2\|b\|^2+4\langle a,b\rangle^2.
$$

Consequently positivity and the required lower bound persist under sufficiently small perturbations by compactness on the unit spheres and homogeneity. Choose $\delta$ small, rational and nonzero, and choose rational $P_0$ in the intersection of the smoothness open and a sufficiently small real ball. Such choices exist since the complement of a proper algebraic subset is dense in the ball.

## 3. An auxiliary equation

The equation

$$
 z_1^4+z_2^4=241^2
$$

has no rational solution. With one coordinate zero it would require the prime 241 to be a square. Otherwise clearing denominators contradicts Fermat's descent for $x^4+y^4=w^2$.

For completeness, take a positive solution of the latter equation minimal in $w$. It is primitive, with $x$ odd after exchange. The primitive Pythagorean triple gives $x^2=m^2-n^2$, $y^2=2mn$, $w=m^2+n^2$ with coprime $m>n$ of opposite parity. Modulo four $m$ is odd. Hence $m=a^2,n=2b^2$. The primitive triple $x^2+n^2=m^2$ gives $m=r^2+s^2$ and $n=2rs$ with coprime positive $r,s$. Since $rs=b^2$, both are squares, producing a smaller solution with last coordinate $a$.

The auxiliary equation has a point over every completion. At the real place and at two use a square root of $241\equiv1\bmod8$. For odd primes $p\le41$ and $p=241$, the following pairs are nonsingular solutions modulo $p$ and therefore lift.

| $p$ | 3 | 5 | 7 | 11 | 13 | 17 | 19 | 23 | 29 | 31 | 37 | 41 | 241 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| $(z_1,z_2)$ | (0,1) | (0,1) | (0,2) | (0,1) | (1,4) | (3,3) | (0,5) | (0,9) | (0,3) | (0,10) | (2,9) | (0,6) | (1,8) |

For $p\ge43$, $p\ne241$, the smooth projective plane quartic has genus three. The Hasse–Weil lower bound $p+1-6\sqrt p>4$ exceeds its number of points at infinity, so it has a nonsingular affine point and Hensel's lemma applies.

## 4. The hypersurface

Put $\alpha=241^{-2}$, use $z=(z_1,z_2)$, and take

$$
 X\colon\quad P(x)+Q(y)+\alpha(z_1^4+z_2^4)
 +\beta\|y\|^2\|z\|^2+\varepsilon\|L(x,y)\|^2=s^4+t^4 .
$$

Here $\beta,\varepsilon$ are sufficiently small positive rationals. At $\beta=\varepsilon=0$ the hypersurface is geometrically smooth because the separate homogeneous forms have no nonzero common critical vector in their respective blocks. Geometric smoothness is open in the coefficients. Fix $C\ge1$ such that $\|L(a,c)\|\le C\|a\|\|c\|$, and further require $16\beta^2<6\alpha$, $2\varepsilon C^2<1/2$. The choices can be made effectively by enumerating rational coefficients, testing geometric smoothness and using real quantifier elimination for inequalities.

The marks are $s=1,t=0,x^0=r(b_w)$, with all remaining coordinates zero. They lie on the quadratic Veronese given by $s=\|b\|^2,\ x^0=b\otimes b$ and all other coordinates zero. Hence any two distinct marks are joined by the smooth conic given by the image of their source line. Over a completion take a point from Section 3 and put $s=0,t=1,x=y=0$ with these $z$ coordinates. Its join to every mark is a line on $X$ by direct substitution.

## 5. Every rational line splits

The locus $s=t=0$ has no real points by positivity. On any rational line $s,t$ therefore form a basis of linear functions. Write

$$
 x=sa+tb,\qquad y=sc+td,\qquad z=se+tf.
$$

Put $A=\|a\|\|b\|$, $B=\|c\|\|d\|$, $J=(\sum_{i=1}^2e_i^2 f_i^2)^{1/2}$. The coefficient of $s^2t^2$ on the right of the defining equation is zero. On the left it is at least

$$
 A^2+B^2+6\alpha J^2+
 \beta(\|c\|^2\|f\|^2+\|d\|^2\|e\|^2)
 -4\sqrt2\,\beta BJ-2\varepsilon C^2 AB .
$$

Indeed $|\langle e,f\rangle|\le\sqrt2 J$. The mixed coefficient in $\|L\|^2$ is

$$
 \|L(a,d)+L(b,c)\|^2+2\langle L(a,c),L(b,d)\rangle .
$$

Use $4\sqrt2\,\beta BJ\le B^2/2+16\beta^2 J^2$ and $2\varepsilon C^2 AB\le (A^2+B^2)/4$. All residual coefficients of $A^2,B^2,J^2$ are strictly positive. Consequently

$$
 A=B=J=0,\qquad \|c\|\|f\|=\|d\|\|e\|=0.
$$

At each coordinate endpoint at least one of $x,y$ is nonzero by Section 3. Since $A=B=0$, after possibly exchanging $s,t$ we have $a,d\ne0$ and $b=c=0$. Then $e=0$, and the mixed coefficient now gives $L(a,d)=0$. Thus one endpoint has only $x$ active and the other has $y$ active with a possible auxiliary $z$. Section 1 shows that all their nonzero state blocks belong to the same orbit. In particular a rational line contains at most one mark.

## 6. Connectivity and complexity

At any rational point of such a line some state block is nonzero. Its direction is shared by every line passing through that point. Therefore every chain preserves the orbit of the starting mark. More precisely a chain of length $k$ between marks gives a word of length at most $2k$ in $H$ carrying one marked direction to the other, by Section 1. The Veronese embedding is injective and equivariant, so word equality in $G$ is necessary.

Conversely start with a pure $x^0$ point corresponding to $r(b)$. Go to the point supported only in $y_h$ with the same vector, then to the point supported only in $x^1$ with vector $r(g_h b)$, then through $y_{\mathrm{id}}$ with that vector and back to $x^0$ with that vector. Use $s=1,t=0$ at the $x$ endpoints, $s=0,t=1$ at the $y$ endpoints, and zero auxiliary and extra coordinates. Each join is a line by the bilinear equations and the unit norms. Thus every generator move is realized, proving sufficiency.

Word equality is universal among computably enumerable equivalence relations. For the identity class, reduce the equivalence relation with one distinguished class $\{0\}\cup\{i+1:i\in A\}$ and all others singletons, where $A$ is computably enumerable complete. Taking the quotient of the two image words for $i+1$ and $0$ reduces $A$ to the identity class. Any computable bound on shortest positive lengths would decide this class by exhaustively testing generator words up to twice the bound.

Extra normal coordinates in $u,v$ allow every sufficiently large ambient dimension. Then $X$ is Fano by adjunction and satisfies weak approximation by [Frei and Madritsch, Theorem 1.4](https://arxiv.org/pdf/1412.6419#page=4).
