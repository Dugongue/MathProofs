# Vanishing integral first homology with arbitrary arithmetic tests

A smooth parameter space can have infinite geometric fundamental group, **zero integral first homology** and no connected geometric finite étale covers of any of the degrees $2,\ldots,M$, with $M$ specified in advance. We impose these conditions simultaneously on all the linear extension schemes in [Geometric cover degrees](../GeometricCoverDegrees/README.md). In particular one can remove all solvable geometric monodromy while retaining undecidable point tests.

## 1. Statement

Fix an integer $M\ge2$, a finitely generated field $F$ of characteristic zero and projective morphisms $Y_1,\ldots,Y_n\to B$ with $B$ projective over $\mathbb Q$. There are a smooth rational Fano cubic $C/\mathbb Q$, a closed immersion $t\mapsto L_t$ of $B$ into its scheme of linear spaces of a fixed dimension, and an open $U\subset B$ containing all real and all $F$-valued points. Let $I_k(t)$ be the full scheme parametrizing linear spaces on $C$ containing $L_t$ and having dimension $\dim L_t+k$. For $1\le k\le n$ the following hold.

* Over $U$, these schemes form smooth projective families with geometrically integral fibres of arbitrarily large dimension and ample canonical bundle. There are no larger linear extensions.
* For every $\mathbb Q\subseteq E\subseteq F$ and $t\in B(E)$,
$$
 I_k(t)(E)\ne\varnothing
 \quad\Longleftrightarrow\quad
 Y_j(t)(E)\ne\varnothing\ \text{for some }j\ge k .
$$
* Each complex fibre over $U$ has perfect topological fundamental group. In particular its $H_1$ with integral coefficients vanishes. Each geometric fibre there has infinite étale fundamental group with no nontrivial solvable finite quotient and no connected finite étale cover of degree between two and $M$ inclusive. Its geometric Picard group is torsion-free and its Albanese variety is trivial.
* For every number field $K$ and $t\in U(K)$, each $I_k(t)$ has index one and a nonempty étale Brauer–Manin set.

There is no conjectural height assumption. The first nontrivial geometric cover degree here is bounded below, with no exact value prescribed. The earlier exact-prime construction allows a cyclic quotient of that prime order.

## 2. Two triangle systems with perfect triangle groups

Choose an arbitrarily large odd multiple $e$ of $15$. Put $q=2^e$ and $G=\mathrm{SL}_2(\mathbb F_q)=\mathrm{PSL}_2(\mathbb F_q)$. By Zsigmondy's primitive divisor theorem choose primes $r,s$ with
$$
 \operatorname{ord}_r(2)=e,\qquad
 \operatorname{ord}_s(2)=2e .
$$
Thus $r\mid q-1$ and $s\mid q+1$. Since $r\ge e+1$ and $s\ge2e+1$, we take both larger than $31,M$ and any further fixed bounds used below. We construct generating triples of product one and orders
$$
 (7,31,r),\qquad (2,3,s).
$$
The pairs within each triple are coprime and the two lists are disjoint. For background on these groups and their Beauville structures see [Garion, §§2–3, especially Table 3](https://arxiv.org/pdf/1003.2792#page=8).

The orders $7,31$ divide $q-1$ since $3,5$ divide $e$. Take $X$ diagonal with eigenvalues $\lambda,\lambda^{-1}$ of order seven. Specify the trace of $Y$ to be $\mu+\mu^{-1}$ and that of $XY$ to be $\nu+\nu^{-1}$ for $\mu,\nu\in\mathbb F_q^\times$ of orders $31,r$ respectively. The two linear equations on the diagonal entries of $Y$ are independent. Set one off-diagonal entry equal to one and choose the other to give determinant one. Distinct eigenvalues give the prescribed orders of $X,Y,(XY)^{-1}$.

For the second triple take $X$ upper unipotent with upper-right entry one. Take $\eta$ of order $s$ in the norm-one group in $\mathbb F_{q^2}^\times$, so $u=\eta+\eta^{-1}$ belongs to $\mathbb F_q$. It is different from one since $s>3$. Set the diagonal entries of $Y$ to zero and one and its lower-left entry to $u-1$, and choose the upper-right entry for determinant one. Then $Y$ has order three and $XY$ has trace $u$ and order $s$.

Dickson's subgroup list gives generation as follows. Each generated group is perfect because it is a quotient of
$$
 \Delta(a,b,c)=\langle x,y,z\mid x^a=y^b=z^c=xyz=1\rangle
$$
with pairwise coprime $a,b,c$. In an abelian quotient the order of $x$ divides both $a$ and $bc$, and likewise for the other generators. Thus a nontrivial generated group cannot lie in any solvable subgroup. The exceptional groups are excluded by the large prime orders. For any proper divisor $f$ of $e$ we have $2f<e$ since $e$ is odd. Neither $r$ nor $s$ divides $2^f(2^{2f}-1)$, excluding proper subfield subgroups. This exhausts the list.

## 3. The surface and its fundamental group

By the Riemann existence theorem the triples give connected regular $G$-covers $D_i\to\mathbb P^1$ branched at $0,1,\infty$ with the indicated orders. Both curves have genus greater than one by Riemann–Hurwitz. By the three-point descent theorem for Belyi maps, these covers are defined over a number field after finite extension. Equivalently, finite étale covers of the thrice-punctured projective line over $\mathbb C$ descend to $\overline{\mathbb Q}$ by invariance of the geometric fundamental group for algebraically closed extensions in characteristic zero. Normalize the projective line and descend the two finite sets of deck transformations as well. Enlarge the field so all maps and group actions are defined over it.

A point stabilizer is trivial or conjugate into one of the cyclic inertia groups. The two disjoint lists of primes therefore make the diagonal action free. The smooth projective quotient
$$
 S=(D_1\times D_2)/G
$$
has ample canonical bundle by finite étale pullback and contains no geometric rational curve, since a map from a projective line lifts to the covering product. Choose a finite Galois extension $L/\mathbb Q$ over which these data and a point of $S$ are defined, by adjoining the residue field of a closed point and taking a normal closure.

Write $\Delta_1,\Delta_2$ for the triangle groups and $K_i=\ker(\Delta_i\to G)$. Each $K_i$ is the surface group of $D_i$. As in [Geometric cover degrees, §4](../GeometricCoverDegrees/README.md), the topological fundamental group of $S$ is
$$
 \Gamma=\Delta_1\times_G\Delta_2.
$$
Indeed, in a three-point cover filling in the punctures kills the conjugates of the peripheral loops raised to their respective inertia orders. The triangle group thus describes homotopy classes of paths from a chosen point of $D_i$ to its translates, with concatenation using the translating element. A loop on the free quotient lifts to a pair of these paths with the same translating element. This description applies to any complex embedding of the defining field, since the group and the inertia orders are preserved under conjugation.

## 4. Why integral homology vanishes

We first verify $H_2(G,\mathbb Z)=0$. Equivalently $H^2(G,\mathbb Q/\mathbb Z)=0$ by the universal coefficient theorem with divisible coefficients. Restriction to a Sylow subgroup is injective on the corresponding primary part by corestriction. For any odd prime dividing $|G|=q(q-1)(q+1)$ a Sylow subgroup is cyclic, by the two cyclic tori of orders $q-1$ and $q+1$ and coprimality of these odd factors. Hence the odd-primary parts vanish.

The upper unitriangular subgroup is a Sylow two-subgroup $V$, identified with the additive group of $\mathbb F_q$. Its degree-two cohomology with these coefficients identifies with alternating biadditive pairings by the exterior-square formula for second homology of abelian groups. Equivalently one takes the commutator pairing in a central extension, whose vanishing would make the extension abelian and thus split by divisibility. A restricted class gives a pairing $B$ invariant under all scalar multiplications, since conjugation by diagonal matrices acts by squares and squaring permutes $\mathbb F_q^\times$. Thus
$$
 B(ax,y)=B(x,a^{-1}y)\qquad(a\ne0).
$$
Applying additivity to $a+1$ for $a\ne0,1$ gives
$$
 B\big(x,((a+1)^{-1}+a^{-1}+1)y\big)=0 .
$$
Here pairing values have exponent dividing two. Choose $a$ with $a^2+a+1\ne0$ as well. The displayed scalar is nonzero, so the pairing vanishes identically. This proves the homology assertion.

For each $i$, the five-term exact sequence for $K_i\to\Delta_i\to G$ now gives
$$
 0=H_2(G,\mathbb Z)\longrightarrow
 K_i/[\Delta_i,K_i]\longrightarrow H_1(\Delta_i,\mathbb Z)=0 .
$$
The copy of $K_i$ supported on one coordinate of $\Gamma$ is therefore contained in the commutator subgroup of $\Gamma$, since $\Gamma$ projects onto $\Delta_i$. The quotient by the two kernels is $G$, itself perfect as a quotient of a perfect triangle group. Thus $\Gamma$ is perfect.

Let $H$ be any finite quotient of $\Gamma$ whose order is divisible by neither $r$ nor $s$. Modulo the image of either $K_i$, this quotient factors through the opposite triangle group. Its large-prime generator is killed, leaving two inverse generators of coprime orders. Thus the image of each $K_i$ is all of $H$. The two images commute, forcing $H$ to be abelian, hence trivial. In particular there is no nontrivial homomorphism to a symmetric group of degree at most $M$.

The profinite completion is nevertheless infinite. The finite-index subgroup $K_1\times K_2$ has finite quotients of unbounded order by surface homology. Taking cores of their kernels gives finite quotients of $\Gamma$ of unbounded order. All the group conclusions persist for finite products of these surface fundamental groups, including products over different conjugates of $S$.

## 5. Restriction of scalars and accessible points

Let $k$ be the algebraic closure of $\mathbb Q$ in $F$ and take a smooth projective geometrically integral model $V/k$ of $F$. Choose the lower bounds on the primes in §2 as follows, **before** choosing the field $L$. If $\dim V\ge1$ take a fixed smooth geometric complete intersection curve $T$ of general very ample divisors on $V$, using $V$ itself in dimension one. Require
$$
 \min(r,s)> 12(2g(T)+1).
$$
No extra bound is needed in dimension zero.

Put $A_0=\operatorname{Res}_{L/\mathbb Q}S$. This is smooth projective and geometrically integral, with a rational point by the choice of $L$. Indeed over the algebraic closure it is the product of the conjugates of $S$ indexed by embeddings $L\hookrightarrow\overline{\mathbb Q}$. Projectivity follows by descent of the exterior product of conjugate ample bundles. Its canonical bundle is ample and its geometric fundamental group is the corresponding product, with the properties in §4. For any number field $K$, $A_0(K)=S(K\otimes_{\mathbb Q}L)$ is finite. The tensor product is a finite product of number fields over $L$. For each such field, Chevalley–Weil lifts all points of $S$ to $D_1\times D_2$ over one finite extension, and Faltings gives finiteness there. See [Geometric cover degrees, §3](../GeometricCoverDegrees/README.md) for the finite-extension argument and references.

We claim $A_0(F)=A_0(k)$. A rational map from $V$ to $A_0$ extends to a morphism, since there are no geometric rational curves in the target. Indeed resolve its indeterminacy by smooth blowups and descend through the last blowup successively, using constancy on projective-space fibres and the direct image of the structure sheaf. If the morphism were nonconstant, after geometric base change it would project nonconstantly to a conjugate of $S$ and then to one of the two projective lines. The latter two projections are jointly finite because their composite with the product cover is finite. The resulting map to the line stays nonconstant on $T$ by positivity of the intersection of the pullback of a point with the curve class.

For either projection of the conjugate surface, the three branch-value divisors are divisible by the respective orders $a,b,c$ of its triple. This can be checked after the finite étale product cover, where it follows from the curve ramification indices, and descends coefficient by coefficient since the covering is unramified. All divided divisors are Cartier by smoothness. Thus on $T$ the resulting map of degree $d$ has at most $d/a,d/b,d/c$ distinct points in those three fibres respectively. In particular $d\ge c$ where $c$ is $r$ or $s$. Riemann–Hurwitz gives
$$
 2g(T)-2\ge d(1-1/a-1/b-1/c)\ge d/12,
$$
contrary to the choice of primes. Thus the map is constant, and its value is defined over $k$ by geometric integrality of $V$. This argument is unaffected by the size of $L$ or the number of conjugate factors. In dimension zero the claim holds directly.

## 6. Application to the extension schemes

Use [the arithmetic transfer of Geometric cover degrees, §5](../GeometricCoverDegrees/README.md) with $A=A_0^h$ for sufficiently large $h$. Take the marked rational point from the chosen $L$-point of $S$ in every factor. Take the finite reduced subscheme formed from the Galois orbits of $A(k)$, which contains every $F$-point by §5 and therefore every point over any intermediate field. The transfer only uses these point properties, smooth projectivity, sufficiently large dimension and nef canonical bundle. In particular, the matrix interpolation, common open of smoothness and identification of the actual extension schemes of the cubic are unchanged. All prescribed arithmetic tests hold at the stated parameters. The same finite local scheme supplies index one, and the Brauer comparisons after arbitrary finite étale pullbacks yield survival of its adelic points as in [Smooth extensions, §5](../SmoothExtensions/README.md).

The Morse comparison there identifies the **topological** fundamental group of each complex incidence fibre with that of $A$. Thus §4 gives perfectness and zero integral first homology. Its finite quotients control connected geometric finite étale covers by comparison and invariance under algebraically closed extension in characteristic zero. No nontrivial finite solvable group is perfect. A connected cover of degree $2\le d\le M$ would give a nontrivial transitive permutation action of that degree, excluded in §4. Vanishing of integral first homology gives trivial Albanese by Hodge theory. Torsion line bundles are excluded by Kummer, since there is no nontrivial geometric cyclic quotient. This proves the theorem.

The decision consequences in [Geometric cover degrees, §6](../GeometricCoverDegrees/README.md) thus retain their original arithmetic inputs with vanishing integral first homology at every level. The first extension can encode solubility of smooth cubic inputs and the second an undecidable membership problem on a fixed soluble slice. Alternatively, on that slice use [the simply connected first level construction](../SmoothExtensions/README.md) to replace the first extension scheme by a smooth complete intersection of quadrics with a rational point. Its preservation of all positive-dimensional linear spaces keeps every higher extension scheme unchanged on the common open containing all rational parameters. In this last variant the fundamental group is trivial at the first level and infinite perfect at the higher levels.
