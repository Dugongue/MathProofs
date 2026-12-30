# Comparing rectangular and total-degree jets

[Mustaţă, Question 5.2](https://arxiv.org/pdf/1404.7731#page=17) asks whether the supremum defining the total-degree jet invariant is a limsup, and how it relates to the rectangular invariant. We prove that the supremum is a **limit** and equals the supremum over all finite local test algebras of embedding dimension at most two. For the two-variable invariants, $\beta$ uses powers of the maximal ideal, $\alpha$ uses separate powers of each variable, and $\gamma$ allows all graded finite local test algebras of embedding dimension at most two. In particular
$$
 \alpha(X)\le\beta(X)=\gamma(X).
$$
Strict inequality is possible even for a normal integral surface. The limit assertion and the comparison with arbitrary test algebras hold in every embedding dimension. We use the questions as formulated in the cited text, with no assertion of priority.

## 1. The limit formula

Let $X$ be a nonempty finite-type scheme over an algebraically closed field $k$. Write $J_A(X)$ for the scheme of maps from $\operatorname{Spec} A$ to $X$. For $r,m\ge1$ put
$$
 T_m=k[t_1,\ldots,t_r]/(t_1,\ldots,t_r)^m,\qquad
 H_m=\binom{m+r-1}{r}.
$$

**Theorem.** For fixed $r$,
$$
 \lim_{m\to\infty}\frac{\dim J_{T_m}(X)}{H_m}
 =\sup_{m\ge1}\frac{\dim J_{T_m}(X)}{H_m}
 =\sup_{\operatorname{embdim} A\le r}
       \frac{\dim J_A(X)}{\ell(A)},
$$
where $H_m=\ell(T_m)$ and $A$ ranges over finite local $k$-algebras with residue field $k$. All dimensions are Krull dimensions.

The key is to place many disjoint copies of a fixed test algebra in affine space, collide them using the degree filtration, and recover the full total-degree truncation at a cost negligible compared with its length. The collision scales coefficients with negative powers. To justify the dimension inequality one must retain a point of a maximal-dimensional component in the special fibre.

Fix $A$ of length $L$. By [the filtration comparison](../GeneralizedJetDimensions/README.md) we can replace $A$ by its associated graded algebra without decreasing the numerator. Thus take $A$ standard graded, a quotient of $k[t_1,\ldots,t_r]$ supported at the origin, with $\mathfrak m^a=0$. Write $b=\dim J_A(X)$. Choose a component of dimension $b$. It contains a constant jet at some $x\in X(k)$, since the connected multiplicative group acting by the grading preserves every component and its action contracts to the constant jet at the centre. We can replace $X$ by an affine neighbourhood of $x$, retaining dimension $b$ for this component, since controlling the dimension of the smaller open suffices for a lower bound on the original jets. Fix $c$ equations cutting out this affine scheme in affine space.

### Interpolation

For $m>a$, place translates of $\operatorname{Spec} A$ at
$$
 N=\left\lceil H_{m-a}/L\right\rceil
$$
distinct points of affine $r$-space so that the polynomials of degree less than $m$ restrict surjectively onto their product algebra $B=A^N$. To do this successively, after placing $j<N$ translates we have $jL<H_{m-a}$. Some nonzero polynomial $g$ of degree less than $m-a$ vanishes on all of them. Choose the next point away from its zero set. On the new translate $g$ is a unit and polynomials of degree less than $a$ already span its functions. Multiplying these by $g$ allows arbitrary corrections there without affecting the preceding translates. This proves the interpolation assertion. In particular
$$
 H_{m-a}\le NL\le H_m,\qquad NL/H_m\longrightarrow 1.
$$

### Collision

Filter $B$ by images of polynomials of degree at most $j$. Take a basis adapted to this increasing filtration, starting with $1$, and let $w_i$ be the filtration degrees. For a structure constant $c_{ijh}\ne0$ we have $w_h\le w_i+w_j$. Over the affine line with coordinate $u$ use the multiplication with structure constants
$$
 c_{ijh}u^{w_i+w_j-w_h}
$$
on the nonzero terms. The special algebra $G$ is the associated graded of this filtration. In particular it is a standard graded local quotient of $T_m$ since the filtration is exhausted in degree $m-1$. The punctured family is constant with fibre $B$ via the isomorphism from $B$ scaling basis elements by $u^{-w_i}$.

Form the family of mapping schemes by substitution into the equations of $X$. Over the punctured line we have $J_B(X)=J_A(X)^N$ in each fibre. Take the product of $N$ copies of the chosen component and the punctured line in this trivialization. The centres on these $N$ factors are free to vary independently. The product is irreducible over the algebraically closed field and has dimension $Nb+1$, as does its closure. It meets the special fibre because the point given by the same constant map to $x$ on **all** translates uses only the unit of $B$ and thus stays constant in the family. In coordinates, if $x$ has entries $x_j$, this is the section with entries $x_j\cdot1_B$ for every $u$, including zero. It lies in the closure because it does so over the punctured line. We have imposed no fixed-centre condition on the component, and only this one point needs to specialize. Cutting the closure by $u=0$ and applying the principal ideal theorem yields
$$
 \dim J_G(X)\ge Nb.
$$

### Restoring the omitted coefficients

Choose a homogeneous unital linear splitting $G\to T_m$. In affine coordinates for the mapping spaces, lift a maximal-dimensional component of $J_G(X)$ using this splitting on each coordinate. On its image the $c$ defining equations take values in the kernel of $T_m\to G$. It takes at most $c(H_m-NL)$ scalar equations to make them vanish. The resulting intersection is nonempty because the component contains a constant jet by the positive grading, and that jet lifts to a constant jet. Consequently
$$
 \dim J_{T_m}(X)\ge Nb-c(H_m-NL).
$$
After division by $H_m$ the liminf is at least $b/L$. This holds for every original $A$, and each $T_m$ is among the allowed algebras. This proves the theorem.

For $r=2$ this proves the limit assertion for $\beta$ and identifies it with $\gamma$, since $T_m$ is graded. Every algebra $k[s,t]/(s^p,t^q)$ is allowed, proving the comparison with $\alpha$.

### Rectangular limits

For fixed $r$ the supremum of the ratios using boxes $k[t_1,\ldots,t_r]/(t_i^{p_i})$ is likewise a genuine limit as $\min p_i\to\infty$. Indeed fix one box with positive side lengths $a_i$. Form a grid of $\prod_i\lfloor p_i/a_i\rfloor$ disjoint translates of the scheme of the fixed box. In the $i$-th direction use $\lfloor p_i/a_i\rfloor$ distinct scalars $\lambda$. The ideal of the union is generated by the univariate polynomials $\prod_\lambda(t_i-\lambda)^{a_i}$ for the respective coordinates, by the Chinese remainder theorem. Its degree filtration therefore has associated graded algebra the box of side lengths $a_i\lfloor p_i/a_i\rfloor$, by the initial pure powers and equality of lengths. The collision argument applies with the constant map on the whole grid. Restoring the coefficients to side lengths $p_i$ costs at most $c$ times the omitted volume, which is negligible in relative terms. As before one may restrict first to an affine chart retaining the chosen maximal component. This proves the claim for all fixed $r$.

## 2. Strict inequality on a normal surface

Take characteristic zero and
$$
 X=V(x^2+y^{11}+z^{11})\subseteq\mathbb A^3.
$$
It is integral since $y^{11}+z^{11}$ is squarefree and not a square in the function field. The isolated singularity at the origin and the hypersurface condition give normality. Requiring the three entries in $T_m$ to have orders at least $\lceil m/2\rceil,\lceil m/11\rceil,\lceil m/11\rceil$ suffices for the equation. Thus
$$
 \beta(X)\ge3-\frac14-\frac{2}{121}.
$$

By the rectangular limit, or [Mustaţă, formula (11)](https://arxiv.org/pdf/1404.7731#page=17), we can bound $\alpha$ on square boxes. Set $A=k[s,t]/(s^m,t^m)$, $L=m^2$, and take the generic point of a component of $J_A(X)$. Let $h$ be its codimension in $A^3$. If $x=0$ then $h\ge L$. Otherwise take the first monomial $s^it^j$ of $x$ in increasing total degree with lexicographic tie breaking. Its multiples by $s^at^b$ for $0\le a<m-i$, $0\le b<m-j$ are distinct surviving first monomials of the respective products with $x$. Hence multiplication by $x$ has rank at least $(m-i)(m-j)$. The differential in the $x$ direction is multiplication by $2x$. The component dimension is bounded by the tangent dimension at a general geometric point, giving
$$
 h\ge(m-i)(m-j)\ge L-m(i+j).
$$
On the other hand all coefficients of $x$ of degree below $i+j$ vanish identically on the component. If $i+j\ge m$ this gives $h\ge m(m+1)/2$. Otherwise put $v=(i+j)/m$. Counting these coefficients and combining with the rank bound gives
$$
 h/L\ge\max\{v^2/2,1-v\}\ge 2-\sqrt3 .
$$
It follows that
$$
 \alpha(X)\le3-(2-\sqrt3)<3-\frac14-\frac{2}{121}\le\beta(X).
$$
Thus rectangular jet dimensions alone need not attain the maximal normalized dimension over the two-variable test algebras.

## 3. Pure powers in arbitrary embedding dimension

For $X=V(x^d)\subset\mathbb A^1$ the common value in the limit formula of §1 is exactly $1-d^{-r}$. Indeed the total-degree truncation requires order at least $\lceil m/d\rceil$ because the initial homogeneous form of a nonzero power is the power of the initial form whenever it survives. Hence the ratio is $1-H_{\lceil m/d\rceil}/H_m$, giving the claimed limit. In particular these examples distinguish every successive bound on embedding dimension when $d>1$.

More generally for $r\ge2$ and $X=V(\prod_{i=1}^n x_i^{a_i})$ with all $a_i>0$ the common value is
$$
 n-\left(\sum_{i=1}^n a_i^{r/(r-1)}\right)^{1-r}.
$$
Indeed for $T_m$, vanishing means $\sum a_i v_i\ge m$ for the entry orders $v_i$, counting zero as order $m$. By the domain property of the polynomial associated graded before truncation this criterion is exact. Requiring orders at least $v_i$ costs $\sum_i H_{v_i}$ coefficients, with $H_0=0$. Dividing by $H_m$, the cost converges uniformly to $\sum_i(v_i/m)^r$ up to an error $O(1/m)$ by the binomial formula. Hölder gives the displayed minimum cost subtracted from $n$, attained in the limit by taking $v_i/m$ proportional to $a_i^{1/(r-1)}$, normalized to weighted sum one and rounding the orders up. This recovers [Mustaţă, Example 5.3](https://arxiv.org/pdf/1404.7731#page=18) in the case $r=2$.

## 4. An asymptotic invariant of the local equations

Write $\gamma_r$ for the common value in the limit formula of §1 and $e=\max_{x\in X(k)}\dim T_xX$. If $e=\dim X$ then $\gamma_r=e$ by the ordinary point test and the tangent bound, or by applying the fibre estimate below without equations and letting $m$ grow. Suppose $e>\dim X$. For each point of tangent dimension $e$ let $d_x$ be the order of the first nonzero relation in a minimal formal presentation of its completed local ring. This is finite and at least two. Equivalently it is the first degree in which the map from the symmetric algebra of the cotangent space to the associated graded local ring has a kernel. Put $D=\max d_x$ over these points.

The maximum exists. On the closed maximum tangent dimension stratum the condition $d_x\ge j$ is equality of the length of the local ring modulo the $j$-th power of its maximal ideal with the maximum possible length $\binom{e+j-1}{e}$. This is closed by upper semicontinuity for the coherent sheaf of principal parts of order $j-1$. The descending sequence stabilizes and has empty intersection, since a point with no relation would have local dimension $e$.

Then
$$
 D^{-r}\le e-\gamma_r\le eD^{-r}.
$$
Indeed for fixed centre $x$ with tangent dimension $e$, the $T_m$-jets at $x$ are described by $e$ elements of the maximal ideal of $T_m$ satisfying the formal relations. Each component of this fibre contains the zero tuple by the grading action. Choose a direction in which the first homogeneous part of a relation of order $d_x$ is nonzero. Restrict to tuples given by that direction times one polynomial with zero constant and degree below $\lceil m/d_x\rceil$. Such a tuple satisfies the chosen relation only at zero, since the restriction of the relation is a power times a unit. Intersecting each component with this linear subspace shows that its codimension in the tuple space is at least $H_{\lceil m/d_x\rceil}-1$. At smaller tangent dimension the fibre dimension is already at most $(e-1)(H_m-1)$. Adding at most $\dim X$ for centres, dividing by $H_m$ and passing to the limit gives the first inequality.

Conversely at a point attaining $D$, all tuples of order at least $\lceil m/D\rceil$ satisfy every relation. This gives the second inequality. Consequently
$$
 \lim_{r\to\infty}(e-\gamma_r)^{1/r}=1/D .
$$
Thus the normalized jet dimensions recover both the maximal tangent dimension and the largest initial relation order on its stratum.
