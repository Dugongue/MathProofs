# Uniform families at the sharp projection degree

Let $k$ be a number field and fix $d\ge1$. Call an extension $E/k$ a **test field** if every finitely generated $k$-subalgebra admits a $k$-homomorphism to some extension of $k$ of degree at most $d$. This condition concerns the field over $k$, even when evaluating at a nonconstant parameter.

Let $T/k$ be of finite type and let $V\to T$ be a smooth projective family of geometrically integral varieties of relative dimension $N\ge1$. Let $X\subset V$ be closed with every geometric fibre a proper subset of the ambient fibre. Fix also a finite étale $k$-scheme $S$ of degree $r$ whose closed points have degrees at most $d$, and
$$
 n>d,\qquad n\in\{r\}\cup[r+d+1,\infty).
$$

**Theorem.** Given any $M>0$, there is a finite partition of $T$ into reduced locally closed strata $T_i$, and on each stratum a smooth projective family $Y_i\to T_i$ of geometrically integral $N$-folds with a morphism
$$
 \pi_i:Y_i\to V_{T_i}
$$
over $T_i$. On **every geometric fibre** this morphism is dominant generically finite of degree $n$, with full symmetric geometric monodromy, and the source has canonical volume at least $M$. For every test field $E$ and $a\in T_i(E)$ we have functorial bijections
$$
 (Y_i)_a(E)\simeq X_a(E)\times S(E)
$$
with $\pi_i$ inducing projection to the first factor and étale at all those fibre points. The curve carrying the labels in [the degree-spectrum proof](DegreeSpectrum.md) can be fixed once and for all across the family, independently even of $T,V,X,M$.

For one rational label take $n=d+2$. This is sharp if any rational parameter has Zariski dense rational points on its ambient fibre and at least one on its prescribed fibre. Only the labelling curve depends on the noneffective finiteness step in [the sharp-degree construction](SharpDegree.md).

## 1. Generic construction with constant tests

By Noetherian induction it suffices to work over an integral parameter space and obtain a nonempty open. After shrinking, embed $V$ relatively in $\mathbb P^b_T$, and use homogeneous forms of one degree cutting out $X$ there relative to $V$. Take $K=k(T)$ and write $V_\eta$ for the generic fibre.

The algebraic closure of $k$ in $K$ has finite degree $c$. Choose a prime $l$ greater than $c,d,b+1$ and the number of forms. A degree-$l$ extension $L/k$ stays a field over $K$. Indeed it is disjoint from the constant field by coprimality, and $K$ is regular over its constants. Also it stays a field over every test $E$ by specialization. A pair of nonzero zero divisors in $L\otimes_k E$ would specialize, retaining a nonzero coefficient of each, to a contradiction over a number field of relative degree at most $d$.

Combine the generators by independent coefficients in $L$ and take the norm. Its restriction to $V_\eta$ is nonzero by geometric integrality and properness of $X_\eta$. At every test parameter its zeros among ambient test points are precisely the required ones. Take powers to reach an arbitrarily large degree $m$ divisible by $l$, and write $F$ for the resulting form. We may shrink to keep the restriction nonzero as a section on each fibre.

For $Q$ of degree $m$ we need **both** generality over $\overline K$ and nonvanishing on test points in every fibre. The forms over $k$ with the prescribed residue norm reduction in [Section 1 of the sharp-degree proof](SharpDegree.md) meet every nonempty Zariski open in coefficient space over $\overline K$. Indeed the allowed coefficients contain a product of infinite subsets of $k$. Thus choose $Q$ over $k$, after imposing the finitely many open conditions over $\overline K$ below.


## 2. Spreading geometry and a volume certificate

Use the degree-$n$ curve map $g:C\to\mathbb P^1$ with $S$ in its fibre over zero, unramified there and with $C(E)=S(E)$ for every test. Using $g=[s_0:s_1]$, put on $V_\eta\times C_K$
$$
 W_\eta=\{Fs_0+Qs_1=0\}.
$$
The two Bertini tests of [Section 3 of the degree-spectrum proof](DegreeSpectrum.md) make this geometrically integral and keep the pullback of the geometric Galois closure connected over the geometric generic point of $V_\eta$. The same argument works over $\overline K$ because the image of the linear system has dimension $N+1$ there. We also impose smoothness of the moving member after principalizing the base ideal. Resolve $W_\eta$ projectively, preserving its smooth locus, to get $Y_\eta$. For the relevant characteristic-zero resolution setting compare the anonymous project *gln*, [field and smooth functoriality and the weak statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AlgebraicGeometry/Resolution/Statement.lean). Here we spread ordinary projective resolutions from generic points.

Write $H$ for the hyperplane class on $V$. Take $m$ large enough that $A_\eta=K_{V_\eta}+mH$ is ample and $n A_\eta^N\ge M$. The proof by principalization and adjunction in [Section 5 of the sharp-degree proof](SharpDegree.md) gives a nonzero section of
$$
 K_{Y_\eta}-\pi_\eta^* A_\eta .
$$
Indeed it does so on the auxiliary model using a nonzero canonical form on $C$. For a proper birational morphism $p$ between smooth models the sections of $K-p^*D$ upstairs are exactly those of $K-D$ downstairs. Pullback gives one direction, and extension from the complement of a codimension-two subset on the smooth target gives the other. Apply this on a common resolution over $V_\eta$.

After shrinking the base, spread the projective models, maps, and this section with the relative canonical bundles. The following conditions hold after further shrinking.

* The family $Y$ is smooth projective with geometrically integral fibres, and the map to the family $W$ is an isomorphism over the relative smooth locus of $W$. Indeed the isomorphism and inverse there spread from the generic fibre, with a further shrinking to remove the image of any remaining failure locus by constructibility.
* The degree and full geometric monodromy persist. One can see this by spreading the second Bertini test. The Galois closure of $g$ can be used over $k$ itself, since its geometric group already fills the symmetric group, so there is no constant extension in the arithmetic closure. Spread geometric integrality of both incidence varieties after generic flatness, using openness for geometrically integral projective fibres. Keep $F,Q$ nonzero and nonproportional on the fibres. Over a dense open of each ambient fibre the pencil pulls back the finite étale cover and its Galois closure. The latter remains integral, giving the full group, and the isomorphism above keeps the degree $n$.
* The relative adjoint class $A=K_{V/T}+mH$ is fibrewise ample, its top intersection is constant and the spread section remains nonzero on each geometric fibre. For the last assertion the nonvanishing locus on $Y$ is open and its image under the smooth projection contains the generic point. The section implies the lower bound $n A_a^N$ for the volume on each fibre.

## 3. Why the arithmetic assertion survives

No assertion about rational points is spread from the generic parameter. For **each** test $a\in T(E)$ in this open, the fixed curve forces the point over $a$ to have a label in $S(E)$. The norm construction identifies the equation $F=0$ on $V_a(E)$ with $X_a(E)$, and $Q$ does not vanish there. Thus every such point and label give a point of the relative smooth locus of $W$, with projection étale by the nonzero curve derivative. The resolution is unchanged there. This proves both directions of the functorial bijection.

Repeat on the reduced closed complement, treating irreducible pieces separately. This finishes the finite stratification. The construction gives families on strata and does not assert a simultaneous resolution across their boundaries.

