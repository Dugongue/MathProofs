# Every proper subgroup can miss a coherent action or a group extension

For every prime \(p\ge 7\), rank \(R\ge 6\), and integer \(m\ge 1\), there is a prescribed action of \(G=(C_p)^R\) on the homotopy groups of a split Postnikov space for which exactly \(p^m\) based coherent action classes agree with the strict action on every proper subgroup. The construction gives an exact count of invisible classes in degrees four and five for each testing rank at least five.

In degree two, the same construction gives class-two exponent-\(p\) groups, for every odd \(p\) and every quotient rank \(R\ge3\). Exactly \(p\) marked extensions of the prescribed action split above every proper quotient subgroup, with only one globally split extension. The split and nonsplit middle groups are abstractly nonisomorphic. The local splitting counts are explicit.

The earlier Lens proof identifies rank-\(r\) affine tests with the dual of a quotient of a rank-metric code by its words of rank at most \(r\). It also transfers a degree-one obstruction to coherent actions, with a one-rank interval between proven blindness and detection. Here the exterior part of the cohomology shifts the detection rank by an exact amount. [Rank-metric affine tests and split modular coherent actions](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/ComplexityLensCrossovers/LocalCoherence.md)

## 1. Cohomology from the invariant submodule

Write \(F=\mathbb F_p\) with \(p\) odd. Fix integers \(d\ge1\) and \(q\ge2\). Take
\[
E=\bigoplus_{i=1}^d E_i,\qquad
Y=\bigoplus_{i=1}^d Y_i,\qquad
\dim E_i=\dim Y_i=q,\qquad U=Y^*.
\]
Choose \(\tau_i\in E_i\otimes Y_i\) that induces an isomorphism \(Y_i^*\to E_i\). Put \(K=\langle\tau_1,\ldots,\tau_d\rangle\) and \(X=((E\otimes Y)/K)^*\). Define \(a(x)\in U\), for \(a\in E\) and \(x\in X\), by
\[
a(x)(y)=x([a\otimes y]).
\]
Let \(B\) be a vector space of dimension \(h\), put \(G=E\oplus B\), and let \(M=U\oplus X\) carry the \(G\)-action
\[
(a,b)\cdot(u,x)=(u+a(x),x).
\]
The map \(a:X\to U\) is surjective for every nonzero \(a\), since \(K\) contains no nonzero rank-one tensor and therefore \(y\mapsto[a\otimes y]\) is injective. The joint kernel of all \(a\) on \(X\) is zero, because the classes of the simple tensors span \((E\otimes Y)/K\).

All group cohomology below uses the indicated \(F\)-modules. For an elementary abelian group \(V\), write its cohomology with trivial coefficients as
\[
H^*(V;F)=\Lambda(V^*)\otimes\operatorname{Sym}(V^*).
\]
The exterior generators have cohomological degree one and their Bocksteins have degree two. This isomorphism is natural in \(V\). Indeed the periodic cyclic resolution gives one class in each degree for \(C_p\), with multiplication by the degree-two generator implementing the period shift. The degree-one class squares to zero by graded commutativity and has nonzero Bockstein because every homomorphism \(C_p\to\mathbb Z/p^2\) reduces to zero modulo \(p\). Tensor products of these resolutions give the formula for \(V\), and naturality of the exterior products and Bocksteins gives the stated naturality.

For a subgroup \(D\le G\) put \(S=\operatorname{pr}_E(D)\) and \(C=D\cap B\). A linear splitting \(D\cong S\oplus C\) makes the module action depend only on its \(S\) factor. Define
\[
K_S=K\cap(S\otimes Y).
\]
Every \(\sum_i c_i\tau_i\) has image \(\bigoplus_{c_i\ne0}E_i\) as a map \(Y^*\to E\), by disjointness of the \(Y_i\). Thus \(K_S\) is spanned by the \(\tau_i\) for which \(E_i\le S\).

**Lemma 1.** Under a fixed splitting \(D\cong S\oplus C\), the image of \(H^*(D;U)\to H^*(D;M)\) is the direct sum
\[
\operatorname{Sym}(D^*)\otimes
\left((U\otimes\Lambda C^*)\oplus(K_S^*\otimes\Lambda C^*)\right).
\]
The \(K_S^*\) factor has exterior degree one. The \(U\) factor has exterior degree zero. In particular the \(K_S^*\) factor is annihilated by every degree-one class pulled back from \(S\).

**Proof.** Both ends of the coefficient sequence \(0\to U\to M\to X\to0\) are trivial modules. Its connecting map sends an \(X\)-valued cocycle \(f\) to the cochain
\[
(g_1,\ldots,g_{j+1})\longmapsto
\operatorname{pr}_E(g_1)\bigl(f(g_2,\ldots,g_{j+1})\bigr).
\]
This follows by lifting \(f\) into the \(X\) summand of \(M\). The first term of the group cochain differential adds the displayed \(U\)-component, and the other terms have zero \(U\)-component. Consequently the connecting homomorphism is left cup multiplication by the action map, applied to the \(X\)-coefficient. On the \(S\) exterior factor it is
\[
\delta_k:X\otimes\Lambda^k S^*\longrightarrow U\otimes\Lambda^{k+1} S^*,
\qquad
x\otimes v\longmapsto \sum_j s_j(x)\otimes(s_j^*\wedge v).
\]
The polynomial factor and the exterior \(C\) factor pass through unchanged. Exactness identifies the image in the statement with the quotient by these connecting maps.

In exterior \(S\)-degree zero there is no incoming map. In degree one the map is evaluation \(x\mapsto (s\mapsto s(x))\), dual to \(S\otimes Y\to X^*\). Its cokernel is \(K_S^*\). We show that every higher exterior \(S\)-degree has zero cokernel. The dual of the degree-two cokernel consists of \(T\in\Lambda^2 S\otimes Y\) with \(\iota_\lambda T\in K_S\) for every \(\lambda\in S^*\), where \(\iota\) denotes exterior contraction. This follows by pairing with all \(x\otimes\lambda\) in the source of \(\delta_1\). Write
\[
\iota_\lambda T=\sum_{i:E_i\le S} c_i(\lambda)\tau_i,
\]
with each \(c_i\) linear. A second contraction by \(\lambda\) is zero. Since the \(Y_i\) are disjoint and \(\tau_i\) is nondegenerate on its block, this forces \(c_i(\lambda)=0\) whenever \(\lambda|_{E_i}\ne0\). These \(\lambda\) span \(S^*\): after fixing one of them, every functional vanishing on \(E_i\) is a difference of two that do not vanish there. Thus all the \(c_i\) are zero, and \(T=0\).

In any exterior degree \(k\ge3\), duality against \(\delta_{k-1}\) says that every \((k-1)\)-fold contraction of a tensor in the dual cokernel lies in \(K_S\). Every \((k-2)\)-fold contraction then lies in the zero degree-two dual cokernel. Contractions distinguish tensors, proving zero in degree \(k\) as well. This gives the direct sum and the annihilation claim. \(\square\)

## 2. Exact detection ranks and class counts

Let \(J_n(r)\) be the kernel of restriction from \(H^n(G;M)\) to the product of \(H^n(D;M)\) over all \(\dim D\le r\). Write \(g=\dim G=dq+h\), and put \(P(v,t)=\binom{v+t-1}{t}\). For the parameters below \(v>0\). Use \(\binom{h}{a}=0\) when \(a>h\).

**Theorem 2.** Suppose \(1\le n<p\) and \(r\ge n\). Then
\[
\dim J_n(r)
=d\sum_{\substack{a,t\ge0\\1+a+2t=n}}\binom{h}{a}
\begin{cases}
 P(g,t), & r<q+a,\\
 P(g,t)-P(q+h,t), & r=q+a,\\
 0, & r>q+a .
\end{cases}
\]
These dimensions give the exact number \(p^{\dim J_n(r)}\) of degree-\(n\) classes with zero restriction on the tested subgroups. They also give the size of every nonempty fiber of the joint restriction map.

**Proof.** First, any nonzero class of degree \(n\) with trivial vector-space coefficients is detected on a subgroup of rank at most \(n\). In a summand \(\Lambda^a(V^*)\otimes\operatorname{Sym}^t(V^*)\) with \(a+2t=n\), evaluate the alternating part on \(a\) vectors and the polynomial part on one more vector if \(t>0\). A nonzero tensor has such an evaluation nonzero. The claim for the polynomial follows from the one-variable root bound by induction on the number of variables, since \(t<p\). The span has rank at most \(a\) if \(t=0\) and \(a+1\le n\) otherwise. Distinct pairs \((a,t)\) stay in distinct exterior and polynomial degrees under restriction. Applying this to the image of a class in \(H^n(G;X)\) and using \(r\ge n\) shows that \(J_n(r)\) lies in the image from \(H^n(G;U)\).

Use Lemma 1 for \(G=E\oplus B\), with \(S=E\) and \(C=B\). We next eliminate the summands with coefficient \(U\). For a nonzero component in \(U\otimes\Lambda^a B^*\otimes\operatorname{Sym}^t(G^*)\), choose \(a\) vectors of \(B\) and, if \(t>0\), a vector \(v\in G\) giving a nonzero evaluation. Test on their span \(D\), of rank at most \(n\). Its projection to \(E\) has dimension at most one. Since \(q\ge2\), \(K_S=0\), and every component with coefficient \(K^*\) restricts to zero. For the \(U\)-component, Lemma 1 retains its exterior restriction on \(C=D\cap B\) and its polynomial restriction on \(D\). These are nonzero by the chosen evaluation. Different exterior and polynomial degrees cannot cancel. Thus \(J_n(r)\) has only components with coefficient \(K^*\).

Choose the dual basis \(z_i\) of \(K^*\), so \(z_i(\tau_j)=\delta_{ij}\), and represent each \(z_i\) by a \(U\)-valued degree-one class. Under restriction to \(S\), the degree-one class restricts to the dual of the same block when \(E_i\le S\), and otherwise gives zero. A general component with degrees \(1+a+2t=n\) has coefficients
\[
F_i\in\Lambda^a B^*\otimes\operatorname{Sym}^t(G^*),\qquad
\sum_i z_i F_i.
\]
On \(D\) choose a splitting \(D\cong S\oplus C\). The exterior factors of \(F_i\) restrict to sums of \(S\) and \(C\) factors. Every term using a positive exterior \(S\)-degree vanishes after multiplication by \(z_i|_S\), by Lemma 1. Hence the restriction is determined by the blocks \(E_i\le S\), with their coefficient evaluated on \(C\) in the exterior slots and on \(D\) in the polynomial slot. Surviving blocks are independent, and different \((a,t)\) have distinct exterior and polynomial degrees in the image. A nonzero restriction therefore needs at least a \(q\)-dimensional projection and an \(a\)-dimensional kernel \(C\). This proves the entire component invisible for \(r<q+a\).

At rank \(q+a\), any detecting subgroup has \(S=E_i\) and \(\dim C=a\) for its relevant block. Its polynomial arguments belong to \(E_i\oplus B\). Conversely, suppose the coefficient \(F_i\) restricted in the polynomial slot to \(E_i\oplus B\) is nonzero. Choose \(a\) exterior arguments \(c_j\in B\) so that their evaluation gives a nonzero polynomial there. They are independent by alternation, with the empty tuple allowed. If \(t=0\), take \(D=E_i\oplus\langle c_j\rangle\). If \(t>0\), choose a polynomial argument \(v=(s,b)\in E_i\oplus B\) with \(s\ne0\) and nonzero value. Such an argument exists because \(t\le n/2<p-1\): after fixing \(b\), a polynomial nonzero at zero cannot vanish at every nonzero point of a line through zero of \(E_i\). Choose a linear map from \(E_i\) to \(B\) sending \(s\) to \(b\), and take \(D\) to be the sum of its graph and \(\langle c_j\rangle\). This has rank \(q+a\), with kernel exactly \(\langle c_j\rangle\), and detects the coefficient. Therefore the invisible coefficient space at rank \(q+a\) is precisely the kernel of restriction to \(E_i\oplus B\) in its polynomial factor. That restriction on symmetric powers is surjective, since linear forms on a subspace extend.

At rank \(q+a+1\), take the span of \(E_i\), a tuple \(c_j\) giving a nonzero exterior evaluation, and a polynomial argument \(v\in G\) on which that evaluation is nonzero. The resulting subgroup has rank at most \(q+a+1\), and detects the component by Lemma 1. For constant polynomial coefficients the prior rank \(q+a\) already suffices. Combining these cases over all blocks gives the dimension formula. Each restriction map is linear, so every nonempty fiber is a coset of its kernel. \(\square\)

## 3. Exactly \(p^m\) coherent lifts indistinguishable on all proper subgroups

**Theorem 3.** For \(p\ge7\), \(R\ge6\), and \(m\ge1\), there are a finite vector space \(M'\) of dimension \(m((R-4)^2+R-5)\) over \(F\) and a linear action of \(G=(C_p)^R\) on \(M'\) with the following property. Prescribe this action in degree twelve and the trivial action in degree eight of
\[
W=K(F,8)\times K(M',12).
\]
Exactly \(p^m\) based coherent action classes lifting that representation agree with the strict action on every proper subgroup of \(G\). In particular, no proper subgroup detects any of those \(p^m\) classes.

For the more general module in Section 1, the exact number agreeing with the strict action on every subgroup of rank at most \(r\ge5\) is
\[
p^{\dim J_4(r)+\dim J_5(r)}.
\]
When \(\dim B\ge4\), rank \(q+4\) is the first rank bound that distinguishes every coherent lift.

**Proof.** The split-target coherent action theorem identifies the class set for the prescribed action, based at its strict representative, with \(H^4(G;M')\times H^5(G;M')\) naturally under restrictions. Its hypothesis allows arbitrary action on \(M'\) because the degree-eight action is trivial. The shear mapping space is \(M'\) tensored with the scalar shear space, so its two-term homotopy splitting is equivariant even for a modular action. [Split modular coherent action theorem](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/ComplexityLensCrossovers/LocalCoherence.md#coherent-lifts-for-modular-actions)

Apply Theorem 2 for \(n=4,5\). The top candidate for \(n=5\) has \(a=4,t=0\) and is invisible up to rank \(q+3\), then detected at \(q+4\). It occurs if \(h\ge4\). All other components are detected no later than \(q+3\), by the condition \(1+a+2t=n\) and the constant-polynomial detection at the boundary. This proves the sharp general rank bound.

Take \(d=1,h=4,q=R-4\), and take \(M'\) to be \(m\) direct copies of the resulting \(M\), with the same \(G\)-action on each. The coefficient dimension is \(m(q+q^2-1)\). The restriction rank for all proper subgroups is \(R-1=q+3\ge5\). The \(n=4\) kernel is zero there. The \(n=5\) kernel is one-dimensional per copy, coming exactly from \(a=4,t=0\). Cohomology with a finite direct sum of modules splits coordinatewise, so the joint kernel has dimension \(m\). \(\square\)

## 4. Class-two group extensions with identical local splitting counts

**Theorem 4.** For every odd prime \(p\) and \(q\ge2\), there is a fixed action of \(G=(C_p)^{q+1}\) on an elementary abelian group \(M\) of dimension \(q^2+q-1\) such that exactly \(p\) equivalence classes of extensions of \(G\) by \(M\) split over every proper subgroup of \(G\). Here equivalence fixes the kernel and quotient. The \(p\) middle groups all have class two and exponent \(p\). The split extension is abstractly nonisomorphic to the middle group of any nonsplit class. For each proper subgroup \(D\) of rank \(r\), every one of the \(p\) extensions has exactly
\[
p^{(q^2+q-1)r-q\binom{r}{2}}
\]
splittings over \(D\).

**Proof.** Take \(d=1\) and \(h=1\) in Section 1. Extension classes with the given action are classified by \(H^2(G;M)\): a set section gives a 2-cocycle and changing it adds a coboundary. Zero is equivalent to existence of a group section. Apply Theorem 2 with \(n=2\) and testing rank \(r=q\). Its only contributing component has \(a=1,t=0\). As \(q<q+1\), it gives a line of locally split classes.

Choose a \(U\)-valued linear map \(z:E\to U\) pairing to one with \(\tau_1\), and let \(\omega:B\to F\) be a nonzero linear coordinate. The \(p\) classes are represented by the bilinear cup cocycles
\[
c_\lambda((a,b),(a',b'))=\lambda z(a)\omega(b'),\qquad \lambda\in F.
\]
Their middle groups have underlying set \(M\times G\), with law
\[
(m,g)(m',g')=(m+g\cdot m'+c_\lambda(g,g'),g+g').
\]
The subgroup \(U\) is central, and the quotient by \(U\) is the additive group \(X\oplus G\), so all commutators land in \(U\). Testing an element with nonzero \(E\)-coordinate against elements of \(X\) gives all of \(U\), by surjectivity of its operator. Thus the derived subgroup is exactly \(U\). The extra \(U\)-term in the product is bilinear in \((x,g)\) and \((x',g')\), which makes the \(p\)-th power zero because both \(p\) and \(\binom p2\) vanish in \(F\). These groups have class two and exponent \(p\). Their preimages of each proper quotient subgroup \(D\) are isomorphic to the split group \(M\rtimes D\), with the specified kernel and quotient.

A central element must have zero \(E\)-coordinate by the same test against \(X\). Its remaining coordinates \(x\in X,b\in B\) must then satisfy
\[
a(x)+\lambda\, \omega(b)\,z(a)=0
\quad\text{for every }a\in E.
\]
The joint operator kernel on \(X\) is zero, and \(z\) is outside the evaluation image since its pairing with \(\tau_1\) is nonzero. If \(\lambda\ne0\), this forces \(b=x=0\), so the center is \(U\). If \(\lambda=0\), it forces \(x=0\) and allows all \(b\), so the center has one higher dimension. This proves abstract nonisomorphism of the two types.

For the splitting count, the set of local sections, when nonempty, is a torsor for \(Z^1(D;M)\), as follows by subtracting one section. For a 1-cocycle write its \(X\)-part as \(f:D\to X\), which is linear. Its \(U\)-part must satisfy the cocycle identity with correction \((g,g')\mapsto\operatorname{pr}_E(g)(f(g'))\). Commutativity of \(D\) requires this bilinear form to be symmetric. Half the diagonal of such a symmetric form gives one \(U\)-part. Adding any linear map \(D\to U\) gives all of them. The symmetry condition on \(f\) is the vanishing of the alternating component of the connecting map
\[
X\otimes D^*\longrightarrow U\otimes\Lambda^2 D^*.
\]
This map is onto for proper \(D\). In Lemma 1, its cokernel is the exterior degree-two part, which consists of \(U\otimes\Lambda^2 C^*\) and \(K_S^*\otimes C^*\). The first vanishes since \(\dim C\le1\). The second vanishes because \(K_S\ne0\) requires \(S=E\), and then \(C=0\) for proper \(D\). Thus the dimension of choices for \(f\) is \((q^2-1)r-q\binom r2\). Adding \(qr\) freely chosen linear terms gives the claimed raw section count. \(\square\)

## 5. A sharp dimension bound for the full-rank code construction

The proper-subgroup examples can use one rank-metric code of any desired dimension in place of the direct copies used above.

**Theorem 5.** Fix \(q\ge2\) and \(k\ge1\), set \(u=\max(q,k)\), and define \(m_0=(q+1)u-k\).

- For every \(p\ge7\), there is an action of \((C_p)^{q+4}\) on an \(m_0\)-dimensional coefficient module for which exactly \(p^k\) based coherent actions on the corresponding split Postnikov space agree with the strict action on every proper subgroup.
- For every odd \(p\), there is an action of \((C_p)^{q+1}\) on an \(m_0\)-dimensional kernel for which exactly \(p^k\) marked extensions split over every proper quotient subgroup. The middle groups have class two and exponent \(p\). The split middle group is abstractly nonisomorphic to every nonsplit one. At a proper quotient subgroup of rank \(r\), the number of sections of each extension is \(p^{m_0r-u\binom r2}\).
- The coefficient dimension \(m_0\) is minimal for this construction with a \(k\)-dimensional linear code whose nonzero words have full rank \(q\) onto a fixed \(q\)-dimensional \(E\).

**Proof.** Use a \(q\)-dimensional \(E\) and any \(K\subset E\otimes Y\) of dimension \(k\) such that each nonzero word induces a surjection \(Y^*\to E\). As before put \(X=((E\otimes Y)/K)^*\) and \(U=Y^*\). Here \(K_S=0\) for every proper \(S<E\) and \(K_E=K\). The vanishing of the degree-two dual cokernel in Lemma 1 follows without a block decomposition. When \(S=E\), a dual tensor has \(\iota_\lambda T\in K\) and \(\iota_\lambda^2 T=0\). For nonzero \(\lambda\), the map \(\iota_\lambda:K\to Y\) is injective, since \(\lambda\) composed with a surjection onto \(E\) is nonzero. Thus \(\iota_\lambda T=0\). When \(S<E\), the first contraction already lies in \(K_S=0\). The higher-degree contraction argument then applies unchanged.

In the proof of Theorem 2 the \(K^*\) components now all require \(S=E\) for detection. At testing rank \(q+a\), the polynomial restriction subspace \(E\oplus B\) is the whole group, so the graph-of-a-map test already detects every nonzero coefficient. Thus for \(1\le n<p\) and \(r\ge n\) the full kernel dimension is
\[
k\sum_{\substack{a,t\ge0\\1+a+2t=n\\r<q+a}}
\binom{h}{a}\,P(q+h,t).
\]
Taking \(h=4\) and \(r=q+3\) leaves exactly \(k\) dimensions in degree five and none in degree four. Taking \(h=1\) and \(r=q\) leaves exactly \(k\) dimensions in degree two. This proves the class counts, using the same coherent action and group extension correspondences.

In the group construction a degree-two class is represented by the cup of a \(U\)-valued \(z:E\to U\) and the coordinate of \(B\). A nonzero class means that \(z\) has nonzero pairing with \(K\), so \(z\) lies outside the evaluation image. All the commutator, exponent and center arguments from Theorem 4 use only this property, surjectivity of the nonzero operators, and zero joint kernel. These hold for the present full-rank code. The section count proof also applies: \(K_S^*\otimes C^*\) is zero for every proper \(D\le E\oplus B\) because \(K_S\ne0\) forces \(S=E\). The only other term in exterior degree two is zero since \(\dim B=1\). The dimensions in that proof are now \(\dim U=u\) and \(\dim X=qu-k\), giving the displayed count.

To construct the code take \(Y^*=\mathbb F_{p^u}\), choose a surjective \(F\)-linear map \(P_0:\mathbb F_{p^u}\to E\), and choose a \(k\)-dimensional subspace of \(\mathbb F_{p^u}\). Send each of its elements \(a\) to the linear map \(y\mapsto P_0(ay)\). A nonzero \(a\) makes this a surjection, so the image code has the required dimension and full rank. The coefficient space has dimension \(u+(qu-k)=m_0\). Conversely any such code requires \(\dim Y\ge q\) by surjectivity and \(\dim Y\ge k\) by injective contraction along a fixed nonzero \(\lambda\in E^*\). The formula for the coefficient dimension then gives the stated minimum. \(\square\)

The local Mathlib tree contains the group cohomology connecting map. The restriction formulas and both applications in this note have written proofs. [Mathlib connecting map at the workspace revision](https://github.com/leanprover-community/mathlib4/blob/db584cd6d46c92f209a44c0f1c829460d327499d/Mathlib/RepresentationTheory/Homological/GroupCohomology/LongExactSequence.lean)
