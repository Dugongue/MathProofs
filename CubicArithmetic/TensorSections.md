# Two tensor orbits and a decision boundary

Work over $\mathbb Q$. The problem is whether some rational parameter of a given affine family reaches its lower rank threshold. We also allow polynomial nonvanishings in the parameters.

Consider a positive integer $m$, a strictly upper triangular $m$ by $m$ affine matrix $U(x)$ with $U^s=0$ identically, affine columns $p,q$ and affine scalar $c$. Set $A=I-U$ and

$$
M=\begin{pmatrix}0&A^t&p\\ A&0&q\\ p^t&q^t&c\end{pmatrix},
\qquad T=t\,y^t M y,\qquad n=2m+2 .
$$

Here $T$ denotes both a cubic in $n$ variables and its symmetric order-three tensor. Weighted Waring rank allows rational coefficients multiplying cubes. Border ranks refer to geometric Zariski closures of sums of simple tensors or cubes.

**Theorem.** In this family the following tests at a parameter agree.

* Membership in the orbit of $t\sum_{i=1}^m u_i v_i$ with a spare variable, under a common invertible change of variables or under independent invertible changes in the three slots.
* Ordinary rank or weighted Waring rank at most $4m$.
* Ordinary or symmetric border rank at most $n$.
* First flattening rank less than $n$.

For $s=2$ rational feasibility of these tests is Turing equivalent to deciding a single rational cubic equation. For $s=3$ it is equivalent to Hilbert's tenth problem over $\mathbb Q$. Even for $s=2$, prescribed directional contact with the lower orbit is equivalent to that latter problem on families whose lower section is isomorphic to affine space.

## The scalar equation

The pivot is split and invertible over the polynomial ring. Completing the square and changing one block of variables gives

$$
y^tMy\ \sim\ \sum u_i v_i+ f z^2,\qquad
f=c-2p^t A^{-1}q,\qquad A^{-1}=\sum_{j=0}^{s-1}U^j .
$$

All basis changes have polynomial inverses. Thus $f$ has degree at most $s+1$. For $f\ne0$ scaling $t$ by $1/f$ and the $u_i$ by $f$ gives a second fixed form. Its flattening distinguishes the two orbits.

Conversely any polynomial of degree at most $s+1$ occurs. Put its affine part in $c$. For each monomial $a x_1\cdots x_d$ of degree at least two, allowing repeated variables, take a distinct chain of $d-1$ sites with superdiagonal $x_2,\ldots,x_{d-1}$. Put $-a x_1/2$ in the first site of $p$ and $x_d$ in the last site of $q$, with other entries zero on that chain. The corner of $A^{-1}$ supplies the intermediate product. Use a dummy site if necessary. Unused sites with their $q$ entries zero can record parameters in $p$ to make the affine family injective.

## Ranks

Write $r=\operatorname{rank}M$ and discard radical coordinates, which does not change ranks by projection and inclusion. The remaining quadratic contains a hyperbolic plane. In diagonal coordinates $Q=\sum a_i y_i^2$ with first pair $1,-1$, choose nonzero rational $h_i$ with $\sum a_i h_i^2=0$. Fix the remaining coordinates and solve for a difference of squares by prescribing a nonzero difference and avoiding the finitely many bad choices, or use equal nonzero entries for difference zero. Then

$$
tQ=\sum_i\frac{a_i}{6h_i}\big((y_i+h_it)^3-(y_i-h_it)^3\big).
$$

For the ordinary lower bound the $r$ first-slot slices indexed by the $y_i$ are independent and supported on the first row and column. In any decomposition select $r$ summands whose first factors project to a basis modulo $t$. Contract by the functional equal to 1 on $t$ and zero on these factors. The surviving matrix has lower block $M/3$ in concise coordinates. At least $r$ further summands are needed. Both ranks equal $2r$, and the flattening rank is $r+1$.

Both geometric border ranks equal $r+2$. For the upper bound take $r$ basis forms and their negative sum as $\ell_i$. Their squared sum is nondegenerate and can be changed to $Q$ over the algebraic closure. The constant term after cancellation in

$$
\frac{\sum_{i=1}^{r+1}(t+\epsilon\ell_i)^3-(r+1)t^3}{3\epsilon^2}
$$

is $tQ$. For the lower bound use the slice identity
$B\operatorname{adj}(D)C=C\operatorname{adj}(D)B$ for border rank at most the matrix size. For a sum of that many simple tensors with $D$ invertible the left and right factors are bases and the middle matrices diagonal. The polynomial identity extends by density, including singular $D$. Normalize $Q$ to the identity and multiply slices by 3. Take

$$
D=\begin{pmatrix}0&e_1^t\\e_1&I_r\end{pmatrix},\quad
B=\begin{pmatrix}0&e_1^t\\e_1&0\end{pmatrix},\quad
C=\begin{pmatrix}0&e_2^t\\e_2&0\end{pmatrix}.
$$

Here $D$ is the sum of the $t$ and first $y$ slices. The top left entry of $D^{-1}$ is $-1$, so the lower blocks of $BD^{-1}C$ and $CD^{-1}B$ differ. This proves the claim since $r\ge2$. In the two cases $r=2m,2m+1$ the border ranks are $n,n+1$.

For context on reducible cubics and the small Coppersmith–Winograd tensor see [Carlini, Guo and Ventura](https://arxiv.org/abs/1512.04905) and [Conner, Gesmundo, Landsberg and Ventura](https://arxiv.org/abs/1909.04785).

## Multiplicities and tangent directions

The pullbacks of the two reduced affine secant ideals for threshold $n$, the full flattening minors and the ideal of either lower orbit closure all equal **$(f)$**, including at multiple roots.

Indeed modulo $f$ there is a polynomial invertible change to the constant lower form. Every equation of the stated loci therefore vanishes even over the quotient ring. This follows by pulling it back to the general linear group, where vanishing on geometric points is identical vanishing of a regular function. Conversely in the split coordinates the full flattening has a maximal minor equal to a unit times $f$, using a fixed nonzero pivot entry for the $t$ column and the quadratic block for the others. This also treats the orbit closures. For the secants work over the algebraic closure, normalizing just the fixed split part to the identity. Use the preceding three slices for that part, extending $D$ by a final diagonal entry $f$, and $B,C$ by zero. The upper block of the adjugate is multiplied by $f$. The same nonzero commutator entry gives a unit times $f$ in each pulled-back ideal. Parameter-dependent invertible changes preserve these ideals by the group action and its inverse. Scalar extension is faithful, proving equality over $\mathbb Q$.

Consequently at a lower point a parameter direction maps into the lower orbit tangent exactly when it kills $df$. Sufficiency holds in the actual orbit by the same change of basis over dual numbers. Necessity follows already from the flattening minor. Either secant tangent gives the same test.

## Decision consequences

Astra's [Theorem III](https://github.com/elliotglazer/astra-6-3-math/blob/cubic-surfaces-v1.0.0/cubic-surfaces/manuscript/cubic-surfaces.pdf), taken as input with [Cubic images](CubicImages.md), gives the $s=2$ decision statement with arbitrary nonvanishings and rational image closures. The chain construction proves the reverse reduction.

Write $\mathrm{H10}(\mathbb Q)$ for rational feasibility of a polynomial with arbitrary degree and number of variables. Introducing a variable for each arithmetic gate converts such an equation to simultaneous quadratics $q_i(x)=0$. Over $\mathbb Q$ these are equivalent to the single quartic $\sum q_i^2=0$, giving the $s=3$ lower reduction. Conversely nonvanishings can be expressed with inverse witnesses and simultaneous equations combined by sums of squares.

For prescribed contact use the cubic

$$
f=z+\sum_i\lambda_i q_i(x)
$$

in parameter coordinates, where $z$ here is an extra parameter. Its zero set is a graph isomorphic to affine space. Requiring the fixed $\lambda$ directions in the tangent at some rational point gives precisely $q_i(x)=0$ for every $i$. It even forces the entire translated $\lambda$-plane into the section. Scheme-theoretically the contact locus has equations $z=0,q_i=0$ with the $\lambda_i$ free.

If instead every parameter direction is required, take
$f=\sum_i\lambda_i q_i(x)+\sum_{j=1}^k a_j b_j$ for $k\ge2$.
A rational singular point forces all $q_i=0$, and setting all extra parameters to zero gives the converse. This hypersurface is geometrically integral by primitive linearity in $b_1$, rational on $a_1\ne0$, and normal because the singular locus lies in $a=b=0$ of codimension at least $2k-1$ in the hypersurface, which is Cohen–Macaulay. Thus even this version has a rational smooth open for every input.

These equivalences are independent of any undecidability assertion. Invoking the negative theorem in OpenAI, [*Hilbert's tenth problem over the rational numbers*](https://github.com/openai/math/tree/main/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026), makes the latter feasibility and contact problems undecidable. No pointwise tensor rank hardness is needed.
