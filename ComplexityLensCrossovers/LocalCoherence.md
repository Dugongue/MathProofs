# Local tensor transport and coherent actions with the same subgroup restrictions

## A sharp theorem for local affine witnesses

Let \(F=\mathbb F_p\), let \(X,U\) be finite-dimensional \(F\)-vector spaces, and let \(E\subseteq\operatorname{Hom}_F(X,U)\) be a linear space of operators. Its additive group acts on \(M=U\oplus X\) by
\[
a\cdot (u,x)=(u+a(x),x).
\]
A torsor for this \(E\)-module is an affine \(E\)-set that becomes a copy of \(M\) after choosing an origin, with this linear action. An affine cocycle \(z\) changes the action to \(a\star m=a\cdot m+z(a)\). We identify actions through \(E\)-equivariant translations that preserve the specified \(M\)-action.

**Theorem 1.** The classes of such torsors with a fixed point under each cyclic subgroup of \(E\) form the vector space
\[
L(E)=\operatorname{RC}(E)/\operatorname{ev}(X),\quad
\operatorname{RC}(E)=\{z:E\to U\ \text{\(F\)-linear}:z(a)\in\operatorname{im}(a)\ \forall a\in E\},
\quad
\operatorname{ev}(x)(a)=a(x).
\]
Only the zero class has an \(E\)-fixed point. Every class has exactly \(p^{\dim M-\operatorname{rank}(a)}\) fixed points under \(a\in E\). If \(e=\dim E\) and \(u=\dim U\) are positive, then
\[
\dim_F L(E)\le eu-\max(e,u).
\]
For every \(e,u\ge 1\) and every prime \(p\) there is a space of operators attaining equality.

**Proof.** Choose an origin in the torsor. Its translation terms obey \(z(a+b)=z(a)+a\cdot z(b)\). Since the fixed-point equation is \((a-1)m=-z(a)\), solvability for each \(a\) means \(z(a)\in\operatorname{im}(a)\oplus 0\). The action on this subspace is trivial, so \(z\) is additive and hence \(F\)-linear. Conversely every range-compatible linear map is a cocycle satisfying the fixed-point equations. Changing the origin adds a map of the form \(a\mapsto a(x)\), and one simultaneous fixed point exists precisely when a change of origin makes the whole cocycle zero. Whenever fixed points under \(a\) exist, they form a coset of \(\ker(a-1)\), giving the count.

Set \(s=\dim(X/\bigcap_{a\in E}\ker a)=\dim\operatorname{ev}(X)\). On a basis of \(E\), the value of a range-compatible map at each basis element lies in a space of dimension at most \(\min(u,s)\). Thus \(\dim L(E)\le e\min(u,s)-s\le eu-u\). For the last inequality, use \(s\ge u\) to subtract at least \(u\), or \(s<u\) to bound \((e-1)s\) by \((e-1)u\).

For a second bound, fix \(0\ne y\in U^*\). The linear map \(E\to X^*\), \(a\mapsto y\circ a\), lands in the annihilator of \(\bigcap_{a\in E}\ker a\), whose dimension is \(s\). Its kernel has dimension at least \(\max(0,e-s)\). Extend a basis of this kernel to one of \(E\). For each basis element in the kernel, the allowed cocycle values lie in \(\ker y\), losing a dimension relative to the free bound \(eu\). Hence \(\dim L(E)\le eu-\max(0,e-s)-s\le eu-e\). Together the bounds give the result.

For equality take \(n=\max(e,u)\), \(K=\mathbb F_{p^n}\), \(X=K\), and any \(e\)-dimensional subspace \(E_0\subseteq K\). Choose a surjection \(P:K\to U\) and represent \(a\in E_0\) by \(x\mapsto P(ax)\). Every nonzero operator is surjective, so \(E_0\) embeds as an operator space and every linear \(E_0\to U\) is range-compatible. If \(n=u\), \(P\) is an isomorphism and every nonzero operator has zero kernel. If \(n=e\), then \(E_0=K\) and, for any \(x\ne 0\), the products \(ax\) fill \(K\) as \(a\) varies. In either case the common kernel is zero. Thus the quotient dimension is \(eu-n\), and the fixed-point counts are \(p^{u+n}\) at the identity and \(p^n\) at each nonidentity element. \(\square\)

There is also a positive descent criterion for a full rectangular operator space. If \(E=\operatorname{Hom}_F(X,U)\), then every range-compatible map is evaluation. For a basis \((u_i)\) of \(U\), rank-one operators give \(z(u_i\otimes f)=\lambda_i(f)u_i\), with \(\lambda_i\) linear in \(f\in X^*\). Applying range compatibility to \((u_i+u_j)\otimes f\) makes \(\lambda_i(f)=\lambda_j(f)\). Their common functional is evaluation at \(x\in X\). The rank-one operators of this form span \(E\), so \(z(a)=a(x)\) for every \(a\). If \(U=0\) or \(X=0\), the same conclusion follows from \(E=0\).

## Finite-field tensor transport

**Corollary 2.** Fix positive \(e,u\) and a finite field \(k\) of characteristic \(p\), and put \(n=\max(e,u)\). There is a finite étale commutative group scheme \(\mathcal M\) on \(\mathbb A^1_k\), with geometric fibre \(\mathbb F_p^{u+n}\), that has exactly
\[
p^{eu-\max(e,u)}
\]
torsor classes inhabited at every finite-field point. They have identical counts at each point. Only the trivial class has a generic rational witness. These torsors give a family of marked tensor arrays in free coefficient modules. At each finite-field point, every ordered pair of arrays has the same transporter count as the trivial array has with itself. Over \(k(t)\), distinct arrays in the family have no transporter.

**Proof.** Use the extremal action from Theorem 1. Realize its additive acting group by adjoining \(e\) roots \(y_i\) of \(y_i^p-y_i=t^{m_i}\) over \(k(t)\), with distinct positive \(m_i\) prime to \(p\). The Galois group of their compositum embeds in \(F^e\) by recording translations of the roots. If its image is proper, a nonzero \(F\)-linear functional annihilates it. The corresponding sum \(y=\sum_i c_i y_i\) belongs to \(k(t)\) and satisfies \(y^p-y=\sum_i c_i t^{m_i}\). The right side has a pole at infinity of positive order prime to \(p\). A rational \(y\) with a pole there of order \(h>0\) gives a pole of order \(ph\). A rational \(y\) regular there gives none. This contradiction proves surjectivity. The equations have derivative \(-1\), so their cover of \(\mathbb A^1_k\) is finite étale.

Descend the linear \(E\)-set \(M\) along this cover to \(\mathcal M\), and descend the affine actions for the range-compatible cocycles to \(\mathcal M\)-torsors. At a finite-field point the rational points are the fixed points of a Frobenius element, and Theorem 1 gives their common counts. A common fixed point for the whole monodromy group is exactly a generic point, so a generic point exists precisely for the zero class.

To see that these are all the torsor classes with the stated local property, take an arbitrary such torsor and choose an origin in its geometric fibre. Its affine monodromy has finite image, and every conjugacy class in that image occurs as Frobenius at a closed point by the finite étale Frobenius criterion used in the earlier cyclic-witness theorem. The corresponding affine cocycle therefore satisfies the fixed-point condition on the entire étale fundamental group. On the kernel of its linear action the condition forces that cocycle to vanish. Its cocycle and changes of origin consequently factor through \(E\) and are precisely those described in Theorem 1. [Complexity Lens cyclic witness descent and the finite étale Frobenius criterion](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/ComplexityLensFrobeniusTransfers/CyclicWitnesses.md)

For the tensor construction, use the finite étale coordinate algebras of \(\mathcal M\) and each torsor as coefficient modules, with coordinatewise multiplication marked in the geometric primitive-idempotent bases. The marked three-way array records the relation \(c+x=y\) between a group element and two torsor points. This relation is invariant under descent. Fix the map on the group mode to be the identity and require the same map on both point modes. Multiplication-preserving linear isomorphisms permute the primitive idempotents, so the marked transporters are exactly the equivariant bijections of the torsors. Between two torsors, these bijections themselves form a torsor for \(\mathcal M\), with class the difference of the two original classes. Hence every such local transporter count is the common fixed-point count, and the generic transporter criterion is equality of torsor classes. All coefficient modules are finite projective over the PID \(k[t]\) and thus admit free bases. This uses the earlier Lens construction with the group action relation for an elementary abelian group. [Complexity Lens marked array construction](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/ComplexityLensFrobeniusTransfers/CyclicWitnesses.md) \(\square\)

## Coherent lifts for modular actions

Let \(p\ge 7\), \(F=\mathbb F_p\), and \(W=K(F,8)\times K(M,12)\) with \(M\) a finite-dimensional \(F\)-vector space. Fix an arbitrary discrete group \(G\) and an \(F\)-linear action on \(M\), with trivial action on the degree-eight group \(F\). A based coherent lift of this action means a lift of the prescribed map \(BG\to B(\operatorname{GL}(F)\times\operatorname{GL}(M))\) into \(B\operatorname{hAut}_*(W)\), up to homotopy over that map and relative to its basepoint.

**Theorem 3.** The classes of these lifts, based at the strict action, identify with \(H^4(G;M)\times H^5(G;M)\), with an identification natural under subgroup restrictions. For every positive \(e,u\), there is an elementary abelian group \(G\) of rank \(e+1\) and such an \(M\) of dimension \(u+\max(e,u)\) for which at least \(p^{2(eu-\max(e,u))}\) distinct global classes restrict to the strict class on every cyclic subgroup.

**Proof.** The identity component of the based self-equivalence monoid has the weakly equivalent additive simplicial shear monoid \(\operatorname{Map}_*(K(F,8),K(M,12))\). A shear acts by \((x,y)\mapsto(x,y+c(x))\), and composition adds the shears. The degree-eight mapping component is weakly contractible by connectivity. For the degree-twelve component, projection onto \(K(F,8)\) induces the required cohomology isomorphisms in degrees below \(12\); its only positive mapping homotopy groups are in degrees \(3,4\), from the fundamental degree-eight class and its degree-nine Bockstein. Conjugation by the strict action on \(W\) acts on shears through the coefficient module \(M\). These are the shear comparison and split monoid supplied by the existing coherent tensor-action proof. [Complexity Lens coherent tensor actions](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/ComplexityLensSynthesis/CoherentTensorActions.md)

Use the linear cocycle models of the target Eilenberg–Mac Lane spaces. The shear space identifies naturally with
\[
M\otimes_F\operatorname{Map}_*(K(F,8),K(F,12)).
\]
In each simplicial degree the natural map sends \(m\otimes c\) to the shear given by applying \(1\mapsto m\) to \(c\). It is an isomorphism by taking a basis of the finite-dimensional coefficient space and splitting the target as a finite product. The action of \(G\) is only on the first factor because the degree-eight action is trivial. The normalized scalar chain complex splits over \(F\) into its homology in degrees \(3,4\) up to chain equivalence. Tensoring its splitting maps with \(M\) makes the splitting \(G\)-equivariant for any action on \(M\). Dold–Kan and delooping give the \(G\)-equivariant weak equivalence to \(K(M,4)\times K(M,5)\). The strict section of the component map identifies its pullback along \(BG\) with the homotopy quotient by the given \(G\)-action. Sections of each twisted Eilenberg–Mac Lane factor have relative cohomology classes \(H^i(BG,*;M)=H^i(G;M)\) for \(i=4,5\). The construction commutes with subgroup restriction.

Now use the sharp transvection module \(M\) from Theorem 1, and take \(G=E\times C_p\), where \(C_p\) acts trivially on \(M\). The space \(L(E)\) injects into \(H^1(E;M)\) as its subgroup of classes trivial on every cyclic subgroup. Fix nonzero classes \(\eta_3\in H^3(C_p;F)\) and \(\eta_4\in H^4(C_p;F)\). For cyclic \(p\)-groups of order \(p\) and trivial coefficients the periodic resolution has zero cochain differentials, so both groups are one-dimensional. The exterior products with \(\eta_3,\eta_4\) embed \(L(E)\times L(E)\) into \(H^4(G;M)\times H^5(G;M)\). Indeed the tensor product of the two group resolutions over \(F\) is a resolution for the product, and the cochain Künneth isomorphism over \(F\) includes these as tensor factors. Each cyclic subgroup of \(G\) projects to a cyclic subgroup of \(E\). Thus both exterior products restrict to zero there because their degree-one factor does. Applying the lift classification proves the bound. \(\square\)

## Exact counts when the prescribed action is trivial

**Theorem 4.** Assume \(p\ge 7\). Let \(G=F^d\) be elementary abelian, and give \(M=F^m\) the trivial \(G\)-action. Let \(N_r\) be the number of based coherent classes of the prescribed trivial action on \(K(F,8)\times K(M,12)\) whose restrictions to every subgroup of rank at most \(r\) equal the strict class. Then \(N_r=p^{m(h_4(r)+h_5(r))}\), where binomial coefficients with lower index exceeding the upper one are zero and
\[
\begin{array}{c|l|l}
r & h_4(r) & h_5(r)\\ \hline
1 & d\binom d2+\binom d4 &
 d\binom{d+1}{2}-\binom{d+2}{3}+d\binom d3+\binom d5\\
2 & \binom d3+\binom d4 & d\binom d3+\binom d5\\
3 & \binom d4 & \binom d4+\binom d5\\
4 & 0 & \binom d5\\
r\ge5 & 0 & 0
\end{array}
\]
In particular subgroups of rank at most five detect every lift class. When \(d\ge 5\) and \(m>0\), rank five is necessary for this uniform detection conclusion.

**Proof.** Put \(V=F^d\). The group cohomology ring with coefficients \(F\) is
\[
H^*(G;F)=\Lambda(V^*)\otimes_F\operatorname{Sym}(V^*),
\]
where the exterior generators have degree one and their Bocksteins are the polynomial generators in degree two. For \(C_p\), the periodic resolution alternates generator-minus-identity and norm, which both act by zero on trivial \(F\)-coefficients. A nonzero degree-one class has nonzero Bockstein because every homomorphism \(C_p\to\mathbb Z/p^2\) has zero reduction modulo \(p\). The periodic shift by two represents a nonzero degree-two class and gives the periodicity isomorphism through multiplication. The odd square vanishes by graded commutativity since \(p\) is odd. This proves the factor formula, and the product follows by the group-cochain Künneth isomorphism over \(F\). The Bockstein is natural, so restricting to a vector subspace is ordinary restriction in both factors. Trivial coefficients \(M\) tensor the entire description with \(M\).

Consider a summand \(\Lambda^a(V^*)\otimes\operatorname{Sym}^b(V^*)\). Its elements are alternating forms in \(a\) vectors with a polynomial of degree \(b\) in an additional vector. Distinct summands stay in distinct bidegrees under restriction. If \(r<a\), the summand restricts to zero on all testing subgroups. For \(b=0\), rank \(a\) detects every form by evaluating on its \(a\) vectors. For \(b>0\), rank \(a+1\) suffices. A nonzero element has some nonzero evaluation on \(a\) vectors and one polynomial argument, since a nonzero polynomial of total degree less than \(p\) cannot vanish everywhere on \(F^d\). The span of that tuple has the claimed rank bound. This last elementary polynomial assertion follows by induction on \(d\), using the one-variable root bound for each coefficient.

For \(b>0\) and \(r=a\), invisibility is equivalent to the identity obtained by inserting the polynomial argument \(x\) in an alternating slot and evaluating the polynomial at \(x\). The forward implication tests on the span of \(x\) and the remaining \(a-1\) vectors. For the converse, in any subspace of rank \(a\), take \(a\) vectors on which to evaluate the form. If they are dependent, the form vanishes. If they are independent, any nonzero polynomial argument \(x\) in their span can replace one of the basis vectors. Multilinearity and alternation give vanishing in the original basis as well. At \(x=0\) the positive-degree polynomial vanishes. These pointwise tests give polynomial identities, because the polynomial degrees here, including the one extra degree from insertion, are less than \(p\).

For \(b=1\), the identity is exactly alternation in all \(a+1\) vector arguments, so its kernel has dimension \(\binom d{a+1}\). To check this, repeat the last argument in any earlier slot using skew-symmetry of the first \(a\) arguments, then polarize in that repeated vector. The last-slot transpositions are skew as well. For \(a=1,b=2\), the identity is the kernel of the surjective multiplication \(V^*\otimes\operatorname{Sym}^2(V^*)\to\operatorname{Sym}^3(V^*)\).

In total degree four the bidegrees are \((0,2),(2,1),(4,0)\). In total degree five they are \((1,2),(3,1),(5,0)\). Applying the preceding slot tests gives the table. The \((5,0)\) summand has nonzero forms for \(d\ge5\) and vanishes on every subgroup of rank at most four. Theorem 3 now gives the stated exact class counts and sharp detection rank. \(\square\)


## Exact subgroup detection through rank-metric codes

For the action in Theorem 1, put \(Y=U^*\) and let \(\mu:E\otimes Y\to X^*\) send \(a\otimes y\) to \(y\circ a\). Denote its kernel by \(K\), and let \(K_{\le r}\) be the span of its tensors of rank at most \(r\). Here the rank of a tensor in \(E\otimes Y\) is the rank of its associated linear map \(Y^*\to E\). This gives the usual matrix rank in dual bases.

**Theorem 5.** For every \(r\ge 1\), the torsor classes with a fixed point under every subgroup of \(E\) of rank at most \(r\) identify naturally with
\[
(K/K_{\le r})^*.
\]
Conversely, for nonzero \(Y\), every linear rank-metric code \(K\subset E\otimes Y\) containing no nonzero tensor of rank one occurs in this formula for spaces of operators with every nonzero operator surjective. For every \(q\ge 2\) and \(d\ge 1\), there are \(p^d\) distinct torsor classes with identical fixed-point counts on every subgroup of rank at most \(q-1\), of which only the trivial one has a common fixed point. Rank-\(q\) subgroup tests detect every class in this family.

**Proof.** By Theorem 1, a torsor satisfying even the rank-one tests has an \(F\)-linear cocycle \(z:E\to U\). View it as a functional on \(E\otimes Y\). Having a fixed point under a subgroup \(S\le E\) means \(z|_S\) is an evaluation, since an \(S\)-fixed point solves \(z(a)+a(x)=0\) for all \(a\in S\). Under the tensor pairing, the evaluation map \(X\to(S\otimes Y)^*\) is dual to \(\mu|_{S\otimes Y}\). Its image is thus the annihilator of \(K\cap(S\otimes Y)\). A tensor belongs to \(S\otimes Y\) precisely when the image of its associated linear map lies in \(S\). Therefore the union of \(K\cap(S\otimes Y)\) over subgroups of rank at most \(r\) consists of the codewords of rank at most \(r\). All the tests hold exactly when \(z\) annihilates their span. Global evaluation is the annihilator of \(K\), so the quotient by changes of origin identifies with \((K/K_{\le r})^*\).

For the converse, take \(X=((E\otimes Y)/K)^*\), \(U=Y^*\) and \(a(x)(y)=x([a\otimes y])\). For \(a\ne 0\), the map \(Y\to (E\otimes Y)/K\), \(y\mapsto[a\otimes y]\), is injective by the absence of nonzero rank-one codewords. Dualizing shows that every such \(a\) is surjective onto \(U\). As \(Y\ne 0\), this also makes the assignment \(a\mapsto(a:X\to U)\) injective. The map \(\mu\) for the constructed representation is the quotient defining \(X^*\), with kernel \(K\).

For the asserted family, take \(E\) and \(Y\) each of dimension \(dq\), with bases grouped into \(d\) blocks of size \(q\). Let \(K\) be spanned by the \(d\) tensors representing identity matrices on the corresponding diagonal blocks, with other entries zero. The rank of a nonzero linear combination equals \(q\) times the number of its nonzero block coefficients. Hence \(K_{\le q-1}=0\) and \(K_{\le q}=K\), proving both assertions about testing ranks. Whenever a subgroup has a fixed point, its fixed-point set is a coset of the invariant subspace of \(M\) for that subgroup, so its size is independent of the torsor class. \(\square\)

The same family transfers to the modular coherent-action construction in Theorem 3 for \(p\ge 7\). It gives \(p^{2d}\) coherent lifts of the prescribed action of \(E\times C_p\) that restrict to the strict lift on all subgroups of rank at most \(q-1\). Indeed those subgroups project into subgroups of \(E\) of rank at most \(q-1\), where the degree-one factors of the exterior products vanish. Any nonzero pair of these classes is detected on some subgroup of rank at most \(q+1\). A nonzero degree-one factor is detected on some \(S\le E\) of rank at most \(q\) by Theorem 5, and the exterior product remains nonzero on \(S\times C_p\) by Künneth.

The full tensor descent and coherent-action statements have written proofs.
