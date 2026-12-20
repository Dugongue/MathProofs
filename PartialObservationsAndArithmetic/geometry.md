# Rational lines through a point on smooth quartics

**Theorem.** Hilbert’s tenth problem over $\mathbb Q$ is polynomial-time many-one equivalent to deciding whether a smooth quartic hypersurface over $\mathbb Q$ contains a rational line through a specified rational point $P$. Ambient dimension varies. The forward reduction always gives integral coefficients, the same coordinate point, and the same smooth reduction modulo 5 in each output dimension. Even the following additional promises can be imposed simultaneously.

* A line through $P$ exists over every completion of $\mathbb Q$.
* The scheme of lines through $P$ has a zero-cycle of degree one.

Polynomial systems use explicit monomials with binary exponents or division-free arithmetic circuits with binary integer constants. The reverse reduction is on promised inputs. This is a written proof. It makes no assumption about the decidability of the source problem.

## An arithmetic construction with prescribed reduction

Take any homogeneous quadrics $Q_j(x)$ over the integers in $n$ variables. In projective coordinates $[s:y:x:z]$ with two blocks of length $n$, put

$$
F=s^3y+y^4+\sum_{i=1}^n(z_i x_i^3+z_i^4)
 +5s^2\sum_i z_i^2 +5\sum_j Q_j(x)^2.
$$

The point $P=[1:0:0:0]$ lies on the quartic. Modulo 5 the form is a sum on disjoint pairs, each of the form $u^3v+v^4$. Its two partials $3u^2v$ and $u^3+4v^3$ vanish together only at the origin over the algebraic closure. Thus the special fibre is smooth. A geometric singular point in characteristic zero would be defined over a number field. Scaling its coordinates at a prime above 5 to have minimum valuation zero and reducing gives an impossible singular point. The same argument works with 5 replaced throughout by any integer divisible by 5 and positive in the ordered field used below.

Each line through $P$ has a unique projective direction $[y:x:z]$ at $s=0$. Substituting $[s:ty:tx:tz]$ and comparing the coefficients of $s^3t$ and $s^2t^2$ forces $y=0$ and $\sum z_i^2=0$. Over any ordered field of characteristic zero this gives $z=0$. The remaining equation is $\sum Q_j(x)^2=0$. Hence the direction map identifies the marked lines over that field bijectively with projective common zeros of the quadrics. In every characteristic-zero field the forward map from common zeros to lines still works, even if the reverse implication fails.

In particular the Plücker coordinates of a rational witness are precisely its projective coordinates $x$ padded by zeros up to signs. Its logarithmic projective height is unchanged. This is an arithmetic statement about points. The sums of squares need not preserve scheme structure.

## From arbitrary rational equations to projective quadrics

First express the input by affine equations of degree at most two using a separate variable for each circuit gate, repeated squaring for powers, and output equations. Every solution lifts and the gate equations enforce the original computation. Denote the entire affine tuple by $w$.

We use the compactification trick of David Ganz, [Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface, Theorem 16.1](https://hexagonmath.org/2612.00619v1). Introduce projective coordinates $[b:h:t:c]$, where $t$ has the length of $w$ and $c$ has length four. Put

$$
h^2+\sum_i t_i^2+\sum_{k=1}^4 c_k^2=b^2,
\qquad D=b^2-2h^2.
$$

For each affine equation $f=0$ impose the quartic $D^2 f(bt/D)=0$ expanded as a polynomial. At any rational point $b\ne0$ by positivity and $D\ne0$ by irrationality of $\sqrt 2$. Thus $w=bt/D$ solves the system. Conversely set $b=1$, choose rational $h$ sufficiently close to $1/\sqrt 2$, and set $t=Dw$. The residual $1-h^2-D^2\sum_i w_i^2$ is positive. It is a sum of four rational squares by applying Lagrange’s theorem after multiplying by a squared denominator. This gives a lift.

Write $a$ for the entire projective tuple. Use symmetric coordinates $X_{ij}$ for $a_i a_j$ and impose every two-by-two minor of $X$. The quartics become quadrics by pairing factors. The sphere equation becomes linear, so multiply that linear equation by each coordinate of $X$ to enforce it projectively. Conversely a nonzero symmetric matrix satisfying the minors has a nonzero diagonal entry, since $X_{ij}^2=X_{ii}X_{jj}$. For such an index $k$, the identity $X_{kk}X_{ij}=X_{ik}X_{jk}$ recovers the projective tuple from column $k$ over the ground field. No extraction of a scalar square root is needed.

## Adding the local promises

Adjoin four separate projective blocks to the quadrics. Three have coordinates $[u:v]$ and equation $u^2=dv^2$ for $d=13,17,221$ respectively. The fourth has coordinates $[u:v:w]$ and equations $u^2=vw$, $uw=2v^2$, $w^2=2uv$. This last block is the cubic point $[r:1:r^2]$ with $r^3=2$, since $v=0$ forces the zero tuple. Impose all cross products between distinct blocks, counting the original variables as one block. Exactly one block can be nonzero at a field point. None of the added blocks has a rational point.

For an odd prime other than 13 and 17, one of $13,17,221$ is a nonzero square modulo the prime by multiplicativity of the quadratic character, hence a square locally by Hensel’s lemma. At 13 use $17\equiv4$, and at 17 use $13\equiv8^2$. At 2 use $17\equiv1\pmod8$, and over the reals all three are positive. This is the quadratic and cubic witness construction used in [Ganz, §20](https://hexagonmath.org/pdf/2612.00619v1#page=69). The coordinate inclusion into line directions preserves residue fields. Subtracting a degree-two point from the degree-three point gives the promised cycle.

All expansions above have fixed degree after gate conversion, with polynomially many variables, equations and coefficient bits. For the reverse reduction, move the marked point by rational linear coordinates to the first coordinate point and require every coefficient of the binary restriction to vanish. Enforce a nonzero direction $v$ by $\sum_i v_i r_i=1$ with new variables $r_i$. Rational row operations and denominator clearing have polynomial bit cost. This completes both reductions.

## Consequences for incidence, tensor equations and moduli

For example, prescribing a labelled rank-three matroid over $\mathbb Q$ by its bases gives equations in three-component columns. Set each nonbasis determinant to zero and multiply each basis determinant by a fresh variable to obtain one. The theorem transfers faithful rational realizability directly to marked quartics, including inputs with bounded incidence degrees. Likewise a rational multilinear restriction equation can be expanded coordinatewise in the unknown local matrices and fed into the same construction. This transfers rational witnesses. An integral witness requirement would need separate arithmetic justification.

In the other direction, the projective quadratic stage is already a bilinear feasibility problem. Take two nonzero vectors $u,v$, impose $u_i v_j=u_j v_i$ for all pairs and replace every monomial $x_i x_j$ by $u_i v_j$. Proportionality proves equivalence. These equations form the zero contraction of a three-index coefficient array. The proof imposes no cut-rank bound on that array.

Even at fixed dimension the ambient numerical data can be identical for opposite answers. Use an original block with two coordinates and the single quadric $x_1^2-x_2^2$ or $x_1^2+x_2^2$, then add the same four witness blocks. The two smooth quartics have identical reduction at 5 and geometric Picard group generated by the hyperplane class by the Lefschetz hyperplane theorem in dimension at least three. Both pass the local and cycle tests. Exactly the first has a rational line through the mark.

For a separate scheme-theoretic comparison, the realization statements in Ganz’s [line-scheme preprint](https://hexagonmath.org/2612.00619v1) and [Complete Evaluation Kernels and Prescribed Moduli of Stable Bundles on Surfaces](https://hexagonmath.org/2612.01901v1), taken as external hypotheses, apply to the same complex projective scheme. For example take the subscheme $U^m=0$ in the projective line with coordinates $[U:V]$. Both realizations then have a specified locus with local ring $\mathbb C[t]/(t^m)$, the whole line scheme in the first and an open and closed stable locus in the second. The length is $m$ while the tangent dimension is one for every $m\ge2$, as seen by reducing the maximal ideal modulo its square. The surface may vary with $m$. Neither realization statement is needed for the quartic theorem. Deciding whether an unmarked line exists or allowing rational curves of unbounded degree changes the problem.
## A simultaneous stable-map comparison

Let $D_m=\operatorname{Spec}\mathbb C[t]/(t^m)$ and use the Segre embedding of $S=\mathbb P^1\times D_m$ with the embedding of $D_m$ above. For every positive degree $d$ the classical unmarked genus-zero stable-map stack of $S$ is

$$
D_m\times\overline{\mathcal M}_{0,0}(\mathbb P^1,d).
$$

Indeed, for a family of connected nodal genus-zero curves $\pi:C\to B$, the unit map $\mathcal O_B\to\pi_*\mathcal O_C$ is an isomorphism universally by cohomology and base change, since on each geometric fibre the constant functions have dimension one and first cohomology vanishes. Thus the map to the affine factor descends uniquely to the base, even on nonreduced bases. Its polarization contributes degree zero on every component. Stability and automorphisms are therefore exactly those of the projection to the first factor. This gives inverse constructions on families compatible with pullback.

In degree one the second stack is a point. A contracted subtree would have an unstable leaf, and the remaining component maps isomorphically with trivial stabilizer. In families the map to the relative projective line is an isomorphism by the fibrewise isomorphism criterion for flat finitely presented families. Thus the degree-one stack recovers $D_m$ itself. Subject to the preservation theorem in Ganz, [Stable maps of every degree and entire curves on a smooth hypersurface](https://hexagonmath.org/pdf/2612.01836v1), a single smooth hypersurface for each $m$ realizes the displayed product simultaneously for all $d$. This concerns classical stacks and implies no comparison of virtual classes.
