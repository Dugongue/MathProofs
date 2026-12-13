# Stable maps of arbitrary genus and covering degree on a single smooth hypersurface

*Research note. The proofs below are proposed arguments. Independent review and a fuller priority check remain desirable.*

## 1. The statements

Let $S\subset\mathbf P^m_k$ be any projective scheme over any field. Enlarge the ambient space by a linear inclusion in $\mathbf P^N$, taking $N\ge 5$ and $N-m>\dim S$. A curve family below is a flat proper finitely presented family of geometrically connected, reduced curves. Degrees of integral images refer to the ambient hyperplane bundle.

**Theorem.** For all sufficiently large $d$ there is a smooth degree-$d$ hypersurface $H\subset\mathbf P^N$ containing $S$ with the following property. Suppose a curve family maps to $H$, and at a geometric point of its base the map is nonconstant and every nonconstant irreducible component has reduced image of degree at most $D$. Then the map factors through $S$ over an open neighbourhood of that base point. One can take

$$
D=\lfloor c d\rfloor\quad(k\text{ infinite}),\qquad
D=\lfloor c d/\log(d+2)\rfloor\quad(k\text{ finite})
$$

for a positive constant depending only on the original data and the chosen ambient space. Neither the genera, the number of components, nor the degrees of the covers enter this hypothesis.

Consequently, for every $1\le b\le D$ and **all** $g,n\ge0$, inclusion induces an isomorphism of ordinary stable-map stacks
$$
\overline{\mathcal M}_{g,n}(S,b)\simeq\overline{\mathcal M}_{g,n}(H,b).
$$
This asserts equality of the classical mapping problems over arbitrary bases. It makes no assertion about virtual fundamental classes.

**Corollary.** Given any projective scheme $W$ and any geometrically integral projective curve $B$ of degree $\delta$, one smooth hypersurface $H$ has, simultaneously for *every* $g,n\ge0$ and *every* $a\ge1$, an open and closed substack
$$
 W\times\overline{\mathcal M}_{g,n}(B,a)
 \ \subset\ \overline{\mathcal M}_{g,n}(H,a\delta).
$$
Here $a$ denotes degree over $B$, equivalently hyperplane degree divided by $\delta$. In particular $B=\mathbf P^1$ gives the entire tower of multiple covers of a family of pairwise disjoint lines. The factor $W$ can be everywhere nonreduced.

The starting point is the genus-zero bounded-degree theorem in [1, Theorem 7.1]. The key additional step is to descend a relation from a cover of arbitrary degree to the normalization of its image. A finite-field count will use rational parametrizations of possible relations, allowing the witnesses to be geometric even when the coefficients of the equation are rational over the ground field.

## 2. A relation on the image

Fix degree-$\ell$ forms $G_1,\ldots,G_s$ generating the ideal sheaf of $S$ in $\mathbf P^N$, with $\ell\ge1$. Put $k'=d-\ell$, written $h$ for brevity, and choose independently varying degree-$h$ forms $A_1,\ldots,A_s$. The proposed equation is
$$
 F=\sum_{j=1}^s G_j A_j.
$$
Work first over an arbitrary algebraically closed extension $\Omega$ of the ground field.

Consider an integral image curve $Y\subset\mathbf P^N_\Omega$ of degree $e$, with normalization $B$, genus $g_B$ and line bundle $L=\mathcal O_B(1)$. Suppose a finite surjective map $\pi:C\to B$ from a smooth integral projective curve carries sections $u_j\in H^0(C,\pi^*L^\ell)$, not all zero, with
$$
 \sum_j u_j\,\pi^*(A_j|_B)=0. \tag{1}
$$
We claim that on $B$ itself there are rational functions $v_j$, one of them $v_i=1$, with common pole divisor of degree at most
$$
 m_e=\ell e+2g_B
$$
and $\sum_j v_j A_j|_B=0$ as a rational section.

Indeed, let $E\subset\pi_*\pi^*L^\ell$ be the image of $\mathcal O_B^s$ given by the $u_j$. This torsion-free sheaf is a vector bundle of rank $b>0$. For any line bundle $M$ of degree $\ell e+1$, we have $H^0(B,E\otimes M^{-1})=0$ by the inclusion and the projection formula, since $\pi^*(L^\ell\otimes M^{-1})$ has negative degree. Riemann–Roch gives $\deg E\le b(\ell e+g_B)$. Take a line bundle $T$ of degree $m_e$. Then
$$
 \chi(E^\vee\otimes T)\ge b>0.
$$
A nonzero map $E\to T$ sends the generators to sections $w_j$ of $T$ with at least one $w_i\ne0$. By the projection formula (1) is already a relation in $E\otimes L^h$, so the $w_j$ satisfy it on $B$. Divide by $w_i$. The zeros of $w_i$ bound the common poles as claimed. This argument allows inseparable covers.

## 3. Why this controls arbitrary families

Assume no rational relation of the preceding type occurs on any $Y$ with $1\le e\le D$. Let the family map be $f:X\to V(F)$ over a locally Noetherian base and fix a point as in the theorem. Pass to the local ring $(R,\mathfrak m)$ of the base there. We prove that all $f^*G_j$ vanish on the family modulo $\mathfrak m^a$ for every $a\ge1$.

Otherwise choose the first layer $a\ge0$ where some section survives modulo $\mathfrak m^{a+1}$ while all vanish modulo $\mathfrak m^a$. By flatness their sections on this layer lie in
$$
 (\mathfrak m^a/\mathfrak m^{a+1})\otimes f_0^*\mathcal O(\ell)
$$
on the special fibre. After extension to a geometric residue field choose a linear functional on the first factor leaving some section nonzero. This yields a tuple $u_j$ on the special fibre satisfying $\sum_j u_j f_0^*A_j=0$, because multiplication on this layer uses the reduced base coefficients. This includes $a=0$.

Some $u_j$ is nonzero on a nonconstant component. Otherwise all are zero there and on every adjacent contracted component, since on a contracted integral projective component they are constant in a fixed trivialization. Connectedness propagates vanishing, and reducedness finishes the argument. Normalize a component carrying a nonzero section. Its nonconstant map factors through the normalization of its reduced image by a finite surjection. We obtain (1), a contradiction.

Krull intersection on stalks over the chosen fibre now gives vanishing of every $f^*G_j$ there as a germ on the total space. Properness allows removal of the image of the closed support of the ideal they generate, giving the asserted open neighbourhood. For a general base work locally over an affine and descend the proper flat finitely presented family and map to a finitely generated ground-field algebra by Noetherian approximation [4]. The proof only uses the geometry of the selected fibre, which can be tested after the original geometric extension. Pull the resulting open neighbourhood back. This also proves the stable-map assertion, since closed immersion of targets leaves all automorphisms and stability conditions unchanged.

## 4. A small parameter space for all possible relations

We now bound the number of coefficients needed to describe a bad relation on a curve of degree $e$. All constants in the $O$ notation below may depend on $N,s,\ell$. Choose an ambient coordinate $X_0$ nonzero generically on $Y$ and a coordinate $X_1$ such that $t=X_1/X_0$ is nonconstant, relabelling coordinates as needed. Put $x_j=X_j/X_0$, $K=\Omega(B)$, and
$$
 r=[K : \Omega(t)],\qquad 1\le r\le e.
$$
Write $P$ for the pole divisor of $t$ and $Q$ for the zero divisor of $X_0$ on $B$, so $\deg P=r$, $\deg Q=e$, and the poles of all the $x_j$ are bounded by $Q$.

There exists an $\Omega$-linear combination $z$ of the $x_j$ such that $K=\Omega(t,z)$. Choose it to separate the distinct embeddings of $K$ over $\Omega(t)$ and to have nonzero differential over $\Omega$. Both are exclusions of finitely many proper linear subspaces, since the $x_j$ generate $K$ and the smooth function field has one-dimensional differentials. The latter condition makes $K/\Omega(z)$ separable, while the former leaves only one embedding over $\Omega(t,z)$. This proves the claim also for inseparable $t$. The irreducible polynomial $p(t,Z)$ of the plane relation has $Z$-degree $r$ and $t$-degree $[K : \Omega(z)]\le e$, by the degrees of the two projections.

For large $a$ the $r(a+1)$ independent functions $t^i z^j$, $0\le i\le a$, $0\le j<r$, have poles bounded by $aP+(r-1)Q$. Riemann–Roch gives
$$
 g_B\le(r-1)(e-1).
$$
Set $M=(\ell+4)e$. For each $v$ among the $x_j$ and $v_j$ we can write
$$
 v=U(t,z)/V(t,z),\qquad \deg_t(U,V)\le M,\quad \deg_Z(U,V)<r. \tag{2}
$$
In fact the $2r(M+1)$ products of $1,v$ with the preceding monomials for $a=M$ have poles bounded by a divisor of degree at most $Mr+(r-1)e+\ell e+2(r-1)(e-1)$. A divisor of degree $b\ge0$ gives at most $b+1$ sections. This yields a dependence in which the coefficient of $v$ is nonzero in $K$, by independence of the monomials. Thus all the coefficients in $p$ and (2) use at most $C er$ scalar parameters, with $C$ fixed, even allowing the descriptions to overcount.

## 5. Recovering a block of random coefficients

Suppose $e\le h/2$. Select a basis $b_1,\ldots,b_r$ of $K$ over $\Omega(t)$ consisting of monomials of degree at most $r-1$ in $x_2,\ldots,x_N$. Such monomials span, since the spaces spanned by successive degrees start with dimension one and any equality of consecutive spaces makes the space stable under all algebra generators, hence equal to the field. The number of ordered choices is at most $(e+1)^{Nr}$.

Use the index $i$ with $v_i=1$. In $A_i$ distinguish the homogeneous monomials whose dehomogenizations are
$$
 b_j t^a,\qquad 1\le j\le r,\quad 0\le a\le h-r+1.
$$
These are $L_0=r(h-r+2)$ distinct ambient monomials defined over the ground field, regardless of the field of definition of $Y$. Fix all other coefficients of all $A_j$. The relation rewritten in $K$ forces the coefficients of the distinguished monomials. Indeed, it becomes
$$
 \sum_{j=1}^r b_j\,R_j(t)=U_0\in K, \tag{3}
$$
where $R_j$ is the polynomial of distinguished coefficients and $U_0$ is computed from the remaining coefficients and the functions (2).

For clarity, the forced $L_0$ coefficients are given on at most $(h+2)^{O(1)}$ charts by rational functions of the $C er$ parameters of degree $(h+2)^{O(1)}$, with a common denominator on each chart. Here are details ensuring uniformity in $e,r$.

* Represent multiplication by $z$ in the power basis by the companion matrix of $p$. Its entries have the leading coefficient of $p$ in $Z$ as common denominator. Substitute it into (2) and invert each denominator matrix by its adjugate. All inverses exist on genuine descriptions in the field $K$. Each step has degrees polynomial in $h$ jointly in the parameters and $t$, since powers have length at most $r$ and determinants have order $r$. Combine the fixed number of coordinate and relation matrices using one common denominator.
* Evaluate $U_0$ and the $b_j$ with these matrices on the vector of $1$. Products have length at most $h+1$, so a common denominator is the preceding one raised to $h+1$. Summation does not increase degrees after clearing it. Cramer's rule in (3) now gives $R_j=N_j(t)/D_0(t)$ with one nonzero denominator and all degrees polynomial in $h$.
* Split according to the order $\nu$ of $D_0$ at zero. Compare coefficients of $t^{\nu+a}$ in $D_0 R_j=N_j$ successively. Each step divides by the same nonzero coefficient of $t^\nu$ in $D_0$. After at most $h+1$ steps a common denominator is its $(h+1)$st power, and numerator degrees are still polynomial in $h$.

These formulas need only hold at parameters giving a genuine witness. Including other values in their rational images does no harm.

## 6. Choosing the equation

For an infinite ground field, if $Cer<L_0$, all bad tuples for each choice above lie in a proper closed subset after taking closure. Indeed the undistinguished coefficients may vary freely as additional parameters in the rational formulas, and the total number of parameters is strictly less than the number of coefficients. Finitely many choices suffice at each $d$. Taking $D$ a sufficiently small positive multiple of $d$ gives the required inequality and $e\le h/2$ for all large $d$.

Over $\mathbf F_q$, we use the following elementary count. A rational map of $m$ parameters to affine $L$-space with common denominator and degrees at most $B_0$ has at most
$$
 \binom{m+B_0(q-1)L}{m}
$$
distinct $\mathbf F_q$-points in its image on arbitrary extension-field parameters. For each such output $y$, the polynomial $\prod_i(1-(X_i-y_i)^{q-1})$ separates it from all other rational outputs. Pull back and clear the common denominator to power $(q-1)L$. The resulting polynomials are linearly independent by evaluation at a preimage of each rational output. The dimension of polynomials of degree at most $B_0(q-1)L$ gives the bound.

For a fixed choice of chart and undistinguished coefficients in (3), this bounds the number of bad rational blocks by $(h+2)^{O_q(er)}$. The probability under independent uniform coefficient choices is at most
$$
 (h+2)^{O_q(er)}q^{-r(h-r+2)}.
$$
The choices of indices, basis and denominator order are absorbed in the same polynomial power. Summing over $1\le r\le e\le D$ gives $q^{-\Omega(h)}$ if $D=\lfloor c d/\log(d+2)\rfloor$ and $c>0$ is sufficiently small. Indeed one can arrange that the polynomial power costs at most $q^{rh/4}$ while $h-r+2\ge h/2$. This argument bounds the probability of a witness anywhere over an algebraically closed extension.

It remains to ensure smoothness. For $d$ large the linear map from tuples to $H^0(\mathcal I_S(d))$ is surjective by Serre vanishing applied to the kernel of the chosen generators. Over an infinite field, outside $S$ the multiples of a nonvanishing generator span first jets. Along $S$ the $N-m$ new coordinates times powers of a nonvanishing linear form allow independent normal derivatives. The singularity incidence has smaller dimension than the parameter space in both cases. The open smooth locus intersects the open obtained above in a rational point. Over a finite field, the stratum of $S$ of local embedding dimension $j$ has dimension at most $\dim S$, with $j\le m$, hence the sum is less than $N$. Gunther's Theorem 1.1 [2], also obtained by Wutz [3], gives a positive limiting smoothness probability. Uniform tuples induce uniform forms by surjectivity, so the exponentially small exceptional probability does not exhaust this positive density. This proves the theorem.

## 7. The simultaneous open and closed substacks

Embed $S=W\times B$ by a Segre embedding and choose $d$ so that $D\ge\delta$. Maps to $S$ form a closed substack of maps to $H$. The factorization condition is closed in families, as can also be seen by twisting the equations on the universal curve by a high relatively ample power, multiplying by its generators and imposing vanishing of their pushforwards in locally free sheaves commuting with base change. Inside this substack, degree zero on the $W$ factor is open and closed by local constancy of degree. At every such positive-degree map each nonconstant component has image a copy of $B$. Section 3 gives an open neighbourhood in the ambient mapping stack factoring through $S$, and the degree on $W$ stays zero after shrinking. This proves openness in the ambient stack.

On this locus the projection to $W$ descends to the base. Fibrewise it is constant by degree, and locally the image lies in one affine chart by properness. Functions descend since the universal nodal curve has direct image of its structure sheaf equal to the base structure sheaf universally, by connectedness, reducedness and cohomology and base change. This identifies the substack with the stated product, including its nilpotent structure. Stability is exactly stability for the map to $B$.

## References and scope

1. [Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface](https://hexagonmath.org/2612.00619v1), §§2 and 7. The comparison there is genus zero with a prescribed total degree bound over the rationals.
2. J. Gunther, [Random hypersurfaces and embedding curves in surfaces over finite fields](https://arxiv.org/abs/1510.04733), Theorem 1.1.
3. F. Wutz, [Bertini theorems for hypersurface sections containing a subscheme over finite fields](https://arxiv.org/abs/1611.09092).
4. The Stacks Project, [Limits of schemes](https://stacks.math.columbia.edu/download/limits.pdf), Lemmas 8.7, 10.1 and 13.1 in the linked chapter, on descending finitely presented schemes, maps, flatness and properness.
5. N. Chen and D. Yang, [Subvarieties of low degree on general hypersurfaces](https://arxiv.org/abs/2510.11865), for related results about low-degree subvarieties of general hypersurfaces. The relative construction here permits an arbitrary prescribed base scheme and concerns classical mapping stacks in families.

The constants and the logarithmic loss over finite fields have not been optimized. No priority or optimality claim is made.
