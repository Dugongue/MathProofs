# Arithmetic rank of a geometrically diagonal tensor

Research proof for independent review. The orbit identities and detection thresholds below are algebraic. Uniform counting statements explicitly take the indicated theorems of Nguyen-Dang as inputs.

## The detection theorem

Let $K$ have characteristic zero. Consider a $k$-linear form $T$ on $k$ spaces of dimension $d$, with $k\ge3$ and $d\ge2$. Assume every one-factor flattening has rank $d$ (concision), and the ordinary tensor rank over an algebraic closure is $d$. Write $R_m$ for ordinary rank **over $K$** of the $m$-th Kronecker power, grouping corresponding factors. No symmetry is imposed on rank decompositions.

There is an intrinsic Galois set $\Omega$ of $d$ points, with image $G$ in its permutation group. Put $c_m(G)=|G\backslash\Omega^m|$. Then

$$
R_m=(k-1)d^m-(k-2)c_m(G),\qquad
c_m(G)=\frac1{|G|}\sum_{g\in G}|\operatorname{Fix}(g)|^m. \tag{1}
$$

In particular, all geometric ranks are $d^m$ and the asymptotic rank over $K$ is $d$. Yet **one ordinary rank**, at $m=d-1$, detects every strict decrease of the group under field extension. It detects every strict specialization of the group on a suitable open set in a family. More precisely, if $H\le G$ then

$$
R_m(G)-R_m(H)\ \ge\
(k-2)\frac{d!}{|G|}([G:H]-1)
\quad(m\ge d-1). \tag{2}
$$

Here $R_m(J)$ denotes the right side of (1) with $J$ in place of $G$. A base of size $b$ for $G$ (a tuple with trivial stabilizer) suffices in place of $d-1$ for strict detection. The universal threshold $d-1$ cannot be lowered, **even if all earlier ranks are supplied together**.

### Recovering the algebra

Over an algebraic closure the $d$ summands use bases in each slot, by concision. Contract in all but the first two slots. The image is the diagonal matrix space in the corresponding bases. Its only rank-one lines are its $d$ coordinate lines. Hence these lines are intrinsic and the decomposition into summand tensors is unique up to ordering, by expanding in those lines. Take them as $\Omega$. The associated degree-$d$ étale algebra $A$ consists of Galois-equivariant functions on $\Omega$ with values in the separable closure.

For an explicit descent choose rational vectors in slots $3,\ldots,k$ on which no summand factor vanishes. Here and below rational means over the ground field. This is possible by infinitude. Contract to an invertible matrix $M$. Right multiplication of the whole slice space by $M^{-1}$ gives a unital subalgebra conjugate over the closure to all diagonal matrices, thus a copy of $A$. Each remaining slot maps isomorphically to $A$ by varying that slot alone in this normalized contraction. In diagonal coordinates the maps divide by the chosen nonzero evaluations. Therefore the simultaneous normalized contraction is the product of these maps. These identities descend since they hold over the closure.

The module on which the matrices act is free of rank one over $A$. Indeed a cyclic vector exists over the closure by diagonality and hence over $K$ by nonvanishing of the determinant of a cyclic basis. Identify the module with $A$, absorb $M$ in the opposite input, and identify its dual via the perfect trace pairing. This proves equivalence by separate changes of variables to

$$
(x_1,\ldots,x_k)\longmapsto\operatorname{Tr}_{A/K}(x_1\cdots x_k).
$$

### Rank and orbits

The algebra rank ingredient is classical in this generality of products of simple field extensions. See Bläser, Mayer and Shringi, [On the Multilinear Complexity of Associative Algebras](https://doi.org/10.4230/LIPIcs.STACS.2023.12), Theorem 19 and §5.3. Here is the short argument needed here, also covering products of primary polynomial quotients.

Let $B$ be a product of $s$ algebras $K[X]/(p_i^{e_i})$, with each $p_i$ irreducible, of total dimension $D$. Let $\lambda$ be a linear functional giving a perfect product pairing. The rank of $\lambda(x_1\cdots x_k)$ is $(k-1)D-(k-2)s$. For the upper bound, in each component of dimension $u$ the product of the first $k-1$ representatives has degree at most $(k-1)(u-1)$. Interpolation at one more than this many distinct points, followed by reduction and pairing with the last factor, gives the bound on summing.

For the lower bound start at $k=2$. For $k>2$ the first-slot functionals of any decomposition span the dual by perfection and the unit. Choose one functional per component factoring through its residue field and taking value one on the unit. Complete these $s$ functionals to a basis with $D-s$ functionals from the decomposition. There is an element taking value one on the former and zero on the latter. It is a unit in every component. Contraction kills at least $D-s$ terms and leaves a form equivalent to the shorter product form by multiplication by a unit. Induction proves the claim.

Trace and multiplication tensor together, and the étale algebra $A^{\otimes m}$ has geometric points $\Omega^m$, with one field factor for each orbit. This proves (1) by orbit counting. The same proof works for **mixed products** of forms of the same order, using the joint Galois image on the Cartesian product and replacing $d^m$ by its size. The geometric and asymptotic claims follow immediately.

### What the ranks can distinguish

Restricting to a subgroup only subdivides orbits. The ordered lists of $d-1$ distinct points give $d!$ free points, still present at greater lengths by appending copies of the first entry. Each free orbit splits into $[G:H]$ orbits. This gives (2) and also proves the assertion about a base. For sharpness, take $d$ independent indeterminates and their permutation action, with ground field the symmetric fixed field. Extend to the alternating fixed field. The étale algebra defined by the polynomial with those roots realizes the change $S_d$ to $A_d$. On shorter tuples a permutation can always have its parity corrected by swapping two unused letters. Thus all earlier ranks agree.

One can in fact recover $|G|$ from the first $d-1$ ranks. Adjoin $c_0=1$ and write the falling factorial $(X)_{d-1}$ as $\sum_j a_j X^j$. Averaging gives $\sum_j a_j c_j=d!/|G|$ since only the identity fixes $d-1$ points. The moments of orders $0,\ldots,d-1$ determine the fixed-point count distribution by interpolation on $\{0,\ldots,d-2,d\}$. No claim of reconstruction up to group isomorphism is needed.


## Uniform specialization without a supplied splitting equation

Let $K$ now be a number field of degree at most $b$. Suppose the entries of the form are polynomials of total degree at most $D$ in $n$ parameters $\mathbf t$, satisfying our two hypotheses over $K(\mathbf t)$. The group $G$ is the generic arithmetic group. For the following uniform bounds we use Theorem B of Khai-Hoan Nguyen-Dang, [Uniform Hilbert irreducibility and Szegedy's problem](https://hexagonmath.org/pdf/2612.10995v1). We treat the preprint's uniform estimates as external hypotheses, including their underlying uniformity inputs.

* In every product of $n$ arithmetic progressions of length $N$ in $K$ with nonzero steps, outside $O_{b,D,n,d,k}(N^{n-1/2})$ points, **every** power has its generic ordinary rank. The exceptional set and the constant are independent of the power.
* On a principal open set of uniformly bounded defining degree, a different rank at some positive power is equivalent to a smaller rank at power $d-1$. For a specified power $m$, let $q$ be the smallest index of a subgroup $H\le G$ with $c_m(H)>c_m(G)$. Rank changes there occur at most $O_{b,D,n,d,k}(N^{n-1+1/q})$ times. If no such subgroup exists there are none. In one parameter, unless some such subgroup has rational fixed field with the progression coordinate a rational-coefficient polynomial in a generator as in Theorem B, this improves to $O_{b,D,d,k,\epsilon}(N^\epsilon)$.

Here are the details ensuring uniformity even for intransitive generic actions. Make the choices for $M$ over the constant field $K$, possible by Zariski density. In the third slot take a constant vector giving a slice $L$ for which $LM^{-1}$ has distinct eigenvalues generically, possible since the generic normalized third-slot image is the full diagonal algebra after scalar extension. Exclude the zeros of $\det M$, the discriminant of $F(Y)=\det(YM-L)$ and one nonzero maximal minor for the map varying each single slot $j\ge3$ with the others chosen as above. All degrees are bounded in the displayed data.

On this open set every normalized single-slot slice still commutes with $LM^{-1}$ by polynomial identities after clearing denominators. Its centralizer is precisely the étale algebra generated by $LM^{-1}$, by simple spectrum. Each single-slot map is onto this algebra by the minors. The product formula for the simultaneous slice persists for the same reason. Hence the descent proof applies at **every** remaining point with algebra given by $F$, and its geometric set is the root set of $F$.

For clarity, a bounded-degree irreducible equation representing the splitting field can be used even if $F$ factors. Multiply the roots by the leading coefficient $a$ of $F$, obtaining roots of the monic equation $a^{d-1}F(Y/a)$. Choose a $K$-linear combination of an ordering of these scaled roots taking distinct values on all $d!$ orderings generically. The product of $Y$ minus those values over all orderings is monic with polynomial coefficients of bounded total degree by symmetric polynomials (the coefficient of order $j$ is homogeneous of weight $j$ in the elementary functions). The minimal polynomial $P$ of the chosen value is a monic factor over the polynomial ring by integrality, with bounded total degree. It generates the splitting field because its stabilizer is trivial. Exclude the discriminant of the full ordering polynomial as well.

At each remaining parameter the specialized action embeds into the generic group in the given labeling. Indeed, on the finite étale scheme of orderings select the component containing the chosen generic ordering. It is surjective since the base is connected, and its translates by permutations are equal or disjoint, with stabilizer $G$. In a geometric fiber of that component the values of the chosen linear combination are exactly the roots of $P$, by the generic identity and distinctness. Thus the subgroup on the original roots acts on the roots of $P$ by the corresponding regular action restricted to that subgroup. Theorem B for $P$ now applies with the stated indices. Sum over at most a bounded number of subgroups and use (1)–(2). The omitted hypersurfaces cost $O(N^{n-1})$ by the elementary polynomial grid bound.

The square-root loss is attained already for affine families of symmetric trilinear forms over $\mathbb Q$. Use the coefficient of $X$ in a product modulo $X^2-t_1$, and adjoin $d-2$ scalar summands on separate coordinates. At positive square values of $t_1$ the quadratic algebra splits and the first rank drops. In $[N]^n$ this gives $\lfloor\sqrt N\rfloor N^{n-1}$ points.

## Sharp first-rank exceptions on lines

For an integral degree-$d$ polynomial $P$ with leading coefficient $a$, put $f_t=(P+t)/a$. In the power basis define the symmetric trilinear form

$$
T_t(u,v,w)=[X^{d-1}]\, (uvw\bmod f_t).
$$

Its pairing after inserting the unit is anti-triangular with ones on the anti-diagonal. The entries are affine in $t$. In fact the coefficient for $X^j$ is the coefficient of $X^{-1}$ in $X^j/f_t$ at infinity. Since $j\le3(d-1)$, a term involving $t^2$ starts at exponent at most $j-3d<-1$. The generic polynomial is irreducible by linearity in $t$ and primitivity. At every rational specialization the rank is $2d-s$, where $s$ counts distinct irreducible factors, by the primary-algebra argument. Thus the first rank falls below $2d-1$ precisely for reducible shifts except those consisting of a single repeated primary factor. At most $d-1$ shifts have any repeated root by the derivative.

Consequently, taking Theorem A of the same preprint as input, the maximum number of first-rank drops in $[N]$ among these lines is

$$
\gamma_\ell N^{1/\ell}+
\begin{cases}
O_d(N^{1/s_*}) & s_*<\infty,\\
O_{d,\epsilon}(N^\epsilon)& s_*=\infty,
\end{cases}
$$

where $\ell$ is the least prime divisor of $d$, $s_*$ the next larger divisor that is prime or four (infinity if absent), and $\gamma_\ell$ is the constant of its §4.3 formula (4.3). The error is bounded in degrees two and three. Indeed the two extremal counts differ by at most $d-1$.

For $h$ such lines the worst first positive integer attaining all generic first ranks has order $h^{\ell/(\ell-1)}$ with constants depending on $d$. The upper bound follows by summing the count. For the lower bound fix $L$ and use $P_j=X^d-L^\ell-j$ for $1\le j\le \ell(L+1)^{\ell-1}$. For $1\le t\le L^\ell$ choose the next strictly larger positive $\ell$-th power above $L^\ell-t$. Its gap $j$ lies in the stated range, and $P_j+t$ is a difference of $\ell$-th powers with no repeated root. Thus one of the ranks drops throughout the interval. Choosing $L$ of order $h^{1/(\ell-1)}$ with sufficiently small constant and padding by extra lines proves the claim.
