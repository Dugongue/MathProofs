# Determinant of centroid-ring isomorphisms from principal ideals

Let \(F=\mathbb F_3\). The inputs are explicit ordered multiplication tables of finite commutative local \(F\)-algebras \(D,D'\). Their unique coefficient fields are denoted by \(K,K'\), and the dimensions over those fields are called the lengths. Assume both lengths are even, as in the rank-two centroid construction. For a specified \(\varepsilon\in\{1,-1\}\), the signed comparison asks whether there is an \(F\)-algebra isomorphism \(f:D\to D'\) of determinant \(\varepsilon\) in the input bases. An odd-automorphism test takes \(D'=D\) and \(\varepsilon=-1\). The relative-orientation test takes \(\varepsilon=1\) and includes the case where the pair is ordinarily isomorphic and every self-automorphism is even.

## An intrinsic principal ideal transfers the determinant

Consider a finite \(D\)-module \(M\), with a corresponding \(D'\)-module \(M'\). An \(f\)-semilinear isomorphism \(g:M\to M'\) satisfies \(g(ax)=f(a)g(x)\). Let \(H=D/\operatorname{Ann}_D M\) and \(H'=D'/\operatorname{Ann}_{D'} M'\) be the acting algebras. For \(M\ne0\), the coefficient field of \(H\) is the image of \(K\). Choose a nonzero principal ideal \(I\subseteq\mathfrak m_H\) by an isomorphism-invariant rule, and let \(I'\) be the corresponding ideal of \(H'\). For a generator \(t\) of \(I\), set
\[
 B_\ell=\operatorname{Ann}_M(I^\ell)=\ker(t^\ell:M\to M),\qquad
 Q_\ell=B_\ell/(B_{\ell-1}+I B_{\ell+1})\quad(\ell\ge1).
\]
Let \(B_0=0\). These spaces have well-defined \(D\)-module structures. The \(K\)-dimension \(m_\ell\) of \(Q_\ell\) is the multiplicity of the length-\(\ell\) Jordan block of multiplication by \(t\). Both the \(Q_\ell\) and the \(K\)-line \(L_I=I/\mathfrak m_H I\) are intrinsic.

Choose \(K\)-bases on \(M\) and \(Q_\ell\), and use the image of \(t\) as the basis of \(L_I\). Choose parallel frames at the second endpoint, with \(t'\) generating \(I'\). Write \(\sigma=f|_K\). For a \(\sigma\)-semilinear map \(h\), denote by \(c(h)\) the determinant of the coordinate matrix \(P\) in the expression \(h=P\sigma\). In particular \(s=c(f|_{L_I})\) is the residue of the unit \(u\in H'\) in \(f(t)=u t'\). The coefficient \(s\) is unique, since \(\operatorname{Ann}_{H'}(t')\subseteq\mathfrak m_{H'}\). Put
\[
 E_I(M)=\sum_{\ell\ge1}m_\ell\binom{\ell}{2}.
\]
For Jordan chain frames on \(M,M'\) adapted to the chosen bases on \(Q_\ell,Q'_\ell\), the exact determinant formula is
\[
 c(g)=s^{E_I(M)}\prod_{\ell\ge1}c(g|_{Q_\ell})^\ell. \tag{1}
\]
If \(\kappa,\kappa'\) are the determinants of the changes from the chosen module bases to the respective Jordan frames, the factor in arbitrary module bases is \(\kappa'/\sigma(\kappa)\) times the right side of (1).

To prove (1), filter \(M\) by \(B_i\). In \(B_i/B_{i-1}\) use the descending filtration by
\[
 F_{i,\ell}=(t^{\ell-i} B_\ell+B_{i-1})/B_{i-1},\qquad \ell\ge i.
\]
Multiplication by \(t^{\ell-i}\) gives an isomorphism \(Q_\ell\simeq F_{i,\ell}/F_{i,\ell+1}\). On a single length-\(j\) chain, \(F_{i,\ell}\) contributes one dimension precisely when \(j\ge\ell\), and the quotient selects \(j=\ell\). This also verifies that any lifts in \(B_\ell\) of the chosen \(Q_\ell\) bases give an adapted Jordan frame, using their successive powers of \(t\). Order the frames in the same order of filtration factors at each endpoint. On the identified \(\ell\)-factor the semilinear map is multiplication by \(u^{\ell-i}\) followed by the map on \(Q_\ell\). Multiplication by \(u\) has determinant \(s^{m_\ell}\) on \(Q'_\ell\), because \(u-s\) is nilpotent. Thus the determinant of this \((i,\ell)\)-factor is \(s^{(\ell-i)m_\ell}c(g|_{Q_\ell})\). Multiplication over \(i=1,\dots,\ell\) gives (1).

At the root \(M=D\), write \(n_K=\dim_K D\), and expand a chosen \(K\)-basis of \(D\) over a chosen \(F\)-basis of \(K\). Let \(\Delta_D\) be the determinant of the resulting \(F\)-basis in the raw input coordinates. Define \(\Delta_{D'}\) in the same way. For an isomorphism in the chosen \(K\)-frames,
\[
 \det_F(f)=\frac{\Delta_{D'}}{\Delta_D}\,
       N_{K'/F}(c(f))\,(\det_F\sigma)^{n_K}
 =\frac{\Delta_{D'}}{\Delta_D}\,N_{K'/F}(c(f)).
\]
The determinant of a \(K'\)-linear map over \(F\) is the norm of its determinant over \(K'\), as follows by extending scalars to a splitting field for \(K'/F\) and taking the product over the field embeddings. The second equality uses even \(n_K\) and \(\det_F\sigma\in F^\times=\{1,-1\}\). After taking norms in (1), all contributions with even \(\ell\) disappear. The line \(L_I\) contributes only when \(E_I(M)\) is odd. The change of frame contributes \(N_{K'/F}(\kappa')/N_{K/F}(\kappa)\), computable without an isomorphism.

## Recursive polynomial-time reduction

Fix \(c>0\) and let \(n=\dim_F D\). Start at the module \(D\). At a nonzero node \(M\), terminate when \(\dim_K M\le\lceil c\log_2(n+1)\rceil\). Otherwise find a nonzero principal ideal in its acting algebra \(H\) using a fixed polynomial-time isomorphism-invariant rule. Form the \(Q_\ell\) as above and recurse on the nonzero ones with odd \(\ell\). The criterion accepts a ring when the rule succeeds at every nonterminal node. A node with no nonzero odd multiplicity spaces has no child.

One explicit rule tries the ideals
\[
 I_j(H)=H\cdot\{a^{3^j}:a\in\mathfrak m_H\}
\]
and takes the largest \(j\ge0\) for which \(I_j(H)\ne0\) and \(\dim_K(I_j(H)/\mathfrak m_H I_j(H))=1\). At \(j=0\) this is the maximal ideal. Powers of Frobenius are \(F\)-linear and vanish on the radical once \(3^j\ge n\), so only \(O(\log n)\) trials are needed. The dimension test is equivalent to principality by nilpotence and Nakayama's lemma. Each acting algebra, radical, ideal, annihilator, subquotient and necessary basis can be computed by linear algebra and powering. For instance, on a local ring the kernel of a sufficiently high Frobenius power is the radical and its image is the unique coefficient field. The ideal and quotient definitions in the rule define named subspaces independently of basis choices.

At an internal node of dimension \(d_M=\dim_K M\), multiplication by the nonzero class \(t\in H\) is nonzero because \(H\) acts faithfully. The Jordan decomposition gives \(\sum_\ell \ell m_\ell=d_M\). Consequently the sum of the child dimensions is strictly less than \(d_M\). Inductively the sum of dimensions at each depth is at most \(n_K\), the depth is at most \(n_K\), and there are at most \(n_K\) terminal nodes, whose total \(K\)-dimension is at most \(n_K\). The total dimension of all module nodes is at most \(n_K(n_K+1)\). In particular acceptance and the full recursion are computable in deterministic polynomial time, and no assumption limits an even-block multiplicity.

**Theorem.** On inputs accepted by the criterion, a specified signed comparison over \(F\) reduces in deterministic polynomial time to a single ordinary \(3\)-Tensor Isomorphism instance over \(F\). This gives both the odd-automorphism and relative-orientation tests on this class. If one endpoint's dimension, coefficient-field degree or recursion type differs, no isomorphism exists, so the reduction can output a fixed ordinary negative instance.

**Proof.** Include the original ring multiplication and unit in a tensor system. Include the action maps, quotient projections and subspace inclusions presenting the named spaces at each node, and the coefficient-field inclusion and multiplication. Thus the maps on every node, acting algebra, child and tangent line are forced by the original \(f\), and every original isomorphism supplies those maps. The chosen generators are used only for coordinates and calibration. In particular they are not marked in the tensor system.

For each terminal \(K\)-module \(M\), present the exterior powers over \(K\) by the wedge maps in adjacent degrees, viewed as \(F\)-bilinear maps. Surjectivity forces the induced maps, including the determinant action on the top \(K\)-line. A terminal of dimension \(r\) has total exterior dimension \([K:F]\,2^r\) over \(F\). The sum of these dimensions is at most
\[
 n_K[K:F]\,2^{\lceil c\log_2(n+1)\rceil}\le 2n(n+1)^c.
\]
Produce one \(K\)-line with coordinate map \(x\mapsto b\sigma(x)\), where \(b\) is the product of the coordinate scalars on all terminal determinant lines and those \(L_I\) with odd \(E_I(M)\). To force the product, successively use the \(F\)-bilinear multiplication maps on one-dimensional \(K\)-spaces in their chosen bases. With zero factors the product line is \(K\) itself. The raw determinant sought is \(N_{K'/F}(b)\) times the explicit endpoint correction consisting of \(\Delta_{D'}/\Delta_D\) and the norm of the frame corrections at all internal nodes.

The norm of this one scalar also has a polynomial tensor encoding for an unbounded coefficient-field degree \(k=[K:F]\). Make \(k\) copies of the product line, indexed by \(j=0,\ldots,k-1\), and in the chosen \(K\)-line frames attach the \(F\)-linear bijections \(x\mapsto x^{3^j}\) from the product line to the respective copies. These force the copy maps to be \(x\mapsto b^{3^j}\sigma(x)\). Include the \(K\)-action on each auxiliary line. Multiply the \(k\) copy scalars through successive \(K\)-multiplication maps. The last line map is \(x\mapsto N_{K'/F}(b)\sigma(x)\). Mark the coordinate vector \(1\) at the source and the required value of \(N_{K'/F}(b)\) at the target, incorporating the endpoint correction. All constraint tensors have order at most three. All maps involved are inclusions, projections, actions, fixed coordinate intertwiners or surjective products, and the construction permits an extension of every ring isomorphism with the requested sign.

To compile an arbitrary polynomial list of these named maps into a constant-size tensor system, use a tag space \(F^N\) with pointwise multiplication and the shift \(e_i\mapsto e_{i+1}\) for \(i<N\), \(e_N\mapsto0\). An automorphism of its multiplication permutes primitive idempotents. Commuting with the shift forces the identity permutation. Put all master roles and private occurrence slots in a common direct sum. One tag-indexed projection tensor forces preservation of each summand. One tag-indexed intertwining tensor links each positive private slot to its master by the coordinate identity. One tag-indexed evaluation tensor links each dual private slot to its master by the perfect pairing. Each of these tensors has order at most three. Pack the original tensors into one tensor of order three using their private slot triples, padding lower-order data by a fixed one-dimensional space with a marked basis vector. Every original tensor lies in its own ordered private slot block. Preservation of each block therefore enforces exactly the original equations. The master, occurrence and tag dimensions and the number of written coordinates are polynomial. The resulting constant-size tensor system compiles to one ordinary \(3\)-TI instance by Theorem 4.1 of Chen, Grochow, Qiao, Tang and Zhang. [Tensor systems and their compilation](https://arxiv.org/html/2306.03135v2#S4)

## An unbounded family requiring two stages

Take integers \(u>v\ge1\) and a local square-zero extension \(S=F\oplus N\), with \(N^2=0\) of arbitrary dimension. Set
\[
 D=F[x]/(x^{\,2\cdot3^u+1})\ \otimes_F\
   F[y]/(y^{\,2\cdot3^v})\ \otimes_F\ S.
\]
This is a scalar-residue local algebra of even length. Its largest nonzero Frobenius ideal is \(I_u=(x^{3^u})\), since \(3^u>2\cdot3^v\), elements of \(N\) cube to zero, and the next Frobenius power kills the radical. Write \(T=F[y]/(y^{2\cdot3^v})\otimes_F S\). Multiplication by \(x^{3^u}\) has one length-three chain in the \(x\) coordinate, beginning at \(1\), and \(3^u-1\) length-two chains beginning at \(x,\ldots,x^{3^u-1}\). Tensoring with \(T\) gives \(Q_3\simeq T\); on this module \(x\) acts by zero and \(T\) acts regularly. Thus \(Q_3\) can have arbitrarily large dimension and its acting algebra is \(T\). The rule there selects \(I_v=(y^{3^v})\), whose Jordan blocks all have length two. The recursion at that node has no children. This yields arbitrarily large embedding dimension and radical depth, with no exterior construction on the large intermediate \(Q_3\). Choosing parameters so both \(D\) and \(Q_3\) exceed the logarithmic threshold makes both stages active.

## A free-module shortcut

Let \(C\subseteq D\) be a polynomially computable intrinsic local subalgebra containing \(K\), for example the image of a power of Frobenius on \(D\). Suppose \(D\) is \(C\)-free of rank \(a\), and \(C\) has even length over \(K\). In matching free-module frames a ring transporter acts as a \(C'\)-linear matrix times \(a\) coordinate copies of the restriction \(\rho=f|_C\). The first factor has ground-field determinant \(1\) because the maximal-ideal filtration of \(C'\) makes its determinant
\[
 N_{K'/F}\big(\det(\overline P)\big)^{\dim_{K'} C'}.
\]
Consequently the determinant in the free-module frames is \((\det_F\rho)^a\). If \(a\) is even, every automorphism has determinant \(1\), and the relative orientation is determined by the two frame changes without any isomorphism witness. Ordinary isomorphism is needed only as a guard on pairs outside the ordinary-isomorphism promise. Freeness and such frames are computed by lifting a basis modulo the maximal ideal and checking that its expansion spans with the required dimension.

For example, let \(B=F[t_1,\ldots,t_b]/(t_i^{3L_i}:1\le i\le b)\), with every \(L_i\ge1\) and at least one even. The idealization \(D=B\ltimes B^s\), where \(B^s\) is square-zero, has \(C=D^3=F[t_1^3,\ldots,t_b^3]\) of even length. The module \(D\) is \(C\)-free of rank \(3^b(s+1)\), even when \(s\) is odd. The embedding dimension, radical depth and number of variables in \(C\) can all grow. This shortcut can apply even when the recursive principal-ideal rule does not.

These are written proofs for the stated sufficient conditions. The rule can reject a ring. In particular a general cube-zero ring can have a nonprincipal maximal ideal and zero higher Frobenius ideals, so the theorem leaves the unrestricted centroid sign problem open.
