# Sharp controls and rank restrictions for two compatibility equations

Work over \(\mathbb F_2\). Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Use the effective source \(T\) of dimension \(n\), quadratic visible map \(\Phi\), and capacity bound of the companion note. Thus \(\Phi(S)=A^m\), and on an affine domain lying in \(S\), generic polar rank at most \(2s\) bounds the number of visible labels by \(2^{m+s}\). If the full generic rank is \(R=2m-2\), the compatibility space has dimension two, and \(n\ge 2m+1\), every visible fiber has size an integer multiple of \(u=2^{n-2m-1}\).

## Generic rank of all selector lines in the form \(ab=cd=0\)

Suppose the two compatibility equations are \(ab=cd=0\), with independent affine bits \(a,b,c,d\), and assume \(R<2m\). The companion normal form theorem gives \(R=2m-2\). Put \(H=\ker(a_{\rm lin},b_{\rm lin},c_{\rm lin},d_{\rm lin})\).

**Proposition.** Generic rank on \(H\) is \(R-4\). For every nonzero binary direction \(v\) in the four-dimensional quotient \(T/H\), generic rank on the inverse image of \(\langle v\rangle\) is \(R-2\).

For the first claim, the polar of \(ab+cd\) has rank four with radical \(H\). Its Schur complement against a generic pencil element gives generic rank at most \(R-4\) on \(H\). If that rank were at most \(R-6\), each of the nine feasible \(H\)-cosets could contain at most \(2^{2m-4}\) visible labels. Their union would contain strictly fewer than \(4^m\). Thus rank on \(H\) is \(R-4\).

The feasible selector set is the product of two three-element subsets of \(\mathbb F_2^2\). In a three-element subset of \(\mathbb F_2^2\), any nonzero direction is the direction of exactly one contained affine line. If \(v\) has one nonzero component, the feasible selector set contains three disjoint lines of direction \(v\), one for each point in the stationary factor. If \(v\) has two nonzero components, the two individual factor lines form a four-point grid whose two diagonals are disjoint lines of direction \(v\). Consequently at least two disjoint feasible affine domains of dimension \(n-3\) have the direction asserted in the proposition.

Write \(F_\lambda\) for the fiber of visible label \(\lambda\), and sum their excess sizes over \(u\). The total excess is
\[
 E=\sum_{\lambda\in A^m} (|F_\lambda|-u)
 = |S|-4^m u=2^{2m-3}u
\]
because \(S\) is the union of nine \(H\)-cosets. Suppose the rank on the inverse image of \(\langle v\rangle\) were \(R-4\). Its affine lift \(D\) would meet at most \(2^{2m-3}\) fibers by image capacity, yet \(|D|=2^{2m-2}u\). For \(I\) the labels of fibers meeting \(D\), this gives
\[
 2^{2m-2}u = |D| \le \sum_{\lambda\in I}|F_\lambda|
 \le |I|u+E \le 2^{2m-2}u.
\]
Equality forces every fiber meeting \(D\) to lie entirely in \(D\). It also forces every fiber of size greater than \(u\) to meet \(D\). The same argument on a second disjoint lift forces every such fiber to lie there as well, contradicting \(E>0\). The rank on the inverse image of \(\langle v\rangle\) is therefore \(R-2\), since adjoining one dimension can increase alternating rank by at most two.

Over the parameter field, pivot on a nonsingular block of the generic restriction to \(H\), and let \(J\) be the radical of that restriction. Write \(L\) for the residual cross-pairing from the four selector dimensions to \(J^*\). Its rank is one or two, and its kernel contains no nonzero binary selector direction. Indeed, the absence of binary kernel vectors is exactly the rank assertion of the proposition. The residual block has rank at most four, so \(L\) has rank at most two since \(J\) pairs trivially with itself.

If \(L\) has rank two, its kernel is the direct sum of one parameter-field line in the \((a,b)\) selector plane and one in the \((c,d)\) selector plane. To see this, pivot on two independent cross-pairings. The selector directions of \(\ker L\) must pair trivially with one another: they are orthogonal to the radical-side pivot directions, so their mutual pairings survive the pivot, and a nonzero pairing would force rank at least six in this residual block. Adding independent multiples of the two compatibility forms changes only the selector-selector entries. Hence \(a\wedge b\) and \(c\wedge d\) both vanish on \(\ker L\). Each factor projection then has dimension at most one, and \(\dim\ker L=2\) proves the claim.

## Excluding a fixed generic row space on the common radical

**Proposition.** In the form \(ab=cd=0\), if the generic row space of the restriction to \(H\) is the parameter-field extension of a fixed binary subspace of \(H^*\), then \(R\ge 2m\). In particular this conclusion holds for \(R=6,m=4\) whenever the polars restricted to \(H\) span only one dimension.

Suppose deficient rank and let \(P\subseteq H^*\) be the fixed binary row space. Its dimension is \(R-4\). The assertion about generic row space implies that every component form restricted to \(H\) has row space in \(P\), by comparing parameter coefficients after projection modulo \(P\). The cross-pairing rows modulo \(P\) are linear functions of the original pencil parameters and represent \(L\) over the parameter field.

The linear algebra used here is the following. If two linear maps \(f,g\) over \(\mathbb F_2\) take pointwise dependent values and have no nonzero binary relation, then their images lie in the same fixed line. To prove this, if \(f\) has two independent values \(f(x),f(y)\), write \(g(x)=\alpha f(x)\) and \(g(y)=\beta f(y)\). Dependence at \(x+y\) gives \(\alpha=\beta\). Comparing any other input with \(x\) or \(y\) gives this same scalar wherever \(f\) is nonzero. At a zero of \(f\), comparisons with both \(x\) and \(y\) force \(g=0\). The resulting binary relation is forbidden, so \(f\) has image dimension one. For a nonzero \(f(x)\), every \(g(y)\) already lies in its line when \(f(y)\ne0\); when \(f(y)=0\), compare \(x+y\) and \(x\) to get the same conclusion.

If \(L\) has rank one, compare the cross-pairing row from one selector with each of the other three rows. Each pair is dependent over the parameter field, and therefore is pointwise dependent at every binary parameter value by specialization of the two-by-two minors. The absence of binary selector directions in \(\ker L\) excludes a binary relation among the two linear maps. The four cross-pairing rows modulo \(P\) consequently have all their values in the same fixed line. If \(L\) has rank two, its kernel splitting shows that the pair of rows from each selector factor is likewise dependent over the parameter field. Applying the same argument twice gives two fixed lines that contain all the row values modulo \(P\).

Thus every polar of the full pencil is supported in the span of the four selector covectors, \(P\), and at most two additional covectors on \(H\). This space has dimension at most \(4+(R-4)+2=R+2=2m\). Consequently its annihilator in \(T\) is nonzero since \(n\ge2m+1\), contradicting the removal of the common radical in the effective source. For \(R=6,m=4\), the restricted rank on \(H\) is two. A one-dimensional polar pencil there has a fixed binary row space, as claimed.

## Further fiber refinement for \(ab=ac+de=0\)

In the support-five normal form, all original fibers have size \(u\). Each of the three saturated slices \(a=d=0\), \(a=e=0\), and \(a=0,\ d+e=1\) can be subdivided by either \(b\) or \(c\), and each resulting affine domain is also a union of whole fibers. In particular \(a,b,d,e\) are constant on fibers contained in \(a=0\), as is \(c\).

Indeed, in the pivot notation of the companion note the generic radical on any of these slices is \(\ker\alpha\) inside \(J\). For the third slice the extra selector row is \((1+\lambda)\alpha\), which is nonzero because that slice has full rank. Both \(b\) and \(c\) annihilate \(J\) by the row-space result of the same note. On each of the three slices, either covector therefore lies in the generic row space. Its restriction as a covector on the slice direction is nonzero by independence of \(a,b,c,d,e\). Imposing one of its affine values drops rank by two: over the parameter field the covector is represented by pairing with a nonradical vector, and its kernel is the orthogonal hyperplane of that vector. The sub-slice has \(2^{n-3}\) points, so it meets at least \(2^{2m-2}\) labels by uniform fiber size, and at most \(2^{2m-2}\) by image capacity. Equality proves that all fibers meeting it lie inside it. The intersections of the original three slices fix each feasible pair \((d,e)\) at \(a=0\), so the constancy follows. Across the whole of \(S\), \(b\) is also constant on fibers, since the \(a=1\) branch is a union of fibers and there \(b=0\).

## Presentations attaining rank \(2m\) in both normal forms

The following controls give exact ordinary polar rank \(2m\) for every \(m\ge2\). A visible triple here is a quadratic map on the effective source. To obtain a linear projection of a quadratic equation system, introduce separate visible variables and constrain each to equal its displayed quadratic expression.

For \(ab=cd=0\), use an additional free bit \(t\) and take the two visible triples
\[
 (t,b+c,bt+ct), \qquad (b+ad,d+ac,ad+bd).
\]
The products agree on the feasible source since
\[
 (b+ad)(d+ac)=bd+ad+abc+acd=bd+ad .
\]
For the three possible values \(00,01,10\) of each of \((a,b)\), \((c,d)\), the triples of bits \((b+c,b+ad,d+ac)\) are
\[
\begin{array}{c|ccc}
 &00&01&10\\ \hline
00&000&001&100\\
01&110&111&010\\
10&000&011&101
\end{array}
\]
and cover every element of \(\mathbb F_2^3\). The bit \(t\) is independent, so the image is \(A^2\). The alternating pencil on these five bits has rank at most four and attains four on the compatibility form \(ab+cd\).

For \(ab=ac+de=0\), use the two visible triples
\[
 (d+a+ad,e+a+ae,a),\qquad
 (b+ad,c+ae+ac,bc+ac).
\]
At \(a=0\) the two input pairs are \((d,e),(b,c)\) and \(de=0\). At \(a=1\) the two input pairs are \((1,1),(d,e)\), since \(b=0\) and \(c=de\). The output coordinates equal the required products in both cases. This gives a bijection from the feasible set of selector bits to \(A^2\). Its ordinary rank is four, as the pencil lives on five bits and contains the rank-four polar of \(ac+de\).

In either construction, adjoining \(m-2\) independent usual AND equations on disjoint variable blocks adds \(2(m-2)\) to the generic polar rank. All new displayed visible variables enter only linearly, so these variables do not change the polar rank. This proves the claimed rank for the original equation systems with linear projections.
