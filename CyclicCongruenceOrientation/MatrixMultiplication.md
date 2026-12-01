# The joint determinant character of rectangular matrix multiplication

Let \(k=\mathbb F_q\). Write \(P,Q,R\) for the maps on the three spaces of the matrix multiplication bilinear map
\[
\operatorname{Mat}_{a\times b}(k)\times\operatorname{Mat}_{b\times c}(k)\longrightarrow
\operatorname{Mat}_{a\times c}(k).
\]
For an isotopy, \(T'(Px,Qy)=R\,T(x,y)\). The inverse transpose on the third space converts to the trilinear convention. Over \(\mathbb F_3\) it leaves the determinant sign unchanged.

Suppose \(q-1\mid c\) and \(\gcd(a,b,q-1)=1\). On the promise class of raw-basis copies of this tensor, the intrinsic ordered slice algebra yields a calibrated value of
\[
(\det Q)^a(\det R)^{-b}
\]
shared by every transporter. Every determinant triple satisfying the equation is attained if an ordinary transporter exists. The calibrated character test and one ordinary TI query therefore decide special-linear tensor isomorphism on this class.

For \(k=\mathbb F_3\), \(a,b\) odd and \(c\) even, the character is \(\det Q\det R\). Its kernel has index two in the full determinant group, and all three determinant marginals are surjective. In particular two distinct special-linear classes sit inside one ordinary TI class, even when all three spaces are large.

## Ordered slices recover the relevant common action

For each \(x\), write \(L_x(y)=T(x,y)\). Compute the algebra of pairs \((D_Y,D_Z)\) satisfying \(D_Z L_x=L_xD_Y\) for all \(x\). The universal quantifier makes the algebra independent of the basis chosen for the first mode. Under a transporter the algebra changes by conjugation by \(Q\) and \(R\) in its two components.

In standard matrix multiplication, \(L_{e_{ij}}\) copies row \(j\) of the input to row \(i\) of the output and zeroes the remaining rows. Commutation with those elementary maps forces the off-diagonal row blocks of \(D_Y,D_Z\) to be zero and all the diagonal blocks of both to agree. Conversely a common row action satisfies the equations. Thus the algebra is split \(\operatorname{Mat}_c(k)\). As modules for the same split algebra, the second and output spaces have \(b\) and \(a\) copies of its natural module.

In each input choose matrix units in the computed algebra and adapted module frames. Such units can be extracted by standard fixed-characteristic finite-algebra decomposition, and the frames are obtained by extending a basis in the image of the first diagonal unit via the first-column units. The same units are used on both spaces within one input. In these frames, conjugation between the source and target split algebras is inner, say by \(C\) on their common natural module. After dividing that action out, the two maps commute with the matrix units. They then act by arbitrary changes of multiplicity coordinates. Their contributions to determinants are \(c\)-th powers and are \(1\) under \(q-1\mid c\). The two adapted determinants are consequently \((\det C)^b\) and \((\det C)^a\). Passing back to raw bases multiplies each determinant by the corresponding target/source frame ratio. These ratios give the claimed calibrated value. [Ivanyos–Qiao, Theorem 18](https://arxiv.org/html/1708.03495v3)

## Exact correction

In standard coordinates the maps
\[
 x\longmapsto A x B^{-1},\qquad y\longmapsto B y C^{-1},\qquad
 z\longmapsto A z C^{-1}
\]
are actual autotopisms, with \(A,B,C\) arbitrary invertible square matrices of sizes \(a,b,c\). Their determinant triples are
\[
\left((\det A)^b(\det B)^{-a},\;(\det B)^c(\det C)^{-b},\;
(\det A)^c(\det C)^{-a}\right).
\]
The first coordinate ranges independently over \(k^\times\) by the gcd condition. The last pair ranges over \((t^b,t^a)\) for \(t\in k^\times\). The gcd condition makes this parameterization injective and makes \((u,v)\mapsto u^a v^{-b}\) surjective. Thus that pair set is the whole character kernel. The intrinsic algebra proved the matching upper bound for all autotopisms. Given any ordinary transporter, composition with these source autotopisms supplies every triple in its calibrated coset.

The proof uses only one ordered slice algebra and an explicit supply of autotopisms. Its sufficient guarantee is on raw-basis copies of rectangular matrix multiplication.
