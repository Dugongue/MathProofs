# Deciding divisibility by an indefinite ternary quadratic form

Research note. This is an informal proof using published theorems. The argument has not been independently refereed or formalized.

## 1. Statement

Let $q$ be a nondegenerate indefinite integral ternary quadratic form. Let $g_1,\ldots,g_r$ and $h_1,\ldots,h_s$ be two nonempty lists of homogeneous integral forms, with $\gcd(g_1,\ldots,g_r)=1$ in $\mathbb Q[X_1,X_2,X_3]$. A common integer content is allowed. Let $B$ be a proper closed subset of $\mathbb P^2$ defined over $\mathbb Q$.

**Theorem.** There is an algorithm to decide whether a primitive $v\in\mathbb Z^3$ exists with $[v]\notin B$, $q(v)\ne 0$, $g(v):=\gcd_i g_i(v)\ne0$ and

$$
q(v)g(v)\mid h_j(v)\qquad(1\le j\le s).
\tag{1}
$$

One may add finitely many prescribed open projective conditions at finite primes, given by first-order formulas over the respective valued fields, and choose a sign of $q(v)$.

The statement includes $q(v)\mid H(v)$ for a second ternary quadratic form $H$, even when the intersection of the two conics is nonreduced. The common zero set of the $g_i$ may meet either conic. The auxiliary forms need no degree bound.

This treats a portion of the three-left-unknown bilinear problem in [The decidability frontier of Diophantine problems, §4, “Few left unknowns”](https://hexagonmath.org/pdf/2612.00860v1). Section 7 explains exactly which part. The principal device is an equal-characteristic substitution that supplies a free choice of spinor orbit at every sufficiently large prime where an odd valuation occurs.

## 2. Local formulation and effective logical inputs

At a prime $p$ call a projective point admissible if, on any primitive integral representative $u$ over $\mathbb Z_p$, it avoids $B$, has $q(u)\ne0$, some $g_i(u)\ne0$, satisfies the extra conditions at $p$, and obeys

$$
v_p(q(u))+\min_i v_p(g_i(u))\le \min_j v_p(h_j(u)).
\tag{2}
$$

Use $v_p(0)=+\infty$. Rescaling by a unit preserves these tests. They define an open set, since the left side is locally constant wherever finite and a lower bound on a valuation is open. For an arbitrary nonzero vector $w$ write $A_p(w)$ for admissibility of its line. Normalization may be expressed by existentially quantifying a scalar taking $w$ to a primitive integral vector. Thus outside the prescribed primes the same first-order valued-field formula, with rational constants only, works everywhere. A rational line admissible at all primes gives a solution by taking a primitive integral representative.

We use the following standard effective facts.

1. Each fixed $\mathbb Q_p$ has decidable first-order theory, uniformly in $p$. Real closed fields also admit a decision procedure.
2. Given a valued-field sentence over the rationals, one can determine whether it holds at zero, one or at least two primes outside a finite list. When it holds at only finitely many primes these can be listed. See [Derakhshan, *Model Theory of Adeles and Number Theory*, Theorems 3.3, 6.1 and §6.2](https://arxiv.org/pdf/2007.09237). Effective Ax–Kochen–Ershov reduction gives a residue-field sentence away from a computable finite set. Ax's theorem applied to its negation then gives the assertion.
3. A fixed valued-field sentence true in $\mathbb F_p((t))$ for all sufficiently large primes holds in $\mathbb Q_p$ for all sufficiently large primes, by Ax–Kochen transfer. Any denominators of constants are excluded. In the application below one can list the exceptions in characteristic zero using item 2.

In particular there is no distinguished uniformizer in our logical language. Parity of the valuation is expressible by asking whether a nonzero element is a square times a unit.

## 3. Odd valuations give both spinor choices

**Substitution lemma.** Outside an effectively computable finite set, suppose $A_p$ admits a line on which $q$ has odd valuation. For every $d\in\mathbb Q_p^\times$ of odd valuation there are two admissible vectors $w,w'$ with $q(w)=q(w')=d$. After multiplication by the same scalar to make both primitive integral, their reductions differ by a nonsquare factor.

**Proof.** The entire implication is one first-order sentence. The conclusion includes an existential common scalar and a unit with nonsquare residue. Work over $F=\mathbb F_p((t))$ for $p$ odd and sufficiently large. The substitutions $\sigma_a(t)=at$, $a\in\mathbb F_p^\times$, are valued-field automorphisms fixing all constants of the formula. For an admissible primitive $u$ let $e=v_t(q(u))$ be odd. Under $\sigma_a$ the leading coefficient of $q(u)$ changes by $a^e$. We can therefore first achieve the desired squareclass of $d$ and then rescale the vector to have value $d$, obtaining $w$.

Choose a nonsquare $b\in\mathbb F_p^\times$. Put $f=v_t(d)$ and $n=\min_i v_t(w_i)$. By Hensel's lemma there is a unit $c$ with

$$
c^2=d/\sigma_{b^2}(d),\qquad \bar c=b^{-f}.
$$

Then $w'=c\sigma_{b^2}(w)$ is admissible and has value $d$. The reductions of $t^{-n}w'$ and $t^{-n}w$ differ by $b^{2n-f}$, a nonsquare. Transfer proves the claim. $\square$

Here is the spinor calculation behind the lemma. Use a symmetric Gram matrix $M$ with $q(x)=x^tMx$ and put $\Delta=-d\det M$. Suppose $p\nmid 2\det M$ is a good odd prime, with $M$ integral and unimodular there. Let $u,u'$ be the two normalized vectors from the lemma, of common value $m$ with $v_p(m)>0$ odd. Their reductions are nonzero isotropic vectors with $\bar u'=\lambda\bar u$ and $\lambda$ nonsquare. Choose a nonzero isotropic vector over $\mathbb F_p$ pairing nontrivially with $\bar u$ and lift it to an integral vector $z$ of value $m$ by smoothness. Such a vector exists by the hyperbolic plane through $\bar u$.

The product of the reflection in $u-z$ followed by that in $z-u'$ takes $u$ to $u'$. Its spinor norm modulo squares is $q(u-z)q(z-u')$. Modulo $p$ this is $\lambda$ times a nonzero square. Since $\Delta$ has odd valuation, its Hilbert symbol with this unit is $-1$. The same rotation takes $w$ to $w'$. Thus both possible local signs occur on admissible vectors.

## 4. The fixed-level approximation test

For $d\in\mathbb Q^\times$ let $X_d$ be the affine surface $q(w)=d$. At almost every prime we shall require integral points avoiding the reduction of

$$
Y_d=X_d\cap\{g_1=\cdots=g_r=0\}.
$$

This subset is finite geometrically, since the common projective zero set of the $g_i$ is finite and a line through the origin meets $X_d$ in at most two points. For fixed $d$ these equations give an integral model away from finitely many primes. At primes where $d$ is a unit, integral vectors avoiding this reduction are primitive and satisfy (2).

We give the approximation criterion in detail to specify the single reciprocity condition needed below. Suppose $X_d$ has points over every completion. It has a rational point $x$ by Hasse–Minkowski, which one can find by enumeration. Indeed the projective quadric $q(w)=d z^2$ then has a rational point, and its rational points are dense in the Zariski topology, so one can take $z\ne0$.

For any place $v$ and any $w\in X_d(\mathbb Q_v)$ choose a rotation $R\in\mathrm{SO}(q)(\mathbb Q_v)$ taking $x$ to $w$, and assign

$$
\epsilon_v(w)=(\theta(R),\Delta)_v,
$$

where $\theta$ is the spinor norm and the parentheses are the quadratic Hilbert symbol. These signs are computable as first-order conditions. Use products of reflections by Cartan–Dieudonné and the description of the Hilbert symbol by a binary norm equation.

The sign is well defined and its fibers are the $\mathrm{Spin}(q)(\mathbb Q_v)$-orbits. Indeed the plane $x^\perp$ has discriminant $\Delta$ modulo squares. Its binary form is a scalar multiple of the norm of the quadratic étale algebra defined by $\Delta$. Products of two represented nonzero values give precisely its norm group modulo squares. This is the spinor norm image of the stabilizer. The image of the spin group is the kernel of the spinor norm. The assertions follow, including the split case. For background see [Colliot-Thélène and Xu, §§5–6](https://arxiv.org/abs/0712.1957).

At an odd unimodular prime where $d$ is a unit, all integral points have the same sign. For integral vectors of norm $d$ one of their sum and difference has unit norm, since the two norms sum to $4d$. The sum reflection together with a reflection in a vector of norm $d$, or the difference reflection together with a unit reflection fixing the target, therefore gives a rotation of unit spinor norm. The orthogonal complement of the target is unimodular and contains a vector of unit norm. Units pair trivially with the unit $\Delta$. If $x$ is also integral the common sign is $+1$.

**Approximation criterion.** Prescribe nonempty open subsets of $X_d(\mathbb Q_p)$ at finitely many primes, and at all others require integral points avoiding $Y_d$ modulo $p$. Suppose the latter sets are nonempty. Allow either real orbit. A rational point meeting these requirements exists exactly when one can select local points, including a real point, with product of signs $+1$. One can also avoid any prescribed proper closed subset of $X_d$ over $\mathbb Q$.

**Proof.** Necessity is Hilbert reciprocity. Conversely the selected signs are trivial at almost all places. The exact sequence for quadratic norm residues gives $a\in\mathbb Q^\times$ with $(a,\Delta)_v$ equal to those signs everywhere. Equivalently, apply the Brauer–Hasse–Noether theorem to the quaternion class with local invariants $0$ and $1/2$ specified by the signs. It splits over $\mathbb Q(\sqrt\Delta)$ and hence is cyclic of the indicated form. In the split case use $a=1$.

Every such $a$ is a rational spinor norm modulo squares. The even Clifford algebra of a ternary form is quaternionic, and conjugation by its units realizes rotations with spinor norm their reduced norm modulo squares. The algebra splits over $\mathbb R$ by indefiniteness. The Hasse–Schilling–Maass norm theorem therefore gives all of $\mathbb Q^\times$. Equivalently, its norm form represents $a$ by Hasse–Minkowski, since reduced norms of local quaternion algebras at finite places are surjective. Applying the resulting rotation to $x$ gives $x_0$ in every selected local spin orbit.

The map $\pi\colon G=\mathrm{Spin}(q)\to X_d$, $s\mapsto sx_0$, is smooth and surjective geometrically with one-dimensional fibers. Thus $\pi^{-1}(Y_d)$ has codimension at least two. Apply [Cao and Huang, Theorems 1.6(i) and 1.7](https://arxiv.org/pdf/1906.06967) to this open subset of $G$. The group is three-dimensional, simply connected and simple, with noncompact real points. Arithmetic purity of strong approximation off infinity applies. At the finitely many special places lift the desired open sets through $\pi$, perturbing locally off $Y_d$ if needed. At almost all other places the identity already maps to an integral point avoiding $Y_d$ modulo $p$. The orbit map and closed locus extend over the integers after excluding finitely many additional primes. At these additional primes choose individual lifts of the required local points. Approximation in the resulting adelic open gives the rational point. A further proper closed subset can be avoided by shrinking one local open, since a nonempty open in a smooth local orbit is Zariski dense. $\square$

## 5. Choosing a level with an odd prime outside the exceptional set

Choose a finite set $S$ including $2$, the prescribed primes, the primes of bad reduction of the form, and the exceptions to the substitution lemma. Enlarge it so that for every $p\notin S$ and every unit $d$ the set $X_d(\mathbb Z_p)$ has a point avoiding the reduction of $Y_d$. This is effective. The common projective zero set of the $g_i$ has boundedly many geometric points after excluding finitely many primes by elimination. The number of points of a nonzero level of a nondegenerate ternary form over $\mathbb F_p$ is $p^2\pm p$, and each forbidden projective point removes at most two. Lift a remaining point by smoothness. Alternatively, the exceptional primes for this uniform sentence can be listed by §2.

For $p\in S$ compute the subset $L_p$ of $\mathbb Q_p^\times/\mathbb Q_p^{\times2}$ realized by $q$ on admissible lines. This uses finitely many first-order tests. Write

$$
\Gamma=\prod_{p\in S}\mathbb Z_p^\times/\mathbb Z_p^{\times2}.
$$

For a prime $\ell\notin S$ let $\gamma(\ell)\in\Gamma$ be its tuple of unit classes. Call $\ell$ available if there is an admissible line over $\mathbb Q_\ell$ on which $q$ has odd valuation. For each $\gamma\in\Gamma$ determine whether the number of available primes of that type is zero, one or at least two. This is an instance of §2. Indeed for each odd $p\in S$ the symbol $(\ell/p)$ is determined by $(p/\ell)$ and $(-1/\ell)$ by reciprocity. The class at $2$ is determined by $(-1/\ell),(2/\ell)$. All the latter tests are residue-field sentences with fixed integer parameters.

Compute the set $C$ of products of types of **nonempty** finite sets of distinct available primes. Only multiplicities $0,1,2$ need consideration, since $\Gamma$ has exponent two. In particular a repeated type can give the identity without using the empty set.

Enumerate signed squarefree integers $b$ supported on $S$, with the chosen sign if required. For each $\gamma\in C$ test whether

$$
[b]_p\,\gamma_p\in L_p\qquad (p\in S).
\tag{3}
$$

This is necessary for a solution whose quadratic value has odd valuation somewhere outside $S$, by taking its squarefree part. For sufficiency choose distinct available primes giving $\gamma$ and take $d=b\prod\ell$. At $S$, (3) supplies points of value exactly $d$ by local scaling. At the chosen primes the substitution lemma supplies points of value $d$ of either sign in the sense of §4. At every remaining prime the integral avoidance condition is possible. There is a real point by indefiniteness. Having chosen any rational reference point by Hasse–Minkowski, adjust the product of signs at one chosen prime. The approximation criterion gives a rational vector and hence the desired primitive solution. The cone over $B$ may be avoided since its intersection with $X_d$ is proper.

## 6. Levels without an odd prime outside the exceptional set

It remains to test each signed squarefree $d=b$ supported on $S$. Check that every local set at $S$ is nonempty on $X_d$ and obtain a rational reference point $x$ as in §4. Enlarge $S$ temporarily to $T$ by adding all primes of denominators of $x$. Compute the possible signs at each member of $T$ on the full admissible set, and the possible real signs, by first-order tests.

At each $p\notin T$ the integral avoidance set supplies sign $+1$. Decide whether there is any prime outside $T$ admitting an admissible $w\in X_d(\mathbb Q_p)$ of sign $-1$. This is one uniform sentence-counting test from §2, now with the fixed rational constants $x,d,\Delta$. There is no integrality requirement on $w$ in this test. If a negative sign is possible at all, one such prime suffices.

Accept if and only if the computed choices can give product $+1$. A rational solution has only finitely many negative signs, so this is necessary. For sufficiency invoke §4 with the chosen exceptional local conditions and integral avoidance elsewhere. This finishes the algorithm.

## 7. Consequence for bilinear systems

Let $M(v)=v_1A_1+v_2A_2+v_3A_3$ be an integral matrix pencil of generic rank $\rho>0$, and $c\ne0$ a fixed integral column. Consider the open rank-$\rho$ locus and suppose $[M\mid c]$ has generic rank $\rho$ as well. The content of $v$ must divide the content of $c$, so divide out each possible content and replace $c$ by the corresponding quotient. We now seek primitive $v$.

Let $m_i$ be all $\rho$-minors of $M$ and $n_j$ all $\rho$-minors using the new column. By Smith normal form, $M(v)y=c$ is integrally soluble exactly when $\gcd_i m_i(v)$ divides each $n_j(v)$. Divide both lists by their common polynomial gcd over $\mathbb Q$, chosen primitive over $\mathbb Z$. This factor is nonzero on the open rank locus. If the remaining $m_i$ have polynomial gcd a nondegenerate indefinite ternary quadratic form $q$ up to scalars, take the primitive integral choice of $q$, divide the remaining $m_i$ by $q$ to obtain the $g_i$, and take the remaining $n_j$ as $h_j$. Gauss's lemma preserves integrality. Use the rank-drop set for $B$. The theorem decides this entire open locus.

The procedure leaves arbitrary lower-rank loci, definite or singular denominators, and higher-degree denominators outside its scope. It does not settle general three-left-unknown feasibility. No bounds on practical running time are asserted.
