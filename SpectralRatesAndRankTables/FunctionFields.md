# Universal rank tables on one curve function field with isotrivial minimum schemes

## The theorem

Let $D$ be the signed squarefree integers other than $0,1$, let $D^+=D\cup\{1\}$, and put $K_a=\mathbb Q(\sqrt a)$. Thus $K_1=\mathbb Q$. An admissible table $R\subseteq\mathbb N\times D^+$ is one where $(i,1)\in R$ implies $(i,a)\in R$ for every $a$. Here $\mathbb N$ starts at zero.

**Theorem.** Fix $n=1$ or $n\ge12$. There is a smooth projective geometrically integral variety $B/\mathbb Q$ of general type of dimension $n$, independent of $d$, with the following property. For each $d\ge3$ there is a single rational pencil
$$
 H_s=P+s v^d,\qquad s\in\mathbb N,
$$
of concise absolutely irreducible degree-$d$ forms with $v\ne0$, a positive integer $N$, and an index $s_*$ such that the following statements hold. Write $r_s(L)$ for weighted Waring rank over $L$ (terms $c u^d$). All rank assertions also hold for ordinary tensor rank of the polarizations, with exactly the same values.

1. Over every extension of $\mathbb Q$ the values belong to $\{N,N+1\}$ and $r_{s_*}\le r_s$. All the ranks agree over every field of transcendence degree below $n$ and over every extension of every completion of $\mathbb Q$. In particular all the ranks over number fields agree.
2. The **entire unordered schemes** of decompositions into $N$ nonzero weighted powers are smooth and geometrically integral and are all isomorphic over $\overline{\mathbb Q}$. The geometric minimum is $N$.
3. For every $s,a$,
$$
 r_s(K_a(B))=N
 \quad\Longleftrightarrow\quad
 r_s(L)=r_{s_*}(L)\ \text{for every field }L/K_a .
$$
Thus failure of agreement is always detected exactly at transcendence degree $n$, by the same variety, changing only the constants.
4. For every computably enumerable admissible table $R$ there are fixed integers $b>0,c\ge0$ with
$$
 r_{bi+c}(K_a(B))=N\quad\Longleftrightarrow\quad(i,a)\in R.
$$
In particular deciding minimum rank on this pencil over the **one fixed field** $\mathbb Q(B)$ is c.e.-complete. The table condition is necessary by extension of scalars. The whole table of minimum ranks is itself c.e.

For $n=1$ the pencil also has the following property. Measure the cost of an optimal split list over $\mathbb Q(B)$ by the largest degree on $B$ of a projective direction among its summands, including all slots for an ordinary list. That is, for a direction defining a map to projective space take the degree of the pullback of $\mathcal O(1)$. Constant coordinates of any arithmetic height are free. The maximum over $s\le x$ with rank $N$ of the **least** such cost eventually exceeds every total computable function of $x$, for both notions of list.

The construction combines the section and compression results of Li [L] with the pure-power family theorem [W]. The new device is to keep the geometric variety fixed and put the whole input in a degree-25 constant extension. Two valuations distinguish its generators. Bennett's theorem then recovers an arbitrary nonnegative integer, without restricting inputs to primes or choosing a sparse subsequence. In particular the parameter used inside Li's family will be fixed once and for all. The claims are informal and rely on the cited preprints.

## 1. A rigid family of constant extensions

Set
$$
 m_s=21s+1,\qquad u_s=3m_s,\qquad v_s=7(m_s+1),\qquad
 T_s=\mathbb Q(\sqrt[5]{u_s},\sqrt[5]{v_s}).
$$
Here $v_s$ is a scalar unrelated to the direction $v$. Work first over $F=K_a(\zeta_5)$. Its degree over $\mathbb Q$ divides eight, so rational fifth-power classes inject into $F^\times/F^{\times 5}$ by the norm. The valuations at $3,7$ of the rational pair give the identity matrix modulo five. By Kummer theory $FT_s/F$ has degree 25, and the only classes of $F$ that become fifth powers are spanned by $u_s,v_s$. For the latter assertion, the monomials in the radicals with both exponents from zero to four are a basis of distinct eigencharacters. An element whose fifth power lies downstairs is in a single such eigenline. In particular $[T_s : \mathbb Q]=[K_aT_s : K_a]=25$ and $K_a\otimes T_s$ is a field.

Suppose $u_t,v_t$ both acquire fifth roots in $K_aT_s$. The two valuation tags force $[u_t]=[u_s]$ and $[v_t]=[v_s]$ in the rational fifth-power classes. Hence
$$
 m_s=A x^5,\quad m_s+1=B' y^5,\quad m_t=A X^5,\quad m_t+1=B' Y^5
$$
with the same positive fifth-power-free parts $A,B'$ and positive integer variables. Bennett [Be] gives at most one positive solution to $|A x^5-B' y^5|=1$. Thus $s=t$. Also $a'\in D^+$ has a square root in $K_aT_s$ exactly when $a'=1$ or $a'=a$, by odd degree over $K_a$.

## 2. Fixing the geometric input

Choose a universal enumeration of c.e. relations on $\mathbb N\times D^+$, closing each under the admissibility rule by dovetailing. Use a fixed stage convention in which any given output is delayed at least until the original enumerator that supplied its seed has executed the corresponding steps. More explicitly one can take stage $h$ to be the simulation of each of the first $h$ machines for $h$ steps and include the first $h$ consequences of each seed. Use the pair index $s=2^e(2i+1)-1$ for program $e$ and input $i$. Let $U(s,a)$ mean that this output eventually occurs. There is an $s_*$ with $U(s_*,1)$.

Use [L, Theorem 1.1] for the four monic root tests
$$
 Z^5-A_1,\quad Z^5-A_2,\quad Z^2-A_3,\quad Z-A_4
$$
and the single c.e. list of integer rows
$$
 (u_s,v_s,a,h)\quad\text{such that output }(s,a)\text{ is present at stage }h .
$$
The list is admissible in Li's sense since $u_s$ has valuation one at three. Choose one occurrence of this list outside the finitely many discarded indices. The last root test is automatic but retains the stage in the integer witness. By Section 1 and admissibility of $U$, some row passes over $E=K_aT_s$ exactly when $U(s,a)$ holds.

Write $Y\to C$ for the chosen fibre from [L] in dimension $\max(n,12)$. We specify the inputs from that construction.

* Both are smooth projective geometrically integral of general type. The curve $C$ has genus at least two and index three. Their point predicates agree on algebraic extensions and extensions of completions of $\mathbb Q$.
* For every $E=K_aT_s$, which has degree prime to three, success of a row is equivalent to a section over $C_E$ and to compressibility of $Y_E$, meaning a rational self-map with image of smaller dimension. This follows from [L, Theorem 1.1]. In particular
$$
 Y(E(C))\ne\varnothing\quad\Longleftrightarrow\quad U(s,a).
$$
Indeed a rational map from $C_E$ to $Y_E$ projects to a nonconstant endomorphism since $C(E)$ is empty by the index. This endomorphism is an automorphism by Riemann–Hurwitz.
* There is a fixed Severi–Brauer surface $P_*$ and a rational map $C\times P_*\dashrightarrow Y$. Over each extension of a completion a $C$-point supplies a $P_*$-point [L, Proposition 7.1 and proof of Theorem 1.1].

For $n=1$ set $B=C$, $A=Y$. For $n\ge12$ set $B=Y$ and use Section 3 below to construct $A$. In both cases there is a morphism $A\to B$, and the properties needed are
$$
 A(E(B))\ne\varnothing\quad\Longleftrightarrow\quad U(s,a),\qquad E=K_aT_s, \tag{1}
$$
and equality of the two point predicates on all fields of transcendence degree below $n$ and extensions of completions.

## 3. The higher-dimensional comparison

We include the integral comparison argument because its local obstruction must work over every tested constant extension at once. Fix an embedding of the algebraic numbers into $\overline{\mathbb Q}_{11}$. There is a single finite extension $D/\mathbb Q_{11}$ containing all images of $K_aT_s$ and of all their conjugates. Indeed the square and fifth-power class groups of $\mathbb Q_{11}$ are finite by valuation and Hensel's lemma. Adjoin roots of representatives and the fifth roots of unity. Enlarge $D$ to contain the image of the residue field of a closed point $y$ of $Y$. We may take $D$ to be the completion of a number field $J$ containing that residue field and $\sqrt{-1}$, since the representatives can be chosen rational and we may include $\sqrt{-1}$ at the outset.

Choose $b,\pi$ in $J$ giving a unit of nonsquare residue and a uniformizer in $D$. The binary norm form $\langle 1,-b\rangle$ takes only values of even valuation when nonzero and is anisotropic. Hence $q=\langle 1,-b\rangle\otimes\langle 1,-\pi\rangle$ is anisotropic there.

Take rational functions $t_1,\dots,t_n$ over $\mathbb Q$ giving local parameters at $y$, with the smooth numerator and denominator divisors together having simple normal crossings. For this take ratios of sections of a sufficiently high very ample power with the numerators vanishing at $y$ and the denominators avoiding it. Choose independent numerator differentials there. The systems separate the required jets at the finite geometric orbit and are base point free with first-jet separation elsewhere. Successive Bertini on the finitely many earlier intersection strata gives transversality, and these open conditions can be met over $\mathbb Q$.

Off the divisors take the relative Weil restriction from $J$ of the projective quadric
$$
 q\otimes\bigotimes_{j=1}^n\langle 1,-t_j\rangle=0 .
$$
It is smooth with integral geometric fibres, as follows after splitting the constant extension. Take a projective closure over $Y$ and resolve in characteristic zero, preserving this smooth open. This gives a smooth projective geometrically integral $A$ with a morphism to $Y$.

Every point of $Y$ over a field $M$ of transcendence degree below $n$ lifts. Off the divisors, in each field factor of $J\otimes M$ the form descends to a finitely generated nonreal field of transcendence degree $r\le n-1$ over $J$. The Pfister form is isotropic by [P, Proposition A.3], since it contains $n+2\ge r+3$ binary factors. At a boundary point even the transcendence degree restriction is unnecessary. In the completed local ring after base change to $M$ use equations of the divisors through the point as part of a parameter system. Send each such equation to a nonzero constant times $T^2$ and the remaining parameters to zero. Choose one constant so that one $t_j$ meeting the boundary has leading coefficient one. This works even if its numerator and denominator both vanish, by transversality. Its valuation is even, so it becomes a square over $M((T))$. The generic arc avoids the divisors and lifts to the quadric in every field factor. Properness supplies the special lift.

Over an extension of a completion, a $Y$-point supplies points of $C,P_*$ as above. They descend together to a subfield of transcendence degree at most three. Lang–Nishimura for the rational map from their product gives a $Y$-point over that subfield, and this lifts to $A$. Here only point existence is required.

The generic point of $Y_E$ cannot lift over $E(Y)$. Indeed $J\otimes E(Y)$ has a field factor embedding into $D(Y)$ by geometric integrality and the specified embeddings. Completion at the chosen point embeds $D(Y)$ into $D((t_1))\cdots((t_n))$. The even valuation argument successively preserves anisotropy. If $Y_E$ is incompressible then any $A(E(Y))$ point would induce a dominant rational self-map of $Y_E$. Such a map is birational: pullback on a sufficiently high pluricanonical system is injective by separability and hence bijective, and the system gives a birational model. Pullback extends across indeterminacy by properness in codimension one and smoothness. Undoing the self-map contradicts nonlifting. Conversely a compression gives a point over a subfield of $E(Y)$ of transcendence degree below $n$, which lifts. This proves (1).

## 4. A single pencil

For a projective variety $V$ embedded in a projective space replace it by the incidence space $V'$ of points and hyperplanes avoiding them. This is affine by the Segre embedding, a Zariski locally trivial affine-space bundle over $V$, and preserves field-valued point existence. Over the open parameter line on which $u_s v_s\ne0$ take the finite étale algebra given by the two fifth-root equations. It has rank 25. Form the affine family
$$
 X_s=B'\times\operatorname{Res}_{T_s/\mathbb Q}(A'_{T_s})
$$
using this algebra in the relative construction. In coordinates one expands equations in the basis of 25 radical monomials. The total space is affine also as a scheme mapping to the full line, by adjoining the inverse of $u_s v_s$. Over $\overline{\mathbb Q}$ each integer fibre is isomorphic to $B'\times(A')^{25}$.

At any tested $s,a$, $X_s(K_a(B))$ is nonempty exactly when $U(s,a)$ holds, since the constant tensor product is $E(B)$ by regularity. In the successful case (1) gives a rational map $B_E\dashrightarrow A_E$. For every $L/K_a$ having a $B$-point, apply Lang–Nishimura in every factor of $L\otimes T_s$. Thus $X_s(L)$ is nonempty exactly when $B(L)$ is. In particular $X_{s_*}$ has this predicate over all extensions of $\mathbb Q$. Section 2's point comparisons give the same equality on all fields of transcendence degree below $n$ and extensions of completions, even without success.

Apply [W, Theorem 1.3] to this single affine family. The resulting form $H_s=P+s v^d$ has rank $N$ for either notion exactly at points of the base with a rational lift, and $N+1$ otherwise. Its unordered length-$N$ scheme is the fibre times a fixed smooth geometrically integral rational factor with a rational point. This proves the geometric and arithmetic comparisons. The direction cannot vanish since $U$ has both successes and failures. The index formula in Section 2 is affine in $i$ for each $e$ and proves universality. Taking a program with the halting set in column $1$ proves c.e.-completeness.

For example, a **fixed pair** $H_{s_*},H_s$ can have any prescribed c.e. set of quadratic constants for which its ranks agree on every extension. Just take a row with this set and no entry at $1$. Even when the set is noncomputable, no search through extensions of growing transcendence degree is necessary: the one test $K_a(B)$ suffices. The two forms differ by a single weighted power.

## 5. Growth of degrees on the curve

We spell out why controlling the arithmetic size of constants is unnecessary. Assume $n=1$, $U(s,1)$ and take any length-$N$ split list over $\mathbb Q(C)$ of cost $H$, in either rank convention.

First the list yields a morphism $C_{T_s}\to Y_{T_s}$ whose composition with any fixed projective coordinate morphism on $Y$ has degree at most $c_0(1+H)$, uniformly in $s$. Here are details justifying uniformity.

* Parameterize the projective directions of the list in a product of projective spaces along with $s$. Use the constructible condition that their pure tensors are independent and span a space containing the tensor to be decomposed. Independence holds at minimum length by eliminating a term in any dependence. Work on the parameter open of Section 4. Every point of this constructible set over every field gives a list over that field by linear algebra, so [W] gives an $X$-point above it.
* On each integral locally closed piece apply this assertion over its function field. The resulting point spreads to a section over a dense open. Noetherian induction gives finitely many locally closed pieces with such sections, refining further to use ordinary projective coordinate charts. Composing with the universal evaluation of the Weil restriction gives a map into $Y$ after adjoining the two radicals. There are finitely many rational coordinate formulas, using the radicals and $s$ as constants. Indeed one can cover the finite type domains of these morphisms by finitely many affine principal opens mapping to projective coordinate charts. A $\mathbb Q(C)$-point of the direction parameter space lies in a piece, and after adjoining the radicals its generic point lies in one such chart.
* Any projective coordinate ratio of a direction on $C$ has polar degree at most $H$. Polynomial expressions of bounded degree in the finitely many ratios have polar degree $O(H)$ by taking the sum of their pole divisors with bounded multiplicities. Division uses the same estimate since poles and zeros have equal degree. Taking the sum for all affine coordinates bounds the projective degree. The rational maps so obtained extend over the smooth curve by properness.

Apply this to the elliptic coordinate on $Y$ in [L, Proposition 7.1]. For clarity we extract the quantitative consequence of the construction, rather than assuming a degree bound follows from undecidability. Take $L=T_s$, $M=L$ in [L, (5.3)]. Normalize the projection to $C$ by a source automorphism, preserving degrees. The options $\eta=0,1$ of Proposition 7.1(ii) would give points of $R$ or $P_*$ over $L(C)$, excluded by Lemma 4.3 there (already excluded over the corresponding larger test fields $L(C\times P_*)$ and $L(C\times R)$). Hence $\eta=3$ and the coordinate on the elliptic curve is the $Z$ of [L, Proposition 6.1].

By [L, Lemma 5.1 and Sections 5–6.2], this map is a translation of
$$
 \sum_{j=1}^h [z_j]\psi_j,\qquad z\in\mathbb Z^h,
$$
for a fixed independent family of maps to the elliptic curve modulo translations. The necessity proof there recovers a successful row by affine integral readings of $z$: specialization at the marks enforces the integer relations of Lemma 3.2 and the root tests. In particular the stage in our fourth coordinate is one of those readings. The value of $h$ here denotes the fixed number of maps, independent of the stage.

The degree of the elliptic map with respect to a fixed positive divisor is a positive definite quadratic form in $z$. Over $\mathbb C$ integrate the pullback of a translation-invariant area form of the specified mass. For a holomorphic differential the pullback is linear in $z$, giving a nonnegative quadratic form. Its coefficients are rational by evaluating on integral basis vectors and their pairwise sums. A nontrivial kernel would therefore contain a nonzero integer vector, contradicting the independence modulo constants. Consequently the stage of a successful row is at most $c_1\sqrt{1+H}$ for a fixed constant $c_1$. Section 1 ensures the row must be for this very $s$ and column $1$.

Given a total computable nonnegative integer function $f$, take a program that on each input $i$ eventually supplies the seed $(i,1)$, but only after more than
$$
 (i+1)^2\left(1+\max_{0\le j\le i^2}f(j)\right)^2
$$
steps. It emits no other seeds. A sequential enumeration suffices. For its fixed index $e$, write $s_i=2^e(2i+1)-1$. Every sufficiently large $x$ lies between $s_i$ and $s_{i+1}-1$ for some $i$ with $x\le i^2$. The stage lower bound and the preceding upper bound force every optimal list at $s_i$ to cost more than $f(x)$. This proves the asserted running-maximum statement.

## Sources and scope

* [L] Yangcheng Li, [Canonical Dimension and Recovery Depth of a Fixed Variety over Number Fields](https://hexagonmath.org/pdf/2612.13206v1), Theorem 1.1 and the construction in Sections 3–8.
* [W] David Ganz, [Entire schemes of shortest Waring decompositions](https://hexagonmath.org/pdf/2612.12653v1#page=4), Theorem 1.3.
* [Be] Michael A. Bennett, [Rational approximation to algebraic numbers of small height](https://doi.org/10.1515/crll.2001.044), Journal für die reine und angewandte Mathematik 535 (2001), the uniqueness theorem for binomial Thue equations.
* [P] Bjorn Poonen, [Uniform first-order definitions in finitely generated fields](https://math.mit.edu/~poonen/papers/uniform.pdf#page=14), Duke Mathematical Journal 138 (2007), Proposition A.3.
* For a complementary cubic parameter substitution at rational inputs see Yangcheng Li, [Undecidable Canonical Dimension in a Fixed Smooth Projective Family](https://hexagonmath.org/pdf/2612.13201v1#page=2). The affine substitutions here are on nonnegative integers.

The proof does not decide rational rank over a number field. Its undecidable numerical evaluations use the function field of a fixed positive-dimensional variety.
