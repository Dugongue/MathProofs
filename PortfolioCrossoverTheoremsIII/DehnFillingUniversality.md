# One Dehn slope programs marked extension into a fixed Nil three-manifold

**Theorem.** For every affine finite-presentation family \(S\to\mathbb A^1_{\mathbb Z}\), there are one compact orientable exterior \(X\) of a knot with finite-volume one-cusped hyperbolic interior, a fixed loop \(\gamma\) in \(X\), and a meridian and preferred longitude \(\mu,\lambda\). Let
\[
M_n=X(\lambda-n\mu).
\]
Mark \(\gamma\) and the oriented core of the filling torus in \(M_n\). In the fixed Euler-number-one Nil three-manifold, prescribe the same central unit loop for both markings, independently of \(n\). Then the scheme of based marked extensions into the corresponding Heisenberg group functor on every commutative ring \(R\) is naturally
\[
\mathrm{SL}_2(R)\times S_n(R)\times R^{2+3b},
\]
where \(b\) depends only on the circuit for \(S\). The formula applies to every integer \(n\) and every base ring, including rings with nilpotents and additive torsion. All but finitely many of the fillings \(M_n\) are closed hyperbolic three-manifolds. One may obtain a connected marked subcomplex by joining the two loops with an arc and mapping the arc to the basepoint.

Consequently there is one \(X\) and one fixed prescription for which existence of marked integral extensions is c.e.-complete as a function of the filling slope \(n\), even on a tail where every \(M_n\) is closed hyperbolic. Every associated relative scheme is smooth and geometrically integral over \(\mathbb Q\), and every one has extensions with coefficients in every \(\mathbb Z_p\) and in \(\mathbb R\).

## 1. Produce a closed manifold with two arithmetic words

Use the fixed group functor
\[
H(R)=R^3,\qquad
(p,q,z)(p',q',z')=(p+p',q+q',z+z'+pq').
\]
Its integral model is the fundamental group of the specified Nil manifold, and write \(z_R(c)=(0,0,c)\). We first recall the stable arithmetic realization for a closed oriented three-manifold \(P\) with two marked commutator words. Explicitly, for a circuit with \(m\) wires and parameter wire \(T\), take a free lattice \(W\) with coordinates \(a,b_0,P_i,Q_i\). For two horizontal rows \(u,v\), write \(D_{ij}=u_i v_j-u_j v_i\). For every wire impose \(D_{aP_i}=D_{Q_i b_0}=D_{P_i b_0}-D_{aQ_i}=0\). Once the first two columns are normalized to the standard basis, these say \(P_i=(s_i,0)\) and \(Q_i=(0,s_i)\). Use \(D_{P_i b_0}+D_{P_j b_0}-D_{P_k b_0}=0\) for addition, \(D_{P_i Q_j}-D_{P_k b_0}=0\) for multiplication, and the corresponding pinned constants and zero tests. These arithmetic equations give the original scheme because every intermediate wire is uniquely determined. Call the list of alternating forms \(\beta_1,\ldots,\beta_b\).

On \(V=W\oplus\bigoplus_j\mathbb Z r_j\), prescribe the triple cup form \(\sum_j\beta_j\wedge r_j^*\). Sullivan's realization by a Heegaard gluing gives a closed oriented \(P\) with this form and free \(H_1\) dual to \(V\). Choose loops \(g_h\) dual to the coordinate labels. Let \(w_0=[g_a,g_{b_0}]\) and \(w_T=[g_{P_T},g_{b_0}]\). A representation into \(H(R)\) has horizontal characters \(u,v\). Their lift obstruction is the group-cohomology class \(u\smile v\) because \(pq'\) is the extension cocycle. Group cohomology in degree two injects into that of \(P\), by attaching cells of dimension at least three to obtain a classifying space. Torsion-free \(H_1\) and Poincaré duality identify the obstruction with vanishing of the stated integral triple form evaluated at \(u,v,-\), after base change to \(R\).

The two word prescriptions \(w_0\mapsto z_R(1)\), \(w_T\mapsto z_R(n)\) give the anchor determinant and the parameter, respectively. Factoring out the anchor matrix gives \(\mathrm{SL}_2\) and normalized wire coordinates as above. The residual equations are
\[
\sum_j\bigl(u_{r_j}\beta_j(v_W,-)-v_{r_j}\beta_j(u_W,-)\bigr)=0.
\]
Each term annihilates the normalized \(u_W,v_W\). Their common annihilator is freely spanned by \(w\mapsto w_{P_i}-s_iw_a\), \(w\mapsto w_{Q_i}-s_iw_{b_0}\), since the two anchor coefficients are determined by the other coordinates. The constraint \(D_{aP_i}\) gives the negative of the first basis functional as its \(v_{r_j}\) column. The constraint \(D_{Q_i b_0}\) gives the negative of the second as its \(u_{r_j}\) column. Thus \(2m\) variables are solved uniquely from the other \(2b-2m\) over every ring. Central lifts form a torsor under additive characters of \(H_1(P;\mathbb Z)\), of rank \(2+2m+b\). Taking one lift of the universal horizontal assignment over its coordinate ring trivializes that torsor after specialization, since central twists leave both commutators unchanged. This recovers the product in the theorem for the arithmetic words in \(P\). [Sullivan, *On compact three-manifolds*](https://www.math.stonybrook.edu/~dennis/publications/PDF/DS-pub-0019.pdf) · [Earlier marked Nil model and hyperbolic replacement](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/OverallProofCrossovers/Topology.md)

## 2. A central twist reads the Dehn slope

Represent \(w_T\) by an embedded oriented knot in \(P\). Myers's excellent-knot theorem lets us choose its representative \(K\) with a hyperbolic exterior, retaining the free homotopy class. Thus \(K\) is nullhomologous over \(\mathbb Z\). Let \(X\) be the exterior and use an oriented Seifert surface to choose \(\lambda\). Its pushoff in \(\partial X\) is nullhomologous in \(X\). The same properly embedded Seifert surface defines an integral additive character \(\delta\) on \(\pi_1 X\) which sends \(\mu\) to \(1\) and \(\lambda\) to \(0\), by algebraic intersection. Its sign agrees with our meridian choice. [Myers, *Excellent 1-manifolds in compact 3-manifolds*, Theorem 1.1](https://openresearch.okstate.edu/bitstreams/b948a900-c087-4041-a3c5-8ccea8ee57fe/download)

The meridian filling recovers \(P\), and its induced group map \(\pi_1X\to\pi_1P\) is onto. Choose lifts in \(X\) of \(g_a,g_{b_0}\) and take \(\gamma\) to be an embedded representative of their commutator. Working inside \(X\) when representing the commutator ensures \(\delta(\gamma)=0\). The word \(\lambda\) goes to \(w_T\) up to conjugacy in the meridian filling. As its target value under every representation of \(P\) is central, this conjugacy does not affect the condition.

In the \(\lambda-n\mu\) filling, the boundary curve \(\mu\) meets the filling meridian algebraically once. Its class in the attached torus is the oriented core, after choosing the orientation and a base path. The quotient group relation is \(\lambda\mu^{-n}=1\). Therefore prescribing \(z_R(1)\) on the core means that a representation \(\phi\) of \(\pi_1 X\) coming from this filling must send \(\mu\mapsto z_R(1)\) and \(\lambda\mapsto z_R(n)\). Both conditions are also sufficient for the filling relation. The other mark is \(\gamma\mapsto z_R(1)\).

For any such \(\phi\), the central twist
\[
\phi'(g)=z_R(-\delta(g))\,\phi(g)
\]
is a homomorphism, sends \(\mu\) to the identity, and leaves \(\gamma,\lambda\) unchanged. It therefore descends uniquely to the meridian filling \(P\) with the two prescribed values for \(w_0,w_T\). Conversely pull back any such representation of \(P\) and twist by \(z_R(\delta(g))\). It then has the required images of \(\mu,\lambda,\gamma\) and descends to \(M_n\). These operations are mutually inverse. They are natural in \(R\), including after reduction modulo every integer, because they use addition by fixed integers and central multiplication. In particular they identify the corresponding schemes, not just the sets of integral points. For the aspherical Nil manifold, connected based markings identify these group extensions with the relative homotopy classes fixing the marked map.

The slopes \(\lambda-n\mu\) are primitive and distinct, and tend to infinity in every Euclidean cusp metric. Hyperbolic Dehn filling gives the claimed finite-exception statement. The family of filled triangulations is computable: one fixes \(P\) and \(X\) and attaches a combinatorial solid torus by the explicit slope. These constructions can also be made effective as \(S\) varies. One can enumerate oriented triangulated \(P\) and check the integral triple form in a chosen basis, then enumerate knot representatives with a homotopy to the desired word and test hyperbolicity of their exteriors. The existence theorems ensure termination. [Thurston, *The Geometry and Topology of Three-Manifolds*, hyperbolic Dehn surgery](https://library.slmath.org/books/gt3m/) · [Aschenbrenner–Friedl–Wilton, decision problems for three-manifolds](https://arxiv.org/abs/1405.6274)

## 3. A smooth, everywhere locally soluble undecidable filling family

Take the affine family \(S\) from [the smooth integral-point construction](SparseRankThree.md#3-degree-and-arithmetic-consequences), before applying any matrix compiler. Its integral points are exactly the witnesses for one fixed c.e.-complete Diophantine language, with the two added coordinates zero. Its fibres are smooth and geometrically integral over \(\mathbb Q\), and it has points in every \(\mathbb Z_p\) and in \(\mathbb R\) on every seed. The product in the theorem transfers these facts to the marked representation scheme, since the two extra factors have a point over every ring and are smooth geometrically integral over \(\mathbb Q\). Restricting the language to a tail of \(n\) to avoid the finitely many exceptional surgeries preserves c.e.-completeness. Indeed a finite modification of a c.e.-complete set is still c.e.-complete, by redirecting each of the finitely many affected inputs to a fixed yes or no instance in the modified set according to its original membership.

This assertion concerns a specified extension problem on a Dehn-filling sequence with fixed markings and a fixed target. Standard Dehn-filling recognition and isomorphism algorithms address different predicates. The previous portfolio used one fixed closed hyperbolic source and varied a boundary winding. Here the winding prescriptions do not vary, and the filled source records the seed through the meridian coefficient. The marked representation functor turns that coefficient into the arithmetic parameter even under smoothness and integral-local-solubility promises. [Earlier fixed closed hyperbolic to Nil extension theorem](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/HeadlineResearchProofs/TopologyFixedThreeManifolds.md)

