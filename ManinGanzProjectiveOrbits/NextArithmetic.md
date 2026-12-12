# Dense rational points captured by ramified covers of unbounded degree

*Research draft. The arithmetic assumptions are specified in §1. In particular the use of the announced Alpöge results is conditional.*

## 1. Statement and dependencies

Fix a number field $K$ and assume that $\mathbb Z$ is Diophantine in $K$. For totally real fields we use [Burungale and Bhargava, Theorem A](https://arxiv.org/pdf/2612.08971). For other fields we take **the announced number-field abc inequality of Alpöge and collaborator** as an assumption and apply [Burungale and Bhargava, Corollary 1.4](https://arxiv.org/pdf/2612.08971#page=4). We need only fixed-field abc. In the announced sharp bound, fix the field, absorb the degree and discriminant terms into the constant and choose the reciprocal error at most the desired epsilon. See [the statements-only archive](https://alpo.ge/statements_only.tar.gz) and [the description hosted by Rubinstein, §V](https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/alpoge-statements.pdf).

**Theorem.** Given any computably enumerable set $I$ of positive integers there are a smooth projective geometrically integral $X/K$ with $X(K)$ Zariski dense, a nonconstant morphism $f:X\to\mathbb P^1$, and a positive integer $e$ with the following properties.

1. For all sufficiently large $n$,
$$
  2^{n!}\in f(X(K))\quad\Longleftrightarrow\quad n\in I .
$$
2. For **each** $m>1$ coprime to $e$, the normalization $\pi_m:X_m\to X$ in the extension $u_m^m=f$ is a geometrically integral ramified cover of degree $m$. Its image on $K$-points contains all $K$-points of a dense open of $X$, which may depend on $m$. The covers for pairwise coprime indices are linearly disjoint even geometrically.
3. Each $X_m(K)$ is Zariski dense. Both $X$ and all $X_m$ fail the weak Hilbert property over $K$. The analogue of (1) on $X_m$ holds with $u_m$ and $2^{n!/m}$ in place of $f$ and $2^{n!}$, for all sufficiently large $n$ with $m$ fixed.

In (1) for finite $I$ we will use a separate sparse sequence. Choosing a c.e.-complete $I$ gives a single morphism on a single smooth projective variety with c.e.-complete rational image membership, and this persists through an infinite tower of ramified covers. Changing finitely many inputs does not change completeness here. The models exist for each $I$. No algorithm extracting the components of the closure of rational points is asserted.

Recall that the weak Hilbert property asks that after removing the rational images of any finitely many ramified covers by normal integral varieties the remaining rational points are still Zariski dense. Here **each** of infinitely many covers alone defeats the property. This concerns the fixed base field. The [potential weak Hilbert property conjecture](https://arxiv.org/abs/2011.12840) allows extension of the field and remains open in this argument.

## 2. Producing dense pieces

Suppose first that $I$ is infinite. The set $A=\{2^{n!}:n\in I\}$ is computably enumerable. By [Davis–Putnam–Robinson–Matiyasevich](https://math.mit.edu/~poonen/papers/aws2003.pdf#page=5) and the arithmetic assumption, there is an affine variety over $K$ with a regular function whose image on $K$-points is exactly $A$. Indeed impose integrality on all the integer variables, including the output. Compactify the graph in a product of projective spaces. By [Poonen, Theorem 1.3](https://ems.press/content/serial-article-files/31670#page=2) applied to the open graph there is a projective variety $Y$ mapping to the closure with rational image exactly the rational points of the original graph. Projection gives $h:Y\to\mathbb P^1$ with $h(Y(K))=A$.

There are finitely many smooth projective geometrically integral varieties $Y_i/K$ with dense $K$-points and nonconstant morphisms $h_i:Y_i\to\mathbb P^1$ such that
$$
 \bigcup_i h_i(Y_i(K))\subseteq A
$$
misses at most finitely many elements of $A$. To see this, take the reduced Zariski closure of $Y(K)$ and its irreducible components over $K$. The smooth locus of each component off all other components has dense rational points. In particular each component is geometrically integral, since distinct geometric components would be conjugate and a rational smooth point could not lie on just one. Resolve each component projectively, keeping its smooth locus unchanged. Rational points remain dense and every new rational point still maps into $Y(K)$. Repeat on the discarded closed set of smaller dimension, including the singular loci and intersections. Dimension induction accounts for all rational points. Discard the finitely many constant images.

## 3. One function with exact membership

Write $1\le i\le r$ for these pieces. Each $h_i$ assumes infinitely many rational values. Choose two labels $a<b$ on the first piece and put $D=b!-a!$. Choose a label $b_i$ on each piece so large that $D\mid b_i!$ and put $k_i=b_i!/D$.

On a product of independent copies of these varieties consider the rational function
$$
 f=\prod_{i=1}^r
 \frac{h_i(x_i)}{h_i(y_i)}
 \left(\frac{h_1(z_i)}{h_1(w_i)}\right)^{k_i}.
$$
Here $x_i,y_i$ belong to copies of $Y_i$ and $z_i,w_i$ to copies of $Y_1$. Resolve the graph to obtain a smooth projective $X$ and a morphism $f$, leaving unchanged the open where all values lie in $\mathbb G_m$. Every rational point of the product belongs to that open, and every rational point on the resolution maps back to it. Its rational points are dense by density on the factors. This proves the required geometric properties, including nonconstancy by varying $x_1$.

For any represented label $n$ on piece $i$, use $x_i,y_i$ with labels $n,b_i$ and $z_i,w_i$ with labels $b,a$. The contribution to the exponent of two is $n!-b_i!+k_iD=n!$. All other pairs can be equal. This proves the positive direction outside finitely many labels.

Conversely each exponent is a signed sum of at most $B=2\sum_i(1+k_i)$ factorials with labels in $I$. If $n\notin I$ and $n>B+1$, terms above $n$ vanish modulo $(n+1)!$, and the sum of terms below $n$ has absolute value at most $B(n-1)!<n!$. Such a sum cannot be congruent to $n!$ modulo $(n+1)!$. This proves (1).

For finite $I$ replace $A$ in §2 by the infinite set $\{2^{2j!}:j\ge2\}$ and take any one nonconstant piece as $X,f$. For $n\ge3$, $n!$ is never twice a factorial of index at least two. Thus (1) holds eventually. The divisibility used below is unchanged.

## 4. The ramified covers

For every positive integer $j$ there is a dense open $O_j$ on which $f$ is invertible and
$$
 f(O_j(K))\subseteq K^{\times j}.
$$
Indeed remove from the product open the inverse images of the finitely many labels below $j$ in **each** coordinate. All remaining exponents are divisible by $j$. The same argument applies to the finite-set variant.

Choose a prime divisor of $X_{\overline K}$ in the zero divisor of $f$ and let $e$ be its multiplicity. For $(m,e)=1$ the valuation of an $m$th root is $e/m$ in the normalization of the base valuation. Hence the ramification index must be divisible by $m$ and the extension has degree at most $m$. This proves degree $m$, geometric integrality and ramification. For coprime indices the composite is generated by a root of the product degree by Bézout, or equivalently the degrees multiply by coprimality. The same holds inductively for a pairwise coprime list.

Over $f^{-1}(\mathbb G_m)$ the root equation gives the normalization directly, being finite étale over a smooth open. Every point of $O_m(K)$ thus has a rational lift. Even the exceptional rational points can be captured if one permits a finite list of covers for a fixed $m$. Use the $m$ twists $u^m=2^{-b}f$, $0\le b<m$. Every rational value of $f$ is an integral power of two, so one twist applies. The same valuation proves geometric integrality and ramification of every twist for $(m,e)=1$.

The lifts from $O_m(K)$ to the untwisted cover are dense since a proper closed set upstairs has closed image of strictly smaller dimension. Moreover $u_m$ defines a morphism to the projective line, using its inverse at poles by normality. Over a point with value $2^{n!}$ there is a lift with value $2^{n!/m}$ whenever $m\mid n!$, and the converse follows by taking powers.

Take a prime $\ell$ coprime to $me$. The map $X_{m\ell}\to X_m$ adjoining an $\ell$th root of $u_m$ is ramified of degree $\ell$ by the same valuation. Over $O_{m\ell}$ every rational value of $u_m$ equals $v^\ell\zeta$ with $v\in K^\times$ and $\zeta\in\mu_m(K)$. Since powering by $\ell$ permutes $\mu_m(K)$, each such value is an $\ell$th power in $K$. This proves failure of the weak Hilbert property at every level. A tower is obtained, for instance, by taking successive powers of one prime not dividing $e$.

For the complexity assertion, the rational points of each fixed model and their images are enumerable. For fixed $m$ the sequence of rational targets $2^{n!/m}$ is computable beyond a fixed initial segment. A many-one reduction from $I$ may incorporate the finitely many exceptions as constants, using one target in the image and one outside. This proves the asserted completeness.

## 5. Weak specialness under the announced Bombieri–Lang statement

Assume also part (a) of the announced uniform Bombieri–Lang statement, described in [§VIII, item 28](https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/alpoge-statements.pdf#page=16). We use only that an affine variety admitting a dominant rational map onto a positive-dimensional variety of general type cannot have dense points over a number field.

Then $X$ is weakly special over $\overline K$ in the following sense. No connected finite étale cover of $X_{\overline K}$ admits such a dominant rational map. Indeed a putative cover and map descend to some finite extension of $K$. By Chevalley–Weil all lifts of $X(K)$ to the cover are defined over a single further number field. For this last assertion one can spread the finite étale cover and proper base out away from finitely many primes. Properness extends rational points to sections there, so residue fields of lifts have bounded degree and are unramified outside a fixed finite set. Hermite–Minkowski gives only finitely many such fields. The lifts are dense by finiteness as above, contradicting the stated assumption on an affine open.

The same argument applies to a smooth projective resolution of each $X_m$, since the dense rational lifts in §4 lie in a smooth open. Thus under this additional announced hypothesis the persistent failure over the ground field occurs even within the weakly special class. Neither weak specialness nor failure at every level of a ramified tower rules out acquiring the weak Hilbert property after extending the constant field.
