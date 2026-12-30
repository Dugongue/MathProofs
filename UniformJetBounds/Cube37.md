# A uniform exponential bound for iterated jets

Let $k$ be algebraically closed of characteristic zero. Fix $r,d\ge2$ and $c\ge1$. Let $F=(f_1,\ldots,f_c)$ consist of degree-$d$ forms on $k^n$ defining a smooth projective complete intersection of codimension $c$. Write $X$ for the affine cone.

**Theorem.** Put $D=c d^{r-1}$ and $p=d-1$. If
$$
                     n\ge 2^r Dp+c,
$$
then for every finite local $k$-algebra $A$ of embedding dimension at most $r$ and residue field $k$, the mapping scheme $J_A(X)$ is integral and a complete intersection of dimension $(n-c)\dim_k A$. In particular all $r$-fold iterated jet schemes have these properties.

For hypersurfaces this gives a sufficient range in [Mustaţă, Question 5.10](https://arxiv.org/pdf/1404.7731#page=20). The factor over $d^r$ is at most exponential in $r$, independently of $d$. Compare the [multiplicity bound](../GeneralizedJetDimensions/ConeJets.md) and [linear restriction](../JetThresholdsAndApplications/SharpJets.md). The result does not attain the conjectured threshold.

## Balanced coefficients

As in the [monomial reduction](Polar37.md), degenerate $A$ to a monomial algebra with basis $z^v u^j$, $v\in\mathbb N^{r-1}$ and $0\le j<h_v$, with heights nonincreasing in each coordinate. Set $L=\sum h_v$. It suffices to bound the dimension above the vertex by $(n-c)L-1$. Indeed the projective complete intersection is integral by smoothness and projective intersection since $n>2c$. Over the punctured cone successive lifts along one-dimensional socle quotients are affine bundles. The $cL$ equations then give the conclusion by the dimension theorem, unmixedness and generic smoothness.

Write $x_v(u)$ for the vector of coefficients at $z^v$ of length $h_v$. Give these variables weight $\|v\|^2$. Retain the minimum weight terms of each output at $\alpha=dv+s$ with $0\le s_i<d$. The bound for this new system suffices by projective semicontinuity as all equations are homogeneous and we impose $x_0(0)=0$ throughout. By minimizing the sum of squares separately in each coordinate the new equations at $v$ are
$$
  [Z^s] f_i\left(\sum_{\epsilon\in\{0,1\}^{r-1}} Z^\epsilon x_{v+\epsilon}(u)\right)
                 =0\bmod u^{h_\alpha}.
$$
A missing column may be set to zero. Every column used has height at least $h_\alpha$ since $v+\epsilon\le\alpha$ for a contributing term. The derivative row with respect to $x_v$ is the same expression with $f_i$ replaced by $\nabla f_i$.

## Conditional costs

Take a generic point of any component of the new vertex fibre. Reveal the columns in decreasing order of coordinate sum, breaking ties arbitrarily. Write $C_v$ for $nh_v$ minus the transcendence degree of the new column over all previous ones. The sum of these costs is the codimension. At step $v$ all other columns in its equations are already known. Write $M_v=c\sum_s h_{dv+s}$ for the target dimension and $\ell_v$ for the cokernel dimension of the derivative in the new column, taken on all its coefficients. The tangent bound gives
$$
                 E_v=C_v-M_v+\ell_v\ge0.
$$
More precisely if $C_v(b)$ counts only the first $\min(b,h_v)$ coefficients over the same previous field, then
$$
                    C_v(b)\le E_v+Db.
$$
Indeed varying the remaining coefficients has derivative image obtained by multiplying the full image by $u^b$. This loses at most $Db$ dimensions since the image lies in a sum of at most $D$ cyclic truncated polynomial modules, so its kernel under $u^b$ has dimension at most $Db$.

## Cost of a relation

Suppose $\ell_v>0$. Pair each output of length $h$ with Laurent polynomials supported in $-h,\dots,-1$ by extracting the coefficient of $u^{-1}$ of a product. Let $b$ be the largest pole order among elements of the dual cokernel. A generic element has this order and contributes $\ell_v$ transcendence degrees over the given point. Multiplying it by $u^b$ gives polynomials $\lambda_{is}$ of degree below $b$, some with nonzero constant, and
$$
 \sum_{i,s}\lambda_{is}[Z^s]\nabla f_i
 \left(\sum_\epsilon Z^\epsilon x_{v+\epsilon}\right)
                        =0\bmod u^b.                       \tag{1}
$$
Indeed testing variations by all powers of $u$ detects every negative coefficient since $b\le h_v$. For length $h<b$ the multiplier is divisible by $u^{b-h}$.

For each fixed such multiplier the cost of (1) on the columns of this cube truncated at $b$ is at least
$$
                    (n-c+1)\lceil b/p\rceil.
$$
To see this, pad short columns freely to length $b$, which leaves (1) unchanged by the divisibilities just noted. Specialize the padded columns simultaneously to $x_{v+\epsilon}=a^\epsilon y(u)$ with $a\in k^{r-1}$. The constant multiplier combination of gradients on this slice is the gradient of
$$
               \sum_i f_i \sum_s \lambda_{is}(0)
                    a^s\prod_j {p\choose s_j}.
$$
Choose $a$ so the coefficient vector is nonzero. The critical locus of this form has dimension at most $c-1$. Indeed it lies on the form by Euler's identity and avoids the projective complete intersection by smoothness, so the remaining $c-1$ forms cut it down to the origin. Restrict $y$ further to a linear subspace of dimension $n-c+1$ meeting this locus only at zero.
 The first nonzero coefficient at order $j$ would give a nonzero output at order $pj$ if $pj<b$. This proves the cost on the slice, hence in the full space since each component of the homogeneous system contains zero.

Write $Q_v$ for the available columns of this cube. The joint codimension of these truncated columns is at most $\sum_{w\in Q_v}C_w(b)$ since conditioning on all previous full columns can only increase each cost. On the other hand adjoining the generic multiplier adds $\ell_v$ transcendence degrees while specifying it first costs at most $Db$ parameters. Hence
$$
 \sum_{w\in Q_v} E_w
 \ \ge\ (n-c+1)\lceil b/p\rceil-(1+2^{r-1})Db+\ell_v
 \ >\ 2^{r-1}\ell_v ,
$$
using $\ell_v\le Db$ and the assumed bound. Each column belongs to at most $2^{r-1}$ cubes. Summing over all positive defects yields $\sum E_v>\sum\ell_v$. There is at least one such defect since the output at $\alpha=0$ has zero constant derivative at the vertex. Thus $\sum C_v>\sum M_v=cL$, as required.
