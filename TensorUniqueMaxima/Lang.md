# An unambiguous Lang solver for ordinary Frobenius maps in bounded rank

Let $k=\mathbf F_q$ and write $k_j=\mathbf F_{q^j}$ inside an algebraic closure. Use split pinned semisimple groups of bounded absolute rank, with their simply connected and adjoint models, standard root coordinates and the central map between them. These are fixed algebraic models for the finitely many root data at the given rank bound. The equations for multiplication, inversion, the central map, the adjoint action, the root groups and the pinned diagram automorphisms have bounded size and degree. One may use the fixed split Chevalley models over the integers and their reductions. In particular all torus coordinates below are coordinates in a basis of the corresponding cocharacter lattice.

Write $F=\gamma\operatorname{Fr}_q$ where $\gamma$ is a pinned diagram automorphism, possibly permuting factors. We call this an ordinary Frobenius map. For a group element $c$ write

$$
c_i=c F(c)\cdots F^{i-1}(c),\qquad c_0=1.
$$

**Theorem 1.** Given $c$ in the adjoint group over an explicit finite extension and a polynomially bounded positive integer $D$ with $c_D=1$, one can find a specified solution of

$$
y^{-1}F(y)=c
\tag{1}
$$

in unambiguous polynomial time. It is fixed by $F^D$. In particular it can be returned over $k_L$ for any supplied polynomially bounded multiple $L$ of $D$ and the order of $\gamma$. The same algorithm applies to a simply connected input satisfying the corresponding cocycle condition. The bit bound is polynomial in $\log q$, the field presentation lengths, $D$ and any requested output degree $L$, with the rank bound fixed. The theorem covers split groups and ordinary diagram twists in all characteristics, including unitary groups of odd matrix dimension. It makes no assertion for the Suzuki and Ree endomorphisms involving exceptional isogenies.

We use the finite-field and bounded-variable algebraic algorithms in [Frames](Frames.md) in the following precise sense. Complete factorization in finite fields and selection of a geometric point in a nonempty algebraic set described with boundedly many variables and bounded-degree equations are performed with one successful transcript, over polynomial-degree extensions. The second operation can include inequations by adjoining inverses. Field operations, compatible inclusions, linear systems and ordered traversal of finite output lists use fixed representations. Extension fields of prescribed polynomial degree may be constructed as detailed below, and embeddings selected by factoring a defining polynomial. All searches over explicit bounded lists below use the first successful entry in a fixed order. These conventions specify a single output path even when the equation has many solutions. This result does not assume a deterministic polynomial-time algorithm for finite-field factorization.

For comparison, [Cohen and Murray](https://arxiv.org/abs/math/0506068) treat the algorithmic Lang problem for split connected reductive groups in characteristic greater than three. Here we use bounded rank, seeking a unique computation transcript in all characteristics for ordinary twists. The principal issue is that $q$ itself can be exponential. Except for a bounded-field fallback, no geometric point search uses an equation of degree $q$. Frobenius on an explicit extension is evaluated by powering or used as a linear map on field coordinates.

For completeness we spell out the field construction from factorization, a reduction also treated by [Shoup](https://shoup.net/papers/detirred.pdf). Factor the requested extension degree by trial division and take one prime degree $\ell$ at a time over the current field $K$. If $\ell=\operatorname{char} K$, choose a basis element $b$ of nonzero absolute trace. A root of $X^\ell-X-b$ has orbit of length $\ell$ under $|K|$-power Frobenius, which translates it by that trace. Otherwise adjoin a primitive $\ell$-th root of unity by a factor of $(X^\ell-1)/(X-1)$, forming $K'/K$ of degree at most $\ell-1$. In $K'$ take successive $\ell$-th roots of this element while possible. Each step multiplies the order by $\ell$, so we reach a non-$\ell$-th power $\mu$ after polynomially many steps. A root of $X^\ell-\mu$ has orbit of length $\ell$ under $|K'|$-power Frobenius, which multiplies it by a nonidentity $\ell$-th root of unity. In this temporary field of degree $\ell[K':K]$ over $K$, solve for the subspace fixed by $|K|^\ell$-power Frobenius. This is the subfield of degree $\ell$. Choose a basis element outside $K$ and use its degree-$\ell$ minimal polynomial over $K$ to continue, discarding the extra degree factor. Thus all degrees remain polynomial.

## 1. Preliminaries on descent

We can increase $D$ to a multiple accommodating all currently required field degrees and the order of $\gamma$. The norm remains one on multiples. If $F$ cycles $s$ factors, solve on one factor for $F^s$ with right side the corresponding component of $c_s$. Its period divides the enlarged $D/s$ in the sense that the product over that many iterates is one. The other components are forced successively by $F(y)=yc$. The last such equation is exactly the first component equation for $F^s$, by iterating the recurrence. The Frobenius on that factor is an ordinary pinned Frobenius with field size $q^s$. This reduces to one simple type.

For an adjoint input take a lift $C$ to the simply connected group by the bounded-variable procedure. Central isogenies are surjective on geometric points even when inseparable. After increasing the period so that $F^D(C)=C$, the corresponding product $C_D$ is central. Replace $D$ by a multiple killing this product, at cost at most the order of the center on geometric points, bounded in fixed type. We now work upstairs with $C_D=1$. The solution projects to the required adjoint solution. For a simply connected input take $C=c$ directly. In either case iterating (1) gives $F^i(y)=yc_i$ in the requested group, hence the original period assertion regardless of the auxiliary extensions. Coordinates of the projected answer can be pulled back along a chosen inclusion by linear algebra.

We will use elementary semilinear descent. If a $\sigma$-semilinear operator $A$ on $E^h$ satisfies $A^d=1$ for $E/K$ cyclic finite of degree $d$ and $\sigma$ a generator, the fixed vectors span $E^h$ over $E$. Indeed an $E$-linear functional $f$ killing all fixed vectors kills $\sum_{i=0}^{d-1} A^i(\lambda v)$ for every $\lambda,v$. Independence of the distinct field automorphisms as functions of $\lambda$ yields $f(v)=0$. One can take an $E$-basis of fixed vectors by solving a linear system over $K$ and retaining independent vectors. In such a basis the full fixed space consists of the $K$-linear combinations. For finite fields independence also follows by writing the automorphisms as distinct powers of the base field Frobenius and using the polynomial root bound.

When $q$ is bounded by a constant depending only on the type, solve (1) directly by the bounded-variable procedure. Existence follows from [Lang's theorem](https://doi.org/10.2307/2372673) for the connected group over the finite field with the indicated rational structure. This handles all fields too small for the fixed grids below.

## 2. Solving the torus equation

We give the correction step first. Let $T$ be a torus with known split coordinates on which $F$ acts by

$$
F(x)=W(x^{[q]}),
$$

where $W$ denotes the monomial automorphism of a finite-order integral matrix and $x^{[q]}$ takes coordinatewise $q$-th powers. The dimension and the order $m$ of $W$ are bounded. Suppose $a\in T$ has product one over a known polynomial number $L$ of iterates. Take $L$ divisible by $m$ and the coordinate field degree by passing to a multiple. Write $a_i=\prod_{j<i}F^j(a)$ and $N_m(v)=\prod_{i<m}F^i(v)$, starting at zero. We seek $F(u)=au$.

First find $v$ satisfying $F^m(v)=a_m v$ over $k_L$. In split coordinates $F^m$ is coordinatewise $q^m$-powering. Each coordinate of $a_m$ has scalar norm one down to $k_m$ by $a_L=1$. The nonzero solutions follow by one-dimensional semilinear descent, applied to $a_m^{-1} F^m$ coordinate by coordinate.

A true solution $u_*$ exists over the closure, since the monomial map $u\mapsto F(u)/u$ has matrix $qW-I$ of nonzero determinant. Its adjugate reduces surjectivity to extraction of powers over the closure. The solution lies over $k_L$ by iteration. Consequently $u_*/v\in T^{F^m}=(k_m^\times)^{\dim T}$ in the chosen coordinates.

Enumerate representatives $b$ for this last group modulo $m$-th powers. For each try **all** roots of

$$
u^m=\frac{N_m(vb)}{\prod_{i=0}^{m-1} a_i}
\tag{2}
$$

and check $F(u)=au$. Factor coordinatewise over $k_L$ and take the Cartesian product of the sets of roots there. To prove completeness write $u_*/v=b h^m$ for the representative of its class and some $h\in T^{F^m}$. Then $N_m(h)$ is $F$-fixed. Also $N_m(u_*)=u_*^m\prod_i a_i$. Thus $u_*/N_m(h)$ is both a root of (2) and a solution of the original equation. Taking roots for $v$ alone would not give this guarantee. For example, with $F(x)=x^{-q}$, $q$ odd and $a=1$, one may take $v$ generating $k_2^\times$. Then $N_2(v)=v^{1-q}$ generates the even-order group $T^F$ and has no square root in that group.

Here is a bounded-list construction of the representatives which avoids finding a generator of the full multiplicative group. For each prime $\ell\mid m$ compute $j=v_\ell(q^m-1)$ by division. For $j>0$ find a primitive $\ell$-th root by factoring $X^\ell-1$ and choosing any nonidentity root in fixed order. Repeatedly take an $\ell$-th root in $k_m$ until its order reaches $\ell^j$. Cyclicity ensures existence and each lift multiplies the order by $\ell$. Use exponents from zero through $\ell^{\min(j,v_\ell(m))}-1$ on the resulting generator. Products across these primes represent all classes in one coordinate, and there are at most $m^{\dim T}$ tuples. This also handles inseparable power maps since only distinct geometric roots matter.

## 3. A stable maximal torus from the adjoint Lie algebra

Let $G$ be simple simply connected, $T$ its standard split maximal torus, $r$ its rank, and $F_C=\operatorname{Int}(C)F$. We first find a maximal torus stable under $F_C$. Use the Lie algebra $\mathfrak g$ of the **adjoint** form, with split toral subalgebra $\mathfrak t$. On this vector space use the semilinear action

$$
A(X)=\operatorname{Ad}(C)\gamma_*(X^{[q]}).
$$

Here Frobenius acts on Chevalley coordinates. This action intertwines conjugation with $F_C$. Over $k_D$ we have $A^D=1$, using the enlarged period of Section 1. Find a basis of fixed vectors by semilinear descent.

Consider the coefficient $P(X)$ of $z^r$ in $\det(zI-\operatorname{ad}X)$. It is a nonzero polynomial of bounded degree. Indeed on $\mathfrak t$ it is up to sign the product of $d\alpha$ over all roots $\alpha$. Each root is primitive in the root lattice, being Weyl-conjugate to a simple root. This lattice is the character lattice of the adjoint torus, so each differential is nonzero even in bad characteristic. The fixed basis is a basis over the closure as well. In each of its coordinates take a grid of more than $\deg P$ distinct elements of $k$. Successive application of the univariate root bound gives an $A$-fixed $X$ with $P(X)\ne 0$.

We justify the needed conjugacy criterion. Every element of $\mathfrak g$ belongs to the Lie algebra of a Borel subgroup over the closure. Indeed the incidence variety of such pairs is closed over the flag variety, being the vector subbundle associated to the standard Borel Lie algebra. Its projection to $\mathfrak g$ is closed by properness of the flag variety. It contains a dense subset since the conjugation map from the adjoint group times $\mathfrak t$ has surjective differential at $(1,H)$ for $P(H)\ne0$. The torus directions give $\mathfrak t$ and the brackets with $H$ give all root spaces. This proves the assertion.

In a standard Borel write the conjugate of $X$ as $H$ plus positive root components. Ordering by height makes the bracket operator triangular with the same diagonal as $\operatorname{ad}H$. Hence $P(H)\ne0$. Conjugation by the root group $x_\alpha(u)$ changes the component at a positive root $\alpha$ by $-u\,d\alpha(H)$ in its root basis and otherwise affects only higher components. This follows from the root group differential and the torus weights, since a positive power $u^i$ applied to a weight $\beta$ contributes at weight $\beta+i\alpha$. Eliminate the positive components in increasing height. Thus one can select $g\in G$ and $H\in\mathfrak t$ with $X=\operatorname{Ad}(g)H$ by bounded-degree geometric equations, using surjectivity of the central map on geometric points.

In the adjoint group the identity component of the reduced stabilizer of $X$ is the conjugate of the standard torus by $g$. It contains that torus and its tangent dimension is at most $r$ by the root decomposition. It is stable under $F_C$ since $A(X)=X$. Its full inverse image on geometric points is $S=gTg^{-1}$, also stable. Thus $g^{-1}C F(g)$ normalizes $T$. Test the finitely many standard Weyl representatives modulo $T$ to obtain its Weyl element $w$. In the coordinates transported to $S$ by $g$, the action of $F_C$ is exactly $W\operatorname{Fr}_q$ for $W=w\gamma$, of bounded order $m$.

## 4. A regular rational element in the twisted torus

Use coordinates on $S$ as above. We want $t\in S^{F_C}$ with no root taking value one and with trivial Weyl stabilizer. Form a bounded list of nonzero characters consisting of the roots and, for each nonidentity Weyl element $v$, a character $\chi-v\chi$ with $\chi$ a basis character moved by $v$. It suffices that every listed character avoid the value one. Then the identity component of the reduced centralizer of $t$ is $S$, by the tangent dimension bound from the root decomposition. Every centralizing element normalizes that component and its Weyl element fixes $t$. Thus $C_G(t)=S$ on geometric points.

Take the coordinates of $t$ to be

$$
N_m(x)=\prod_{i=0}^{m-1}W^i(x^{[q^i]}),\qquad x\in(k_m^\times)^r .
$$

They are $F_C$-fixed. To enforce the tests with a bounded grid, expand $x_j=\sum_{\ell=1}^m b_\ell X_{j\ell}$ in a $k$-basis of $k_m$, using variables in $k$. Then $x_j^{q^i}$ is represented on this grid by the linear form $\sum_\ell b_\ell^{q^i}X_{j\ell}$. All $rm$ forms are independent over the closure by independence of the field embeddings, applied to each basis. In these independent variables each listed character on the norm is a nonconstant Laurent monomial, since its $i=0$ exponents already form a nonzero vector. Clearing denominators in its difference from one gives a nonzero polynomial. Multiply these polynomials and all the linear forms to exclude zeros. The product has bounded degree independent of $q$, as all the integral matrices and exponents come from fixed finite lists. A grid over $k$ larger in each coordinate than that degree therefore supplies the required $t$. The small-field case was covered in Section 1.

## 5. Descent by a section of regular classes

First suppose no two simple roots in the same $\gamma$-orbit are adjacent. This holds for all simple types under consideration except the nontrivial diagram twist of $A_{2a}$. Order the simple roots with each orbit contiguous. Take the section

$$
\mathcal N=\prod_{\alpha\ \mathrm{simple}} x_\alpha(\overline k)\,n_\alpha,
$$

where $n_\alpha$ are the pinned representatives of simple reflections. Since the factors from any one orbit commute and the pinning is preserved, $F(\mathcal N)=\mathcal N$. By [Steinberg's cross-section theorem, Theorem 1.4 and Section 9](https://www.numdam.org/article/PMIHES_1965__25__49_0.pdf), in a simply connected group the section meets each regular conjugacy class in precisely one point.

Find $y_0\in G$ and $z\in\mathcal N$ satisfying $y_0t y_0^{-1}=z$ by geometric equations with the section parameters included. Since $CF(t)C^{-1}=t$, this class is $F$-stable. Uniqueness gives $F(z)=z$ with no Frobenius equation in the geometric search. Put

$$
S_0=C_G(z)=y_0 S y_0^{-1},\qquad
\delta=y_0 C F(y_0)^{-1}.
$$

The torus $S_0$ is $F$-stable. Both $F(y_0)$ and $y_0 C$ conjugate $F(t)$ to $z$, so $\delta\in S_0$. The $F$-product of $\delta$ over $L$ terms telescopes to $y_0 C_L F^L(y_0)^{-1}=1$ when $L$ is divisible by the enlarged period and the field degree of $y_0$. In coordinates transported by $y_0g$, the matrix part of Frobenius on $S_0$ is the Weyl element of $(y_0g)^{-1}F(y_0g)$ composed with $\gamma$, as in Section 3. Apply Section 2 to find $u\in S_0$ with $F(u)=\delta u$. Then

$$
F(u y_0)=u\delta F(y_0)=u y_0 C.
$$

Thus $u y_0$ is the required upstairs solution.

## 6. The odd-dimensional unitary case

For the remaining type $G=\mathrm{SL}_h$ with odd $h=2a+1$ we may bypass Sections 3–5. In standard pinned coordinates extend $F$ to $\mathrm{GL}_h$ by

$$
F(B)=J(B^\dagger)^{-1}J^{-1},\qquad B^\dagger=(B^{[q]})^{\mathsf T},
$$

where $J$ is the symmetric antidiagonal matrix with alternating signs $1,-1,1,\ldots,1$. The alternating signs send each pinned elementary root subgroup to its partner with unchanged parameter apart from Frobenius. Then $F^2(B)=B^{[q^2]}$. Use even $D$ with $C_D=1$. Over $k_D$ find an invertible $Y_0$ satisfying

$$
Y_0^{[q^2]}=Y_0 C F(C).
$$

Indeed the row operator $v\mapsto v^{[q^2]}(C F(C))^{-1}$ has $(D/2)$-th power the identity and Section 1 gives a basis of fixed rows over $k_2$ in the descent sense.

Set $U=F(Y_0)C^{-1}Y_0^{-1}$. Substituting the preceding equation gives $F(U)=U^{-1}$, hence $U$ has entries in $k_2$ and $U^{-1}J$ is Hermitian there. Seek $V\in\mathrm{GL}_h(k_2)$ with

$$
V U^{-1}J V^\dagger=J.
$$

This is equivalent to $F(V)U=V$, so $Y=VY_0$ then satisfies $F(Y)=YC$.

Both nonsingular Hermitian forms can be reduced to the identity by row operations. In each remaining nonsingular summand take a basis row of nonzero norm if available. Otherwise pick two basis rows with nonzero pairing and add to the first a multiple of the second. Some multiplier from a fixed $k$-basis of $k_2$ gives nonzero norm by nondegeneracy of the trace pairing, including in characteristic two. Normalize the row and pass to its orthogonal complement by linear algebra. If $B_1,B_2$ reduce $U^{-1}J,J$ respectively to the identity by congruence, then $V=B_2^{-1}B_1$ works.

For normalization a scalar of any prescribed norm $\lambda\in k^\times$ is obtainable without enumeration of $k$. For a square use a square root in $k$. Otherwise $q$ is odd. Find an element $\mu$ generating the Sylow $2$-subgroup of $k_2^\times$ by the successive root extractions of Section 2. Its norm generates the Sylow $2$-subgroup of $k^\times$, by cyclicity and surjectivity of norm, and is a nonsquare. Multiply $\mu$ by a square root in $k$ of $\lambda/N(\mu)$.

Finally $d=\det Y$ satisfies $d^{q+1}=1$ since $\det C=1$. Thus $B_2^{-1}\operatorname{diag}(d^{-1},1,\ldots,1)B_2$ preserves $J$ by congruence and is $F$-fixed. Left multiplication by this matrix gives a solution in $\mathrm{SL}_h$.

## 7. Complexity and a torsor consequence

There are boundedly many geometric point selections, and field degrees can be combined by taking products of boundedly many polynomial bounds. Successive scalar root lifts take place in the same specified field. The number of lifts is polynomial in the bit lengths of the fields in use. All remaining searches use bounded grids, polynomial-size factor lists, field arithmetic or linear systems of polynomial size. Polynomially many successive calls to a total unambiguous procedure preserve a single successful transcript, since at each call only the unique correct continuation can survive. This proves Theorem 1.

For example, let a free transitive right action on a geometric fiber be compatible with $F$. Given a point $p$ with $F^D(p)=p$ and its transition element $F(p)=p c$, freeness yields $c_D=1$. The point $p y^{-1}$ is $F$-fixed by (1). When the transition is specified by bounded-degree equations of bounded dimension it can be found by the same geometric procedure. This gives an unambiguous rational point relative to the chosen input presentation and point selection rule. It does not assert independence from arbitrary auxiliary choices of $p$.

**Corollary 2.** The same conclusion holds with a fixed equivariant central isogeny
$$
\pi\colon G_{\mathrm{sc}}\times T_1\longrightarrow H
$$
in bounded-degree models, where $G_{\mathrm{sc}}$ is as in the theorem and $T_1$ is a torus of fixed dimension with Frobenius as in Section 2, using a fixed finite list of integral matrices. For the output field take a period multiple also divisible by the order of the torus matrix and the diagram order upstairs. This includes intermediate semisimple quotients equipped with their induced ordinary Frobenius.

**Proof.** Lift the input to a geometric point $C$ of the product by solving the equations of $\pi$. Take a multiple $D'$ of $D$ divisible by the upstairs field degree and both automorphism orders. Then $F^{D'}(C)=C$ and $C_{D'}$ belongs to the geometric kernel of $\pi$. Its order is bounded by the fixed isogeny degree. Multiplying $D'$ by the factorial of that bound kills the product by repetition. Solve in the two factors by Theorem 1 and Section 2, then project. The answer downstairs is $F^D$-fixed by (1), so it is defined over the indicated output field, using the equivariant split models over the base field. $\square$
