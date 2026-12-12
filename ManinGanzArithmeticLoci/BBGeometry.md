# Elliptic curves with trivial normal bundle

*Research draft. All arithmetic universality claims use the statement that $\mathbb Z$ is Diophantine in $\mathbb Q$ from the [Burungale–Bhargava preprint](https://arxiv.org/abs/2612.08971).*

## 1. Results

Let $E$ be $y^2=x^3-x+1$ and $P=(1,1)$. Curves are geometric over $\mathbb C$. All positive instances admit witnesses over $\mathbb Q$.

**Theorem.** For every computably enumerable $I\subseteq\mathbb N$ there is a smooth projective family $X\to E$ over $\mathbb Q$ whose fibres are projective bundles over one abelian variety $A=E^m$. They are mutually birational over a common field and the complex manifolds are diffeomorphic. For every natural number $n$, writing $X_n$ for the fibre over $[n]P$, the following are equivalent.

1. $n\in I$.
2. $X_n$ contains a smooth elliptic curve with trivial normal bundle.
3. $X_n$ contains a smooth elliptic curve with trivial ambient tangent restriction.
4. A nonconstant map from some elliptic curve to $X_n$ pulls back its tangent bundle to a trivial bundle.

The curve witnessing (2) and (3) can be chosen isomorphic to $E$ and is even a retract. Neither a polarization nor the projection is part of these two tests.

There is a dense open $U\subset X$ whose boundary $D$ has simple normal crossings and $K_X+D\sim0$. Each fibre $U_n$ likewise has a smooth log Calabi–Yau compactification, contains no complete rational curves, and contains a complete smooth elliptic curve exactly when $n\in I$.

**Fixed variety.** One can even keep the ambient variety fixed. There is a section $\sigma:E\to X$ such that $\sigma([n]P)$ lies on a smooth elliptic curve in the total space $X$ with trivial normal bundle exactly when $n\in I$. The same holds for trivial ambient tangent restriction. There are computable rational points $u_n\in U$ over $[n]P$ such that $u_n$ lies on a complete smooth elliptic curve in $U$ exactly when $n\in I$.

A computably enumerable complete set $I$ gives undecidability for all these tests, even on the specified sequences.

## 2. Homogeneous witnesses

There are integral quadratic forms $q_j$ in $m\ge2$ variables and integral linear forms $a,b$ such that

$$
 n\in I\iff\exists\,0\ne v\in\mathbb Z^m,\quad q_j(v)=0\ \text{for all }j,\quad a(v)=n b(v).
 \tag{1}
$$

Indeed the [Davis–Putnam–Robinson–Matiyasevich theorem](https://math.mit.edu/~poonen/papers/aws2003.pdf#page=5) gives a representation over the integers, using four squares for nonnegativity. Apply the Burungale–Bhargava input to every integer variable including the parameter. This gives an affine variety over $\mathbb Q$ with a regular function whose image on rational points is $I$. Compactify its graph with parameter in $\mathbb P^1$. Applying [Poonen, Theorem 1.3](https://ems.press/content/serial-article-files/31670#page=2) to this compactification and the original open graph gives a projective $Y$ mapping to $\mathbb P^1$ with rational image precisely $\{[n:1]:n\in I\}$.

Embed the graph of the latter map by Segre, with coordinates $p_i=x_i u,r_i=x_i w$ for the parameter $[u:w]$. At rational points $F=\sum r_i^2$ is nonzero and $G=\sum p_i r_i$ satisfies $G/F=u/w$. Use an even Veronese degree $d\ge2$ at least the degrees of the defining equations. The polynomials $GF^{d/2-1},F^{d/2}$ become linear forms $a,b$. Quadratic exchanges of factors between pairs of monomials cut out the Veronese image, since exchanges connect all products with the same exponent vector by filling the desired factors successively. Multiply the original equations by all monomials raising their degree to $d$ and square the resulting linear equations. Clear denominators using the same multiplier for $a,b$. This proves (1), and witnesses can always be taken primitive.

## 3. A projective bundle test

Let $B$ be an abelian variety and take one-dimensional quotients

$$
 \rho:\mathbb P_B(V)\to B,\qquad V=\mathcal O_B\oplus L_1\oplus\cdots\oplus L_s .
$$

For a nonconstant map $f:C\to\mathbb P_B(V)$ from an elliptic curve write $g=\rho f$, $Q=f^*\mathcal O(1)$. If the ambient tangent bundle pulls back trivially, or if $f$ is an embedding with trivial normal bundle, then

$$
 g\text{ is nonconstant},\quad Q\simeq\mathcal O_C,\quad g^*L_i\simeq\mathcal O_C\quad\text{for all }i.
 \tag{2}
$$

Indeed the tangent pullback is in either case an extension of trivial bundles since $T_C$ is trivial. Every line mapping nontrivially to this extension has degree at most zero, with equality only for the trivial line. Project to the trivial quotient and, if the composite vanishes, use the trivial subbundle.

The pulled-back relative Euler sequence is

$$
 0\longrightarrow\mathcal O_C\longrightarrow
 Q\oplus\bigoplus_i(Q\otimes g^*L_i^{-1})
 \longrightarrow f^*T_{\mathbb P_B(V)/B}\longrightarrow0 .
$$

The right term is a subbundle of the tangent pullback with trivial quotient, so has degree zero. Each middle summand maps either nontrivially to the right term or into the kernel. Thus all summands have nonpositive degree and their degrees sum to zero. Each therefore has degree zero and is trivial. This precludes a nonconstant map into a projective fibre by ampleness of $\mathcal O(1)$, proving (2).

Conversely if $g$ embeds an elliptic subgroup translate trivializing all the $L_i$, lift by the canonical section given by the first summand quotient. The tangent bundle on the section splits as the base tangent plus $\bigoplus_i L_i^{-1}$, and the tangent line of the elliptic curve in the base is constant under translations. Both the ambient tangent restriction and normal bundle are trivial.

On deleting all coordinate hyperplanes one obtains a torus bundle. A base map lifts to it exactly when each pulled-back $L_i$ is trivial, since all summands must map isomorphically onto $Q$. The lift can be prescribed at a point by rescaling the isomorphisms. The boundary has simple normal crossings and its line bundle is $\mathcal O(s+1)\otimes\rho^*(\det V)^{-1}$, cancelling the canonical bundle by the Euler sequence. Maps from complete rational curves are constant first on the abelian base and then in the affine torus.

## 4. Construction and proof

The nonintegral $j$-invariant $-6912/23$ gives $\operatorname{End}_{\mathbb C}(E)=\mathbb Z$, and $[4]P=(3,-5)$ violates Nagell–Lutz, so $P$ has infinite order. Write $M=\mathcal O_E(0)$ and

$$
 \mathcal P=\mu^*M\otimes\operatorname{pr}_1^*M^{-1}\otimes\operatorname{pr}_2^*M^{-1}
$$

on $E^2$ for addition $\mu$. We use the standard [elliptic curve and abelian variety identities](https://www.jmilne.org/math/CourseNotes/AV.pdf). Namely $[k]^*M\simeq M^{k^2}$ by symmetry, while $\mathcal P|_{E\times\{z\}}$ corresponds to $-z$ under $E\simeq\operatorname{Pic}^0(E)$. On degree-zero classes translation acts trivially and multiplication pullback acts by the same integer.

Use §3 on $B=A\times E$ with coordinates $(x,z)$. An integral linear form denotes also the corresponding homomorphism from $A$ to $E$. Use the following summands besides $\mathcal O_B$.

* For each $q_j$ write it as $\sum_k c_k\ell_k^2$ with integral linear forms and rational coefficients, replacing the form throughout by twice itself if needed to make all coefficients integral. Include the line $L_j=\bigotimes_k(\ell_k^*M)^{c_k}$ pulled back from $A$.
* Include $L_*=(a(x),P)^*\mathcal P\otimes(b(x),z)^*\mathcal P^{-1}$, writing the pairs for maps $B\to E^2$.
* Include the pullback of $M$ from the parameter factor.

Let $X$ be this projective bundle and $U$ its coordinate torus open. Smoothness and projectivity over $E$ are immediate. Each fibre of $X$ is birational to $A$ times a fixed projective space, and the complex fibres are diffeomorphic by proper smooth local triviality and connectedness of the base.

Suppose any of (2)–(4) of the theorem holds or there is a complete smooth elliptic curve in $U_n$. By §3 the resulting elliptic map to $A$ is nonconstant and trivializes every summand restricted at $z=[n]P$. The same conclusion holds for the pointed tests in the total spaces. Indeed the final summand forces the projection to the parameter $E$ to be constant by positive degree, and the specified point fixes its value.

A nonconstant map from an elliptic curve to $A$ is a translate of a homomorphism and has a nonconstant projection to $E$. Precompose with a dual isogeny from $E$ to the source curve after choosing an origin. Since $E$ has no complex multiplication the resulting map has the form

$$
 t\longmapsto x_0+v t,\qquad 0\ne v\in\mathbb Z^m .
$$

The degrees of the pulled-back $L_j$ are the corresponding quadratic values, hence vanish. The class of the pulled-back $L_*$ is $[-a(v)+n b(v)]P$ independently of $x_0$. Triviality and infinite order give the last equation of (1), proving necessity.

Conversely take a primitive solution $v$ and embed $E$ by $t\mapsto(vt,[n]P)$. A Bézout row gives a left inverse on the first factor. Since $x_0=0$, each pulled-back $L_j$ equals $M^{q_j(v)}$ up to isomorphism, and the other two summands also pull back trivially. Section 3 gives all claims by the canonical section or a torus lift. The retraction is obtained by composing the bundle projection with the Bézout row on $A$.

For the pointed statements choose $\sigma$ by applying the canonical section over $(0,z)$. Choose $u_n$ in the torus above $(0,[n]P)$ by taking any rational bases of the one-dimensional fibres and identifying them with the trivial summand. These choices are effective by local trivializations, or by enumerating rational points in this split torus fibre. Prescribe the torus lift there. All witnesses descend to $\mathbb Q$ directly, since geometrically trivial lines over the rational elliptic curve are trivial over $\mathbb Q$ by base change on sections. This finishes the proof.
