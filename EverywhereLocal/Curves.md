# A smooth hypersurface preserving curves of every genus over any field

A prescribed projective scheme can be put inside a smooth hypersurface so that every curve of sufficiently small degree on the hypersurface lies in the scheme. The bound grows with the degree of the equation. This remains true over a finite field, over its algebraic closure and for families over nonreduced bases. There is no bound on the genus, the number of components, the number of markings or the degrees of covers.

In particular **every projective scheme over every field is the full scheme of lines of a smooth hypersurface over that field**. This includes arbitrary nilpotent structure over the field of two elements. Over a fixed finite field we determine the first asymptotic term of the probability of an additional curve and realize arbitrary plane schemes while keeping all ambient point and jet data through any prescribed finite bounds.

The starting points are the line realization and genus-zero preservation results in [*Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface*](https://hexagonmath.org/pdf/2612.00619v1), Theorems 2.1 and 7.1. We give the argument here. The new ingredients are a bound on relations that removes covers of arbitrary genus and a counting lemma that excludes witnesses defined over arbitrary extension fields.

## 1. A growing range of degrees

Let $S\subset\mathbf P^m_K$ be any closed subscheme over a field $K$. Fix a linear inclusion $\mathbf P^m\subset\mathbf P^N$ with $N\ge\max(3,2m+1)$. For a map from a connected reduced projective curve over an algebraically closed field, call the degrees of the reduced images of its nonconstant irreducible components its **image degrees**. Repeated covers do not affect these numbers.

**Theorem 1.** There is a constant $c>0$ such that for every sufficiently large $d$ there is a smooth geometrically integral hypersurface $H\subset\mathbf P^N_K$ of degree $d$ containing $S$ with the following property. Set

$$
D_d=
\begin{cases}
\lfloor cd\rfloor & K\text{ infinite},\\
\lfloor cd/\log d\rfloor & K\text{ finite}.
\end{cases}
$$

Every map to $H$ from a flat projective family of finitely presented curves, with connected reduced geometric fibers, factors through $S$ if on every geometric fiber the map is nonconstant and all its image degrees are at most $D_d$. This holds over arbitrary test schemes. In fact the bound and nonconstancy on one geometric fiber suffice for factorization on a neighborhood of its base point.

In particular the inclusion induces isomorphisms of ordinary stable-map stacks, simultaneously for **all** genera and numbers of marks, in every positive total degree at most $D_d$. Stability and automorphisms are unchanged by a closed target immersion. No equality of virtual classes is asserted.

For $K=\mathbf F_q$ choose a degree-$d$ form uniformly among forms vanishing on $S$. The probability of failure of the factorization property is at most $q^{-\eta d}$ for some $\eta>0$. Smoothness has positive limiting probability, so the same exponential conclusion, with a possible decrease of $\eta$, holds conditionally on smoothness. For $S=\varnothing$ it follows that with probability at least $1-q^{-\eta d}$ a random form contains **no geometric integral curve of degree at most $D_d$**.

## 2. An extension-field counting lemma

We first isolate the issue that the coefficients of the hypersurface must be rational over the given field while a bad curve can be defined anywhere.

Let $A(z)$ be a matrix of polynomials over $K$ of degree at most $b\ge1$ in $P$ scalar parameters. It has $M$ columns, and we consider the equations

$$
A(z)v=0,\qquad \operatorname{rank} A(z)\ge R\ge1.
$$

The parameter $z$ can lie in any extension field. If $P<R$, the bad vectors $v$ lie in a proper closed subset after taking Zariski closure over the algebraic closure. Indeed the incidence has dimension at most $P+M-R$.

**Lemma 2.** For uniform $v\in\mathbf F_q^M$ the probability of a bad vector is at most

$$
q^{-R}
\binom{P+Rb}{P}
\binom{P+R(q-1)Rb}{P}.
\tag{1}
$$

**Proof.** Choose a basis from the polynomials given by the $R$-rowed square minors. Their degree is at most $Rb$, so the first binomial bounds the number needed. At every allowed parameter at least one chosen minor is nonzero. Fix one and condition on all entries of $v$ outside its columns. The remaining $R$ entries are forced by the corresponding rows to be rational functions of $z$, with a common denominator and all degrees at most $Rb$, by Cramer's rule.

For clarity, the number of $\mathbf F_q$-points in the image of these rational functions, even on extension-field parameters, is bounded by the second binomial. For each attained rational vector $a$, the polynomial

$$
\prod_{j=1}^R \left(1-(X_j-a_j)^{q-1}\right)
$$

is its indicator on $\mathbf F_q^R$. Substitute the rational functions and clear the common denominator to power $R(q-1)$. The resulting polynomials are linearly independent, since evaluation at a preimage of each $a$ kills all the others and gives a nonzero value on its own polynomial. Their degree is at most $R(q-1)Rb$. This proves the count. Each conditioned vector is uniform among $q^R$ choices. Sum over the chosen minors. $\square$

The estimate depends on the parameters and the rank, with no dependence on how many minors the matrix originally had.

## 3. Removing the cover

Choose homogeneous generators $Q_1,\ldots,Q_r$ of the ideal sheaf of $S$ in $\mathbf P^N$, all of the same fixed positive degree $a$. For the empty scheme one may take the coordinates. For $d=n+a$ consider equations

$$
F=\sum_{i=1}^r Q_i H_i,\qquad \deg H_i=n.
\tag{2}
$$

For large $n$ the linear map from tuples $(H_i)$ onto forms of degree $d$ vanishing on $S$ is surjective, by Serre vanishing applied to the kernel of the generating map. Uniform tuples therefore give uniform forms over a finite field.

We seek the following property of the tuple. On every smooth connected projective curve $C$ over every algebraically closed extension, for every nonconstant $f:C\to\mathbf P^N$ of image degree $e\le D_d$, with $L=f^*\mathcal O(1)$, require

$$
\sum_{i=1}^r s_i H_i(f)=0,\qquad s_i\in H^0(C,L^a)
\quad\Longrightarrow\quad s_i=0\ \text{for all }i.
\tag{3}
$$

The rank of a space of sections on $C$ can grow without bound at fixed image degree. The next step removes that dependence.

Let $Y$ be the normalization of the reduced image, $\pi:C\to Y$ the finite map, and $B$ the hyperplane bundle on $Y$, of degree $e$. Its genus $g$ satisfies $2g\le(e-1)(e-2)$ by birational plane projection, also established in Section 4 below. If there is a nonzero relation in (3), the image bundle

$$
E=\operatorname{im}\big(\mathcal O_Y^r\longrightarrow\pi_*\pi^*B^a\big)
$$

defined by the sections $s_i$ is torsion free, hence locally free of some rank $\rho>0$. At a point $y\in Y$ the bundle $E(-(ae+1)y)$ has no global sections, since it injects into the pushforward of a line bundle of strictly negative degree on $C$. Riemann–Roch gives

$$
\deg E\le \rho(ae+g).
$$

Take $t=a+e+1$. A second application of Riemann–Roch gives

$$
\chi(E^\vee\otimes B^t)
\ge\rho\big((t-a)e+1-2g\big)>0.
$$

Thus there is a nonzero map $E\to B^t$. Applying it to the generators and their relation after the appropriate twist gives

$$
\sum_i u_i H_i|_Y=0,\qquad
u_i\in H^0(Y,B^t),\qquad (u_i)\ne0.
\tag{4}
$$

Here $H_i|_Y$ denotes pullback from the ambient projective space. At least one image generator is nonzero since they generate $E$. This argument includes purely inseparable covers.

## 4. Equations in quadratically many parameters

**Lemma 3.** Fix $1\le e\le n$. We show that every witness to (4) gives a matrix test as in Lemma 2 with

$$
P\le C_0 e^2,\qquad b\le C_0(n+1)e,\qquad
R=\left\lceil ne/2\right\rceil ,
\tag{5}
$$

where constants depend only on the fixed ambient space and generators. The vector $v$ consists of all coefficients of the $H_i$. Only $N+1$ choices of coordinate chart are needed at each $e$.

Work over an algebraically closed extension $k$. Choose an ambient coordinate $X_0$ nonzero at the generic point, relabeling if necessary. Write $\Delta$ for its zero divisor on $Y$ and $x_j=X_j/X_0$. The $x_j$ have poles bounded by $\Delta$, of degree $e$, and generate $k(Y)$ over $k$. Choose a linear combination $T$ with exact pole divisor $\Delta$ and nonzero differential. The pole condition excludes finitely many hyperplanes by basepoint freeness, and some $dx_j$ is nonzero since these functions generate the field of a smooth curve. Thus $k(Y)/k(T)$ is separable of degree $e$. A second linear combination $Z$ separates its embeddings, by avoiding the finitely many equalities of conjugates, and hence is primitive.

For the embeddings $\sigma$ over $k(T)$ define

$$
P_0(T,W)=\prod_\sigma(W-\sigma Z),\qquad
D(T,W)=\partial_W P_0(T,W).
$$

The polynomial $P_0$ is monic in $W$ of degree $e$ and of total degree $e$ in $T,W$. For a function $u$ with poles bounded by $j\Delta$, put

$$
G_u(T,W)=\sum_\sigma \sigma(u)\prod_{\tau\ne\sigma}(W-\tau Z).
$$

This is a polynomial of total degree at most $e-1+j$, and

$$
u=G_u(T,Z)/D(T,Z).
\tag{6}
$$

Indeed the coefficients are invariant in the normal closure, with no poles at finite places of $k(T)$. At each place over infinity the pole of a conjugate of $Z$ is bounded by that of $T$, and that of a conjugate of $u$ by $j$ times that of $T$, since $\Delta$ is the pole divisor of $T$. This bounds the degrees in $T$ of each coefficient by the stated total degree minus its degree in $W$. Evaluation gives (6), with nonzero denominator by separability. The plane curve defined by the homogenized $P_0$ is integral, birational to $Y$ and has degree $e$, proving the genus bound by the arithmetic genus formula.

Use as free parameters the lower coefficients of the monic $P_0$, the polynomials $G_{x_j}$ for $1\le j\le N$, and $G_{u_i/X_0^t}$ for $1\le i\le r$. Sections here are divided by the indicated section of the same bundle. Since $t=a+e+1$, there are at most $C_0e^2$ coefficients. We need no equations to certify that a parameter choice comes from a curve.

Form the polynomial

$$
\sum_i G_{u_i/X_0^t}\ H_i(D,G_{x_1},\ldots,G_{x_N})
$$

in $T,W$, and take its remainder in $W$ modulo the monic $P_0$. The vanishing of every coefficient of the remainder is a matrix equation in $v$. On the actual parameters this is equivalent to (4), since evaluation at $Z$ has kernel $(P_0)$ over $k(T)$ and we cleared $D^{n+1}$. Before division the degree in the parameters is at most $n+1$, and the $W$ degree is $O((n+1)e)$ with a constant depending only on $a$. Each downward division step increases the parameter degree by at most one. This proves the bound on $b$ in (5).

For the rank, vary only an $H_i$ for which $u_i\ne0$. Multiplication by this section is injective on sections on the integral curve. After division by $X_0^n$, the restrictions of degree-$n$ forms include the independent functions

$$
T^j Z^l,\qquad 0\le l<e,\quad 0\le j\le n-l,
$$

since the minimal polynomial of $Z$ has degree $e$. There are $e(n+1)-e(e-1)/2\ge R$ of them. This proves (5).

## 5. Excluding all the relations and imposing smoothness

For infinite $K$, take $e\le c_1 n$ for a sufficiently small positive constant $c_1$. Then $P<R$. The dimension estimate preceding Lemma 2 excludes all these incidences on a nonempty open set of tuples. There are only finitely many tests at each $n$.

For finite $K=\mathbf F_q$, (1) and (5) bound the probability for each chart and $e$ by

$$
q^{-ne/2+C_1 e^2\log(2n)}.
$$

Indeed the top entries of the two binomials are at most a fixed polynomial in $n$ times $q$ for $e\le n$, and each binomial is bounded by the top entry raised to $P$. Choose $c_1>0$ so small that $e\le c_1 n/\log(2n)$ makes the exponent at most $-ne/4$. Summing over $e$ and the charts gives an exponentially small probability. In both cases $n=d-a$ gives the claimed ranges after reducing $c$.

For smoothness over an infinite field, off $S$ the forms in (2) span first jets at a point by varying one $H_i$ with $Q_i$ nonzero. The singularity condition has codimension $N+1$. Along $S$ the available differentials have rank at least $N-m$, since the ideal contains the linear equations of $\mathbf P^m$. This exceeds $\dim S$, so again the bad incidence is avoided on a nonempty open set. A common good tuple exists over the infinite field.

Over a finite field apply F. Wutz, [*Bertini theorems for smooth hypersurface sections containing a subscheme over finite fields*](https://arxiv.org/abs/1611.09092), Theorem 1.2, with ambient smooth variety $\mathbf P^N$ and prescribed subscheme $S$. Each stratum of embedding dimension $j$ has $j\le m$ and dimension at most $m$, so $j+\dim S_j<N$ for nonempty strata. This gives positive limiting probability of smoothness among forms vanishing on $S$. The empty case also follows from B. Poonen, [*Bertini theorems over finite fields*](https://arxiv.org/abs/math/0204002), Theorem 1.1. Surjectivity in (2) lets us intersect this event with avoidance of all relations. A smooth hypersurface of positive dimension here is geometrically integral, since distinct hypersurface components would meet over an algebraic closure and a repeated component is singular.

## 6. Infinitesimal factorization

Suppose (3) holds. The same implication holds on a connected reduced projective curve with the indicated image degrees and at least one nonconstant component. Pull back to the normalizations of the nonconstant components first. On each contracted component the sections are constant in a fixed fiber of the target line bundle, so vanishing propagates by connectedness. Reducedness finishes the argument. Applied to $s_i=Q_i(f)$, this proves the geometric assertion.

Next take a flat projective family over an Artinian local ring $A$ with maximal ideal $\mathfrak m$ and residue field $k$. The geometric assertion descends to its special fiber $C_0$. Suppose we have shown that $Q_i(f)$ vanish modulo $\mathfrak m^j$ for $j\ge1$. By flatness, their next terms are sections on $C_0$ of

$$
L_0^a\otimes_k(\mathfrak m^j/\mathfrak m^{j+1}),
\qquad L_0=f_0^*\mathcal O(1).
$$

Since $F(f)=0$, every linear functional on this coefficient space yields a relation (3) on the special fiber. It vanishes after extension to an algebraic closure by the preceding paragraph, hence already over $k$. This proves the next step and gives factorization through $S$ over $A$.

For an arbitrary base, work locally with a projective embedding of the source and use the graph of the map in $\mathbf P^b\times H$. It belongs to a Hilbert scheme of fixed polynomial, with its flat projective universal family. At the image point of the given base point the fiber has the required geometric properties, since they can be checked after algebraically closed field extension. The universal family is over a Noetherian scheme. Apply the Artinian argument to the quotients of its local base ring by all powers of the maximal ideal. Krull intersection at every stalk of the source over that point shows that every $Q_i$ pulls back to zero there. The support of the pulled-back ideal is closed and its image is closed by properness. Removing this image gives the required neighborhood. Pull back to the original family.

This proves Theorem 1. Only the geometric fiber at the chosen point entered the local argument. In particular nothing about cohomology and base change of the power $L^a$ on contracted components is required.

## 7. The distribution of the first additional curve

The counting argument yields more than avoidance. Let $K=\mathbf F_q$. For a hypersurface containing $S$, let $\delta(H)$ be the least degree of a geometric integral curve on $H$ whose reduced support is not contained in $S$, allowing $+\infty$. Write $\mu_T$ for the limiting probability of smoothness among forms vanishing on a fixed closed subscheme $T$ of the ambient projective space, given by Wutz's Theorem 1.2. We use it only for schemes of dimension less than $N$. In particular $\mu_S>0$.

For a fixed integer $j\ge1$, let $\mathcal C_j$ consist of the geometrically integral degree-$j$ curves defined over $\mathbf F_q$ in the ambient space and not contained in $S$. Write $p_a(C)$ for arithmetic genus and $\ell_C$ for the length over $\mathbf F_q$ of the finite intersection $S\cap C$.

**Theorem 4.** For uniform degree-$d$ forms through $S$ conditioned on smoothness, with the constant in $D_d$ reduced if necessary,

$$
\begin{aligned}
\lim_{d\to\infty}q^{jd}\Pr(\delta(H)=j)
&=\lim_{d\to\infty}q^{jd}\Pr(j\le\delta(H)\le D_d)\\
&=\sum_{C\in\mathcal C_j}
q^{p_a(C)-1+\ell_C}\frac{\mu_{S\cup C}}{\mu_S}.
\end{aligned}
\tag{7}
$$

Here $S\cup C$ is the scheme-theoretic union. This finite sum is strictly positive for every $j$ if $S$ is empty or $N\ge m+3$. In that case, conditional on $j\le\delta(H)\le D_d$, with probability tending to one the first additional geometric curve is unique, defined over the ground field and of degree exactly $j$.

**Proof.** We give the incidence estimates to address descent of the rare curves. For fixed $e$, the bound of Section 5 for the existence of a geometric degree-$e$ curve outside $S$ improves to

$$
q^{-ed+O_e(\log d)}.
$$

Indeed take its normalization and use the relation $s_i=Q_i(f)$, which is nonzero as a tuple. In (5) we can use the full rank lower bound $e(n+1)-e(e-1)/2$. At fixed $e$ the two binomial factors in (1) are polynomial in $d$.

For two distinct geometric curves of fixed degrees $e,f$ outside $S$ we have the bound

$$
q^{-(e+f)d+O_{e,f}(\log d)}.
\tag{8}
$$

Use the two matrices of Section 4 stacked on the same columns, with independent parameter lists. At the actual witnesses the clearing of denominators is injective on the restrictions, and the sections for each relation are the corresponding $Q_i$, viewed in the appropriate bundle. More explicitly, on a degree-$e$ normalization the $Q_i$ can be multiplied by $X_0^{t-a}$ to put them in $B^t$. Choose a form of degree at most $f$ vanishing on the second curve but not on the first. Vary an $H_i$ with $Q_i$ nonvanishing generically on the first curve through multiples of this separating form. The second restriction is zero, and the first has rank at least $en-O_{e,f}(1)$ by the same plane monomials as in Section 4. Reverse the roles and add the ranks. Lemma 2 gives (8).

For the separating form, project the second curve to a plane from a general codimension-three linear center. For a fixed point outside that curve the projection can be chosen to keep its image outside the projected curve. Indeed a general codimension-two linear space through the point misses the curve, by dimension, and we may take a hyperplane in this space missing the point as center. The image curve has degree at most $f$ by pulling back a general line. Its equation pulls back to a separating form. This argument for all outside points also proves finiteness of $\mathcal C_j$. Each such curve is set-theoretically cut out over the algebraic closure by its space of degree-$j$ equations, multiplying to that degree if necessary. For a curve defined over $\mathbf F_q$ this space descends by linear base change, and there are only finitely many possible subspaces over the finite field.

Every geometric curve not defined over $\mathbf F_q$ has at least two distinct Frobenius conjugates. This can also be seen from the degree-$j$ equation space, whose row echelon basis descends if the curve is Frobenius fixed. Thus (8) makes their contribution negligible at scale $q^{-jd}$ for degree $j$. It also excludes multiple distinct degree-$j$ curves and coincidences with smaller-degree curves at this scale. These bounds continue to hold up to constant factors on conditioning on smoothness. Fixed degrees strictly greater than $j$ contribute negligibly by the single-curve estimate. For the remaining degrees above a sufficiently large fixed cutoff, sum $q^{-ne/4}$ times the chart count as in Section 5, taking the cutoff larger than $4j+4$.

Finally, for a fixed $C\in\mathcal C_j$ the codimension for also vanishing on $C$ among forms through $S$ is, for large $d$,

$$
jd+1-p_a(C)-\ell_C
$$

by the Hilbert polynomials of the union and intersection. The conditional probability of smoothness after this additional vanishing tends to $\mu_{S\cup C}$. Summing proves (7). To see positivity, in a rational plane disjoint from the original $\mathbf P^m$ when required, take the integral plane curve $Y Z^{j-1}=X^j$. Its affine graph is geometrically integral, and it is smooth away from at most one point. Its smooth stratum has embedding dimension one and its possible singular point embedding dimension at most two. The strict inequalities of Wutz's theorem hold for the disjoint union with $S$. This proves the assertions. $\square$

**Sharp probability for the full family assertion.** Under the hypotheses of Theorem 1 over $\mathbf F_q$, the failure probability for the factorization property is actually $\Theta(q^{-d})$, both with and without conditioning on smoothness. For the lower bound take a single rational line disjoint from $\mathbf P^m$, possible since $N\ge m+2$. Requiring it to lie in the hypersurface costs exactly $d+1$ conditions for large $d$, and Wutz's theorem gives positive limiting probability of smoothness under this extra requirement.

For the upper bound it suffices by Sections 3–6 to exclude (4). For fixed $e\ge2$ the rank bound for the matrix in Section 4 gives $q^{-ed+O_e(\log d)}$ for these relations just as for the curves. The tail above a sufficiently large fixed cutoff is $o(q^{-d})$ by Section 5. Consider $e=1$. On a rational line (4) is a linear system over the ground field in the sections $u_i$ of degree $a+2$. If any extension has a nonzero solution, there is a rational one. There are a fixed finite number of rational lines and such rational tuples. Each nonzero tuple imposes at least $n+1$ conditions on the $H_i$ by varying one coefficient form on the line, giving $O(q^{-d})$ in total. A line not defined over $\mathbf F_q$ yields another distinct line and tuple by applying the $q$-power automorphism of the algebraically closed witness field. The two stacked tests have rank at least $2n$ by the separating-form argument of (8), which only used that each tuple of sections is nonzero. Thus the remaining probability is at most $q^{-2d+O(\log d)}$. The upper bound again survives conditioning on smoothness.

## 8. All plane schemes, including over finite fields

For $T\subset\mathbf P^N$ write $F_j(T)$ for its Fano scheme of projective $j$-planes. A family of such planes is a rank-$(j+1)$ subbundle in the ambient trivial bundle with locally free quotient, on whose projectivization the equations vanish.

**Corollary 5.** In Theorem 1 we have $F_j(H)=F_j(S)$ as closed subschemes of the corresponding Grassmannian for every $j\ge1$. In particular over a finite field, simultaneously for all these $j$, the conditional probability of equality given smoothness is at least $1-q^{-\eta d}$ for large $d$, after decreasing $\eta$ if necessary.

Indeed every family of lines on $H$ factors through $S$ by Theorem 1. For a family of larger planes apply this to the universal family of lines in those planes. The incidence of a point and a line projects faithfully flatly onto the plane bundle, since the lines through a point form a projective bundle. Vanishing of the target equations descends.

**Corollary 6.** Given any projective scheme $X$ over any field and any $j\ge1$, there is a fixed projective space containing, for every sufficiently large $d$, a smooth hypersurface $H_d$ of degree $d$ with

$$
F_j(H_d)\simeq X,\qquad F_{j+1}(H_d)=\varnothing.
$$

The universal $j$-plane is $X\times\mathbf P^j$. More generally $F_i(H_d)\simeq X\times\operatorname{Gr}(i+1,j+1)$ for $1\le i\le j$.

**Proof.** Embed $X$ by a sufficiently high Veronese of degree at least two, and put $S=X\times\mathbf P^j$ in its Segre embedding. The embedded $X$ contains no geometric lines, since its hyperplane bundle is a power and a line would have degree one. Over a geometric point a linear subspace of positive dimension in $S$ is contained in a fiber over $X$. In fact every line has total degree one, so the degree of the first projection is zero, and every pair of points in the linear subspace lies on a line.

To check families, regard the ambient coordinates as a matrix with $j+1$ columns. At a residue point choose a row whose entries on the plane span its linear forms, using the geometric description. Locally choose $i+1$ entries of that row forming coordinates $t_0,\ldots,t_i$ on the vector bundle. For any other row the corresponding entries $L_0,L_1$ satisfy $t_0L_1=t_1L_0$ by a Segre minor. As polynomial identities over the local ring this gives $L_0=\lambda t_0$ and $L_1=\lambda t_1$. The other minors with column zero force that entire row to be $\lambda$ times the chosen one. All rows therefore give a single column of coefficients with a unit entry. It defines a point of $X$ over the base, by evaluating at the section $t_0=1$, $t_b=0$ for $b>0$. The chosen row gives the varying $i$-plane in $\mathbf P^j$. The construction is independent of the row, with a unit rescaling on overlaps. These are the inverse constructions to taking the plane in the chosen fiber. Corollary 5 finishes the proof. $\square$

## 9. A second-order vacuum interpretation

The following algebraic comparison explains why a degree-$d$ hypersurface and a quadratic return map can encode exactly the same families of compatible directions. The physical interpretation uses OpenAI, [*Vacuum gravitational collapse IV. Stabilization by focused gravitational waves*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Vacuum-gravitational-collapse-IV-Stabilization-by-focused-gravitational-waves-December-30-2026/paper.pdf), Theorem A, §6.2.1 and Proposition 3.12. The other results of this note are independent of that input.

Over an infinite field, a projective scheme $S\subset\mathbf P(W)$ defined by $r$ quadrics admits a smooth complete intersection $Z$ of quadrics in a larger projective space such that $F_i(Z)=F_i(S)$ for **all** $i\ge1$. Here is the argument to ensure equality on nonreduced bases.

Put $n_0=\dim W$ and $V=W\oplus P$ with $\dim V=3h$ and $\dim P=p=3h-n_0$ for large $h$. First take $2h$ general quadrics vanishing on $W$. At a two-dimensional subspace $U$ of projection rank $t=1,2$ on $P$, the stratum dimension and the number of independent conditions per quadric are

$$
D_t=2(n_0-2)+t(p+2-t),\qquad c_1=2,\quad c_2=3.
$$

Indeed choose the intersection with $W$, the projected space and the graph map to the quotient of $W$ by the intersection. The restrictions contain all products of one of $t$ independent linear forms and any linear form. Since $2hc_t>D_t$ for large $h$, no such $U$ survives. Along $\operatorname{Gr}(2,W)$ a normal vector is a map $A:U\to P$. For rank $t$ the first variation of a mixed term $\ell(w)m(p')$ is $\ell|_U(m\circ A)$, giving the same $c_t$ conditions. The family of pairs $(U,[A])$ has dimension $D_t-1$, so every nonzero normal vector is excluded. Thus the restriction equations span the normal coordinate ideal modulo the maximal ideal times that ideal in a graph chart. Nakayama's lemma gives exactly the smaller Grassmannian as scheme of lines.

Append the $r$ equations of $S$ with general added terms vanishing on $W$. The line scheme is now exactly $F_1(S)$, and the incidence argument of Corollary 5 applies to larger planes. For smoothness off $\mathbf P(W)$ the available forms span first jets, so common vanishing and rank failure together cost $3h$ conditions. On $\mathbf P(W)$ the normal derivatives form an arbitrary $(2h+r)$ by $p$ matrix at each point. Rank failure costs $p-(2h+r)+1>n_0-1$ conditions. These open requirements hold simultaneously for large $h$ over an infinite field.

The model $S$ in Corollary 6 can be taken to be defined by quadrics. For $X$ take the Veronese degree at least the degrees of its ideal generators. The Veronese relations are generated by quadratic exchanges, since two groupings of a monomial into equal-sized packets differ by exchanges of individual variables. The equations of $X$ multiplied up to the Veronese degree give linear equations defining the desired image inside the Veronese scheme on every coordinate chart. Multiplying each linear equation by all coordinates replaces it by quadrics without changing the ideal sheaf. Impose these quadrics on each column of the Segre matrix together with the two-rowed minors. On each patch with a unit entry the Segre factorization proves the scheme assertion.

Now work over the reals. Pad the $2h+r$ quadrics defining $Z$ by zero components to a quadratic map $Q:V\to V$. In the marginal exterior of the cited vacuum construction one can prescribe this resonant square on the multiplier-one space of dimension $3h$ with the remaining spectrum contracting. With the rim collar and echo fixed, the regular supported linearized vacuum modes modulo periodic gauge in a subspace $U$ extend together to a periodic jet through order two exactly when the polarization of $Q$ vanishes on $\operatorname{Sym}^2U$. These are precisely the coefficient equations for the plane in $Z$. Their zero scheme records the polynomial compatibility conditions. Repeating the echo any positive number of times multiplies the obstruction by that number and preserves the scheme.

Consequently a prescribed real $X$ gives, for every $j\ge1$, both a smooth hypersurface and a vacuum example with the same scheme $X$ of maximal projective $j$-planes of compatible directions. By Theorem 1 applied to $Z$, one may also keep the full curve data of the individual direction scheme $Z$ in a smooth hypersurface up to the growing bound, with arbitrary covers. The vacuum assertion concerns second-order compatibility only.

## 10. Identical finite point and jet data with arbitrary plane schemes

**Theorem 7.** Fix a finite field $\mathbf F_q$, integers $j,B,L\ge1$ and any finite list of projective $\mathbf F_q$-schemes $X_1,\ldots,X_b$. For a fixed $N$ and every sufficiently large $d$ there are smooth hypersurfaces $H_i\subset\mathbf P^N$ of degree $d$ with the following simultaneous properties.

* $F_j(H_i)\simeq X_i$ and $F_{j+1}(H_i)=\varnothing$.
* Every $H_i$ contains **all** ambient closed points of degree at most $B$. At each such point $P$ the ideals of all the $H_i$ agree modulo $\mathfrak m_P^{L+1}$.

In particular they have identical point sets inside the ambient space over each $\mathbf F_{q^a}$ for $1\le a\le B$, with the same embedded jets of every order through $L$. They even have identical sets of points over each local Artinian $\mathbf F_q$-algebra with such a residue field and maximal ideal of $(L+1)$st power zero. For $j=1$ one can take one hypersurface without geometric lines and another with any prescribed scheme of lines.

**Proof.** Put all the models $S_i=X_i\times\mathbf P^j$ of Corollary 6 inside a common linear $\mathbf P^m\subset\mathbf P^N$ with $N\ge2m+1$ and $N\ge3$. At each closed point $P$ of degree at most $B$ choose a local parameter $h_P$, using the equation of a fixed hyperplane through $\mathbf P^m$ whenever $P$ is on that hyperplane. Let $T$ be the finite scheme with local ideals

$$
(h_P)+\mathfrak m_P^{L+1}
$$

at these points. Put $S'_i=S_i\cup T$. At every such point $h_P$ vanishes on $S_i$ locally, so $h_P$ also lies in the local ideal of the union. Its embedding dimension there is exactly $N-1$ because it contains the specified finite thickening. Away from the finite list the old estimates apply. Thus Wutz's strict inequalities continue to hold, with $0+(N-1)<N$ at the added points.

Use Sections 2–6 with the fixed scheme $S'_i$ in this ambient space. Only the smoothness argument used a bound on the dimension of its linear span, and the needed finite-field condition was just checked. A smooth form through $S'_i$ is locally a multiple of $h_P$ modulo $\mathfrak m_P^{L+1}$. The multiplier is a unit by smoothness, as $L\ge1$. Thus the embedded jets agree.

Finally $F_a(S'_i)=F_a(S_i)$ for every $a\ge1$. For a plane family in the union work locally on its Grassmannian over a Noetherian local ring. Choose a homogeneous equation of $T$ restricting to a nonzero polynomial on the residue plane, possible since a positive-dimensional plane cannot lie in a finite scheme. Multiplication by its restriction is injective in the polynomial ring over the local ring. Indeed it is injective on each graded piece for the maximal-ideal filtration by the residue-field assertion, and the filtration is separated coefficientwise. The product of that equation with each equation of $S_i$ vanishes on the family, so each equation of $S_i$ vanishes. Applying this at the stalks of the universal family on the Fano scheme proves the scheme equality. Corollary 5's incidence argument now gives the asserted plane schemes of $H_i$. $\square$
