# Diophantine enumeration in higher dimensions with real boundary

Let $B$ be a finitely generated commutative $\mathbb Z$-algebra which is an integral domain of characteristic zero. Write $F=\operatorname{Frac}B$, $d=\operatorname{trdeg}_{\mathbb Q} F$, and $U$ for the normalization of $\operatorname{Spec}(B\otimes\mathbb Q)$.

**Theorem.** Suppose $d\ge 2$ and $U$ admits a normal projective compactification $X$ over $\mathbb Q$ with the following properties.

* The boundary is the support of an effective ample Cartier divisor.
* Every prime divisor in the boundary has formally real function field.

Then in every finite power of $B$ the computably enumerable relations are exactly the Diophantine relations. A single polynomial equation suffices, with the elements of any fixed finite generating tuple as parameters.

Prime divisors are taken over $\mathbb Q$. A single smooth real point on each suffices. There is no restriction on the number of boundary components, their multiplicities or their intersections. In particular the theorem applies to the rings

$$
\mathbb Z[x_1,\ldots,x_d,y]/(y^m-1-x_1^m-\cdots-x_d^m),
\qquad d\ge2,\quad m\ge2.
$$

Their smooth projective completions are of general type for $m\ge d+3$.

Here computable enumeration uses polynomial expressions in the chosen generators. Equality is decidable by ideal membership in a polynomial ring over $\mathbb Z$, and changing generators preserves enumeration. The direction from equations to enumeration follows by searching over witnesses. The converse is often called the DPRM property. In particular a universal computably enumerable relation on indices and tuples gives one equation for an entire enumeration of relations of fixed arity.

**Context.** [Ganz](https://hexagonmath.org/pdf/2612.00860v1) studies undecidability for infinite finitely generated rings, and [Jaswal and Ryan, §2.4](https://hexagonmath.org/pdf/2612.01489v1) use arithmetic constraints to isolate constants. We address the stronger task of defining arbitrary computations on ring elements for a geometric class of rings. Neither recent preprint is a premise of the proof. Our arithmetic input consists of the number-ring theorem of [Koymans and Pagano, Theorem 1.2](https://arxiv.org/abs/2412.01768) and the one-variable function-ring theorem of [Miller and Shlapentokh, Theorem 7.1](https://arxiv.org/abs/1706.03302). The appendices give the auxiliary integer and unit arguments.

The two uses of the real boundary are different. A carefully chosen pencil gives a definable ring of functions algebraic over one variable. A second estimate bounds the degrees of multivariate coordinates. A single ideal congruence then makes substitution into the one variable reversible for all candidates within the bound.

## 1. Choosing a pencil with real boundary on the generic fiber

We may replace $B$ by its normalization in $F$. This is module-finite since $B$ is of finite type over $\mathbb Z$, and normalization commutes with localization. Any enumeration in $B$ is also one in the normalization. A definition there descends by writing every witness as a sum of fixed module generators with coefficients in $B$, expressing the generators and parameters as fixed fractions in $F$, and clearing denominators. Henceforth
$$
R=B\otimes\mathbb Q=\Gamma(U,\mathcal O_U).
$$

Let $D$ be the given divisor, with prime components $E_1,\ldots,E_h$. There is a finite morphism
$$
\pi=(s_0:s_1:\cdots:s_d):X\longrightarrow\mathbb P^d_{\mathbb Q}
$$
by sections of $\mathcal O_X(aD)$ for some positive $a$, with $\operatorname{div}(s_0)=aD$, such that the affine coordinates $t_i=s_i/s_0$ belong to $B$ and the generic fiber of $t_1:U\to\mathbb A^1$ has a normal projective completion whose boundary prime divisors all have formally real residue fields.

To see this, choose $a$ sufficiently large for very ampleness and for simultaneous interpolation of first jets at one chosen smooth real point of each $E_j$, away from the other components and in the smooth locus of $X$. These points exist by formal reality and the real closed field transfer principle, applied on the indicated nonempty opens. Normality guarantees regularity of $X$ at the generic point of each $E_j$. Jet interpolation over $\mathbb R$ follows from Serre vanishing for the finite union of first infinitesimal neighborhoods. Prescribe $d-1$ real sections vanishing at the points with independent differentials along each $E_j$. By the implicit function theorem there is a nonempty Euclidean open set of tuples of sections with a transverse real common zero on each $E_j$ in those opens.

We can take rational sections $s_1,\ldots,s_{d-1}$ in this Euclidean open set such that on each $E_j$ their common zero scheme is **one reduced closed point** $P_j$ over $\mathbb Q$. Indeed, in the affine space of tuples the incidence variety for $E_j$ is irreducible and reduced, as it is a vector bundle over $E_j$ by base point freeness. Projection to the tuple space is dominant and generically finite, since general hyperplanes cut the projective $(d-1)$-fold in a finite nonempty scheme. After shrinking the tuple space it is finite étale. Apply Hilbert irreducibility simultaneously to these finitely many covers with approximation at the real place, as in [Serre, *Topics in Galois Theory*, §3.5](https://www.math.mcgill.ca/~darmon/pub/Articles/Serre/c.pdf). In detail, primitive element polynomials for the covers remain irreducible off a thin subset, and its complement is dense in the real tuple space by weak approximation. Thus the whole intersection on each component is a single closed point whose number field has a real embedding.

It follows that $E_j\cap V(s_1)$ has irreducible support over $\mathbb Q$ and is smooth at $P_j$. Indeed $s_1$ is nonzero on the generic point by transversality. Every component of the section has dimension $d-2$ and meets the remaining $d-2$ hyperplanes by ampleness. Thus every component contains $P_j$, where the section is smooth. Its function field is formally real since it has a smooth real point. This argument includes $d=2$.

Take $s_d$ avoiding the finitely many $P_j$. Now the sections together with $s_0$ have no common zero. The associated morphism is finite since it is projective and the pullback of $\mathcal O(1)$ is ample, precluding positive-dimensional fibers. Dimension gives surjectivity. Rescaling $s_i$ for $i>0$ by nonzero integers ensures $t_i\in B$. In particular $R$ is finite over $C=\mathbb Q[t_1,\ldots,t_d]$.

Finally let $c$ be indeterminate and consider $s_1-cs_0=0$ in $X_{\mathbb Q(c)}$. On $U$ this is the integral generic fiber, the spectrum of the localization of $R$ at nonzero polynomials in $t_1$. At infinity the support is the union of the sections $E_j\cap V(s_1)$ after purely transcendental extension. Their dimension is $d-2$, so there is no extra hypersurface component there. The hypersurface is regular at their generic points because $s_1$ cuts $E_j$ transversely there and $s_0$ restricts to zero on $E_j$. Taking the normalization of the reduced closure therefore retains the same boundary divisors and residue fields, since a finite morphism preserves dimension of closed subvarieties. These fields are formally real. This proves the assertion about the pencil.

## 2. Two Diophantine growth tests

We use the following facts.

* The ordinary integers are Diophantine in $B$ by Appendix A. Hence all computably enumerable integer relations are available by the classical Davis–Putnam–Robinson–Matiyasevich theorem.
* Nonzero elements of $B$ form a Diophantine set by [Moret-Bailly, Theorem 3.1](https://msp.org/ant/2007/1-3/ant-v1-n3-p04-s.pdf). Indeed $B$ is a Noetherian Jacobson domain of positive dimension, hence is not local. Thus fraction field witnesses can be represented by pairs and nonzero denominators cleared.
* The field $F$ is formally real. At a boundary divisorial valuation $w$ a sum of squares of nonzero terms has valuation twice the least valuation of the terms, by dividing by the square of a term of minimal valuation and reducing. This also rules out $-1$ as a sum of squares. By Artin–Schreier an element nonnegative in every ordering of $F$ is a sum of squares. There is a fixed bound $P$ on the required number, for instance $2^{d+1}$ by the bound of Colliot-Thélène and Jannsen recalled in [Benoist, §1.1](https://www.math.ens.psl.eu/~benoist/articles/Pythagoras.pdf).

For either fixed choice $s=t_1^2$ or $s=\sum_{i=1}^d t_i^2$, define
$$
h_0=2,\quad h_1=2+s,\quad h_{n+2}=(2+s)h_{n+1}-h_n.
$$
The graph $n\mapsto h_n$ for $n\in\mathbb N$ is Diophantine over $B$. Indeed $h_n=u^n+u^{-n}$ with $u+u^{-1}=2+s$ in the free quadratic algebra of Appendix B. Its discriminant $s(s+4)$ is nonzero. In each real closure the larger root $u$ satisfies $u\ge 1+s$, since $u\ge1$ and $u=2+s-u^{-1}$. Consequently $h_n\ge(1+s)^n$ in every ordering.

For $z\in B$ write $G_s(z,n)$ for the Diophantine condition
$$
 n\in\mathbb N,\qquad
 z^2+\sum_{\ell=1}^P y_\ell^2=M h_n^2
 \quad\text{for some }M\in\mathbb Z_{>0},\ y_\ell\in F.
$$
If $z$ is integral over the polynomial ring in the variables used in $s$, this holds for every sufficiently large $n$. In every ordering each such variable has absolute value at most $1+s$. The coefficients of a fixed monic equation for $z$ are therefore bounded by $A(1+s)^b$ for fixed integers $A,b>0$, uniformly in the ordering. The elementary monic root bound gives $|z|\le1+A(1+s)^b$. Take $n\ge b$ and $M=(A+2)^2$ and use the sum of squares result above.

**First test.** Put $B_1=\{z\in B:z\text{ is algebraic over }\mathbb Q(t_1)\}$. Then
$$
 z\in B_1\quad\Longleftrightarrow\quad \exists n\ G_{t_1^2}(z,n).
$$
Indeed an element on the left is integral over $\mathbb Q[t_1]$. Its minimal polynomial over $\mathbb Q(t_1)$ remains irreducible over the purely transcendental extension $\operatorname{Frac}C$. The coefficients lie in $C$ by integrality over $C$ and normality, hence in $C\cap\mathbb Q(t_1)=\mathbb Q[t_1]$. Conversely on the projective generic fiber of §1, $t_1$ is a scalar. At every boundary valuation the right side of the squares equation has valuation zero. The real residue property implies $z$ has no pole there. It is regular on the affine generic fiber, so by normality it is a global function on a projective integral variety over $\mathbb Q(t_1)$, hence algebraic over that field.

**Second test.** Write $s_*=\sum_i t_i^2$. For each $E_j$ put $w_j=\operatorname{ord}_{E_j}$ and let $e_j>0$ be the coefficient of $E_j$ in $aD$. Then
$$
 G_{s_*}(z,n)\quad\Longrightarrow\quad w_j(z)\ge -2ne_j\quad(1\le j\le h).
$$
Each $t_i$ has pole order at most $e_j$, and $h_n$ is a polynomial of degree $n$ in $s_*$. The inequality follows from the valuation of a sum of squares. Every $z\in B$ passes this test for all sufficiently large $n$ by integrality over $C$.

## 3. Univariate evaluation

Fix a computable coding of integer polynomials in one indeterminate by natural numbers. We claim that
$$
 \operatorname{Eval}(m,z)\quad\Longleftrightarrow\quad
 m\text{ codes }p\in\mathbb Z[T]\ \text{ and }\ z=p(t_1)
$$
is Diophantine over $B$.

Let $E$ be the relative algebraic closure of $\mathbb Q(t_1)$ in $F$. It is finite over $\mathbb Q(t_1)$ by finite generation of $F$. The ring
$$
 R_1=R\cap E=B_1\otimes\mathbb Q
$$
is exactly the integral closure of $\mathbb Q[t_1]$ in $E$. One inclusion follows from the minimal polynomial argument above, and the other from normality of $R$. The tensor description follows by clearing integer denominators. In particular $R_1$ is the ring of functions regular off the nonempty finite set of places above infinity in a one-variable function field over a number field.

For clarity, the unary version of [Miller and Shlapentokh, Theorem 7.1](https://arxiv.org/pdf/1706.03302) suffices. Take a quadratic extension of the number field of constants of $E$ generated by $\alpha$ with $\alpha^2$ a nonsquare rational prime in that number field. Such a prime can be chosen unramified there. By relative algebraic closedness $[E(\alpha):E]=2$. Let $R'$ be the normalization of $R_1$ in $E(\alpha)$, again a ring of integral functions. The set
$$
 \{m+\alpha p(t_1):m\text{ codes }p\in\mathbb Z[T]\}
$$
is computably enumerable in $R'$, simply by evaluating the expressions in the fixed function field. It is Diophantine there by the cited theorem. For $m$ an ordinary nonnegative integer and $z\in B_1$, membership of $m+\alpha z$ in this set is equivalent to the desired evaluation by linear independence.

To translate the definition, express each witness in $R'$ as a linear combination of fixed module generators over $R_1$ with coefficients $b/q$, where $b\in B_1$ and $q$ is a nonzero ordinary integer. These restrictions are Diophantine by §2. Expand fixed generators and parameters in $1,\alpha$ with coefficients in $E\subset F$, then write these coefficients as fixed fractions of $B$. Equating both coordinates to zero after clearing denominators gives equations over $B$. This proves the claim.

## 4. Bounded degree and a single specialization

Write $L=\operatorname{Frac}C$. Choose an $L$-basis $\beta_1,\ldots,\beta_l$ of $F$ from $B$. This is possible because $R$ is finite over $C$ and $R\otimes_C L=F$. Choose a fixed nonzero $H\in\mathbb Z[t_1,\ldots,t_d]$ such that
$$
 H R\subseteq \bigoplus_{b=1}^l C\beta_b.
$$
Clear the denominators of the coordinates of finitely many module generators. With $\gamma_b$ the trace-dual basis, the coordinate maps are
$$
 \lambda_b:R\to C,\qquad
 \lambda_b(z)=\operatorname{Tr}_{F/L}(H\gamma_b z).
$$
They are $C$-linear and jointly injective.

There is a fixed nonnegative integer $A$ such that for every $M\ge0$
$$
 w_j(z)\ge-Me_j\ \text{for all }j
 \quad\Longrightarrow\quad
 \deg\lambda_b(z)\le M+A\ \text{for all }b,
 \qquad z\in R,
$$
where degree is total degree and the zero polynomial has degree $-\infty$. Indeed the valuation $v$ of $L$ at the hyperplane at infinity is negative total degree on polynomials. Its extensions to $F$, normalized to agree with $v$, are exactly $w_j/e_j$. This follows since the finite normal $X$ is the normalization of $\mathbb P^d$ in $F$, and the pullback of that hyperplane is $aD$. Take $A$ with $w_j(H\gamma_b)\ge-Ae_j$ for all $b,j$. Under a fixed extension of $v$ to an algebraic closure each conjugate of $H\gamma_b z$ has valuation at least $-A-M$. Their sum has the same lower bound, giving the degree estimate.

For $k\ge2$ let $I_k\subset C$ be generated by
$$
 t_i-t_1^{k^{i-1}},\qquad 2\le i\le d.
$$
Substitution of the indicated powers of $t_1$ has kernel $I_k$. Its restriction to polynomials of total degree less than $k$ is injective as a linear map, since distinct exponent vectors give distinct base-$k$ expansions. Therefore
$$
 z\in I_k R,\quad \deg\lambda_b(z)<k\ \text{for all }b
 \quad\Longrightarrow\quad z=0.
$$
In fact the coordinates lie in $I_k$ by $C$-linearity. The use of $H$ avoids any freeness hypothesis on $R$ over $C$.

## 5. Defining an arbitrary enumeration

Let $S\subseteq B^r$ be computably enumerable. Enumerate all codes of a positive integer $N$ and an array of integer polynomials $f_{ab}$ in $d$ variables, $1\le a\le r,\ 1\le b\le l$, for which some $\mathbf x\in S$ satisfies
$$
 N H x_a=\sum_b\beta_b f_{ab}(\mathbf t)\qquad(1\le a\le r). \tag{1}
$$
Dovetail over the given enumeration and all codes, checking equality in $B$. Every element of $S$ has such a representation by the choice of $H$ and clearing rational denominators. Each code determines at most one tuple since $NH\ne0$.

Choose a fixed integer $J\ge0$ bounding the normalized pole orders of $H$ and all $\beta_b$ at all $E_j$, so their $w_j$-values are at least $-Je_j$. On input $\mathbf x$ impose the following existential conditions.

1. Take a code in the enumeration above and an integer $D_0\ge0$ bounding the degrees of all its polynomials.
2. Require $G_{s_*}(x_a,n)$ for all $a$ with a common $n$. Take an integer $k\ge2$ with $k>2n+D_0+J+A$.
3. Use §3 to obtain $u_i=t_1^{k^{i-1}}$ for $2\le i\le d$ and
   $$
   g_{ab}=f_{ab}(t_1,t_1^k,\ldots,t_1^{k^{d-1}}).
   $$
   The univariate polynomial codes are computable from the array and $k$. Require in $B$
   $$
   N H x_a-\sum_b\beta_b g_{ab}
   =\sum_{i=2}^d (t_i-u_i)y_{ai}
   \qquad(1\le a\le r)
   $$
   for some $y_{ai}\in B$.

The integer conditions are all computably enumerable, and the numbers of evaluations and equations are fixed. If (1) holds the last equations follow by the polynomial difference identity over $\mathbb Z$, with witnesses already in $B$. The growth tests admit a common $n$, and then $k$ can be arbitrarily large.

Conversely put $z_a=NH x_a-\sum_b\beta_b f_{ab}(\mathbf t)$. The last equations imply $z_a\in I_k R$. By the second growth test, the bounds on the fixed factors and the degrees of $f_{ab}$,
$$
 w_j(z_a)\ge-(2n+D_0+J)e_j.
$$
Thus every $\lambda_b(z_a)$ has degree strictly less than $k$. Section 4 forces $z_a=0$ for every $a$, proving (1), and uniqueness gives $\mathbf x\in S$.

This completes the definition by positive existential formulas. Finite disjunctions of systems over a domain are implemented by pairwise products of the equations in the alternatives, with separate witnesses. A finite conjunction becomes a single equation by summing squares since $F$ is formally real. Every fixed coefficient can be written as an integer polynomial in the given generators. $\square$

## 6. Examples and scope

For the displayed family in the introduction take the projective equation
$$
 Y^m=Z^m+X_1^m+\cdots+X_d^m .
$$
Both this hypersurface and its hyperplane section $Z=0$ are smooth over $\mathbb Q$ by the partial derivatives. They are geometrically integral because distinct positive-degree hypersurface components in these ambient projective spaces would intersect and produce a singularity. The affine equation is monic in $y$, so the integral model embeds in its rationalization. The boundary contains the real smooth point $Y=X_1=1$ with all remaining coordinates zero. The canonical bundle is $\mathcal O(m-d-2)$ by adjunction. In particular these examples include surfaces and higher-dimensional varieties with ample canonical bundle.

The proof allows any finitely generated domain with the indicated normalized generic fiber, independently of behavior at finite primes. For example it applies after inverting finitely many integers or passing to a finite birational subalgebra that is still of finite type. The boundary condition matters in the proof. At a divisor with nonreal residue field, cancellation in the sums of squares can invalidate both the one-variable restriction and the coordinate bounds.

## Appendix A. Integer witnesses

**Lemma 1.** If $B$ is a finite type domain of characteristic zero, there is an integer polynomial $P(x,\mathbf y)$ defining $\mathbb Z$ in $B$ with witnesses in $\mathbb Z$ at every integer input.

**Step 1. A supply of algebraic constants.** Write $F=\operatorname{Frac}B$ and let $K$ be the algebraic closure of $\mathbb Q$ in $F$. This is a number field, since the degrees of its finite subextensions are bounded by $[F : \mathbb Q(\mathbf t)]$ for a transcendence basis $\mathbf t$. Choose a normal projective model $X/K$ of $F$ and an open subset where all generators of $B$ are regular. Write $D_1,\ldots,D_r$ for the prime divisors in its complement. For dimension zero there are none.

Choose a positive prime $d$ such that $d$ is a nonsquare in $K$ and in every residue field $\kappa(D_i)$. This is possible by avoiding ramification in their finitely many number fields of algebraic constants. In $F(\sqrt d)$ the valuations at the $D_i$ have unique extensions, since the reduced quadratic is irreducible and separable. Consider
$$
a^2-db^2=1,\qquad a,b\in B .
$$
On the normal projective model obtained by extending constants to $K(\sqrt d)$, the unit $a+b\sqrt d$ and its inverse $a-b\sqrt d$ are regular away from the inverse image of the boundary. At every prime divisor over a $D_i$ the conjugate elements have equal valuation, hence valuation zero since their product is one. No divisor maps into a subset of codimension two under the finite extension of constants. A rational function regular in codimension one on a normal projective variety is constant. Thus $a,b\in K$.

There are solutions in ordinary integers with $b\ne0$ divisible by any prescribed positive integer $m$. Take a positive power of a nontrivial infinite-order solution of the ordinary Pell equation which becomes the identity in the finite unit group modulo $m$.

**Step 2. A test containing the integers.** Choose distinct primes $p,q$ unramified in $K$ with $p\equiv1\bmod8$ and $q\equiv1\bmod 8p$. Then
$$
\Gamma(s)=(s^2-p)(s^2-q)(s^2-pq)
$$
has no root in $F$ since the quadratic subfields would ramify in $K$. It has a root modulo every positive integer. At odd primes away from $pq$ one of the three units is a square modulo the prime. At $p$ use $q$, and at $q$ use $p$ by quadratic reciprocity. Lift by Hensel's lemma. At $2$ use $p\equiv1\bmod8$. Combine by the Chinese remainder theorem.

Define $C(x)$ by allowing $x=0,\ldots,r$ or requiring
$$
a^2-db^2=1,\qquad b z=\Gamma(s),\qquad
b=w\prod_{i=0}^r(x-i)
$$
in $B$. Every integer passes with integer witnesses by Step 1 and the property of $\Gamma$. Conversely $b$ is a nonzero constant, so $x-i$ has no zeros away from the boundary, for each $i$. A nonconstant rational function on $X$ has a zero divisor of nonempty support, since otherwise its inverse is everywhere regular. The $r+1$ functions $x-i$ would therefore need $r+1$ pairwise distinct boundary divisors, which is impossible. We have proved
$$
\mathbb Z\subseteq C(B)\subseteq B\cap K .
$$

**Step 3. Integrality at finitely many places.** There is a finite set $S$ of finite places of $K$ such that $B\cap K\subseteq\mathcal O_{K,S}$. Indeed, take a closed point of the nonempty affine $K$-variety defined by the finitely generated $K$-subalgebra $K[B]\subset F$. Specialization maps $B$ into a number field extension and fixes $B\cap K$. The images of the finitely many generators have denominators at only finitely many places.

For clarity we give the local integrality argument. Enlarge $S$ to an even nonempty set of finite places. Choose a quaternion algebra over $K$ ramified precisely at $S$ by the quaternion classification over number fields. The set $T$ of reduced traces of elements of reduced norm one is existential over $K$. It consists of elements integral at $S$ and contains every $t$ for which $t^2-4$ is nonsquare in every completion at $S$. For the first assertion a negative valuation of $t$ would split $Z^2-tZ+1$ with distinct roots by the Newton polygon, impossible in the local division algebra. For the second, the quadratic field given by that polynomial embeds in the quaternion algebra by the Albert–Brauer–Hasse–Noether embedding criterion.

By weak approximation choose $b_0\in K$ with $b_0^2-4$ nonsquare at every place of $S$. Locally such a trace is obtained from any norm-one element other than $\pm1$ in a quadratic extension, for instance $u/\bar u$ for a suitable $u$. Choose $c\in K^\times$ with positive valuations sufficiently large on $S$ that $b_0+c\mathcal O_v$ stays in this open nonsquare condition at each $v\in S$. For $N$ larger than all those valuations,
$$
z\text{ integral at }S\quad\Longleftrightarrow\quad b_0+cz^N\in T .
$$
Indeed a pole of $z$ at any of these places gives a pole of the trace candidate there.

**Step 4. Restricting the number-ring definition.** Apply Koymans–Pagano Theorem 1.2 to $\mathcal O_K$. Take the resulting system over $K$ and add the integrality test of Step 3 on the input and on each original witness. Do not test the auxiliaries of those local tests. For an integer input the original witnesses are algebraic integers and the auxiliaries can be taken in $K$.

Fix an integral basis of $\mathcal O_K$. Expand each original witness in this basis, and each local-test auxiliary in the same rational basis of $K$. Retain $x$ as a single scalar. Expand all polynomial coefficients in the basis, clear rational denominators and set every coordinate to zero. Require $C(x)$ and impose $C$ on all coordinates of the original witnesses. For the auxiliary coordinates use $A_j/\Gamma(s)$ where all $A_j,s$ must satisfy $C$, clearing powers of $\Gamma(s)$ in the equations. At integer inputs the auxiliary coordinates can be taken rational, so one common multiple of their denominators of the form $\Gamma(s)$ supplies integer witnesses throughout.

Conversely all these coordinates now lie in $K$, and the original witness coordinates and the input lie in $\mathcal O_{K,S}$. The coordinate equations imply the original equations by taking their linear combination against the basis. This implication does not require linear independence over $K$. The local tests therefore make the input and original witnesses integral everywhere, which forces the input to lie in $\mathbb Z$.

Finite disjunctions over a domain are expressed by taking pairwise products of the equations in the two branches, with independent witnesses. The unused witnesses may be zero. Combine simultaneous equations by iterating $u^2-pv^2=0$ since $p$ is nonsquare in $F$. This proves Lemma 1.

## Appendix B. Powers in a fixed quadratic algebra

We use that the unit group of a finite type domain over $\mathbb Z$ is finitely generated. For a direct justification, pass to a normal projective model over the field of algebraic constants. Divisors of units are supported on the finitely many boundary divisors, as in Appendix A. The kernel is a subgroup of the constants, finite in positive characteristic and contained in the units of a number ring of $S$-integers in characteristic zero by specialization. Apply the $S$-unit theorem on finite generation. The same conclusion holds for any reduced finite type ring by embedding into the product of the rings of its minimal components.

**Lemma 2.** Let $B$ be a finite type characteristic-zero domain, $t\in B$ with $t^2\ne4$, and
$$
D=B[U]/(U^2-tU+1),\qquad u=U\bmod(U^2-tU+1).
$$
For an integer $m$ in $B$ and a unit $z\in D$, the condition $z=u^m$ is Diophantine with parameters over $B$ in the two coordinates of $z$ and the input $m$.

**Proof.** The algebra $D$ is free of rank two, reduced since it is generically separable, and $u^{-1}=t-u$. Its units are detected injectively by finitely many homomorphisms $\pi_j$ to number fields. Indeed a unit of infinite order has infinite order on a component. There it is either an algebraic non-root of unity or a nonconstant function. In the former case any specialization to a number field on that component preserves infinite order. In the latter case the image of the corresponding dominant map to the affine line over $\mathbb Q$ contains an open set, so a specialization can give any of infinitely many rational values of infinite multiplicative order. Repeatedly choose such a specialization for an infinite-order element in the remaining kernel. This strictly decreases its rank. Once the kernel is finite, separate each of its nonidentity elements by a closed point of the generic fiber, using reducedness and density of closed points.

For each $j$ take a rational basis of the number field generated by $\pi_j(D)$ from elements of $\pi_j(D)$ itself. Choose lifts $b_k$ of the basis vectors to $D$. The integer relation
$$
c\ne0,\qquad c\pi_j(u)^m=\sum_k a_k\pi_j(b_k)
$$
on $(m,c,(a_k))$ is computable in a fixed number field, also for negative $m$. Hence it is Diophantine over $\mathbb Z$ by the Davis–Putnam–Robinson–Matiyasevich theorem. By Lemma 1 we can require every variable in this arithmetic relation to be an integer of $B$. Append
$$
cz-\sum_k a_k b_k\in\ker(\pi_j).
$$
Membership is a system of equations using finitely many generators of the kernel ideal and multiplication in the two-coordinate algebra. Clearing rational coordinate denominators always supplies a suitable nonzero $c$ for the desired power. Conversely these equations give $\pi_j(z)=\pi_j(u)^m$ for all $j$, hence equality of the units. $\square$
