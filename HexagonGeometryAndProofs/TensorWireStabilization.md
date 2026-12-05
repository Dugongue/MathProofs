# Sharp and finite stabilization of tensor rank under bipartite wires

Let \(F\) be a field, \(T\ne0\) a tensor on \(V\), and \(H\) a bipartite graph on \(V\) with at least one edge. One-dimensional tensor factors may be used to put new sites in \(V\). On each edge \(e\) of \(H\), adjoin a wire of rank \(q_e^t\), where \(q_e\ge2\) and \(t\ge1\) are integers. Group the new factors at their incident sites with the factors of \(T\) and denote the resulting tensor by \(T_t\). Write \(r(S)\) for the rank of the flattening of \(T\) along \(S\mid V\setminus S\). Put
\[
M_H=\max\{r(S):\text{every edge of }H\text{ crosses }S\mid V\setminus S\}.
\]
A trivial flattening has rank one. Set \(L=\sum_{v\in V}\log_2 r(\{v\})\), \(b_e=\log_2 q_e\), \(b_*=\min_e b_e\), and \(B=\sum_e b_e\).

The first theorem below gives the sharp order of the convergence in Liu's matrix stabilization result and allows arbitrary bipartite sets of wires, including wires incident to the original tensor factors. The second gives exact equality at finite width under a condition on the maximizing flattenings. The graph-tensor cases of the underlying stabilization phenomenon and of the finite cutoff were studied by Wang, Cao, Li and Gao. [Liu, *A uniform exponent bound for asymptotic tensor rank*, Theorem 5.1](https://hexagonmath.org/pdf/2611.00972v1) · [Wang, Cao, Li and Gao, *Three-Block Bounds for the Asymptotic Rank of Weighted Graph Tensors*, Theorem 34 and Corollary 35](https://arxiv.org/pdf/2611.37796)

## A projection estimate in spectral spaces

All logarithms are base two. We use the following established spectral-geometry inputs in their stated domains. A normalized spectral point realizes the parties in a complete CAT(0) spectral space, preserving all prices. The log evaluation of a rank-\(q\) wire at \(x,y\) is \(d(x,y)\log q\). The price \(\delta(X)\) of the binary shared label on all original parties \(X\) is one. Restriction gives \(\delta(S)\le1\) for any subset \(S\subseteq X\), and \(\delta(S)\) is at least the diameter of \(S\). Prices are convex along simultaneous geodesic motions. Moving one site of a tensor changes its log price by at most the distance moved times the log dimension of that leg. Tangent blow-up at a point preserves the ambient spectral-space structure and never increases the price of a tuple moved to its radial tangent vectors. The price on an isometrically embedded convex planar patch is half the perimeter for three sites. Finally, on a triple with Gromov arms \(\alpha,\beta,\gamma\) the shared-label price is at least
\[
\alpha+\beta+\gamma-\left(\alpha^{-1}+\beta^{-1}+\gamma^{-1}\right)^{-1},
\tag{1}
\]
with harmonic term zero if an arm vanishes. The tripod inequality over general fields follows from the algebraically closed version and invariance of the joint spectral values under extension of the coefficient field, as detailed by Tomar. [Tomar, *Euclidean prices for tensors and graphs*, hypotheses H1–H10 and Lemma 2.2](https://hexagonmath.org/pdf/2612.00226v2) · [OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*](https://github.com/openai/math/blob/main/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf) · [OpenAI, *The matrix multiplication exponent is nine fourths*](https://github.com/openai/math/blob/main/preprints/The-matrix-multiplication-exponent-is-nine-fourths-November-24-2026/paper.pdf)

**Projection lemma.** Let \(A,B,x\) be original sites of a normalized point. Let \(D=d(A,B)\), \(\eta=1-D\), \(p\) the nearest point of \([A,B]\) to \(x\), \(h=d(p,x)\), and \(s=\min(d(A,p),d(B,p))\). Then
\[
h^2\le 6\eta(s+h),\qquad h\le 3\sqrt{\eta},\qquad
h\le6\eta+\sqrt{6\eta s}.
\tag{2}
\]

**Proof.** Since \(0\le D\le1\), \(s\le1/2\), and \(h\le1\), the last two bounds follow from the first. We prove the first for \(D>0,h>0\). If \(D=0\), it follows from \(h\le1\). Let \(a=d(A,x)\), \(b=d(B,x)\). The Gromov arm at \(x\) is \(\gamma=(a+b-D)/2\). The other arms \(\alpha,\beta\) sum to \(D\) and \(\min(\alpha,\beta)\le\min(a,b)\le s+h\). From (1) and \(\delta(\{A,B,x\})\le1\) we obtain, whenever \(\gamma>0\),
\[
\eta\ge \frac{\gamma^2}{\gamma+\min(\alpha,\beta)}.
\tag{3}
\]
Indeed, the harmonic term is at most \(\gamma\min(\alpha,\beta)/(\gamma+\min(\alpha,\beta))\). For \(\gamma\ge h/2\), the right side of (3) is at least \(h^2/[4(s+3h/2)]\), hence at least \(h^2/[6(s+h)]\).

If \(p=A\) or \(p=B\), CAT(0) projection gives the Pythagorean inequality to the other endpoint, whence \(a+b\ge h+D\) and \(\gamma\ge h/2\). Suppose now that \(p\) is interior. Both angles at \(p\) from \(x\) to the endpoints are at least \(\pi/2\). If both have cosine at most \(-1/2\), their Euclidean comparison angles give
\[
a\ge d(A,p)+h/2,\qquad b\ge d(B,p)+h/2.
\]
In fact the cosine rule gives at least the square of the claimed bound, as \((r+h/2)^2\le r^2+h^2+rh\) for \(r\ge0\). Again \(\gamma\ge h/2\).

Otherwise choose an endpoint, say \(B\), whose angle \(\theta\) lies in \([\pi/2,2\pi/3]\). The side development used in Tomar's Lemma 5.4 gives
\[
\delta(\{A,B,x\})\ge \tfrac12\bigl(D+|A'-x'|+|B'-x'|\bigr),
\tag{4}
\]
where \(A'=(-d(A,p),0)\), \(B'=(d(B,p),0)\), and \(x'=(h\cos\theta,h\sin\theta)\). Here is the development for the ambient spectral space. Blow up first at \(p\). The tangent vectors for \(B\) and \(x\) lie in a convex planar sector since their angle is less than \(\pi\). The tangent vector for \(A\) lies on the opposite ray to \(B\), at angle \(\pi\). Now blow up at an interior point of the \(B\)-ray between the apex and the tangent vector for \(B\). All three geodesics start in the planar sector, including the one to the tangent vector for \(A\), which first runs down the boundary ray to the apex. The tangent sector there is a convex Euclidean half-plane. The three resulting points in it have the coordinates in (4) after a translation. The two tangent price comparisons followed by the planar patch law prove (4). [Tomar, Lemmas 2.2 and 5.4](https://hexagonmath.org/pdf/2612.00226v2)

For each endpoint \(E'\), let \(u\) be the signed horizontal separation of \(x'\) from that endpoint, taken positive towards the other endpoint. Let \(v=h\sin\theta\), so \(v^2\ge3h^2/4\). The two signed horizontal separations sum to \(D\). The contribution to the excess of (4) over \(D\) from the endpoint nearer to \(p\) is
\[
\frac12\bigl(\sqrt{u^2+v^2}-u\bigr)
=\frac{v^2}{2(\sqrt{u^2+v^2}+u)}
\ge\frac{3h^2}{16(s+h)}.
\]
The denominator bound follows from the triangle inequality through the origin and \(|u|\le s+h\). The contribution from the other endpoint is nonnegative. Since \(3/16\ge1/6\), (2) follows. \(\square\)

## Ordered factors on a spectral segment

If the sites are ordered on a segment of length \(D\), write \(S_j\) for the first \(j\) sites in that order. The log price of a tensor at these sites is at most the sum over \(j\) of the consecutive site distance times \(\log r(S_j)\). One way to see this is to take \(U_j\) to be the support space on the first \(j\) factors of the corresponding flattening. Then \(U_j\subseteq U_{j-1}\otimes F_j\), \(U_0=F\), and \(U_{|V|}=FT\). Expand a basis of each \(U_j\) in the product basis from the previous space. The tensors of these coefficients locally contract the path of wires of ranks \(\dim U_j\) to \(T\), so restriction and the wire price rule give the bound. This argument is valid with repeated sites since a zero-length wire has zero log price. [Liu, Theorem 5.1](https://hexagonmath.org/pdf/2611.00972v1) · [Oseledets, *Tensor-Train Decomposition*, Theorem 2.1](https://doi.org/10.1137/090752286)

If all sites are at one or the other endpoint and the cut is \(S\mid V\setminus S\), the price is exactly \(D\log r(S)\). Group the simultaneous factors at each endpoint. The matrix of that cut is mutually reducible with a rank-\(r(S)\) wire by local maps at those two sites. This also proves the price formula when one shore is empty.


## 1. Sharp convergence for simultaneous bipartite wires

**Theorem 1.** For the tensor \(T_t\) defined above, over every field,
\[
0 \le \log\widetilde R(T_t)-tB-\log M_H
   \le\frac{64L^2}{t b_*}.
\tag{5}
\]
If the single wire of rank \(q\) is placed on two additional parties and \(T\) has \(k\ge2\) original parties, write \(M=\max_S r(S)\). The same log excess is at most
\[
\frac{9(k-1)^2(\log M)^2}{\log q+\log M}.
\tag{6}
\]
For the fixed triangle tensor with wire dimensions \(2,2,2\) the log excess in (6) is at least \(1/[4(\log q+1)]\). Thus the order \(1/\log q\) in the universally valid single-wire bound cannot be improved.

**Proof.** The cut attaining \(M_H\) gives the lower bound in (5) by multiplicativity of matrix rank under the Kronecker product. For the upper bound, take a normalized spectral point on \(V\). Let \(p(T)\) be its log price for \(T\), and put
\[
\epsilon=\frac{\sum_{e\in E(H)}b_e(1-d_e)}{b_*}.
\]
Here \(d_e\) is the endpoint distance for \(e\). Every heavy edge has distance at least \(1-\epsilon\). Choose one edge to be the segment \(AB\), so \(D\ge1-\epsilon\). Whenever \(\epsilon\le1/256\), project all sites to this segment. By (2), the moves have length at most \(3\sqrt\epsilon\). The projections of the endpoints of any heavy edge have separation at least \(1-\epsilon-6\sqrt\epsilon\). Since \(D\le1\), the lesser projection coordinate is within \(\epsilon+6\sqrt\epsilon\) of \(A\), and the greater within that amount of \(B\). The two end intervals are disjoint, since \(2(\epsilon+6\sqrt\epsilon)<1-\epsilon\) in the stated range. Every heavy endpoint therefore belongs to one well-defined end interval, and every heavy edge joins the two intervals.

Move those endpoints from their projections to the appropriate ends of the segment. All heavy-edge vertices move by at most \(10\sqrt\epsilon\) in total. The other sites remain at their projections. In the new tensor placement, every positive-length consecutive bond in the ordering along \(AB\) crosses all heavy edges. The ordered-factor bound gives log price at most \(D\log M_H\) in this placement. We may restrict \(T\) to its minimal local spaces of dimensions \(r(\{v\})\). The price change under moving the legs of \(T\) is thus at most \(10 L\sqrt\epsilon\). For \(\epsilon\ge1/256\), the ordinary rank bound \(p(T)\le L\) suffices, as follows by expanding in a product basis of these minimal spaces. In all cases,
\[
p(T)\le \log M_H+16L\sqrt\epsilon.
\]
The wire product contributes exactly \(tB-tb_*\epsilon\) to the log price. Maximizing the sum over nonnegative \(\sqrt\epsilon\) by completing the square gives (5) by spectral duality.

For a single external wire of sites \(A,B\), project the original \(k\) sites to \(AB\) and order them by their projection coordinates. In this order the sum of successive distances between the original sites is at most \(D+6(k-1)\sqrt{1-D}\), by the triangle inequality and (2). The tensor train bound on the original placement uses bonds of rank at most \(M\), giving
\[
p(T)+D\log q-\log(q M)
\le 6(k-1)\log M\,\sqrt{1-D}-(\log q+\log M)(1-D).
\]
This includes \(D=0\) by the same projected-length estimate. Completing the square proves (6).

For sharpness, take \(T\) to be the triangle tensor with all wire dimensions two, so \(M=4\). Group the two new sites into two distinct original vertices. The resulting three-party triangle has widths \(x=1+\log q,1,1\), where a width is log wire dimension. Grouping cannot increase asymptotic rank. The exact rectangular exponent for \((x,1,1)\) is \(x+1+1/(4x)\) for \(x\ge1\), giving the stated lower bound. [Vassilevska Williams, *The exponents for rectangular matrix multiplication are also tight*, Theorem 1](https://people.csail.mit.edu/virgi/rectangularmultopt.pdf) · [OpenAI, *Exact square and rectangular matrix multiplication exponents over every field*, formalization summary](https://github.com/openai/math/blob/main/lean/docs/107.md)


## 2. Finite exact stabilization from a flattening gap

**Theorem 2.** Assume additionally that no two maximizing \(H\)-crossing cuts of \(T\) differ by moving just one vertex \(v\) with \(r(\{v\})>1\) that is incident to no edge of \(H\). More precisely, this means that \(S,S\mathbin{\triangle}\{v\}\) cannot both attain \(M_H\). Define
\[
g=\min\{\log M_H-\log r(S): S\text{ crosses all of }H,\ r(S)<M_H\},
\]
with \(g=+\infty\) if all \(H\)-crossing cuts maximize. Then
\[
\widetilde R(T_t)=2^{tB}M_H
\quad\text{whenever}\quad
t b_* \ge \max\{256L,\ 60L+3L^2/g\},
\tag{7}
\]
where \(L^2/g=0\) for \(g=+\infty\).

**Proof.** Keep the notation of the proof of Theorem 1 and first assume \(\epsilon\le1/256\). We strengthen the motion bound for heavy-edge vertices to a linear bound in \(\epsilon\). For an edge \(uv\in E(H)\), let \(s_u,s_v\) be the distances of their projections to their assigned endpoints of \(AB\), and \(h_u,h_v\) their distances to their projections. The assigned endpoints are distinct and each is the nearer end. Using \(|p_u-p_v|=D-s_u-s_v\), where \(p_u,p_v\) are the projections, gives
\[
S:=s_u+s_v\le D-d(u,v)+h_u+h_v\le\epsilon+h_u+h_v.
\]
The local bound in (2) gives \(h_i\le6\epsilon+\sqrt{6\epsilon s_i}\). Consequently \(S\le13\epsilon+\sqrt{12\epsilon S}\le 19\epsilon+S/2\). Thus \(s_u,s_v\le38\epsilon\), \(h_u,h_v\le22\epsilon\), and the moves from each site to its assigned endpoint cost at most \(60\epsilon\) in distance. Every heavy-edge vertex has an incident edge to which this estimate applies.

After the same moves as in Theorem 1, retain the heavy endpoints at the segment ends. Independently move each other projected vertex to \(B\) with probability equal to its projection coordinate divided by \(D\), and to \(A\) otherwise. Let \(\zeta\) be the probability that the resulting cut has rank less than \(M_H\). Each resulting cut crosses \(H\). Successive applications of geodesic convexity in one leg at a time show that the log price before the randomization is at most the expected log price afterwards. The endpoint formula bounds this by \(D\log M_H-Dg\zeta\) for finite \(g\). The expression is \(D\log M_H\) if \(g=+\infty\), when \(\zeta=0\).

For each vertex \(v\) incident to no heavy edge and with \(r(\{v\})>1\), condition on every other outcome of the independent randomization. Under the hypothesis, at least one of the two endpoint choices at \(v\) gives a suboptimal cut. Therefore the smaller of the two probabilities at \(v\) is at most \(\zeta\). Its projection has \(s_v\le D\zeta\), and (2) now gives
\[
h_v \le 6\epsilon+\sqrt{6\epsilon\zeta}.
\]
Vertices of local rank one have zero motion cost since their dimensions can be reduced to one. Summing the distance prices over all tensor legs bounds the price of the original placement by
\[
p(T)\le D\log M_H-Dg\zeta+60L\epsilon+\sqrt6\,L\sqrt{\epsilon\zeta}.
\]
For \(g=+\infty\) omit the two terms in \(\zeta\). Otherwise \(D\ge1/2\), and completing the square in \(\sqrt\zeta\) bounds the sum of these two terms by \(3L^2\epsilon/g\). Subtracting the cost \(t b_*\epsilon\) from the log price of the weight-\(t\) wires proves the claimed upper bound when \(\epsilon\le1/256\). When \(\epsilon\ge1/256\), the bound \(p(T)\le L\) and \(t b_*\ge256L\) give it directly. The flattening lower bound from (5) finishes the proof. \(\square\)

In the single-external-wire case the stability hypothesis holds for three-tensors whose largest local rank is strictly larger than the other two. The only maximizing partitions of the original legs are the two complementary cuts singling out the dominant leg. These differ in all three original vertices. In particular, Tomar's generic unbalanced tensors in formats with exponents \(a,b<1\) and \(a^2+b^2>1\) give examples over infinite fields with \(\widetilde R(T)>M_H\) before the wire is added and equality after a finite threshold. [Tomar, Proposition 1.1](https://hexagonmath.org/pdf/2612.00226v2)
