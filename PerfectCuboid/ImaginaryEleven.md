# The imaginary quotient at eleven

**Theorem.** For nonzero integers $X,Y$ with $H^2=X^2+Y^2$, the quotient $\operatorname{Im}((X+iY)^{11})/Y$ cannot equal eleven times a square.

This complements [the real quotient](IndexEleven.md). It extends both [final quotient tests](seventh-quotients.md) to eleven. In the notation of [the general proof](final-quotients.md), for two full denominators we obtain $v_{11}(\alpha)=v_{11}(\beta)$, and for one full denominator neither $J$ nor $K$ there can be divisible by eleven. Indeed at a last step of index eleven the coordinate quotient must be a square up to sign and possibly a factor eleven. The real and imaginary quotients are respectively $1,3\bmod8$ for odd $X$ and $4\mid Y$, forcing a positive square and eleven times a positive square respectively. The two theorems exclude both.

## A second genus-two curve

Cancel the gcd of $X,Y$. Put $t=4Y^2/H^2$. The quotient divided by $H^{10}$ is

$$
11-55t+77t^2-44t^3+11t^4-t^5.
$$

If it were eleven times a square, then $x=-11t$ would be an abscissa on $y^2=f(x)$ with

$$
f(x)=x^5+121x^4+5324x^3+102487x^2+805255x+1771561.
$$

Indeed $f(-11t)$ is $11^5$ times the displayed polynomial. This curve has $P=(0,1331)$ and the point at infinity.

## Rank at most one

Use the field, embeddings, units, residue map $M$ and descent argument of [IndexEleven.md](IndexEleven.md). Now the root is $\theta=11(\lambda-2)$ by substitution. The field is unchanged. The polynomial discriminant has only prime divisor eleven, with one prime above it, so the same valuation argument gives unit classes. The roots are in decreasing order. The possible real signatures therefore generate the following four classes, computed in the same basis.

| Signs | Unit | $M$ |
|---|---|---|
| $00000$ | $1$ | $00001$ |
| $11000$ | $-\lambda_1$ | $00023$ |
| $11110$ | $\lambda_1\lambda_3$ | $00101$ |
| $00110$ | $-\lambda_3$ | $00122$ |

At two the local image again has size four by inertness. For $j=1,3$ take $r^2=-j$. In the corresponding quadratic extension $f(r)$ is square, since modulo eight it equals $(2+r)^2$ for $j=1$ and $(1+2r)^2$ for $j=3$. The roots displayed are units, so Hensel's lemma applies. Taking the point and its conjugate gives local descent class $\theta^2+j$. The $M$ values for these two classes and their product are $00101,00301,00321$ respectively. Hence they generate the local image, leaving at most two global classes. This proves the rank bound.

## Two logarithms modulo nine

At three use coordinates $dx/y,x\,dx/y$. For $e=0,1$ take $P_e=(e,b_e)$ with $b_e^2=f(e)$ in $\mathbb Q_3$. These exist since both values are $1\bmod3$. Choose $P_0=P$. Use $u=x-e$ and $v(u)=\sqrt{f(e+u)/f(e)}$ with $v(0)=1$.

We give the exact arithmetic for the residual quadratic method of [IndexEleven.md](IndexEleven.md). Choose the monic polynomial $B$ of degree eight with coefficients of $Bv$ in degrees 11 to 18 zero. Let $A$ be its truncation of $Bv$ through degree ten. Use the same recurrence and linear system as in that proof with $F=f(e+u)/f(e)$. Both systems are invertible modulo three. The following coefficients are in ascending order modulo 81. The last column gives $(-s,h)$ for the polynomial identity
$$
f(e+u) B^2-f(e) A^2=u^{19}(u^2-su+h).
$$

| $e$ | $B$ | $A$ | $(-s,h)$ |
|---|---|---|---|
| 0 | 24,69,55,27,13,44,20,45,1 | 24,45,49,77,61,38,27,40,36,21,50 | 78,33 |
| 1 | 54,12,67,70,29,7,21,35,1 | 54,12,22,22,69,40,32,8,17,25,10 | 39,54 |

In both rows $A+Bv$ has nonzero constant term and its reduction starts in degree two. Hence the zeros of $yB-b_e A$ again consist of $P_e$ counted 19 times and the involutions of the two points on the chosen branch over the roots $u_i$ of the quadratic. The pole order is 21 at infinity. Thus the logarithm of $17[P_e-\infty]$ is the sum of the integrals from $P_e$ to these two points on the chosen branch.

Write $1/v=1+c u+\cdots$ with $c=-f'(e)/(2f(e))$. The roots have valuation at least $1/2$, and $s,h$ are divisible by three. Multiplying the logarithm by $b_e$, in coordinates $dx/y,(x-e)dx/y$ the sum modulo nine is

$$
(s+c(s^2-2h)/2,\ (s^2-2h)/2).
$$

Indeed $(u_1^3+u_2^3)/3=(s^3-3sh)/3$ vanishes modulo nine. All higher integrated terms have valuation at least $k/2-v_3(k)\ge2$ for $k\ge4$. Restoring the original second coordinate by adding $e$ times the first gives $(6,3)$ at zero and $(6,6)$ at one modulo nine.

## Conclusion

In particular the line containing all rational logarithms has slope $2\bmod3$, from $P_0$. If $3\mid Y$, then $x$ has valuation at least two. Choose the sign reducing to $P_0$. The difference from $P_0$ has first logarithm coordinate of valuation $v_3(x)$ by its unit linear coefficient, and second of strictly greater valuation by integration of $x\,dx/y$. This is impossible.

Otherwise $3\mid X$ since the triple is primitive. Hence $x=-44(1-X^2/H^2)\equiv1\bmod9$. Choose the sign reducing to $P_1$. The difference from $P_1$ now has both logarithm coordinates zero modulo nine. Its addition leaves the logarithm of the putative point with slope $1\bmod3$ by the second row, again impossible.

This completes the written proof for the stated quotient and denominator exclusions. The unrestricted problem remains open.
