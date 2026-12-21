# Critical generic equations in large characteristic

**Theorem.** Fix $m\ge4$. There is $d_0(m)$ such that for every $d\ge d_0(m)$ and every infinite field of characteristic zero or characteristic $p>2d$, Fröberg's conjecture holds for $2^m$ general degree-$d$ forms in $m+1$ variables. Put $b=\lceil(m+1)/2\rceil$. Their quotient has first zero in degree $2d-b+1$. The multiplication map from the direct sum of coefficient spaces is injective through degree $2d-b$ and is surjective thereafter.

This treats the transition at which the ratio of dimensions in degree $2d-O(1)$ tends to the generator count. Compare [Vojdanovski on the four-variable problem and its history](https://hexagonmath.org/pdf/2612.00504v3). We may extend to an algebraically closed field to prove generic ranks. The Fourier transform of the sign cube divides only by powers of two; every factorial inverted below has argument less than $2d$ once $d$ exceeds a constant depending on $m$. The truncated formal square roots used in the change of local parameters also have invertible denominators because $p>2d$. All rank and dimension arguments therefore remain valid when $p>2d$, and the resulting nonzero minors descend to the original infinite field.

## 1. The grid of linear forms

Use polynomial rings in $X_0,\ldots,X_m$ and dual variables $Y_0,\ldots,Y_m$, with the perfect differential pairing. Let $G=\{\pm1\}^m$. Start with the generators
$$
 L_\sigma^d,\qquad L_\sigma=X_0+\sum_{i=1}^m \sigma_i X_i,\qquad \sigma\in G.
$$

Take total degree $T=2d-h$, where $h=b$ or $b-1$. Put $e=T-d=d-h$. We work for $d$ large enough that the degrees appearing below are nonnegative. Transpose the map from the direct sum of the degree-$e$ coefficient spaces to the degree-$T$ space. A degree-$T$ dual form, dehomogenized to a polynomial $f(y)$ of degree at most $T$ in $y=(Y_i/Y_0)$, is sent to its Taylor jets at each point $\sigma$ through order $e$. Indeed the target at $\sigma$ tests against $X^\alpha L_\sigma^{e-|\alpha|}$ for $\alpha$ on indices $1,\ldots,m$ with $|\alpha|\le e$. These form a basis by change of variables. The resulting value is $(T-|\alpha|)!\,\partial^\alpha f(\sigma)$ by homogeneity. Normalize by the factorials to obtain Taylor coefficients.

Use local parameters $u_i=y_i^2-1$, invertible formally since the derivative at each sign is nonzero. Write $\chi_S(\sigma)=\prod_{i\in S}\sigma_i$ for $S\subseteq[m]$ and $y^S=\prod_{i\in S} y_i$. Every $f$ has a unique expansion
$$
                 f(y)=\sum_S y^S f_S(u),\qquad
                 \deg f_S\le e+\lfloor(h-|S|)/2\rfloor .
$$
Fourier transform the target jets in the sign coordinate and divide the component at $S$ by the unit $\prod_{i\in S}(1+u_i)^{1/2}$. The map becomes separate truncation of each $f_S$ through degree $e$.

Write $P_i$ for the homogeneous degree-$i$ space in $u$. A kernel summand specified by $S,l$ is $P_{e+l}$ in component $S$, where
$$
                       l\ge1,\qquad |S|\le h-2l .
$$
A cokernel summand specified by $J,c$ is $P_{e-c}$ at $J$, where
$$
                       c\ge0,\qquad |J|\ge h+1+2c .
$$

## 2. First variation with a second scale

We shall increase rank by varying each generator independently. For any linear map, the rank increase available on adding a scalar multiple of a second map is at least the rank of the induced map from kernel to cokernel. This follows by selecting an invertible block for the original map and a minor for the induced map, and taking the lowest coefficient in the enlarged minor.

Use the perturbation at sign $\sigma$
$$
         \sum_{k=1}^m z^k L_\sigma^{d-k} Q_{\sigma,k}(X_1,\ldots,X_m)
$$
with homogeneous $Q_{\sigma,k}$ of degree $k$, where $z$ is a second variable independent of the scalar multiplying the perturbation. In the original Taylor coordinates the degree-$|\alpha|$ coefficient of the term at $k$ acting on $f$ is
$$
 \frac{(T-|\alpha|-k)!}{(T-|\alpha|)!}
             \frac{\partial^\alpha Q_{\sigma,k}(\partial_y) f(\sigma)}{\alpha!}.
$$
All exponents are permitted for $d\ge m$. A kernel input of order $e+l$ gives zero in an output of order $e-c$ whenever $k<l+c$. At equality only the lowest homogeneous piece of the input in the local parameters contributes. The changes of jet coordinates respect the order filtration. On this piece $y^S$ contributes $\chi_S(\sigma)$, and the derivative $\partial_{y_i}$ is replaced by $2\sigma_i\partial_{u_i}$. The output unit division uses its constant coefficient one. The scalar factor at equality is $(d-l)!/(d+c)!$.

Divide the kernel columns by $z^l(d-l)!$ and multiply the cokernel rows by $(d+c)!/z^c$. The limit at zero is the matrix of differential operators
$$
                  H_{J\triangle S,l+c}(\partial_u):
                          P_{e+l}\longrightarrow P_{e-c}.       \tag{1}
$$
Here the $H_{A,k}$ are arbitrary independent degree-$k$ forms. They are obtained by Fourier transformation of $Q_{\sigma,k}(2\sigma_1 X_1,\ldots,2\sigma_m X_m)$ in $\sigma$. All $l+c$ needed are at most $m$. Thus maximal rank of (1) in the appropriate direction suffices.

## 3. The last degree of independence

Let $h=b$. Use only $H_{[m],k}=a_k X_1^k$ for general scalars $a_k$. This couples $S$ only to its complement $J$. For $s=|S|$ the number of possible $l$ is $\max(0,\lfloor(h-s)/2\rfloor)$ and the number of possible $c$ is $\max(0,\lfloor(m+1-h-s)/2\rfloor)$. The former is at least the latter.

Fix the exponents on $u_2,\ldots,u_m$. Whenever an output occurs, every input $l$ in the corresponding block occurs. In the divided monomial bases $u^\alpha/\alpha!$, differentiation simply shifts the first exponent. Thus this block has entries $a_{l+c}$ with $l$ starting at one and $c$ starting at zero. Every such block has full row rank for a common generic choice. For $r$ rows the minor on the first $r$ columns is nonzero by setting $a_r=1$ and all other $a_k=0$. Consequently (1) is onto, establishing injectivity of the original multiplication map.

## 4. A matrix of symbols with no projective rank drop

Now let $h=b-1=\lfloor m/2\rfloor$. If $h=1$ there are no kernel labels and nothing more is required. Otherwise we show that the matrix in (1), evaluated as polynomials at any nonzero $\xi\in k^m$, has full column rank for a **single** choice of forms. We first study the scalar parameter space with coordinates $H_{A,k}(\xi)$ for a fixed projective direction. Evaluation onto these coordinates is surjective.

A proposed scalar column dependence has coefficients $\alpha_{S,l}$. Encode these by the polynomials
$$
                  A_\sigma(z)=\sum_{S,l}\alpha_{S,l}\chi_S(\sigma)z^l .
$$
Let $U$ be the subset of signs where $A_\sigma$ is not identically zero. For nonzero $\alpha$ it is nonempty by Fourier inversion. For each $i$ let $w_i$ be the dimension on $U$ of restrictions of multilinear polynomials of degree at most $i$, with $w_i=0$ for $i<0$. Functions on the whole cube of degree at most $i$ supported on $U$ have dimension $|U|-w_{m-1-i}$. Indeed they are precisely the functions supported there orthogonal to characters of weight greater than $i$. Multiplication by the full character changes these characters to those of weight at most $m-1-i$. Thus the space of possible $\alpha$ supported on $U$ has dimension
$$
              v=\sum_{l\ge1} (|U|-w_{m-1-h+2l}).
$$

For a fixed $\alpha$ with support exactly $U$ the number of independent equations on the scalar parameters is
$$
                     r=\sum_{c\ge0} w_{m-h-1-2c}.
$$
Indeed a row combination $\beta_{J,c}$ vanishes identically on the parameter space precisely when the coefficients
$$
                 \sum_{J\triangle S=R,\ l+c=k}\beta_{J,c}\alpha_{S,l}
$$
all vanish. Fourier inversion says that this is equivalent to
$$
             A_\sigma(z)\sum_{J,c}\beta_{J,c}\chi_J(\sigma)z^c=0
$$
at every sign. On $U$ one may cancel the nonzero polynomial. For each $c$ multiplication by the full character changes the remaining row functions to characters of weight at most $m-h-1-2c$, giving the formula.

We need the excess $r-v\ge m-1$ whenever $v>0$. Choose a degree-compatible monomial order for the vanishing ideal of $U$. The standard monomials are squarefree since $X_i^2-1$ vanishes, and are a downset $\mathcal D$ of subsets with $|\mathcal D|=|U|$ and $w_i$ elements of size at most $i$. Equivalently one can greedily retain independent evaluations in the monomial order. A rejected monomial and every multiple are then redundant, and the characters span all functions.

For each $l=c+1$, the contribution to $v$ counts sets of size at least $m-h+2+2c$. These are no more numerous than the sets of size at most $h-2-2c$ in $\mathcal D$. Indeed the fraction of sets present on each level is nonincreasing by counting adjacent inclusions, and complementary levels have equal size. This leaves in $r$ at least the additional level $m-h-1$ at $c=0$, since $m\ge2h$. As $v>0$, the downset contains a set of size at least $m-h+2$. This additional level thus contributes at least $\binom{m-h+2}{3}\ge m-1$ for $m\ge4$.

Incidence with the projective column dependences of this support therefore has codimension at least $r-(v-1)\ge m$ in the parameter space at a fixed direction. Varying the direction uses only $m-1$ dimensions, and there are finitely many supports. The rank test is projectively well defined since scaling the direction rescales rows and columns separately. This proves the assertion.

## 5. Surjectivity and conclusion

Transpose (1) under the differential pairing. Its transpose acts by multiplication in the symbol variables, from the sum of the spaces of degrees $e-c$ to the sum of those of degrees $e+l$. These are degree-$e$ pieces of a fixed graded map $\bigoplus_{J,c} S(-c)\to\bigoplus_{S,l} S(l)$, with entries of degree $l+c$. Here $S(a)_e=S_{e+a}$; the cokernel is generated in degrees $-l\le-1$, independently of $d$. The chosen symbol matrix has full column rank off the origin. Hence the cokernel of this transpose is supported at the origin. Equivalently, the ideal $J$ of maximal minors is primary to the homogeneous maximal ideal, and its minors annihilate that cokernel by the adjugate identity. We need the eventual vanishing uniformly in the allowed characteristic. The matrix size and entry degrees depend only on $m$, so choose $B=B(m)$ at least the degree of every maximal minor. The degree-$B$ part of $J$ is basepoint-free on projective space: at any point a minor is nonzero, and it may be multiplied by a monomial of the required degree that is nonzero there. Over an infinite field, choose $m$ general degree-$B$ elements of $J$ with no common projective zero. They form a homogeneous regular sequence. Its quotient vanishes above degree $m(B-1)$ by the complete-intersection Hilbert series. Since the cokernel is generated in degrees at most $-1$, it vanishes in every degree $e>m(B-1)$. Thus for $e>m(B-1)$, uniformly in the field, the transpose is onto and (1) is injective. This gives surjectivity of the original multiplication map in degree $2d-b+1$.

The two open conditions hold together. Injectivity persists downward by multiplying any putative relation by a monomial. Surjectivity persists upward by generation. The image never fills the target in degree $2d-b$ for large $d$. Indeed in Section 3 either there are more column labels than rows or a nonempty matched column has strictly larger dimension than its row. This gives a strict dimension excess on the transposed input. Since $b\ge2$, both tested degrees precede the first possible Koszul term, proving the stated Hilbert series.

## 6. Characteristic check

The ordinary differential pairing occurs only in degrees at most $T=2d-h<2d$, where all factorials are units if $p>2d$. The local parameters $u_i=y_i^2-1$ have derivatives $2\sigma_i$, and the truncated square roots $(1+u_i)^{1/2}$ require only powers of two and factorials of order at most $e$. The sign-cube Fourier transform divides by $2^m$. In the first-variation formula, every factorial has argument at most $d+c\le d+m<2d$ once $d>m$. The monomial order, incidence count, and homogeneous regular-sequence argument do not use characteristic zero. These checks justify the $p>2d$ range; they do not cover a fixed positive characteristic as $d$ grows.
