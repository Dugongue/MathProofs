# Marking Lie type factors of bounded rank without a presentation

## 1. Interface

Let $\mathbf G$ be simple simply connected over $\overline{\mathbb F}_p$ of absolute rank $r\le8$, with fixed pinning. For a standard Steinberg endomorphism $F$ put
$$
 L=\mathbf G^F,\qquad Z=Z(\mathbf G)^F,\qquad S=L/Z.
$$
Use the cases with $L$ perfect and $S$ simple. The finitely many small exceptions requiring different covers, derived groups or exceptional isomorphisms can be treated by fixed finite tables. One need not identify $L$ with the universal central extension at an exceptional Schur multiplier. See [Steinberg, Lectures on Chevalley Groups, §§10–13](https://www.math.utah.edu/~ptrapa/math-library/steinberg/steinberg-yale-notes.pdf) and the [Atlas, introductory tables](https://gaetan.chenevier.perso.math.cnrs.fr/ALG1/ATLAS.pdf).

**Theorem.** The following operations have polynomial cost with uniquely checked arithmetic transcripts. The size parameters include explicit field degrees, bit lengths of field orders and the dimensions of the modules being checked. The rank bound is constant.

1. Construct generators, order and center of $L$, faithful matrix models of $S$ and $\operatorname{Aut}(S)$, lifts and a list of outer representatives acting on $L$.
2. On a graded vector space in characteristic $p$, verify that proposed generator images give a semisimple representation of $L$ and evaluate arbitrary elements in that representation. No multiplicity is introduced by choices of equivalent modules or bases.
3. For sufficiently large primes $\ell\ne p$ construct Sylow parameters and their weights on verified modules. Only the Lang solution in Section 7 has a choice, with its multiplicity stated there. No primitive $\ell$-th root is required.

These assertions include triality, the Suzuki groups and both Ree families. The second assertion does not test arbitrary extensions of simple modules. We evaluate algebraic root words on verified modules. The root factors need not belong individually to $L$. This avoids any short finite presentation hypothesis for the small Ree groups.

## 2. Fields and finite fibers

Fix all orders used to choose bases, pivots and first representatives. Use complete sorted factorization transcripts checked by products, primality and finite field irreducibility. To obtain extension degree $d$ over the prime field, build separately each prime power degree $b^a$ exactly dividing $d$. For $b=p$ use successive Artin–Schreier extensions, choosing the first prime field basis vector with nonzero absolute trace as the right hand side of $X^p-X=c$. Trace is surjective and the polynomial is irreducible since Frobenius over the current field translates a root by a nonzero element of the prime field. Here $p\le d$.

For $b\ne p$ put $e=b-1$ for odd $b$ and $e=2$ for $b=2$, and put $v=\nu_b(p^e-1)$. Adjoin a primitive $b$-th root by the first irreducible factor of the prime cyclotomic polynomial and successively take $b$-th roots by the first irreducible factor at each step. Stop at order $b^{v+a}$. The degree $\operatorname{ord}_{b^{v+a}}(p)$ is divisible by $b^a$ and at most $eb^a$ by the binomial valuation formula applied to $p^e$ (which is $1$ modulo four if $b=2$). Take the $p^{b^a}$-Frobenius fixed subfield. Combine coprime degrees by tensor products. Each comparison of fields here concerns a bounded number of degrees and can use their least common multiple and the first roots of supplied defining polynomials. For simultaneous operations one can instead use [the compatible field conventions](../TensorIsomorphismSPPAudit/fields.md).

**Finite fibers.** In a fixed number of variables, given polynomially many equations of polynomial degree with a finite geometric zero set, possibly empty, one can list every solution in a specified finite field by unique transcripts in polynomial size. A bounded number of inequations can use inverse variables. Homogenize with a variable $z$. For each original variable $x$ the homogeneous ideal contains a nonzero polynomial in $x,z$ alone. Indeed the affine ideal contains a nonzero univariate eliminant by the Nullstellensatz, and homogenizing a representation gives one after a possible power of $z$. Use lexicographic order eliminating all other variables. By [Dubé's degree bound](https://doi.org/10.1137/0219053), such an eliminant occurs in polynomial degree at fixed variable count. Find it by row reduction on the monomial multiples of the homogenized generators in each degree up to that bound. A homogeneous relation needs only multiples of its own degree. Specialize $z=1$, factor the nonzero polynomial and retain linear roots. Test the Cartesian product for all coordinates. This argument permits inseparability.

## 3. Generators, order and lifts

Write $\mathbf T,\mathbf U^\pm,x_\alpha$ for the pinned torus, the opposite unipotent groups and the root maps. In ordinary cases take $F=\gamma\mathrm{Fr}_{p^f}$ for a pinned diagram map $\gamma$, possibly the identity. For special twists use the special isogeny $\tau$ with $\tau^2=\mathrm{Fr}_p$, and $F=\tau\mathrm{Fr}_{p^a}$, $f=2a+1$. This applies to $B_2,F_4$ in characteristic two and $G_2$ in characteristic three. Write
$$
 F x_\alpha(t)=x_{\rho\alpha}(\epsilon_\alpha t^{q(\alpha)}).
$$
In ordinary cases $q(\alpha)=p^f$. In special twists $q(\alpha)=p^{a+1}$ on short roots and $p^a$ on long roots, with the exponent attached to the source root. The special maps are those of [Steinberg, Automorphisms of finite linear groups, §§2–3](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/16023F257E0F21D57873B1450E9F15E4/S0008414X00010245a.pdf/automorphisms-of-finite-linear-groups.pdf). Write $F^d=\mathrm{Fr}_{p^b}$, where $d$ is the diagram order and $b=df$ in ordinary cases, while $d=2,b=f$ in special twists. All elements of $L$ are defined over $E=\mathbb F_{p^b}$.

The finite set of types allows fixed integral Chevalley matrices on fundamental Weyl modules, reduced modulo $p$. Their dimensions are constants. Their direct sum is faithful on geometric points since the kernel is central by simplicity and the fundamental characters separate the center. Every element has unique coordinates in one algebraic Bruhat cell
$$
 u\,t\,n_w\,v,\quad u\in\mathbf U^+,\quad t\in\mathbf T,\quad
 v\in\mathbf U_w=\mathbf U^+\cap n_w^{-1}\mathbf U^-n_w .
$$
Take fixed signed Weyl lifts and an ordered product of root groups in each unipotent part. The simple coroots give torus coordinates. The expressions have bounded degree in boundedly many variables after including inverse torus coordinates. Section 2 recovers the coordinates of a supplied matrix or rejects it. The charts are split over the prime field, so rational matrices in the algebraic group have rational coordinates. Test $F$-fixity by evaluating $F$ on the recovered word, keeping large Frobenius exponents out of the elimination problem.

**Fixed unipotents.** On positive roots put arrows from $\alpha,\beta$ to each $\delta$ occurring with a nonzero coordinate in the commutator of $x_\alpha(s),x_\beta(t)$ for some $s,t$ and some collecting order of the positive root groups. This is a fixed finite test by polynomial identities over the algebraic closure. Every such $\delta$ has larger ordinary height than either source by the Chevalley commutator formula and collection. Allowing every order makes the arrow relation invariant under $\rho$, since $F$ maps root groups bijectively on geometric points. Filter by longest incoming path length, retaining roots with length at least the given threshold. Each retained set generates a normal subgroup whose commutators with the full unipotent group lie one step deeper. Successive layers are the additive groups of the indicated root coordinates. These claims follow by collecting root factors since every interchange contributes only deeper terms. Use the same construction on the negative side.

On each layer $F$ is a signed permutation with Frobenius powers, linear over $\mathbb F_p$. Lift a fixed prefix through the next layer by solving the affine equation for its correction with linear part $F-1$. Over the algebraic closure this map is surjective because each cycle reduces to a polynomial $cX^{p^j}-X$ with $c\ne0$ and $j>0$. Every resulting fixed prefix is defined over $E$ by $F^d=\mathrm{Fr}_{p^b}$ and uniqueness of its coordinates. Hence prime field linear algebra over $E$ suffices. Take the row-reduced solution with free coordinates zero. Lift a basis of fixed vectors of each layer through all remaining layers. The resulting lists generate $(\mathbf U^\pm)^F$ by the successive quotient argument. Together they generate $L$ by [Steinberg, §11, Lemma 64](https://www.math.utah.edu/~ptrapa/math-library/steinberg/steinberg-yale-notes.pdf#page=190).

The order follows from [Steinberg, Theorem 35 and Lemma 65](https://www.math.utah.edu/~ptrapa/math-library/steinberg/steinberg-yale-notes.pdf#page=196). Equivalently, sum the cell counts $|(\mathbf U^+)^F|\,|\mathbf T^F|\,|\mathbf U_w^F|$ over the $F$-stable Weyl elements. A fixed Weyl lift exists by Lang's theorem on the torus. Restricting the filtration to the cell root set counts $\mathbf U_w^F$. The torus order is the prime-to-$p$ part of the absolute determinant of $F^*-1$ on its character lattice.

Find the geometric center $C$ by $\alpha(t)=1$ for the simple roots and take $Z=C^F$. The Cartan determinant is bounded, so this uses only roots of bounded orders and Smith form. For $E_6,E_7$ the geometric center orders on points are the prime-to-$p$ parts of three and two. For $E_8,F_4,G_2$ the center is trivial. For $D_4$ in odd characteristic triality permutes the three nonidentity central elements, giving trivial fixed center in $^3D_4$. The center on points for $B_2$ in characteristic two is trivial as well.

Represent $S$ by conjugation on the direct sum of the individual endomorphism spaces of the fundamental Weyl modules. An element acting trivially is scalar on each module of the faithful original representation and therefore central. Fibers in the Bruhat charts have at most $|C|$ points. List lifts over $E$, test $F$-fixity and choose the first. This also tests membership in the represented $S$.

## 4. Canonical irreducible modules

Use [Steinberg, Theorems 41 and 43](https://www.math.utah.edu/~ptrapa/math-library/steinberg/steinberg-yale-notes.pdf#page=237). The irreducibles over the algebraic closure are precisely the restrictions of the simple rational modules of highest weight
$$
 \lambda=\sum_i a_i\omega_i,\qquad 0\le a_i<q(\alpha_i),
$$
without repetition. Here $\omega_i$ are fundamental weights. Thus for a special twist there are $a+1$ base-$p$ digits allowed on a short root and $a$ on a long one. The ordinary graph twists, including triality, have $f$ digits on each root. Write $\lambda=\sum_j p^j\lambda_j$ by these digits. The rational module is the tensor product of the restricted-digit modules twisted by $\mathrm{Fr}_{p^j}$. This uses the ordinary tensor product theorem on the algebraic group before restriction.

Let $n$ bound the dimension. Each coefficient $c$ in a restricted digit satisfies $c+1\le n$ for any constituent that can occur. Indeed the highest vector for that simple root generates a nonzero quotient of the rank-one Weyl module of weight $c<p$, which is simple. Equivalently the rank-one raising and lowering operators give all $c+1$ distinct weight vectors since the binomial coefficients $\binom ci$ are nonzero modulo $p$. Reject larger digits. The number of possible whole weights can be large. Only a sorted list of the actually proposed constituents of total dimension at most $n$ is needed.

Here are explicit matrices for a digit $\mu=\sum_i c_i\omega_i$. Let $V_i$ be the fundamental Weyl module with highest vector $v_i$, in a fixed weight basis. In
$$
 D=\bigotimes_i\Gamma^{c_i}V_i,\qquad
 \Gamma^j V=(V^{\otimes j})^{\mathfrak S_j},
$$
take the tensor of the $v_i^{\otimes c_i}$. This is a highest vector with a one-dimensional top weight space. Use orbit sums of words of each multiplicity as bases of the divided powers. They have dimension $\binom{\dim V+j-1}{j}$, polynomial since the original dimensions are fixed. For a matrix $A$, the coefficient from multiplicity $\nu$ to multiplicity $\eta$ is the coefficient of $X^\nu$ in
$$
 \prod_i\left(\sum_j A_{ij}X_j\right)^{\eta_i}.
$$
Indeed fix a single output word of multiplicity $\eta$ and sum over all input words of multiplicity $\nu$. This formula never divides by a factorial. It remains valid on polynomial root matrices, whose degrees grow at most linearly in the digit sizes. There are boundedly many variables and tensor factors per digit.

Generate the submodule $D_0$ from the top vector by closing under every coefficient of every one-parameter root matrix. This is equivalent to closure under the root groups over the algebraic closure, by polynomial identity. Let $\pi$ select the top coordinate. On $D_0^*$ close $\pi$ under right multiplication by the same matrices of coefficients restricted to $D_0$. Take the annihilator $D_1$ of this span in $D_0$. It is the largest submodule contained in $\ker\pi$. Any proper rational submodule lies in that kernel, since the torus weight decomposition would otherwise give the top vector and hence all of $D_0$. Consequently $D_0/D_1$ is exactly the required simple rational module. Compute bases weight by weight and take fixed echelon quotients. All those operations use polynomial dimensions at fixed rank. No interpolation on the points of a small finite root group is used.

Form the tensor product across digits, stopping if its dimension exceeds $n$. Evaluate by the Bruhat word of Section 3, applying Frobenius by repeated powering to the digit matrices. Record the torus characters as integer vectors, adding the digit weights with factors $p^j$. Their bit lengths are polynomial. The method works in characteristics two and three without requiring a semisimple Lie algebra or a simple fundamental Weyl module.

## 5. Verifying proposed images

Let $a_1,\ldots,a_m$ be the generating list and let $A_1,\ldots,A_m$ be the proposed invertible matrices on $V$. Work over a common extension containing the given matrix field and $E$. For each distinct proposed weight compute the whole linear space
$$
 D_\lambda=\{B:M_\lambda\to V\mid A_iB=B M_\lambda(a_i)\text{ for all }i\},
$$
where $M_\lambda$ is the module just constructed. Require each space to be nonzero and the natural map
$$
 \bigoplus_\lambda M_\lambda\otimes D_\lambda\longrightarrow V,\qquad
 v\otimes B\longmapsto Bv
$$
to be an isomorphism.

This check is meaningful before the matrices have been proved to satisfy any relations. If it passes they are simultaneously conjugate to a direct sum of genuine representations on a generating list, so they extend to exactly one representation, semisimple over the algebraic closure. Conversely a semisimple representation passes by the restriction theorem and Schur's lemma after extension to the algebraic closure. The spaces of linear solutions and the rank of the map commute with field extension, so the indicated finite field already suffices. Every irreducible on the list is now an actual constituent and none can be omitted. With a strictly sorted list and echelon bases there is only one transcript. A nontrivial action is detected on the generators, and since $L$ is perfect and $L/Z$ simple, its kernel in that case is central.

For any specified $x\in L$, conjugate the direct sum of $M_\lambda(x)\otimes1$ by the verified map. The result is defined over the original field because $x$ is a product of the generators and the representation extends their assigned images. This proves evaluation without having to find that particular product. For several commuting factors the separate tests suffice for a representation of the direct product after also testing cross commutation. Its kernel when each factor acts nontrivially is contained in the product of the centers, by taking commutators with one factor at a time.

In particular one may guess a unique lift modulo the center by the convention of Section 3 and evaluate it on every graded constituent. To check an asserted outer action use the same evaluation on the images of the generators. These statements about the graded space do not, by themselves, certify the relations among arbitrary lifts through a nontrivial unitriangular kernel.

## 6. Outer representatives and a faithful automorphism model

By the [automorphism theorem for split groups](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/16023F257E0F21D57873B1450E9F15E4/S0008414X00010245a.pdf/automorphisms-of-finite-linear-groups.pdf) and [Steinberg, §11, Theorem 36 for twisted groups](https://www.math.utah.edu/~ptrapa/math-library/steinberg/steinberg-yale-notes.pdf#page=202), it suffices to use the following representatives and their indicated products.

* Use the powers of prime field Frobenius up to the period $b$ on $E$. In split type include the pinned diagram symmetries, in particular all six in type $D_4$, and the length-exchanging graph maps for split $B_2,F_4$ in characteristic two and $G_2$ in characteristic three. The square of the latter map is a field map. On the graph twisted types the defining diagram twist is already a field power on the fixed group, as is the special map on the Suzuki and Ree groups.
* For diagonal automorphisms use conjugation by $t\in\mathbf T$ satisfying $t^{-1}F(t)=z$ for each $z\in C$. This normalizes $L$. The image in the adjoint group of a lift of an inner-diagonal automorphism is fixed by $F$, so its lift $g$ has $g^{-1}F(g)\in C$. With the same right hand side, $gt^{-1}\in L$. Thus the list covers all diagonal classes.

For the torus equation use Smith form on the bounded rank exponent matrix of $F-1$. It is nonsingular over $\mathbb Q$ since $F^d$ is a nontrivial scalar power on the torus. Each resulting equation is $u^m=c$ for $c$ of bounded order. Keep the prime factors of $m$ that divide $|c|$, first inverting the remaining factor modulo $|c|$, and take successive roots of those bounded prime degrees. For instance if $m=m_0m_1$ and $\gcd(m_0,|c|)=1$, solve $u^{m_1}=c^{m_0^{-1}\bmod |c|}$. Use $u=1$ for $c=1$. These choices fit in a bounded extension of $E$. Indeed iteration gives $t^{-1}F^d(t)\in C$, so $t^{p^b-1}\in C$. A further bounded power of $F^d$ fixes all solutions because $F^d$ permutes the finite center. More explicitly, iterate by the order of that permutation and then by the exponent of $C$. The Smith coordinate change preserves this field bound. An $m$-th root in this field has a projection to the primary parts supported on the primes dividing $|c|$ that still solves the equation. On those parts the removed exponent $m_0$ is invertible. The successive small roots can therefore be chosen inside this field. At each prime step use a root of the required primary order, or process one primary component separately, keeping other components by inversion of the prime exponent. All primary roots of a given order have the same remaining divisibility in a cyclic field group. Use the first eligible root by complete factorization. Each diagonal action and each field or graph action now evaluates on actual words in $L$.

**Inner recognition.** For proposed images of the standard generators in $S$, solve for a conjugating element in the algebraic Bruhat charts by the conjugation equations in the faithful model of $S$. The geometric solutions, if any, differ by central elements. To see this, centralization modulo $C$ gives a homomorphism $L\to C$ by commutators, which is trivial by perfectness. A geometric element centralizing $L$ acts by a scalar on each fundamental *simple* rational module by the restriction theorem and Schur's lemma. These weights are allowed when $q(\alpha)>1$ for every simple root, with the excluded smallest twists covered by the finite exceptions. Their direct sum is faithful on points by the same central character argument as before. The element is therefore central in $\mathbf G$. Section 2 now lists the finite fibers. Retain $F$-fixed lifts. A successful inner test gives a unique element of $S$.

Run this test on quotients of the proposed automorphisms and keep the first in each outer class, with identity first. The list has polynomial length. For a general action on generators, trying the list and extracting the inner remainder gives either rejection or its unique coordinates. Lifts of these actions to $L$ are unique when they exist, since their pointwise quotient on $L$ is then a homomorphism to $Z$. The constructions above supply them.

Finally let $R$ be the faithful matrix model of $S$, and $\sigma_i$ the chosen representatives of $\operatorname{Aut}(S)/S$ identifying $S$ with the inner automorphisms. On one copy of $R$ for each representative, send block $i$ to block $j$ by $R(s)$ when
$$
 \alpha\sigma_i=\sigma_j\operatorname{Inn}(s).
$$
This is the induced representation and is faithful by considering the identity block. To test a matrix in this model, read that block column, recover its proposed $s$ by Section 3 and recompute the entire matrix using the inner tests. This works without treating a length-exchanging map as a linear transformation on a particular small simple module.

## 7. Large prime Sylow parameters

Let $\ell\ne p$ be prime larger than $b$, the Weyl group order, the center order and the bounded periods used below. The periods depend only on the bounded root data and diagram orders. We use the [Lang–Steinberg theorem](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/overgroups-of-regular-unipotent-elements-in-reductive-groups/99D457DF5A074C0C691F9DFB35A5FB92) for connected groups with a Steinberg endomorphism.

**Torality.** A Sylow $\ell$-group $P\le L$ lies in an $F$-stable maximal torus. Here is a proof valid also for the special twists. Work in a connected reductive $F$-stable group $\mathbf H$ of full rank containing $P$, starting with $\mathbf G$. Its Weyl group embeds in the original Weyl group by using a common maximal torus. If $P$ is central choose an $F$-stable maximal torus of $\mathbf H$ by Lang's theorem. Otherwise choose $x\in P$ noncentral in $\mathbf H$ and central modulo $P\cap Z(\mathbf H)$ in the quotient of $P$ by that subgroup. For $y\in P$ one has $yxy^{-1}=zx$ with $z$ central of $\ell$-power order. A maximal torus containing $x$ also contains $z$. Thus $x,zx$ are conjugate by a Weyl element $w$, by conjugacy of maximal tori in the connected centralizer of $zx$. Iterating gives $z^{|w|}=1$ where $|w|$ denotes element order. Hence $z=1$.

The component group of the centralizer of $x$ has order dividing the Weyl group order. Each component has a representative normalizing the chosen torus by the same conjugacy argument, and the torus is in the identity component. Thus $P$ lies in $C_{\mathbf H}(x)^\circ$, an $F$-stable connected reductive group of full rank and smaller dimension. Here we use the standard centralizer theorem for semisimple elements, equivalently the root subgroup description with roots taking value one on $x$. Induction proves the claim.

For $w$ in the Weyl group let $n_w$ be the fixed signed lift and put
$$
 \phi_w(t)=n_w F(t)n_w^{-1}\quad(t\in\mathbf T).
$$
If $g^{-1}F(g)=n_w$ then $g\mathbf T g^{-1}$ has fixed torus $g\mathbf T^{\phi_w} g^{-1}$. Conversely for any stable conjugate the transporter yields $g^{-1}F(g)\in N(\mathbf T)$, and its torus part does not affect the action on $\mathbf T$. Lang's theorem gives a solution for every $n_w$. Choose the first $w$ for which the $\ell$-part of $|\det(\phi_w^*-1)|$ equals $|L|_\ell$. Torality proves existence, and the determinant gives the correct $\ell$-part by Smith form. Since $\ell\nmid |Z|$, this also gives a Sylow subgroup of $S$.

**Period and parameters.** The signed Weyl lifts lie in a fixed finite extension of the Weyl group by a subgroup of the two-torsion in $\mathbf T$, generated by the standard root reflection lifts. Their $F$-images lie there too by the pinned root formulas. Consequently there is a bounded multiple $D$ of $d$ with
$$
 n_w F(n_w)\cdots F^{D-1}(n_w)=1 .
$$
For example the product of the first $d$ terms is fixed by $F^d$ because the lifts have prime field coordinates. Take $D$ to be $d$ times the order of that product. Then $F^D=\mathrm{Fr}_{p^m}$ for $m=bD/d$, every Lang solution lies in $\mathbf G(\mathbb F_{p^m})$, and $\phi_w^D$ acts on the torus by $p^m$. In particular $\ell\nmid Dm$ under our size convention.

If the $\ell$-part is trivial use an empty parameter list. Otherwise set
$$
 a=\nu_\ell(p^m-1)=\nu_\ell(p^{\operatorname{ord}_\ell(p)}-1).
$$
The equality holds because the order divides $m$ and $\ell\nmid m$. On the $\ell$-primary points of the split torus over $\mathbb F_{p^m}$, identified by coordinates with $(\mu_{\ell^a})^r$, $\phi_w$ acts by the corresponding integral exponent matrix $A$ on columns of parameters. The fixed subgroup is the image of the idempotent
$$
 D^{-1}(I+A+\cdots +A^{D-1})\pmod{\ell^a}.
$$
Indeed $A^D=I$ on these coordinates. Its image is a free direct summand over the local ring $\mathbb Z/\ell^a$. Choose a basis by selecting columns independent modulo $\ell$ that span the reduced image, then lifting the same columns. This works by also selecting a basis for the complementary idempotent, since the combined determinant is a unit. Write the image basis as the columns of $B$, of size $r\times u$. The monomial map
$$
 (z_1,\ldots,z_u)\longmapsto
 \left(\prod_{j=1}^u z_j^{B_{ij}}\right)_{i=1}^r
$$
is an isomorphism from $(\mu_{\ell^a})^u$ onto the desired Sylow parameter group. This uses exponents alone. Neither the proof of freeness nor the construction chooses a generator of $\mu_{\ell^a}$.

**Weights and multiplicity.** A weight row $\chi$ from Section 4 restricts to $\chi B$ modulo $\ell^a$. Conjugate the weight basis by the rational module evaluated on the chosen $g$ and then apply the verified isotypic isomorphism. The resulting exponent rows give the characters on the concrete module after scalar extension. This use of $g$ is legitimate even when $g\notin L$, since the individual proved models extend to $\mathbf G$. The represented group element for a parameter $t$ is evaluated on $gtg^{-1}\in L$. In a nontrivial verified action the restricted weights span modulo $\ell$, since a missing direction would give an element of order $\ell$ in the kernel, which is central of order prime to $\ell$.

For fixed $n_w$ the Lang solutions form a left $L$-torsor. They are preserved by right multiplication by the parameter group because $\phi_w(t)=t$. This action is free. When counting with the Lang coordinate retained there are $|L|$ choices, and with one representative per such right orbit there are $|L|/\ell^{au}$, prime to $\ell$. The latter assertion concerns an actual orbit normalization. The raw choices of $g$ are not unique arithmetic transcripts. In particular the construction does not replace the Lang equation by an assumed deterministic selection of a rational point.

## 8. Boundary of the construction

The mechanisms used here are the fixed-rank bound on the sizes of divided powers of fundamental modules, the algebraic highest weight classification including the two different digit lengths in the special twists, and the explicit multiplicity of torus transports. For growing rank the elementary divided power bound no longer suffices. The corresponding classical groups require [the growing-rank construction](algebra.md). The argument here concerns verification and evaluation of marked simple factors. The existence and normalization of the markings of a general matrix group are separate steps.
