# Almost all rational invariants in the Frey–Mazur problem

Write $H(a/b)=\max(|a|,|b|)$ in relatively prime integers and $h=\log H$. We count rational $j$-invariants. Every quadratic twist at a given invariant is included in the assertion.

**Theorem 1.** Assume the frame inequality specified in Section 1. For every $\epsilon>0$ the number of $j\in\mathbf Q$ with $H(j)\le X$ for which there exist elliptic curves $E,E'/\mathbf Q$ and a prime $p>17$ satisfying
$$
j(E)=j,\qquad E[p]\simeq E'[p]\ \text{over }G_{\mathbf Q},
\qquad E\text{ and }E'\text{ are not }\mathbf Q\text{-isogenous}
\tag{1}
$$
is $O_\epsilon(X^{1+\epsilon})$.

There is **no height restriction on the second curve**, and the exceptional set is simultaneous for all $p>17$. The total number of rational invariants up to $X$ has order $X^2$. This proves a conditional density-one form of [ProofAtlas 191](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). The order by $j$-height is essential to the stated counting assertion. The result leaves open the possibility of exceptional pairs.

We also prove an unconditional estimate on the varying modular surfaces. Write $t=j/1728$ and $s=j'/1728$. A projective identification means one induced by a linear isomorphism on the two geometric $p$-torsion spaces up to scalar, invariant under Galois. It descends to the parameters $t,s$ independently of quadratic twists.

**Theorem 2.** Fix positive constants $A,B$ and $\epsilon$. For some $p_0=p_0(A,B,\epsilon)$ the number of triples $(p,t,s)$ with
$$
p_0<p\le(\log X)^A,\qquad H(t),H(s)\le X^B,\qquad
t,s\in\mathbf Q\setminus\{0,1\}
$$
admitting a projective identification, with the two curves **not geometrically isogenous**, is $O_{A,B,\epsilon}(X^\epsilon)$.

For an earlier unconditional density estimate with a restricted second height, see Santiago Pineda Montoya, [Torsion maps, congruence levels and the Frey–Mazur problem for abelian varieties](https://hexagonmath.org/pdf/2612.02301v1), Theorem G and Section 47. The radical estimate preceding Theorem G is directly relevant to Section 2 below. Corollary 18.8 there also states the implication from weak Bombieri–Lang to a uniform but unspecified prime cutoff. We give a separate counting argument. See also [Uniform fibres from the ramified primes of projective torsion](../ProjectiveFibres/ProjectiveFibres.md) for the local argument.

The proof uses a torsion sum with height polynomial in $p,H(t),H(s)$ and degree of order $p^3$ over the parameter plane. Two applications of the determinant method yield Theorem 2. For Theorem 1 the frame inequality bounds the height of the second curve and handles the finitely many fixed surfaces. It is the only conjectural input used here.

## 1. Two consequences of the frame inequality

We assume the ordinary mathematical interpretation over $\mathbf Q$ of [AbcNumberFields.Points.framesTower](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/AlgebraicPoints/Main.lean#L20-L29). For clarity the following is the needed form, from [FrameStatements](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/AlgebraicPoints/FrameStatements.lean#L12-L21), the [tangent conditions](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Vojta/Effective/Statement.lean#L10-L16), and [frameSum](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Vojta/WeakDiscriminant/Statement.lean#L23-L27).

Take independent variables $x_1,\ldots,x_r$, with auxiliary coordinates determined by fixed integral polynomial equations whose Jacobian in those auxiliary coordinates is invertible. At rational points write $z$ for the list of all coordinates and differentiate implicitly in the $r$ independent directions. At each place $v$ select $r$ coordinates $u_{1,v},\ldots,u_{r,v}$ with nonzero logarithmic determinant
$$
J_v=\det\left(\frac{\partial u_{i,v}/\partial x_j}{u_{i,v}}\right)_{i,j}.
$$
Outside a fixed proper closed subset of the independent coordinate space, for any $\eta>0$ one has
$$
\sum_v\log|J_v|_v
-\sum_{\ell:\,\exists i,\ |u_{i,\ell}|_\ell\ne1}\log\ell
\le \eta\sum_j h(z_j)+O(1).
\tag{2}
$$
The exceptional subset and constant may depend on the fixed equations and $\eta$. Indeed one chooses the size parameter sufficiently large. The bounded-degree, bounded-coefficient [exceptional polynomials](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Vojta/Effective/Bound.lean#L19-L26) then form a finite family.

**Three marked points.** Write $R(t)$ for the sum of $\log\ell$ over primes where $t$ reduces to $0,1,\infty$. For $t\ne0,1$, use $x=t$ and auxiliary coordinate $1-t$, selecting the one of smaller absolute value at each place. The product formula gives $\sum_v\log|J_v|_v=h([t:1-t])\ge h(t)-\log 2$. Thus for every $\delta>0$,
$$
(1-\delta)h(t)\le R(t)+O_\delta(1).
\tag{3}
$$
The exceptional polynomial in one variable contributes only finitely many values.

**General type.** Inequality (2) also implies that rational points on any positive-dimensional smooth projective geometrically integral variety $Y/\mathbf Q$ of general type are not Zariski dense. Here are details to specify this use of the source. Embed $Y$ projectively with hyperplane bundle $\mathcal H$. By bigness choose a nonzero rationally defined section of $mK_Y-\mathcal H$ for some $m>0$. Multiplying by the homogeneous coordinates gives regular pluricanonical sections $\theta_i$. Take a separating transcendence basis $x_1,\dots,x_r$ for the function field and write
$$
\theta_i=f_i(dx_1\wedge\cdots\wedge dx_r)^{\otimes m}.
$$
Off a proper closed set the projective tuple of $f_i$ gives the original embedding.

On each affine coordinate chart include as auxiliary functions the affine coordinate ratios that are nonconstant and their translates by one. These finitely many functions are algebraic over $\mathbf Q(x_1,\ldots,x_r)$. Take one cleared separable equation for each, giving the required invertible diagonal Jacobian on an open set. Their heights and the heights of the $x_j$ are $O(1+h_Y(P))$ by fixed rational-function expressions, where $h_Y$ is projective height. All exceptional loci so far may be removed once. In particular the preimage of a proper closed subset of the independent variables is proper by dominance on the domain of definition.

At each place choose a chart with dividing coordinate of maximal absolute value. There the $\theta_i$ are finite sums of products of $m$ wedges of affine coordinate differentials with regular coefficients. Indeed the differentials of the coordinates generate the cotangent module on the affine chart. The coefficients are represented by fixed polynomials, hence bounded by constants $C_v$ equal to one almost everywhere. At each finite place translate each affine coordinate by one if needed to make it a unit. Differentials do not change. At infinity choose between the two translates avoiding zero, with absolute value at most two. Thus, increasing the finitely many constants as needed,
$$
\max_i|f_i(P)|_v\le C_v|J_v|_v^m
$$
by taking the largest nonzero logarithmic determinant among the available wedges. Each selected determinant uses unit coordinates at finite places. If all the $\theta_i$ vanish at $P$ we have already excluded that point. Applying (2) gives $h_Y(P)\le m\eta C(1+h_Y(P))+O_\eta(1)$ with $C$ fixed before choosing $\eta$. For sufficiently small $\eta$ this bounds height. Northcott's theorem proves the claimed nondensity.

## 2. Bounding the partner and the prime

We may discard the finitely many rational CM invariants in the first coordinate. If $j'\ne0,1728$, each prime $\ell\nmid6p$ of projective ramification for the second curve occurs in $R(t)$ by (1). At every other $\ell\nmid6p$ where $s$ meets $0,1,\infty$, the corresponding multiplicity is at least $3,2,p$, respectively.

For convenience, these local statements follow from the Tate curve at a pole, where projective inertia acts through the Kummer character of the Tate parameter of valuation $-\operatorname{ord}_\ell j'$. The potential quadratic twist is scalar. At integral $j'$ scale a short equation to good reduction by $u^{12}=\Delta$. Integrality follows from $c_4^3=j'\Delta$ and $c_6^2=(j'-1728)\Delta$. Inertia acts on the new special fibre by scaling with the square and cube of $\sigma(u)/u$ up to inversion. Projective triviality forces its action on $p$-torsion to be scalar of determinant one, hence a sign. Good reduction preserves the torsion, and a point with both coordinates nonzero forces the scaling ratio to be that sign. Reduction is injective on twelfth roots of unity. Thus $6\mid\operatorname{ord}_\ell\Delta$, giving the two divisibilities. If both $j'$ and $j'-1728$ are units, those identities force $6\mid\operatorname{ord}_\ell\Delta$, so $u^2$ is unramified and inertia is projectively trivial. The same reasoning applies to $t$.

Writing $s=a/b$ in lowest terms, charge the three kinds of unramified hits to $a,b-a,b$ with weights $1/3,1/2,1/p$. We obtain
$$
R(s)\le R(t)+\log(6p)+(5/6+1/p)h(s)+O(1).
$$
Since $R(t)\le3h(t)+O(1)$, (3) with $\delta=1/100$ gives
$$
h(j')\ll 1+h(j)+\log p.
\tag{4}
$$
For $j'=0,1728$ the bound is immediate.

The [Masser–Wüstholz isogeny theorem in Gaudron–Rémond form](https://math.uni.lu/nt/summerschool2018/Lombardo-AV-notes.pdf) (Theorem 10.1 there) gives a rational isogeny from $(E\times E')/\Gamma$ back to $E\times E'$ of degree at most a fixed polynomial in $1+h(j)+h(j')$. Here $\Gamma$ is the graph of the isomorphism in (1). We use additivity of stable Faltings height on products and the upper bound in [the comparison with $j$-height](https://arxiv.org/abs/1611.01094). Composing with the quotient gives an endomorphism over $\mathbf Q$ of degree $p^2$ times that degree. Since the curves are not rationally isogenous, this endomorphism is a pair of integer multiplications. Each integer is divisible by $p$ since it kills its projection of $\Gamma$. Thus the composite degree is at least $p^4$.

It follows from (4) that $p\ll(1+\log X+\log p)^C$ for an absolute $C$. Absorb the logarithm of $p$ by taking $p$ large, or use $p^{1/C}\gg\log p$ with an arbitrarily large implied constant eventually. For some fixed $A,B$, all pairs in (1) with $X$ large therefore satisfy
$$
p\le(\log X)^A,\qquad H(t),H(s)\le X^B .
\tag{5}
$$
Neither the twist parameters nor a height bound on them enters this argument.

## 3. The modular surface and a low-height function

We now work unconditionally. Over $U=\mathbf A^1\setminus\{0,1\}$ take the family
$$
E_t\colon\quad y^2=x^3-3t(t-1)x-2t(t-1)^2 .
$$
Its invariant is $1728t$. For the two families over $U^2$ the finite étale scheme of projective linear identifications of the $p$-torsion has two geometric components, distinguished by the square class of the Weil pairing multiplier. Both are defined over $\mathbf Q$. Indeed the multiplier square class is invariant under Galois. Over $\mathbf C$ the projective monodromy of each family is $G=\operatorname{PSL}_2(\mathbf F_p)$ by the standard description of $X(p)\to X(1)$, and over $U^2$ the monodromy is $G\times G$. The two orbits correspond to the two cosets of $G$ in $\operatorname{PGL}_2(\mathbf F_p)$, acted on by left and right translations. The components are the open parts of the modular diagonal quotient surfaces $Z(p)$ described by [Bakker and Tsimerman, §§1–2](https://benjamin-bakker.github.io/frey.mazur.pdf).

For a cyclic subgroup $D$ of order $p$ and $1\le a\le3$ put
$$
U_{a,D}(t)=\sum_{P\in D\setminus\{0\}}x(P)^a .
$$
For an identification $\phi$ set
$$
z_{a,b}(t,s,\phi)=\sum_D U_{a,D}(t)U_{b,\phi D}(s),\qquad 1\le a,b\le3 .
\tag{6}
$$
These are rational numbers at rational triples. The analogous functions are regular on the open surfaces, since all nonzero torsion sections avoid the origin.

At every geometric fibre some vector $(U_{a,D})_D$ is nonconstant in $D$, for $p\ge19$. Otherwise all the quotients by $D$ have the same equation by [Vélu's formulas](https://arxiv.org/pdf/1611.01094#page=13). In a short equation $y^2=x^3+Ax+B$ the two correction sums involve only $3x^2+A$ and $5x^3+3Ax+2B$. Composing the $p+1$ quotient maps to one fixed curve with the dual of one of them gives $p+1$ distinct endomorphisms of degree $p^2$. They are distinct since the difference of two maps killed by an isogeny has finite image and must vanish. In characteristic zero there are at most eighteen such endomorphisms. In the CM case pass to the maximal imaginary quadratic order. An element of norm $p^2$ generates one of at most three ideals and there are at most six units. In the non-CM case the only possibilities are $\pm p$.

**Heights.** Uniformly in the indices in (6),
$$
h(z_{a,b})\ll 1+\log p+h(t)+h(s).
\tag{7}
$$
To see this, if $t=c/e$ in lowest terms, scale the equation by $\sqrt e$ so that the new coordinates $x_*=e x$ satisfy an integral short equation with coefficients of sizes $O(H(t)^2)$ and $O(H(t)^3)$. The odd $p$-division polynomial is integral with leading coefficient $p$, so $p x_*$ is an algebraic integer. Thus for $s=c'/e'$ the integer $(pe)^a(pe')^b$ clears the denominator in (6).

At infinity on any smooth short equation with bounded coefficients every nonzero $p$-torsion point satisfies $|x|\ll p^2$, uniformly even near singular equations. In the parameter $w=-x/y$ about the origin, $x=w^{-2}(1+O(w))$ and the integral of the invariant differential is $w+O(w^2)$. These expansions and the radius of the local inverse of the latter are uniform on bounded coefficient sets. Indeed the equation at infinity in the chart $Y=1$ has a nonzero constant partial derivative in the homogenizing coordinate there, and the differential $dx/(2y)$ has leading coefficient one in $w$. Apply the analytic implicit function theorem on the compact closure of the coefficient set. The local inverse of the integral, written as a point $P(z)$ on the curve, satisfies $[p]P(z)=P(pz)$ throughout $|z|<c/p$ for an absolute $c>0$ depending only on the coefficient bound. This follows first near zero by invariance of the differential, then throughout the disc by analytic continuation. For sufficiently large $|x|$ we are in that parameter chart with $|z|\ll |x|^{-1/2}$, which proves the assertion. Scaling the original equation by the size of $t$ now gives $|x(P)|\ll p^2\max(1,|t|)$. There are only $(p+1)(p-1)^2$ products of powers in (6). This proves (7).

**Elimination.** For any polynomial $Q(t,s,z)$ of total degree $L$, the product
$$
\mathcal N_Q(t,s)=
\prod_\phi Q(t,s,z_{a,b}(t,s,\phi))
\tag{8}
$$
over one of the two components is a polynomial in $t,s$ of degree $O(Lp^3)$. Indeed it is invariant under geometric monodromy. The coordinates $x(P)$ are integral over $\mathbf C[t]$ by the division polynomial, hence the product extends over the entire plane by integral closedness. The archimedean bound just proved shows growth at most $O_{Q,p}((1+|t|+|s|)^{6L|G|})$, which bounds the degree. Specialization on $U^2$ gives the stated product over geometric identifications at the point by finite étaleness.

## 4. Persistence of large degree on curves

The needed degree statement is the following. Choose $a,b$ so that the two vectors in (6) are nonconstant at the geometric generic point of the base in question.

* On the parameter plane $z_{a,b}$ has degree $|G|$ on each component.
* Fix $D_0$. For every sufficiently large $p$ depending only on $D_0$, over every irreducible complex plane curve $T$ of degree at most $D_0$ meeting $U^2$ on which the two families are not generically geometrically isogenous, every branch of $z_{a,b}$ has degree at least $p$ over $\mathbf C(T)$.

Here and below an irreducible curve generically giving a geometric isogeny lies on a classical modular equation, including the diagonal for degree one. All its points in $U^2$ then give geometric isogenies. Indeed one may divide a geometric isogeny at the generic point by the largest integer through which it factors to obtain a cyclic kernel. The resulting modular polynomial identity specializes throughout the curve.

To prove the degree claims, work over an algebraic closure of the function field. For the projective line over $\mathbf F_p$, the permutation representation of $G$ in characteristic zero is the sum of the constants and an irreducible augmentation space. This follows from double transitivity, since the endomorphism algebra has dimension two. The pairing in (6) is nonconstant as $\phi$ runs over either coset. Indeed the two centered vectors are nonzero, and the translates of either span the augmentation space, on which the dot product is nondegenerate. Their average is zero. When the monodromy is $G\times G$, the stabilizer of a label $\phi$ is a twisted diagonal, a maximal subgroup by simplicity of $G$. The stabilizer of the value contains that subgroup and is proper by nonconstancy. Thus the degree is $|G|$.

Over a curve $T$ as above, the monodromy of each nonconstant projection is still $G$ for $p>D_0$. The map on function fields has degree at most $D_0$, so the index of the new monodromy is at most $D_0$. A proper subgroup of $G$ has index at least $p$, since the coset action would otherwise embed the simple group $G$ in a symmetric group of order prime to $p$. If just one projection varies, the monodromy therefore acts transitively on each coset of labels by translations. The same nonconstant pairing has orbit size at least $p$.

When both projections vary, Goursat's lemma and simplicity give either the full product or a graph of an automorphism. Every automorphism of $G$ is induced by $\operatorname{PGL}_2(\mathbf F_p)$. Indeed it permutes the Sylow $p$-subgroups, identified with the points of the line by their unique fixed points, and thus is realized by a normalizing permutation. Compose that permutation with a projective transformation so it fixes $\infty,0,1$. It normalizes the translations fixing infinity. Since the ground field is prime, fixing zero and one forces it to be the identity.

In the graph case there is therefore a projective identification over the geometric function field of $T$. Lifting it to a matrix, the two linear monodromies differ after conjugation by a scalar character, quadratic since the determinants agree. Twisting by that character gives a linear identification. The normalization of $T$ has gonality at most $D_0$. By [Bakker–Tsimerman, Theorem 2](https://benjamin-bakker.github.io/frey.mazur.pdf), for all sufficiently large $p$ the two curves are geometrically isogenous, contrary to the hypothesis. This proves the degree claims.

## 5. The local determinants

Fix $\delta>0$ and take auxiliary rational primes $\ell$ of size comparable to $X^\delta$ distinct from $2,3,p$. Throughout the proof of Theorem 2 we allow constants depending on $A,B,\delta$. By (7) all three rational coordinates $t,s,z$ have height at most $X^C$ for a fixed $C$ when $X$ is sufficiently large. We need two local facts.

**Analytic branches.** Restrict to triples whose two parameters reduce into $U(\mathbf F_\ell)$. For each fixed pair of residues, label the possible identifications on the two geometric special fibres. There are $2|G|$ choices. In each such class the quantity $z$ is one integral power series in the two parameter differences from fixed lifts of the residues. In fact, over the power series ring in those differences over the completed maximal unramified integers, the two $p$-torsion schemes are finite étale, hence constant since the ring is strictly henselian. The nonzero sections avoid the origin, so the $x$-coordinates and the sums in (6) lie in that ring. For a rational point use reduction after choosing a place above $\ell$. The differences lie in $\ell\mathbf Z_\ell$, giving convergent evaluations. If the pair lies on an integral plane equation with a unit partial derivative at the residue, the implicit function theorem over $\mathbf Z_\ell$ expresses one parameter as an integral power series in the other on that branch. The number of residue and label choices is $O(\ell^2 p^3)$ in either case.

**Determinants.** Suppose the coordinates in one class are integral series in $k=1$ or $2$ variables as above. For $N$ monomials of degrees at most $L$ in the rational coordinates, an $N$ by $N$ evaluation determinant has $\ell$-adic valuation at least
$$
c_k N^{1+1/k}
$$
for all sufficiently large $N$. Expand its columns in monomials of the local variables. Terms of nonzero determinant require distinct exponent vectors, and each vector contributes at least its total degree to the valuation. The sum of the first $N$ such degrees is bounded below as claimed, since at most $(m+1)^k$ vectors have total degree at most $m$. One can first truncate the series modulo any power of $\ell$ to justify the expansion.

Clearing denominators in each row by the product of the coordinate denominators to power $L$ gives an integer determinant of absolute value at most $N! X^{3CLN}$ without decreasing the valuation. For $k=2$ take the monomials of total degree at most $L$ in $t,s,z$, numbering $\binom{L+3}{3}$. For $k=1$ take those in the free parameter and $z$, numbering $\binom{L+2}{2}$. In both cases choose $L$ sufficiently large in terms of $C,\delta$ that $c_k\delta N^{1/k}>4CL$. All such determinants vanish for large $X$. Thus one nonzero polynomial of degree at most $L$ in the chosen coordinates vanishes throughout the class, also when there are fewer than $N$ points.

## 6. Counting on the varying surfaces

Take $L$ as in Section 5 for both dimensions, increasing it if necessary. Each pair under consideration reduces into $U^2$ for one of a bounded list of auxiliary primes of size comparable to $X^\delta$. Indeed a nonzero integer of size $X^{O(1)}$ is divisible by only $O_\delta(1)$ distinct primes of that size. Apply this to the product of the numerators, denominators and numerator-denominator differences, and take sufficiently many distinct primes, for instance by successive applications of Bertrand's postulate.

Choose $a,b$ giving nonconstant vectors at the generic point of the plane. Work on one of the two surfaces. Section 5 gives $O(X^{2\delta}p^3)$ classes with respective equations $Q(t,s,z)=0$. For $p$ sufficiently large the polynomial $\mathcal N_Q$ of (8) is nonzero by Section 4, since $L<|G|$. Its degree is $O_L(p^3)$. Thus each class projects into plane curves of this total degree.

Fix $D_0>2B/\delta$. For irreducible components over $\mathbf C$ of degree $D>D_0$, the number of rational points of the indicated heights is
$$
\ll D^2 X^{2B/D}(\log X)^\kappa
$$
by [the uniform plane curve estimate, Theorem 1](https://arxiv.org/pdf/2302.04209#page=2). A component not defined over $\mathbf R$ has at most $D^2$ real points by intersecting it with its conjugate.

For a component $T$ of degree $D\le D_0$ we can ignore it if it is generically a geometric isogeny locus. We can also discard $O_{D_0}(1)$ points and assume $T$ has a primitive integral equation $F_T$ with coefficients of size at most $X^{O_{B,D_0}(1)}$. Indeed if there are more than $D^2$ distinct rational points in our box on $T$, the degree-at-most-$D$ polynomials vanishing on them form a line by Bézout. Rational evaluation and maximal minors then give the equation over the integers with the stated bound. Singular points account for at most $D(D-1)$ more points.

At every remaining point some partial derivative of $F_T$ is nonzero. By the same prime selection argument applied also to the numerator of that derivative at the point, a fresh bounded list of auxiliary primes covers these points by classes where the derivative is a unit and both parameters have good reductions. We allow either choice of the free parameter $u$ among $t,s$. It is nonconstant on $T$ by the unit derivative in the other variable. Select a pair $a,b$ anew if necessary, giving nonconstant vectors at the generic point of $T$. This is permitted even on a horizontal or vertical line. We are counting pairs admitting an identification, so each point still has a rational coordinate from (6) for this new choice.

The one-variable determinant now gives $O(X^{2\delta}p^3)$ classes for $T$, each satisfying an equation $Q_1(u,z)=0$ of degree at most $L$. At the generic point of $T$, $Q_1$ is nonzero as a polynomial in $z$ since $u$ varies. Increase the lower cutoff on $p$ to exceed $L,D_0$ and the uniform threshold of Section 4. No branch of $z$ over $T$ can then satisfy $Q_1$. Thus $\mathcal N_{Q_1}$ does not vanish identically on $T$. Bézout bounds the number of pairs in the class by $O_{L,D_0}(p^3)$.

Combining the two counts gives $O(X^{4\delta}(\log X)^{O(1)})$ triples after summing over $p\le(\log X)^A$ and the two components. All powers of $p$ are absorbed into the logarithmic factor. Taking $4\delta<\epsilon$ proves Theorem 2.

## 7. The fixed surfaces

For a fixed prime $p>17$ we claim that, under (2), there are $O_p(X)$ first parameters of height at most $X$ coming from rational points on the two surfaces with $t\ne s$, with no restriction on $s$. By the general-type classification of the modular diagonal quotient surfaces for $p>17$, recalled by [Bakker and Tsimerman on page 1](https://benjamin-bakker.github.io/frey.mazur.pdf), we can apply Section 1 to smooth projective models of both components. The rational points on the open surfaces therefore lie on finitely many curves and points. Indeed the birational comparison with a smooth projective model is an isomorphism off proper closed subsets. Components not defined over $\mathbf Q$ contribute only finitely many rational points by intersection with a distinct conjugate. We pass to normalizations, losing only finitely many points.

A curve in this list with nonconstant first projection and of degree one over the first line gives $s=f(t)$ with $f\in\mathbf C(t)$ and a projective identification over $\mathbf C(t)$. It cannot have constant $s$ by the nontrivial geometric monodromy of $E_t$. We show that $f$ is the identity.

The orders of local projective monodromy on the parameter line are
$$
m(0)=3,\quad m(1)=2,\quad m(\infty)=p,\quad
m(z)=1\text{ elsewhere}.
$$
These are the elliptic and cusp indices of $X(p)\to X(1)$. Pullback at a point of local degree $e_z$ raises the local monodromy to that power. Thus
$$
m(z)=m(f(z))/\gcd(e_z,m(f(z))),
$$
so $1-1/m(z)\ge e_z(1-1/m(f(z)))-(e_z-1)$.

Sum and apply Riemann–Hurwitz. This gives
$$
1/6-1/p\ge(\deg f)(1/6-1/p).
$$
Hence $f$ has degree one and fixes all three distinguished points since their orders differ. This proves the assertion.

On each remaining curve, either the first parameter is constant or its map has degree $d\ge2$. In genus zero, if a rational point exists, a parameter on $\mathbf P^1$ has height $O(X^{1/d})$ by functoriality of heights, giving $O(X)$ possibilities. In genus one the canonical height bound $O(1+\log X)$ and Mordell–Weil give at most a power of $1+\log X$. In larger genus use Faltings' theorem. This proves the claim for fixed $p$.

## 8. Completing the count

First ignore all first coordinates with CM. A non-CM curve with a geometrically isogenous partner of **different** rational invariant has a rational cyclic isogeny of prime degree. Indeed the geometric Hom group is free of rank one. A generator has cyclic kernel, since otherwise it would factor through a nontrivial integer multiplication, and that kernel is Galois stable since conjugation can change the generator only by a sign. Take the unique subgroup of any prime order dividing its size. By [Mazur's theorem](https://www.math.columbia.edu/~goldfeld/Mazur-Goldfeld1978.pdf) there are only finitely many possible prime degrees. The maps $X_0(q)\to X(1)$ have degree $q+1$ so the fixed-curve argument of Section 7 bounds all these first invariants by $O(X)$.

We next treat the same invariant with a nontrivial quadratic twist. A self-twist isomorphism of $E[p]$ yields a nonscalar intertwining matrix over $\mathbf F_p$ commuting with the image up to sign. It is nonscalar because the twisting character is nontrivial. The image cannot contain a nonidentity unipotent of order $p$. Indeed this element must commute with the intertwiner as $p$ is odd. Its centralizer consists of matrices with a single repeated eigenvalue, and an invertible such matrix has nonzero trace. The intertwiner must also be conjugate to its negative, giving trace zero.

For a partner with $j'=0,1728$ the projective image also has order prime to $p$. Indeed the automorphism of order three or four has distinct eigenvalues on the torsion, and Galois preserves its two eigenlines as an unordered pair. The corresponding Cartan normalizer has order prime to $p$. Thus in both situations the projective image has order prime to $p$, since a projective element of order $p$ would lift to a matrix some power of which is nontrivial unipotent.

For each fixed $p$ the parameters with this last property are images of rational points on finitely many covers of the parameter line of degree greater than one on every geometric component. To see this, use the torsor of projective frames of $E_t[p]$ over $U$, quotienting by each subgroup of $\operatorname{PGL}_2(\mathbf F_p)$ of order prime to $p$. An image contained in the subgroup up to conjugation gives a fixed coset in the fibre. No such coset is fixed by geometric monodromy $G$. The fixed-curve bound again gives $O_p(X)$ first parameters.

For the varying primes, a reduced denominator of $j$ must now have every valuation away from $6p$ divisible by $p$ by the Tate curve description. It has the form $2^a3^b p^c m^p$ with nonnegative exponents and a positive integer $m$. There are $O((1+\log X)^3 X^{1/p})$ such denominators up to $X$, and $O(X)$ numerators for each. By (5), summing this estimate over $p>2/\epsilon$ costs $O_\epsilon(X^{1+\epsilon})$. The finitely many smaller primes were treated above.

All remaining pairs in (1) have $t,s\in U(\mathbf Q)$ and are not geometrically isogenous. They give rational points on the indicated surfaces by transporting the linear isomorphism to the two displayed Weierstrass models, where the twisting signs disappear projectively. Apply (5) and Theorem 2 to the primes above its cutoff, and Section 7 to the finitely many below or at it. Together with the preceding exceptions this proves Theorem 1.

