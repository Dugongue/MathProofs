# Ramification required by Kummer evaluation schemes

Let \(E/\mathbb Q\) be the elliptic curve \(y^2+y=x^3-x\), with \(P=(0,0)\), and let \(T_n=[5^n]^{-1}(P)\) for \(n\ge1\). Its base change to \(\mathbb Q_5\) is finite étale. Write \(F=\mathbb Q_5\), and normalize the valuation \(v\) of its algebraic closure by \(v(5)=1\).

## Theorems

1. If \(K/F\) is finite with residue field \(\mathbb F_5\), and
   \[
   [5^{n+m}]z=[5^m]P
   \]
   for some \(z\in E(K)\) and \(m\ge0\), then \(5^n\mid e(K/F)\). There is a totally ramified extension of degree \(5^n\) realizing the equation with \(m=0\). Thus the minimum ramification allowing a point on any of the detour schemes is exactly \(5^n\).
2. Let \(D_n/F\) be the splitting field of the finite étale scheme \(T_n\), and \(I_n\) its inertia group. A finite extension \(K/F\) admits a proper regular locally standard semistable model of \(T_{n,K}\) exactly when \(D_n\subseteq K^{\mathrm{ur}}\). The least possible ramification is \(e(D_n/F)=|I_n|\), attained by \(D_n\), and
   \[
   4\cdot 5^n\mid |I_n|,\qquad
   |I_n|\le 480\cdot5^{6n-4}.
   \]
   Here the residue degree of \(K\) is unrestricted. In particular, no fixed finite extension produces such models for all \(n\).

The second theorem applies to the blowup output of semistable reduction over every DVR, when that result is used to produce a semistable model of the finite evaluation scheme from any proper flat model. Its existence for each \(n\) is elementary in this zero-dimensional case, by taking a splitting field. The theorem gives a ramification lower bound for any extension chosen by the general reduction theorem. [Announced semistable reduction theorem, Theorem D](https://www.math.ias.edu/~bhatt/resolutions/overview.pdf#page=18)

## Local computation

Modulo \(5\) the equation has seven affine points and one point at infinity. The reduction is good and ordinary, with trace \(-2\). Let \(Q=[8]P\), a point of the formal kernel, and let \(s=-x/y\) be the formal parameter at the identity. Direct doubling in the given Weierstrass equation gives
\[
[2]P=(1,0),\qquad [4]P=(2,-3),\qquad Q=(21/25,-69/125).
\]
Consequently \(s(Q)=35/23\), with valuation \(1\).

In the formal parameter write \(g(X)=[5](X)\in\mathbb Z_5[[X]]\). Its linear coefficient is \(5\), and ordinarity says the first nonzero coefficient of its reduction modulo \(5\) is the unit coefficient of degree \(5\). This is the height-one formal-group criterion, equivalently the nonzero linear term of Verschiebung after relative Frobenius. For \(0<v(x)<1/4\) the degree-\(5\) term has strictly least valuation, so \(v(g(x))=5v(x)\). For \(v(x)\ge1/4\) every term has valuation at least \(5/4\). In particular, every formal point \(w\) satisfying \([5^n]w=Q\) has \(v(s(w))=5^{-n}\) by iterating these rules backwards.

Such a \(w\) is attained over a totally ramified extension of degree \(5^n\). Weierstrass preparation factors \(g^{\circ n}(X)-s(Q)\) as a unit power series times a distinguished polynomial of degree \(5^n\), since the first nonzero term modulo \(5\) has that degree. Its constant term has valuation \(1\), because the constant term of the unit is invertible. The distinguished polynomial is therefore Eisenstein. Any root is a formal parameter over the corresponding extension and gives the required point of the formal elliptic group.

A nonzero formal point \(\tau\) of exact order \(5^r\) has
\[
v(s(\tau))=\frac{1}{4\cdot 5^{r-1}}.
\]
Indeed an order-\(5\) root must have valuation \(1/4\), as the linear and degree-\(5\) terms have unequal valuations away from that value, with all other terms larger than the smaller one. At higher order, use the recursion \(v(g(x))=5v(x)\) since the image has valuation at most \(1/4\). Such primitive points exist for every \(r\), for example the successive Weierstrass root polynomials for \(g^{\circ r}\) have degrees \(5^r\) and simple roots, while the preceding one has degree \(5^{r-1}\). Simplicity follows from étaleness of multiplication in characteristic zero, or by formal translation of the derivative \(5^r\).

## Proof of the pointwise bound

The residue field assumption implies \([8]E(K)\) lies in the formal kernel. If \(z\) is a detour solution, then \([8]z=w+\tau\) for a formal point \(w\) with \([5^n]w=Q\) and formal torsion \(\tau\) killed by \(5^{n+m}\). The valuations of \(s(w)\) and \(s(\tau)\) are unequal when \(\tau\ne0\), since \(5^{-n}\) cannot be \(1/(4\cdot5^{r-1})\). The formal addition law is \(X+Y\) plus terms divisible by \(XY\), so \(v(s([8]z))\) is the smaller valuation. If it is \(5^{-n}\), its denominator is \(5^n\). If it is \(1/(4\cdot5^{r-1})<5^{-n}\), then \(r\ge n+1\) and the denominator is divisible by \(5^n\). Since the value group of \(K\) is \(e(K/F)^{-1}\mathbb Z\), the divisibility follows.

Conversely, take a root \(w\) over the Eisenstein extension above. Choose integers \(a,b\) with \(8a+5^n b=1\). Then \(z=[a]w+[b]P\) is a point over that extension with \([5^n]z=P\).

## Proof of the model bound

Let \(\mathcal T\) be a proper, locally standard semistable model over \(O_K\) with generic fibre \(T_{n,K}\). A standard chart
\[
\operatorname{Spec}O_K[x_0,\ldots,x_r,y_1,\ldots,y_s]/(x_0\cdots x_r-\varpi)
\]
is flat of relative dimension \(r+s\). At a point in the special fibre, an étale chart has open image and meets the generic fibre. Since the generic fibre has dimension zero, \(r=s=0\). Thus the model is étale, and proper étale of relative dimension zero is finite étale. Over a complete DVR with finite residue field, all geometric points of the generic fibre of a finite étale scheme are defined over the maximal unramified extension \(K^{\mathrm{ur}}\). Conversely, if all geometric points are defined over \(K^{\mathrm{ur}}\), each finite field factor of the generic algebra is an unramified extension of \(K\), so the disjoint union of their integer rings is finite étale and is a proper locally standard semistable model. This proves the criterion. Because \(K^{\mathrm{ur}}\) has value group \(e(K/F)^{-1}\mathbb Z\), containment \(D_n\subseteq K^{\mathrm{ur}}\) requires \(e(D_n/F)\mid e(K/F)\). Taking \(K=D_n\) proves attainment. The Galois action on the \(E[5^n]\)-torsor \(T_n\) is faithful by definition of \(D_n\) and is affine after choosing a torsor point and a basis of \(E[5^n]\). The affine group over \(\mathbb Z/5^n\mathbb Z\) has order \(5^{2n}\cdot 5^{4(n-1)}\cdot(25-1)(25-5)=480\cdot 5^{6n-4}\), giving the finite upper bound.

For \(w\) as above, \(z=[a]w+[b]P\) belongs to \(T_n\), and \([8]z=w\), since \(8a+5^n b=1\) and \([5^n]w=[8]P\). Therefore \(w\in E(K^{\mathrm{ur}})\) and \(5^n\mid e(K/F)\). All differences of geometric \(T_n\)-points are also in \(E(K^{\mathrm{ur}})\). They include a formal point of order \(5^n\), whose valuation denominator is \(4\cdot5^{n-1}\). Hence \(4\cdot5^n\mid e(K/F)\).

This is a written proof for the explicitly given Kummer schemes and detour equations. Under the stable-map realization of those schemes, the first theorem gives the same pointwise ramification bound in every attainable stable-map degree over residue field \(\mathbb F_5\). The second concerns the reduced minimum-degree fibre and imposes a stronger bound on simultaneous semistable modelling of its whole Galois set.
