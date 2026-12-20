# A linear test for independence sequences of graph polynomials with a simple pole

## Statement

Use [Mergen's complementary graphs](https://www.gokhanmergen.com/agentic-information-theory/papers/shannon-union-antiflag.html) $G,H$. In polynomials in $G,H$ use disjoint union for addition and strong product for multiplication, and nonnegative integer coefficients. Replace $G,H$ formally by $x,63/x$ to obtain a Laurent polynomial. The largest absolute exponent measures the imbalance of the two factors.

Say the polynomial has the **simple pole property after rescaling** if, after optionally exchanging $G,H$, its Laurent polynomial is $f(x^h)$ for an integer $h\ge1$ where
$$
 f(t)=A/t+\sum_{i=0}^d c_i t^i,\qquad A>0,\quad c_d>0,\quad d\ge1.
$$
Equivalently there is one negative exponent and its magnitude divides every positive exponent after the exchange. This includes all the profiles used in the stationary interpolation of [Ganz, *The arithmetic of Shannon capacity and the delay of zero-error gains*, version 1, §§3 and 13](https://hexagonmath.org/pdf/2612.02558v1). We consider the polynomial graphs before any joins.

**Theorem.** For two such graphs, possibly with different strides $h,h'$ and degrees $d,e$, equality of the independence numbers of their first $2d+2e+1$ powers implies equality at every power. In fact their original Laurent polynomials agree up to $x\mapsto63/x$. This is a linear bound for a subclass of the initial-powers problem in Ganz, Chapter 24. The unrestricted question allows more than one exponent on both sides.

A polynomial whose exponents are all on one side of zero, allowing a constant, has the geometric sequence $\alpha_j=\alpha_1^j$. It is distinguished from a polynomial with both signs by the second power. This follows from the strict improvement when pairing two monomials of opposite imbalance in (1) below.

## A multiplicity lemma for compositions

Let $r,s$ be nonconstant rational maps of the complex sphere of degrees $D,E$, holomorphic at zero and fixing zero. If
$$
 s(r(x))=x+O(x^{L+1}),\qquad L>\max(1,2D+2E-4),
$$
then $s\circ r$ is the identity.

Here is a short proof using the attracting-basin argument in complex dynamics. Suppose $s(r(x))=x+a x^{m+1}+O(x^{m+2})$ with $a\ne0$, $m\ge L$. Perturb the outside map to $(1+\delta)s$ for small real $\delta>0$. With $x=\delta^{1/m}y$ the equation for a nonzero fixed point, divided by $\delta x$, tends locally uniformly to $1+a y^m=0$. Its $m$ distinct simple roots give nearby fixed points by the implicit function theorem in $\delta^{1/m}$. Their multipliers are $1-m\delta+o(\delta)$, so all attract.

A rational map with at least two attracting fixed points has a critical point in the basin of each. For clarity, the basin is the set of points whose iterates converge to that fixed point. If one basin had no critical point, no iterate could have a critical value there by the chain rule and backward invariance. Over a small disk about the fixed point in this basin the inverse branch of every iterate fixing the point exists on the entire disk. Indeed a rational map away from critical values is a covering, by compactness and the local inverse theorem. The inverse branches have images in the same basin. Put a different attracting point at infinity by a coordinate change. A neighborhood of infinity is in that other basin, so the inverse branches are uniformly bounded on the disk. The derivatives at its center are unbounded since they are reciprocal powers of a multiplier of modulus less than one, contradicting Cauchy's estimate.

The critical values of $(1+\delta)s\circ r$ lie among those of $(1+\delta)s$ and the images by $(1+\delta)s$ of critical values of $r$. A degree-$d$ rational function has at most $2d-2$ distinct critical values. For instance choose coordinates so infinity is a regular point and poles are simple and finite, and count zeros of the numerator of the derivative, of degree at most $2d-2$. Each attracting basin needs a distinct critical value. Hence $m\le2D+2E-4$, a contradiction. This use of critical **values** avoids a product of the two degrees.

## Recovering rational maps from moments

For completeness the input is
$$
 \alpha(G^aH^b)=63^{\min(a,b)}7^{|a-b|}. \tag{1}
$$
Indeed $G,H$ are defined on the 63 nonzero even vectors of $\mathbb F_2^7$ by dot product zero and one, respectively, between distinct adjacent vertices. The complementary unit vectors and the nonzero subset sums of the three disjoint coordinate pairs respectively give seven independent letters. The paired diagonal gives 63. For $G$ the binary Gram matrix of $\mathbf1+x$ has rank at most seven and restricts on every code to the identity, also in tensor powers. For $H$ its adjacency matrix $A_H$ has row sum 32 and square $16I+16\mathbf J$ by nondegeneracy of the alternating form. Therefore $I+A_H/4\succeq\mathbf J/7$ in positive semidefinite order with $\mathbf J$ all ones. Tensoring and testing the restriction on a code against the all-ones vector give the same seven per copy. Each transitive graph has a seven-clique by complementarity, so a random translate covers each letter with probability $1/9$. Restrict coordinates of one type to independent such cliques and project away, obtaining upper bounds $7^a9^b$ and $9^a7^b$. This proves (1). Transitivity follows by extending a nonzero vector to a symplectic basis.

After expansion over disjoint summands, the $j$th independence number is obtained from $f(t)^j$ by weighting the coefficient of $t^i$ by $a^i$ if $i\ge0$ and $b^i$ otherwise, where $a=7^h$, $b=9^h$. In particular exchanging the original pair leaves the sequence unchanged. Let
$$
 \ell_f(x)=\frac{1-x/b}{1-x/a},\qquad
 X_f(z)=A/z+O(z^{-2})
$$
with $f(X_f(z))=z$ near infinity. The inverse exists by the simple pole. Set
$$
 P_f(z)=(z-f(a))\ell_f(X_f(z)).
$$
Then the logarithmic derivative satisfies
$$
 \frac{P_f'(z)}{P_f(z)}
 =\sum_{j\ge0}\frac{\alpha_j}{z^{j+1}}. \tag{2}
$$
Indeed on any circle of radius between $a,b$ integrate
$\big((x-a)^{-1}-(x-b)^{-1}\big)/(z-f(x))$ against $dx/(2\pi i)$. Expansion at large $z$ gives exactly the coefficient weights. The only enclosed poles are $a$ and $X_f(z)$ since $f$ has a unique simple pole inside. The residues are $1/(z-f(a))$ and $\ell_f'(X_f)X_f'/\ell_f(X_f)$, proving (2). This is the simple-pole specialization of the integral in Ganz, Theorem 11.3.

Use primed endpoint weights $a',b'$ and the same definitions for $g$. Suppose the positive moments agree through $L=2d+2e+1$. Since $P_f,P_g$ have leading term $z$, integrating (2) at infinity gives $P_f/P_g=1+O(z^{-L-1})$. Consequently
$$
 X_g(z)=r(X_f(z))+O(z^{-L-1}),\quad
 r(x)=\ell_g^{-1}\left(\ell_f(x)\frac{f(x)-f(a)}{f(x)-g(a')}\right).
$$
Interchanging $f,g$ gives $s$ likewise. These rational maps are regular at zero and fix it since $\ell_f(0)=\ell_g(0)=1$. They have nonzero derivatives there by the inverse expansions. The degree of $r$ is at most $d+1$ since multiplication by $\ell_f$ costs one degree and the zero at $a$ cancels its denominator. Likewise $\deg s\le e+1$. Substituting the estimates into one another gives $s(r(x))=x+O(x^{L+1})$ since $x=X_f(z)$ has a simple zero in $1/z$. By the multiplicity lemma the maps are inverse Möbius transformations.

Write $c=f(a),c'=g(a')$. When $c\ne c'$, the rational identities defining $r,s$ imply
$$
 \frac{f(x)-c}{f(x)-c'}\frac{g(r(x))-c'}{g(r(x))-c}=1.
$$
Thus $f=g\circ r$. When $c=c'$, $r=\ell_g^{-1}\ell_f$ and the inverse expansions give $f(x)-g(r(x))=O(x^{L-1})$ by the simple pole of $g$. This rational difference has total pole order at most $d+e+2$, and in fact at most $d+e$ since the apparent pole at zero has cancelled. As $L-1>d+e$ it vanishes identically as well.

Both $f$ and $g$ have poles exactly at zero and infinity. Since $r$ fixes zero, it now fixes infinity and has the form $r(x)=\lambda x$ with $\lambda>0$ by the leading coefficients. The equations reduce to
$$
 (f(x)-c)\ell_f(x)=(f(x)-c')\ell_g(\lambda x). \tag{3}
$$
Taking $x\to\infty$ after division by $f(x)$ gives $a/b=a'/b'$, hence $h=h'$. If $\lambda=1$ the functions agree. Otherwise the difference $\ell_f(x)-\ell_f(\lambda x)$ is a nonzero constant times $x/((1-x/a)(1-\lambda x/a))$. Equation (3) shows $f(x)$ has numerator of degree at most two over a constant times $x$. Hence $f=A/x+B+Cx$ and $g=A\lambda/x+B+(C/\lambda)x$. Equality of the first moments says $A/b+Ca=A\lambda/b+Ca/\lambda$. Since $\lambda\ne1$, $\lambda=abC/A$. Thus $g(x)=f(ab/x)$ and the original Laurent polynomials differ by the allowed exchange. The converse follows from (1).

