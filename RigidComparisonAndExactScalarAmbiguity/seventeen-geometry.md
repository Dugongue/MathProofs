# Fixed signs on non-open orbits by rational parametrization and square classes

Let $k=\mathbb F_3$, $G=\prod_{i=1}^t\mathrm{GL}_{n_i}$ and $W$ a space of based diagram data with the usual bounded-order tensor action. Write $O=Gx$ for the geometric orbit of a rational source. Assume a smooth stabilizer $H$, and set $r=\dim O$, the rank of the orbit differential $D_x$. There is no full-rank condition in the ambient space.

## A sufficient geometric input

Suppose we have rational maps over $k$
$$
\mathbb A^m\xrightarrow{\pi}\overline O,\qquad
O\xrightarrow{\theta}\mathbb A^m,\qquad
\pi\theta=\mathrm{id}_O
$$
on dense open sets. In particular $\pi$ must be defined at the generic value of $\theta$. Use supplied formulas with common denominators, polynomially bounded degrees, sizes and numbers of variables. A rational coordinate chart with explicit inverse suffices. The parameters need not be group elements and no lift of $\pi$ to $G$ is required.

**Theorem.** After one ordinary comparison, a randomized polynomial-time procedure recovers the complete determinant coset whenever $H/H^\circ$ has odd order. Without this last hypothesis it recovers all sign equations coming from determinant characters restricting to squares of $k$-defined algebraic characters on $H$. All output equations are valid on actual rational comparisons, up to arbitrarily small inverse-polynomial error in the polynomial computations.

Thus this applies in particular to geometrically rigid comparisons, conditional on the parametrization. It extends *Reading fixed signs on open comparison families without a transporter*. In contrast to ordinary relative-invariant calculations, no triviality of the Picard group of $O$ is needed.

## Boundary list on parameter space

Reject an empty comparison by ordinary decision. For nonempty comparison one only needs the source parametrization. Choose a nonzero $r$-minor of $D_{\pi(t)}$ which does not vanish identically on $t=\theta(gx)$, with $g$ a variable element of $G$. Such a minor exists since $\pi\theta(gx)=gx$. Select it by evaluation at a random group element over a sufficiently large extension and ordinary pivoting. Let $B(t)$ be its cleared numerator times the parametrization denominator. For $r=0$ take the minor to be one. Wherever $B\ne0$, the point $\pi(t)$ belongs to $O$: any boundary orbit in $\overline O$ has strictly smaller dimension and hence differential rank less than $r$.

Let $p_1,\ldots,p_b$ be the distinct irreducible factors over $k$ of $B$. Use the convention $\chi_a(g)=\prod_i\det(g_i)^{a_i}$ for binary vectors $a$. Find all binary vectors $(a,e)$ for which
$$
R_{a,e}(g)=\chi_a(g)\prod_j p_j(\theta(gx))^{e_j}
\quad\text{belongs to }k^\times k(G)^{\times2}.
\tag{1}
$$
This is binary linear algebra on the parities of irreducible divisors. The functions on $G$ are rational functions in independent matrix entries. Factor the numerators and denominators of the individual terms and align proportional factors. Constants are ignored.

## Reading the signs without matching points

For a solution put $f(t)=\prod_j p_j(t)^{e_j}$. Choose regular evaluations at independently chosen $g,g'$ in $G(E)$ for an odd-degree extension $E/k$, avoiding all poles and zero values. For every rational transporter $P:x\to y$,
$$
\chi_a(P)=
\operatorname{Nm}_{E/k}
\left(\frac{\chi_a(g) f(\theta(gx))}
{\chi_a(g') f(\theta(g'y))}\right).
\tag{2}
$$
Indeed the expression inside the norm is $\chi_a(P)R_{a,e}(g)/R_{a,e}(g'P)$. The ratio of regular nonzero values is a square by (1), as is seen by cancelling the rational square in the factorial coordinate ring of $G$. The norm kills squares and preserves signs in odd degree. The comparison map in the proof is never computed.

## Completeness of the square classes

Suppose $\chi_a|_H=\psi^2$ for an algebraic character over $k$. Pull back the principal $H$-bundle $G\to O$ along $\pi$ on the principal open $U=\{B\ne0\}$. Its points are $(t,g)$ with $gx=\pi(t)$. Smoothness gives the stated principal bundle by the orbit-stabilizer description. The associated line bundle for $\psi$ is trivial over $U$, since its coordinate ring is a localization of a polynomial ring and every divisor is principal. A nowhere-zero section gives an invertible regular function $u(t,g)$ on the pullback with
$$
u(t,gh)=u(t,g)\psi(h)
$$
by choosing the dual convention as needed. Consequently $\chi_a(g)/u(t,g)^2$ descends to a unit on $U$. Every such unit is a constant times a product of the $p_j$ with integer exponents. Substitute $t=\theta(gx)$ and reduce exponents modulo two. This proves (1). In particular factors of $B$ need not individually transform by characters under any action on parameter space.

Conversely (1) gives $R_{a,e}=c q(g)^2$ for some $q\in k(G)^\times$. For $h\in H$ the ratio $q(gh)/q(g)$ squares to $\chi_a(h)$, hence is independent of $g$ after passing to the geometric function field with $h$ fixed. This gives a regular character on $H$: locally at any geometric $h$ fix a value of $g$ avoiding zeros and poles at $g,gh$, and use the ratio on that neighborhood. Independence glues these formulas, multiplication follows by telescoping, and the construction descends to $k$. Thus the precise criterion here is a square root **defined over $k$**. For a disconnected stabilizer a geometric square root alone is not asserted to suffice.

Finally if a character is constant on rational comparisons then it is trivial on $H(k)$. By the connected double-cover argument of *The orientation double cover and a Frobenius correction for fixed signs* it has a unique square root on $H^\circ$, defined over $k$. When the component index $l$ is odd, take its transfer to $H$ and multiply by $\chi_a^{-(l-1)/2}$. Explicitly the transfer multiplies the root on the elements $r_{\sigma_h(i)}^{-1} h r_i$ for coset representatives $r_i$ and their induced permutation $\sigma_h$. It squares to $\chi_a^l$ by telescoping, and is independent of the representatives by cancellation. Thus the corrected root is defined over $k$. All fixed characters are now accounted for, and their values determine the affine binary sign coset.

## Polynomial implementation

Use [Kaltofen's straight-line factorization](https://kaltofen.math.ncsu.edu/bibliography/89/Ka89_slpfac.pdf) as in the open-orbit argument. A factor returned to a characteristic power may replace that factor throughout, because the exponent is odd. A common higher power aligns different copies before proportionality tests. For clarity, for a circuit representing a power neither homogeneity nor sparsity is needed: proportionality of two polynomial outputs can be tested by evaluating the cross product of their values at two independent points. Ordinary degrees and the powers returned by factorization can be kept polynomially bounded as divisors of the input degrees with the characteristic-power convention of the factorization algorithm. Remove divisions by truncated expansion around regular points, or evaluate along lines by interpolation as in the open-orbit procedure. Clear the common denominator in each substitution into a polynomial by multiplying by its degree-th power. The number of substitutions is fixed and the resulting degrees are polynomial. Standard polynomial root bounds over sufficiently large odd-degree extensions give the stated error guarantee by a union bound. For rational sampling of invertible matrices one can reject singular draws or include determinants in the excluded product. The scalar ratio in (2) uses the original $k$-defined factors or their characteristic powers.

## A non-open projectively rigid family and the limitation

Take a labeled pair of endomorphisms $A,B$ on $k^n$ generating the full matrix algebra, with $n$ even, under simultaneous conjugation. The geometric stabilizer is the scalar torus, the sign is fixed, and the orbit has dimension $n^2-1$ inside dimension $2n^2$. A chart here is obtained by normalizing one nonzero coordinate of a conjugating matrix and solving the one-dimensional intertwining space by minors. This elementary example already admits direct transporter recovery. The point of the theorem is that a parametrization of the orbit suffices even if its points do not come with conjugating matrices.

A substantial gap remains. The natural dominant map $G\to O$ alone does not supply $\theta$. In particular using that map as $\pi$ would assume a rational transporter section. The result does not establish polynomial-size rational charts for general rigid tensors.

## Odd-degree parameters suffice without a rational section

There is a useful weakening of the parameter hypothesis. Keep the map $\pi$ but replace $\theta$ by an explicit finite-dimensional commutative algebra $D$ of odd dimension $d$ over $k(O)$ with identity, and an $m$-tuple $t$ in $D$ satisfying $\pi(t)=y_{\rm gen}$, the generic orbit point. Require the denominators to be units there. Supply multiplication tables, identity and parameter coordinates as bounded-degree rational circuits in the ambient coordinates restricted to the orbit. Assume polynomial sizes, degrees and $d$. For example the generic fiber algebra of a generically finite parametrization of odd degree works if supplied in this form. It need not have a rational point or be separable.

Choose the minor at the generic orbit point using random evaluations of $gx$. Its value after substitution of $t$ is a nonzero scalar in $D$, so the resulting $B(t)$ is a unit. For each factor use
$$
F_j(y_{\rm gen})=\det\bigl(m_{p_j(t)}: D\to D\bigr),
$$
where $m$ denotes multiplication. Replace $p_j(\theta(gx))$ in (1) by $F_j(gx)$ and use the analogous substitution on both sides of (2). These are rational functions computed by evaluating the factors in commuting multiplication matrices. To avoid division problems in the algebra, first use division-free polynomial circuits for the factors by truncated expansion as above. Common denominators may be cleared using the polynomial degree bound. The multiplication matrix entries have polynomial degree after clearing denominators, since a degree-$h$ monomial requires only $h$ inputs and at most $h$ products, all using the same list of denominators. Homogeneous truncation keeps the circuit degrees bounded. Determinants multiply the degree bound by at most $d$.

For completeness pull the unit identity from the associated line bundle back along $(t,g)$ after extending $D$ from $k(O)$ to $k(G)$ by $y_{\rm gen}=gx$. All evaluations are defined on the principal open since $B(t)$ is a unit. Taking the determinant norm sends squares to squares, the constant to its $d$th power, and the determinant character to $\chi_a(g)^d$. As $d$ is odd this gives exactly the required square-class test. Conversely the functions $F_j(gx)$ are right $H$-invariant, so the character and sign arguments are unchanged. Thus the section can be replaced by an efficiently presented odd-degree family over the generic point. A uniform construction of these data for unrestricted rigid comparisons remains open.
