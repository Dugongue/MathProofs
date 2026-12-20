# Two comparisons of section counts suffice

Fix a smooth connected complex projective variety $X$ of positive dimension $d$ and a nonempty finite list of very ample line bundles $L_i$. Variables range over the naturals including zero. An atom compares

$$
h^0(X,\bigotimes L_i^{u_i})\le h^0(X,\bigotimes L_i^{v_i})
$$

with nonnegative integral affine exponents (all coefficients and intercepts nonnegative). Use a conjunction and an arbitrary quantifier prefix. The variety and bundles stay fixed throughout.

**Theorem.** Numerical span of rank one gives a decidable theory. At rank at least two, **two atoms define $z=n^2$ without auxiliary variables**. Every alternating prefix with $k$ nonempty blocks ending existentially gives completeness for the corresponding arithmetical class, allowing arbitrary block sizes. Unbounded prefixes give the degree of true arithmetic. The hard instances can keep every observed class in an arbitrarily narrow prescribed neighborhood of a single interior ray in the two-generator cone, even on false assignments.

## Rank one

Write the numerical classes as positive integral multiples of a primitive generator. At sufficiently large total exponent the bundle minus the canonical class is ample, by pigeonhole and ampleness of each sufficiently high power minus the canonical class. Kodaira vanishing and Hirzebruch–Riemann–Roch therefore give a polynomial in the weighted total with positive leading coefficient. It is eventually strictly increasing. There are finitely many exceptions and comparisons with each exceptional value are eventually constant. This gives a fixed Presburger translation. For general rank the same vanishing argument gives a computable table plus polynomial evaluation, sufficient for the hierarchy upper bounds. These assertions are for each fixed palette, with the finite data hardcoded.

## A quadratic boundary

Use additive divisor notation. Choose independent $A,B$ from the list, $H=A+B$, and $D=uA-vB$ with positive integers chosen so $H^{d-1}D=0$. Necessarily $d\ge2$. The Hodge index theorem for divisors gives $H^{d-2}D^2<0$. Put

$$
P(t,x)=\chi(tH+xD),\qquad G(t,x)=P(t,x)-P(t-1,0).
$$

For $t\ge K(x+1)$, $x\ge0$, large fixed $K$, these evaluations at integer arguments count sections. Both coefficients in the palette grow uniformly with $t$. For real arguments use the Riemann–Roch polynomial. Its homogeneous leading part is $(tH+xD)^d/d!$. Thus

$$
G(t,x)/t^{d-2}=a t-b x^2+O(1+x+x^3/t),
\quad a=H^d/(d-1)!,\quad b=-H^{d-2}D^2/(2(d-2)!).
$$

Both are positive. The linear term of the top form in $x$ vanishes. The remaining degree $d-1$ terms after subtraction contribute $O(x+1)$, and all lower degrees contribute $O(1)$.

Take $K$ large enough to absorb the cubic error into $b x^2/2$. Every real zero in this region for large $x$ then has $t\asymp x^2$. Uniformly on any fixed comparable range the refined expansion is

$$
a t-b x^2+c x+e x^3/t+O(1)
$$

for rational $c,e$, taking absent terms as zero. Indeed $x^4/t^2$ and $x^2/t$ are bounded. Hence a zero has $t=\alpha x^2+O(x)$ with $\alpha=b/a$. Substituting back gives

$$
t=\alpha x^2+\beta x+O(1),\qquad \beta=-(c+e/\alpha)/a.
$$

Moreover at $t=\alpha x^2+\beta x+w$, $|w|\le x$, the normalized expression is $a w+O(1)$ uniformly. Choose a positive integer $C$ making the signs at $w=\pm C$ strictly opposite for all sufficiently large $x$.

## Reading an integer square

Fix a sufficiently large multiple $M$ of the denominators of $\alpha,\beta$. Set

$$
x=M(n+1),\qquad T=\alpha M^2(z+2n+1)+\beta M(n+1).
$$

Use precisely $G(T-C,x)\le0$ and $G(T+C,x)\ge0$. Each is one allowed comparison. Coefficient by coefficient, $T-C-1$ dominates $K(x+1)$ for large $M$, even when $z=0$. Thus no hidden subtraction of an input exponent is needed. Also $x/(T-C)=O(1/M)$ uniformly, giving the thin-cone claim around $H$.

If $z=n^2$, the sign estimate proves both comparisons. Conversely continuity supplies a real zero within $C$ of $T$. The uniform zero estimate forces $\alpha M^2|z-n^2|\le C+O(1)$, so $z=n^2$. All constants in the zero estimate precede the choice of $M$.

Large powers of $H$ compare affine forms by eventual monotonicity. Three squares and $(x+y)^2=x^2+y^2+2xy$ now implement multiplication. For any complete predicate with the specified prefix, use the Davis–Putnam–Robinson–Matiyasevich theorem on its recursive matrix and absorb all witnesses into the last existential block. This also gives fixed patterns with one numerical parameter. For unrestricted arithmetic use prenex form, appending an existential block if needed. Conversely the tables and polynomials above translate to arithmetic.

## Exact surface example

On $\mathbb P^1\times\mathbb P^1$ use $H=(1,1)$ and $D=(1,-1)$. The polynomial difference is $2t+1-x^2$. At $x=2n$, $t=2z-1,2z$, the two signs isolate $z=n^2$ as an integer identity. Those raw substitutions can have negative degrees. To obtain actual very ample tests use the preceding shifted construction, for example $x=4(n+1)$ and $t=8(z+2n+1)-1,8(z+2n+1)$. The resulting bidegrees lie in the positive quadrant. For a palette of very ample generators the general proof uses $H=A+B$ and its own scaling.

The classical inputs are Kodaira vanishing, Hirzebruch–Riemann–Roch and the Hodge–Riemann relations on primitive real divisor classes. The threshold concerns the span available in the observations. Allowing a choice of very ample generators realizes rank two exactly when the Picard number is at least two, since a sufficiently high ample twist of a second independent class is very ample.

## General comparison theorem

Let $P$ be any fixed rational polynomial of degree $d\ge1$ with leading form $F$ strictly positive on the open positive orthant. Permit only comparisons $P(U)\le P(V)$ on tuples of positive affine expressions with nonnegative coefficients. If $F$ is not a positive multiple of the $d$th power of a linear form, the same two-comparison construction defines squaring. **For homogeneous $P$ this is a dichotomy**, with the pure powers giving Presburger arithmetic. Lower terms in the pure-leading-power case are outside this general dichotomy.

Indeed $R=F^{1/d}$ is smooth and homogeneous of degree one there. Its Hessian kills the radial vector by Euler's identity. If the Hessian vanished on every tangent space $\ker dF$, it would vanish everywhere by polarization and the radial splitting, making $R$ linear. Otherwise choose a positive integral $H$ and an integral $D$ with $dF_H(D)=0$ and $d^2 F_H(D,D)\ne0$. This is possible by density, projecting nearby rational directions along the rational radial vector at rational base points and clearing denominators. On tangent vectors the Hessians of $F$ and $R$ differ by a positive scalar.

Choose $s\in\{1,-1\}$ so that $s d^2 F_H(D,D)<0$. Use
$$
G(t,x)=s\big(P(tH+xD)-P((t-s)H)\big).
$$
The earlier expansion holds with $a=d F(H)>0$ and $b=-s d^2 F_H(D,D)/2>0$. All remaining estimates use only the degrees of the terms. Hence the same two weak comparisons work, reversing the sides when $s=-1$. Affine comparisons on the ray use eventual monotonicity. Conversely a homogeneous pure power is strictly ordered by its positive linear root, whose coefficient ratios are rational by taking the gradient at a rational interior point. This gives the promised linear decision procedure.

For an effective test in the homogeneous case compare $F(x)$ to
$$
F(H)\left(\frac{dF_H(x)}{d F(H)}\right)^d
$$
as polynomials at any fixed positive integral $H$. Agreement is exactly the pure-power case. Equivalently the symmetric coefficient tensor has singleton flattening rank one. Indeed rank one separates the first slot, and symmetry forces the same linear factor in every slot. Thus even when measurements are restricted to the diagonal and only their order is visible, a single rational flattening rank detects the threshold in this model.
