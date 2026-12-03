import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Tactic.Abel

/-!
# The first undecidable dimension of relative lifting through a fixed map

Let \(p:E\to B\) be a fixed map of finite simply connected simplicial complexes with simply connected homotopy fibre. A lifting instance consists of a finite simplicial pair \(A\subseteq X\), a base map \(g:X\to B\), and a prescribed lift \(f:A\to E\). Use homotopy lifting with the prescribed boundary data, or equivalently replace \(p\) by a fibration and ask for a strict lift in the slice over \(B\). For a strictly commuting input square into \(p\), use the constant boundary homotopy. Allowing a specified boundary homotopy gives the same problem by the homotopy extension property.

The rationalized Moore–Postnikov stage of order \(j\) is denoted by \(P_j(p)_{\mathbb Q}\to B\). Rationalization here is on fibres. Say that stage \(j\) admits a Mal’cev operation if there is a map
\[
 t:P_j(p)_{\mathbb Q}\times_B P_j(p)_{\mathbb Q}\times_B
       P_j(p)_{\mathbb Q}\longrightarrow P_j(p)_{\mathbb Q}
\]
over \(B\) with \(t(a,a,b)\simeq b\) and \(t(a,b,b)\simeq a\) by homotopies over \(B\). The property passes to lower stages. Let \(d(p)\) be the least order of a stage at which this operation fails to exist, with \(d(p)=\infty\) if every finite stage admits it.

**Theorem.** If \(d(p)=\infty\), relative lifting through \(p\) is decidable on all finite inputs. If \(d(p)<\infty\), relative lifting is decidable for \(\dim X\le d(p)\) and is \(\Sigma^0_1\)-complete under computable many-one reductions on inputs of total dimension exactly \(d(p)+1\). The first hard dimension is therefore \(d(p)+1\). Completeness holds at every larger exact dimension by adjoining a marked simplex with a constant lift. The decision algorithm below the threshold also works if only the dimensions of cells outside \(A\) are bounded by \(d(p)\).

The theorem permits maps with no section. Its dimension convention is total source dimension, including the marked subspace. For \(p:Y\to *\), choosing the middle variable to be a basepoint turns a Mal’cev operation into an H-space multiplication. Conversely a simply connected rational H-space of finite type has the rational homotopy type of a product of Eilenberg–Mac Lane spaces, which carry alternating-sum operations. Thus the invariant specializes to the first non-H-space stage in the ordinary extension problem.

## Assembly

The decidability proof works directly with \(p\). For each requested stage, the previous lift supplies the base map for a new lifting test. The new test ranges over all choices of lift to the requested stage. Its affine linearity comes from the Mal’cev operation and the diagonal section one stage below. Applying the linear lifting algorithm through these stages yields the positive half, uniformly in the number of stages.

For hardness, let \(q:E\times_B^h E\to E\) be the first projection. Its diagonal gives a section. One can use a finite relative CW approximation under the diagonal section through degree \(d(p)+2\), since the pullback has finite type. This replacement preserves its stages through \(d(p)\). Marked lifts in relative dimension at most \(d(p)+1\) transfer by relative obstruction theory for the approximation map. The diagonal argument identifies \(d(p)\) with the first non-linear stage of the relative minimal Sullivan model for \(q\), and the sectioned hardness argument applies at that stage. The finite source pairs in that construction have relative dimension \(d(p)+1\). Truncating both source and marked subcomplex to their \((d(p)+1)\)-skeleta retains the answer by gluing along the marking. The first projection transfer makes each such input a relative lifting instance for \(p\) with the same source pair. Positive instances are computably enumerable by enumerating finite subdivisions and relative simplicial witnesses. For fixed finite \(E,B\), this also follows by enumerating maps \(X\to E\) and homotopies of their projections to \(g\), with the prescribed data on \(A\).

## The intrinsic cutoff and the diagonal pullback

Let \(p:E\to B\) be a map of simply connected finite complexes with simply connected homotopy fibre. All fibre products in this proof are derived, or are taken after replacing maps by fibrations. Set \(q=\operatorname{pr}_1:E\times_B^h E\to E\). Its diagonal is a section, whether or not \(p\) has a section. The \(k\)-stage of \(q\) is \(E\times_B^h P_k(p)\to E\), with diagonal section induced by \(E\to P_k(p)\).

For every \(k\), the following are equivalent.

1. The fibrewise rationalization of \(P_k(p)\to B\) admits a ternary operation \(t\) over \(B\) with \(t(a,a,b)\simeq b\) and \(t(a,b,b)\simeq a\) by homotopies over \(B\).
2. The rationalization of the \(k\)-stage of \(q\) admits a fibrewise multiplication for which the diagonal is a left and right unit up to fibrewise homotopy.
3. A relative minimal Sullivan model for the \(k\)-stage of \(q\) admits free fibre generators whose differentials are linear in those generators with coefficients in the base algebra and zero constant term.

To prove the first equivalence, let \(A\) model \(B\), let \(M=A\otimes\Lambda W\) be the relative minimal model of \(E\), and let \(C=A\otimes\Lambda W^{\leq k}\) model \(P_k(p)\). Write subscripts for copies of these algebras. The sectioned model of the \(k\)-stage of \(q\), over \(M_y\), is \(M_y\otimes_A C_a\), with retraction to \(M_y\) induced by the inclusion \(C\hookrightarrow M\). The fibrewise product models are tensor products over the base by the Sullivan pullback theorem for simply connected bases. The ternary operation gives the comultiplication of this sectioned model by using \(y\) for the middle variable. The two unit homotopies follow by base change of the two ternary identities.

Conversely, model the multiplication by a map
\[
M_y\otimes_A C_a\longrightarrow M_y\otimes_A C_a\otimes_A C_b
\]
over \(M_y\). Its restriction to \(C_a\) takes values in \(C_y\otimes_A C_a\otimes_A C_b\), since every generator has degree at most \(k\) and no generator of higher degree can occur in its image. The same degree argument applies to each unit homotopy in the Sullivan interval model, whose generators have degrees zero and one. Thus the unit homotopies restrict to the two ternary identities over \(A\). This is the descent required when the distinguished middle point initially ranges over \(E\) instead of \(P_k(p)\).

For the second equivalence, work over the minimal model \(A'\) of \(E\). Model the sectioned fibration by \(S=A'\otimes\Lambda U\), with a retraction \(\epsilon:S\to A'\), and model the multiplication by \(m:S\to S\otimes_{A'}S\). Standard Sullivan lifting and uniqueness over the base allow these models and the two counit homotopies. Set \(\psi=\nabla m\), where \(\nabla\) multiplies the tensor factors. Modulo positive base degree, \(\psi\) acts by multiplication by two on fibre indecomposables. Indeed the two counit laws determine the two linear components of \(m\), since homotopic maps of minimal Sullivan algebras induce the same map on rational homotopy groups.

Each graded piece of \(S\) is finite-dimensional. Filter it first by minimum base degree and then, on the associated graded, by minimum fibre word length. These filtrations are preserved by \(\psi\). On the quotient of word length \(j\) the action is multiplication by \(2^j\). The generalized \(2^j\)-eigenspace \(S_j\) in each degree therefore has the dimension of the word-length \(j\) summand, and \(S_iS_j\subseteq S_{i+j}\) by multiplicativity. Projection to fibre indecomposables annihilates every eigenspace except \(S_1\). Choose a graded lift of a basis of the indecomposables to \(S_1\). The lifts freely generate over \(A'\) by induction on degree, and the dimension comparison identifies their word-length \(j\) span with \(S_j\). As the differential commutes with \(\psi\), it preserves \(S_1\). This gives the linearity in (3). In the other direction, add the two copies of each linear generator to obtain a comultiplication, using the chosen section as the zero after subtracting the retraction of each generator. This gives strict counit identities.

Consequently the first failure index for (3) is exactly the first failure index for (1), including the case of no failure.

### Transfer of marked lifting instances

In a path model of \(E\times_B^h E\), a lift of a map \(g':X\to E\) is a map \(z:X\to E\) and a homotopy \(p z\simeq p g'\). A prescribed lift on \(A_0\subseteq X\) specifies both \(z|_{A_0}\) and that homotopy on \(A_0\). Thus the reduction to lifting across \(p\) keeps the source pair and the entire marked lifting condition. In a fibration model the same fact is the strict bijection \(z\leftrightarrow(g',z)\).

If input is required to be a strictly commuting square of finite complexes, use homotopy extension along \(A_0\hookrightarrow X\) to replace \(p g'\) by a homotopic map agreeing with \(p z|_{A_0}\), transporting the prescribed path with it. This operation is effective for finite simplicial data. Relative simplicial approximation after subdivision implements it with piecewise linear data. Equivalently, enumerate candidate finite maps and homotopies realizing the specified boundary track until one is found. The homotopy extension property guarantees termination. This reduction retains both absolute source dimension and relative cell dimension.

The diagonal pullback can be used directly in effective Moore–Postnikov models, by base change from the given tower of \(p\). If a finite total-space approximation is used, take a \((D+1)\)-connected map from a finite complex to the pullback, where \(D\) is the target source dimension. Relative obstruction theory identifies its answer with that of the pullback on sources of dimension \(D\), with a lifted marking, since all comparison obstructions vanish in that range. A lift of each marking to the approximation exists by the same connectivity and is found by finite search.

Finally, if a construction has relative cell dimension at most \(D\), it also gives a construction with total source dimension at most \(D\). Restrict to the subcomplex pair \((X^{(D)},A_0^{(D)})\). Since \(X=X^{(D)}\cup A_0\), a lift on the skeleton extending the truncated marking glues with the original marking, and any original lift restricts to one. If the source had a relative cell of degree \(D\), the restricted source has total dimension exactly \(D\). Otherwise an isolated marked \(D\)-simplex with a constant lift enforces equality without changing the answer.

## Decidability below the first failure of a rational Mal’cev operation

Let \(p:E\to B\) be a map of finite simply connected simplicial complexes with simply connected homotopy fibre. Write \(P_j\to B\) for its Moore–Postnikov stages, with \(P_1=B\). Replace \(p\) by a fibration when discussing actual lifts. An instance consists of a finite simplicial pair \((X,A)\), a map \(g:X\to B\), and a specified lift \(f\) over \(A\). Suppose the fibrewise rationalization of \(P_d\) has a ternary operation satisfying \(t(a,a,b)\simeq b\) and \(t(a,b,b)\simeq a\), with both homotopies over the base. Then the lifting problem on \(\dim(X,A)\le d+1\) is decidable. The bound here counts relative simplices, and imposes no separate dimension bound on the marking. If every stage has such an operation, one algorithm decides all instances.

### Rational linearization in the presence of a lower-stage section

Let \(C\) be a simply connected Sullivan algebra of finite type and let \(M=C\otimes\Lambda W^{\le j}\) be a relative Sullivan model with minimal simply connected fibre. Suppose a rational Mal’cev operation is defined on \(M\), and the lower model \(M'=C\otimes\Lambda W^{\le j-1}\) has an augmentation \(\varepsilon:M'\to C\) over \(C\). We show that, after changing relative generators, the differential in \(M\) is affine linear in the fibre generators.

On \(M'\), use the augmentation in the middle argument of the operation to get a multiplication with two unit homotopies. Its cochain map followed by multiplication of the two factors is a differential graded endomorphism \(\psi:M'\to M'\) fixing \(C\). Modulo positive base degree, its action on fibre indecomposables is twice the identity. Indeed, the two unit homotopies give identity linear parts by minimality of the fibre model. The filtration first by base degree and then by word length in each associated quotient shows that the eigenvalues on each graded piece of \(M'\) are \(2^s\), with multiplicity equal to the dimension of the piece of fibre word length \(s\). Products of generalized eigenvectors of eigenvalues \(2^s\) and \(2^t\) belong to the generalized eigenspace of \(2^{s+t}\), since \(\psi\) is multiplicative. Lift a basis of fibre indecomposables to the generalized eigenspace of eigenvalue \(2\). These are again free relative generators by the degree filtration. Products in them of each word length span the respective generalized eigenspace by the multiplicity count. Because \(D\) commutes with \(\psi\), this makes \(D\) linear on the lower relative generators.

For a top generator \(w\in W^j\), put \(x=Dw\in M'\). The inclusion here follows from the absence of degree-one generators and the graded minimality of the fibre. Write \(x_s\) for its component of fibre word length \(s\) in the new lower generators. In degree \(j\) the cochain map for the ternary operation sends \(w\) to \(w_1-w_2+w_3+\Theta\), where \(\Theta\in (M')^{\otimes_C 3}\). The coefficients of the top generators are forced by the two identities on fibre indecomposables. Applying the differential and then substituting \(\varepsilon\) in the middle factor and identifying the outer factors gives

\[
  (\psi-2)x+\varepsilon(x)=D\eta,
  \qquad
  \eta=\nabla(1\otimes\varepsilon\otimes 1)\Theta .
\]

For each \(s\ge 2\), projection to the corresponding generalized eigenspaces commutes with \(D\), and \(\psi-2\) there is invertible. Thus \(x_s=D(\psi-2)^{-1}\eta_s\). Subtracting these primitives from \(w\) leaves only the constant and linear parts of \(Dw\). The changes use lower generators and can be performed simultaneously for all degree-\(j\) generators. This proves the assertion.

### The stagewise construction

Assume we have found a marked lift \(y_m:X\to P_m\), beginning with \(y_1=g\), and want to decide whether there is any marked lift into \(P_{m+1}\). Use the pullback map

\[
 q_m:P_m\times_B P_{m+1}\longrightarrow P_m.
\]

A marked lift \(z\) into \(P_{m+1}\) corresponds to the lift \((y_m,z)\) of \(y_m\) through \(q_m\). Its boundary is \((y_m|_A,f_{m+1})\), where \(f_{m+1}\) is the projection of \(f\). This works for every choice of \(y_m\). In particular there is no condition on the projection of \(z\) to \(P_m\).

For \(m+1\le d\), the rational operation through stage \(m+1\) pulls back along \(P_m\to B\). The \(m\)-th stage of \(q_m\) has its diagonal section, so the previous argument applies over a model of \(P_m\). For example, take the original relative model through degree \(m\) as the base algebra and use the diagonal retraction on the lower stage of the pullback. To express the resulting affine-linear model over a minimal base, use the surjective quasi-isomorphism from this Sullivan algebra onto its minimal factor. Base change of the relative Sullivan extension is a quasi-isomorphism and carries the affine differential to an affine differential. This uses the standard decomposition of a Sullivan algebra into a minimal and a contractible factor. Hence \(q_m\) has an affine-linear rational relative model at all its stages, since its fibre is an \((m+1)\)-type.

We use the affine-linear relative lifting algorithm of *Rational H-spaces and the decidability of extension and lifting problems*, Theorem 10.20, with its input convention of simply connected finite simplicial total space and base and simply connected homotopy fibre. In this theorem the promise is that the rational relative Sullivan differential through the required stage is affine linear. A rational model need not be provided. Proposition 10.15 gives an integral comparison to an affine cochain tower, and Lemma 10.17 gives a search for its data that terminates under the promise. Proposition 10.19 gives an action, strict at the zero section, whose image in the comparison tower is translation by a fixed nonzero multiple of the integral direction. Marked sections of the comparison tower are therefore either empty or a torsor for a computable finitely generated abelian group, and finitely many cosets modulo that multiple suffice. Each comparison lifting test in a coset has a finite Moore–Postnikov search because the comparison has finite homotopy groups in its homotopy fibre. This is a uniform algorithm for finite maps under the affine-linearity promise.

### Application to the possibly infinite Postnikov spaces

We give the finite approximation step explicitly so the argument applies also when the input dimension is unbounded. A locally effective simply connected simplicial set \(Y\) with effective homology admits, for every specified \(n\), an effectively constructible \(n\)-connected map \(K\to Y\) with \(K\) finite and simply connected. Here effective homology means a computable chain equivalence to a complex that is finite free in each degree. Start with a vertex. When \(K\to Y\) is \((i-1)\)-connected, compute \(H_i(Y,K;\mathbb Z)\) using the chain mapping cone and the effective homology equivalence. This is a finitely generated group with computable representatives. Relative Hurewicz identifies it with \(\pi_i(Y,K)\) for \(i\ge2\), using the mapping cylinder convention and simple connectivity. Enumerate representatives of relative disk maps, and identify their homology classes with the effective chain comparison. Each generator is reached by this search. For each generator attach an \(i\)-cell along the corresponding boundary map and extend the comparison using the disk. This kills the indicated relative group and preserves the lower vanishing, by the exact sequence of the three chain mapping cones. It also preserves simple connectivity. These constructions can be carried out with finite simplicial cones and cylinders after subdivisions, or in a locally effective Kan replacement. Relative maps and their homotopies can be enumerated using finite simplicial models of disks, spheres, and cylinders. Induction up to \(i=n\) proves the assertion.

Set \(N=\dim X\). By the effective Moore–Postnikov construction and effective homology of principal Postnikov pullbacks, compute \(P_m\), \(P_{m+1}\), a finite simply connected \(B_m\) with an \((N+2)\)-connected map to \(P_m\), and a finite simply connected \(E_m\) with an \((N+2)\)-connected map to \(B_m\times_B P_{m+1}\). Apply the preceding construction first to the base and then to the indicated pullback. The map \(E_m\to B_m\) has simply connected homotopy fibre by the long exact sequence. Its relative model agrees through stage \(N\) with that of the pullback, because the comparison over the same base induces an isomorphism on homotopy groups of the fibres through degree \(N+1\). The required affine model for the pullback is obtained simply by base change from \(q_m\).

Find a map from a subdivision of \(X\) into \(B_m\), a marking into \(E_m\), and a joint homotopy comparing them with \((y_m,(y_m|_A,f_{m+1}))\). Such data exist. The base comparison has highly connected homotopy fibre, and after choosing a base homotopy the given marking is transported along it in the pullback fibration. The second comparison then supplies a map of \(A\) into \(E_m\) with a chosen homotopy between its composite and the new base map on \(A\). Extend this homotopy to the domain by homotopy extension to give compatible finite input maps, with the same comparison homotopy class. Subdivision and relative simplicial approximation give finite simplicial representatives. Existence of this finite certificate guarantees termination of exhaustive search. A joint homotopy preserves the lifting decision by homotopy extension. The total-space comparison preserves it, including the prescribed finite marking, by relative obstruction theory and its connectivity. Consequently the affine-linear algorithm for \(E_m\to B_m\) gives exactly the decision for the next stage of \(p\).

If this decision is negative, answer negatively. If it is positive, enumerate the effective cochain presentations until an actual stage-\((m+1)\) lift with the marking is found. Iterating through \(m=d-1\) decides existence of a stage-\(d\) lift. It lifts further relative to \(A\), because all successive obstruction groups are \(H^{j+1}(X,A;\pi_j)\) for \(j\ge d+1\), and they vanish in the specified relative dimension. Dimension bounds \(0,1,2\) follow directly from simple connectivity of the homotopy fibre. When all rational stages admit the operation, run the same algorithm up to \(d=\max(1,\dim(X,A)-1)\) on each input. There is no search for the rational operations. They ensure termination of the affine comparison searches. This proves a single decision algorithm in all dimensions under that promise.

For the effective topology input, see Čadek, Krčál and Vokřínek, *Algorithmic solvability of the lifting-extension problem*, Theorem 3.3, and Čadek, Krčál, Matoušek, Vokřínek and Wagner, *Polynomial-time computation of homotopy groups and Postnikov systems in fixed dimension*, Proposition 3.10 and Corollary 3.18.

## Hardness at the first nonlinear sectioned stage

Let \(q:Y\to B\) be a fibration with section over a finite simply connected base. Assume the fibre is simply connected, the required stages have finite type, and the lifting problem uses effective finite input diagrams, up to homotopy relative to the marking. If the relative rational minimal model is linear through degree \(d-1\) and admits no linear generators through degree \(d\), its relative lifting problem is halting-hard at total source dimension \(d+1\). Here linear means that the differential of each fibre generator is affine linear in the fibre generators. With a section one can always translate the generators so the constant terms are zero. The proof uses the integral cup tower comparison and unital action for a linear stage, and the bilinear Diophantine theorem with pinned operands proved in the arithmetic section.

### The obstruction to linear coordinates

Use a minimal base algebra \(A\), with \(A^0=\mathbb Q\) and \(A^1=0\), and write \(P=P_{d-1}(q)\). Model \(P\) by \(\operatorname{Sym}_A L\), the graded commutative algebra on the free differential \(A\)-module \(L=A\otimes W^{\le d-1}\), with the section killing \(L\). The differential preserves the grading by the number of fibre generators. Write the components of the next rational obstruction as
\[
 Dw_\nu=\ell_\nu+\sum_{j\ge2}x_{\nu,j},
 \qquad \ell_\nu\in L^{d+1},\quad x_{\nu,j}\in(\operatorname{Sym}_A^j L)^{d+1}.
\]
Every summand is closed since the differential preserves weight. Consider the tuple \(([x_{\nu,j}])_\nu\) modulo the image of
\[
 H^0\operatorname{Hom}_A(L,\operatorname{Sym}_A^j L)
 \longrightarrow \bigoplus_\nu H^{d+1}(\operatorname{Sym}_A^j L),
 \qquad c\longmapsto ([c(\ell_\nu)])_\nu .
\]
If the tuple is zero and all smaller nonlinear weights have been eliminated, remove weight \(j\) by the change of lower generators \(w\mapsto w\pm c(w)\), followed by addition of weight-\(j\) primitives to the top generators. The first change commutes with the differential of the lower algebra because \(c\) is a chain map. It is invertible because each monomial of weight at least two in degree \(|w|\) involves only fibre generators of strictly smaller degree. Its contribution in weight \(j\) on the next obstruction is exactly \(c(\ell_\nu)\), since substitutions into terms of weight at least \(j\) affect only larger weights. Thus there is a first nonremovable weight \(\kappa\ge2\), with every smaller nonlinear term zero as a cochain in these coordinates. Otherwise the top stage would be linear.

In the algebra of the \(\kappa\)-fold fibre product, expand \(x_{\nu,\kappa}(w_1+\cdots+w_\kappa)\) and retain multidegree \((1,\ldots,1)\). Write this tuple as \(V_L\), taking values in cohomology of \(L^{\otimes_A\kappa}\). The multiplication map from this tensor power to \(\operatorname{Sym}_A^\kappa L\) sends \(V_L\) to \(\kappa!([x_{\nu,\kappa}])_\nu\) and sends any tuple \(([c(\ell_\nu)])_\nu\) to a tuple of the same form in the symmetric power. Since the spaces are rational vector spaces, \(V_L\) is outside this linear image.

### Fibrewise suspension slots and product blocks

Let \(K_\infty=\Sigma_B\Omega_B P\) be the reduced fibrewise suspension, and let \(\mathrm{ev}:K_\infty\to P\) be the counit. It is a section-preserving map. The following model keeps the full suspension before taking finite skeleta.

1. The cone path model factors the augmentation \(\operatorname{Sym}_A L\to A\) through \(\operatorname{Sym}_A(L\oplus s^{-1}L)\), with \(D(sw)=w-sDw\) and \(s\) graded \(A\)-linear. This is a relative Sullivan extension and the augmented cone algebra is quasi-isomorphic to \(A\). Indeed the contraction \(w\mapsto sw\), \(sw\mapsto0\) extends as a derivation and its commutator with the differential acts by weight, which is invertible in positive weight. Pulling back the section therefore yields the loop model \(U=\operatorname{Sym}_A(s^{-1}L)\). The path homotopy \(w\mapsto tw+dt\,sw\), with \(dt\) on the left, becomes \(w\mapsto dt\,sw\) upon taking the loop model.
2. The fibrewise suspension, the homotopy pushout of the two copies of the section base over the loop space, has algebra \(A\oplus N\), where \(N=s(U^+)\) is square zero and \(U^+\) is the augmentation ideal. Indeed the homotopy pullback of \(A\to U\leftarrow A\) is modeled by the interval forms in \(U[t,dt]\) with endpoints in \(A\). The subalgebra \(A\oplus U^+dt\) is quasi-isomorphic to it by relative interval cohomology. The path homotopy in step 1 models the counit in this algebra, so \(w\) maps to the suspended copy of \(sw\). Consequently \(N\) has \(L\) as a differential \(A\)-module summand, and the counit on generators is its inclusion. The differential signs in the suspended module are those inherited from \(U^+dt\).
3. Use a fibrant replacement of \(K_\infty\to B\) and take its \(\kappa\)-fold fibre product \(Z\). The Eilenberg–Moore comparison over the simply connected base gives the product model \(\bigotimes_A (A\oplus N)\), since \(N\) is semifree, with generator order inherited from the Sullivan order and the induced order on monomials. Its summands \(N_S\), indexed by subsets \(S\subseteq\{1,\ldots,\kappa\}\), consist of the tensor factors whose augmentation ideal occurs exactly at those indices. Multiplication is zero if two such subsets intersect. The restriction to the fibrewise wedge of the full axes discards summands of size at least two. This follows by taking the homotopy pullback of the axis algebras over their section retractions, which are surjective. These computations also identify the model of the relative ideal of the wedge as the direct sum of the discarded summands.

Choose an ex-space CW model of \(\Omega_B P\) of finite type relative to \(B\), and suspend its relative \((d-1)\)-skeleton to obtain \(K\subset K_\infty\). These are CW models up to homotopy over and under \(B\). Their existence follows by building the spaces over the cells of \(B\) from finite-type CW models of the respective fibres. The based loop of a simply connected finite-type Postnikov space has finite type. The suspension has cells of relative dimension at most \(d\) in \(K\), and the missing cells start in dimension \(d+1\). Every pointed map \(K\to P\) over \(B\) extends to \(K_\infty\) and its extension is unique up to homotopy rel \(K\), by obstruction theory for the \((d-1)\)-truncated fibre. Suspension equips \(K\) with the pinch operation. The fibrewise wedge \(W_K\) of its \(\kappa\) finite axes maps to \(Z\). Fix a finite relative CW approximation \(C\to Z\) under \(W_K\) by taking a relative \((d+2)\)-skeleton of a CW model. The map is \((d+2)\)-connected, and restricts to the indicated axis maps. The simply connected spaces used here have finite type, so the approximation requires finitely many cells. For instance one can replace the map from \(W_K\) by a relative CW model constructed successively in degrees, using the finitely generated relative homotopy groups in those degrees. Use the composite \(C\to Z\to B\).

Let \(V\subseteq C\) consist of the section base and the relative \(d\)-skeleton, so it contains \(W_K\). Maps \(V\to P\) over the base, fixed at the section on \(B\), extend to \(C\) by truncation of the fibre. They then extend up to homotopy to \(Z\), since the homotopy pair of \(C\to Z\) can be modeled with relative cells of dimension at least \(d+3\). Such an extension restricts on each full axis to the unique extension of the finite slot map. No retraction of the finite loop skeleton in the full loop model is needed.

A rational marked map \(Z\to P\) has point \(r\in H^0\operatorname{Hom}_A(L,\bigoplus_{S\ne\varnothing}N_S)\). This is the classification of maps out of the free linear model, since a map on its generators is a chain map and polynomial homotopy identifies precisely coboundaries. Write \(r_S\) for its projections. Put \(N_* =N_{\{1,\ldots,\kappa\}}\). The component of the obstruction in the full summand is
\[
 \bigl([r_{\{1,\ldots,\kappa\}}(\ell_\nu)]\bigr)_\nu
 + V(r_{\{1\}},\ldots,r_{\{\kappa\}}).
\]
Here \(V\) is evaluation of the polarised weight-\(\kappa\) tuple. Indeed weights below \(\kappa\) were removed, weights above it cannot contribute to the full summand by the square-zero relations, and exactly \(\kappa\) singleton components occur in any contributing weight-\(\kappa\) term. Let \(J\) be the image of \(H^0\operatorname{Hom}_A(L,N_*)\) under evaluation on the tuple \(\ell\). The image of \(V(\mathrm{ev},\ldots,\mathrm{ev})\) modulo \(J\) is nonzero, because projection of every \(N\) back to \(L\) sends it to \(V_L\) and sends \(J\) to the linear image considered above.

Choose integral cellular \((d+1)\)-cycles \(\sigma_1,\ldots,\sigma_t\) of \(C\) whose rational evaluations identify \(H^{d+1}(N_*)\) with a vector space of readings and kill the other summands. Such cycles exist by the cohomology isomorphism from \(Z\) to \(C\) in that degree, the rational universal coefficient theorem, and clearing denominators. Read every component \(\nu\) of the obstruction on these cycles. This places \(J\) and \(V\) in \(\mathbb Q^{t\cdot\#\nu}\), with no change in the preceding detection.

### Integral operations and finite-index lattices

Construct the integral comparison \(v:P\to\mathcal H_{(1)}\) from the specified linear model just chosen. The fixed-model clause of the comparison identifies the rational twisted cocycle of \(v\) with these coordinates by the affine generator isomorphism and the natural linear cohomology comparison. The integral cup tower \(\mathcal H_{(0)}\) is a strict abelian group object over \(B\). On any finite marked pair, its zero-relative sections up to fibrewise homotopy are the degree-zero cohomology of the integral relative twisted cochain complex. This follows by restriction of the cocycle description to kernels and the cochain homotopy formula. The natural comparison on kernels has the same rational cohomology as its model, by the cochain filtration and the exact sequences for restriction. In particular the integral classes form a finitely generated group spanning the rational classes.

The unital action gives \(\operatorname{act}(0,y)=y\) and the fibrewise homotopy
\[
 v\operatorname{act}(h,y)\simeq\rho h+vy
\]
for a fixed positive integer \(\rho\). The rational formula in the chosen coordinates is obtained by pulling back the tautological cocycle, using the natural linear comparison, and subtracting the class of \(v\sigma\). In particular the operation
\[
 M(y_1,\ldots,y_\kappa)=\operatorname{act}
 \bigl(vy_1-v\sigma,\operatorname{act}(vy_2-v\sigma,\ldots,
        \operatorname{act}(vy_\kappa-v\sigma,\sigma)\cdots)\bigr)
\]
is rationally \(\rho\) times the sum of the points on its axes. It restricts strictly on each axis to \(T(y)=\operatorname{act}(vy-v\sigma,\sigma)\).

Let \(\mathcal G=[K,P]^B_B\) be the group from fibrewise suspension pinch, and \(\Lambda=r(\mathcal G)\) the image of its rational point map, viewed on the full slot by unique extension. This is a lattice in its rational span. Indeed \(vy-v\sigma\) gives a homomorphism to the integral twisted cochain group of \((K,B)\), because strict target addition induces the same addition as source pinch on homotopy classes. That group is finitely generated. The kernel of \(r\) is finite: the integral difference of each kernel element is torsion in a fixed finitely generated group, and the choices of lifts over a fixed such element have finitely many homotopy classes. The latter follows by obstruction theory because the homotopy fibre of \(v\) is a finite-length Postnikov space with finite homotopy groups. Postcomposition with \(T\) is a group homomorphism and acts on \(\Lambda\) by multiplication by \(\rho\). Its image therefore has finite index, so all \(N\)-th powers of \(\mathcal G\) lie in that image for some positive \(N\), by the normal core of the finite-index subgroup. We may replace \(N\) by any positive multiple.

For a block \(C\) whose axes are fixed at the section, start with the section lift and act by a section of \(\mathcal H_{(0)}\) that is zero on \(W_K\). The resulting full-summand readings are in \(J\). They form a lattice \(J_0\) spanning \(J\): the full-summand rational classes on \(Z\) have representatives relative to the full wedge by the product computation, and pull back to classes relative to \(W_K\) on \(C\). The finite integral relative cochain lattice spans this pullback. Its image is finitely generated and lies in \(J\), while the full-summand tests are unchanged by passage to \(C\). The action is strictly zero on the common axes. This supplies independent integral corrections within a block.

### The reduction

Since \(\Lambda\) contains the point of \(\mathrm{ev}\), the fixed pairing
\[
 \beta(u,v)=V(u,v,r(\mathrm{ev}),\ldots,r(\mathrm{ev}))\pmod J
\]
on \(\Lambda\times\Lambda\) is nonzero. Choose an integer \(D_0\) clearing all denominators in its unquotiented vector of readings on lattice basis pairs, and take the quotient \(Q=\mathbb Z^{t\cdot\#\nu}/(J\cap\mathbb Z^{t\cdot\#\nu})\). This is free abelian. The resulting integral pairing \(D_0\beta\) with values in \(Q\) is nonzero. The arithmetic section gives halting-hardness of finite systems of equations \(\sum_{ij} a_{qij}D_0\beta(u_i,v_j)=0\), with some operands fixed at pins from a finite set depending only on the pairing. Enlarge \(N\), once for the fixed pairing, so that
\[
  N^\kappa D_0^{-1}(J\cap\mathbb Z^{t\cdot\#\nu})\subseteq J_0 .
\]
This follows because \(J_0\) is a full lattice in the same rational vector space, and the power condition remains valid.

For each variable, use one slot with a cylinder on the \(N\)-fold pinch-and-fold \(K\to K\). A section over the cylinder restricts on the source copy to a class of the form \(G^N\). Conversely, a class \(G^N\) has a representative \(T\circ G'\) for some \(G'\), and the homotopy between \(G\circ\mathrm{pinch}_N\) and \(T\circ G'\) supplies the cylinder lift. The slot rational coordinate is therefore \(Nr(G)\). For each pin choose a representative in the image of \(T\) with rational coordinate \(N\) times its lattice point, and mark its slot with a lift of that representative to \(Y\). The lift exists because the slot has relative dimension at most \(d\). Include slots for the pins of coordinate \(Nr(\mathrm{ev})\) and for zero. For each summand of each equation, put a fresh block \(V\) along the slots for its first two operands and use the pinned evaluation slots on all remaining axes. For the witness direction the lower lift of each such block is given by \(M\) on the chosen preimages under \(T\). It matches the marked lifts on the axes at stage \(d-1\) and has zero full-summand point.

Add one private correction block per equation, with every axis pinned at the section, and give its readings unit coefficient. Its higher values are free. It meets the rest of the construction only at pinned section axes, so correction data in distinct equations are independent. Use the same base section copy throughout and pin it.

For each equation and each cycle index \(j\), form the corresponding signed integral sum of the \(\sigma_j\) from its blocks, including the unit contribution of its correction block. The signed sum is an absolute cellular cycle in the union of the full blocks along their slots. Relative to the union of their \(V\)'s the pair has no added cells in dimensions at most \(d\), and the lower space is simply connected. Relative Hurewicz represents the image of this cycle by a disk class in dimension \(d+1\), whose boundary maps into the lower space. Attach a new \((d+1)\)-cell to the input along this boundary and map its interior to \(B\) by the representing disk followed by the structure map. Before attaching, multiply the disk class by the exponent of the torsion in the integral fibre group \(\pi_d\) (use one if it is torsion free). This multiplication applies to the obstruction vector as well. The cycle evaluation formula follows by pulling back the relative obstruction for the pair of full blocks and their skeleta along that disk. Its image in absolute cohomology is the lower-stage obstruction class. Evaluation on an absolute cycle removes the dependence on the chosen degree-\(d\) lift along the lower skeleton.

Given a lift of this instance, extend its lower-stage restrictions on the \(V\)'s to the full blocks for the calculation of obstruction readings. In each equation the vector of readings vanishes. Project modulo \(J\), divide by \(N^\kappa\) in the rational quotient, and multiply by \(D_0\). Singleton coordinates come from \(\Lambda\), the other readings project to zero, and one obtains precisely the given integral bilinear system in the torsion-free quotient \(Q\).

Conversely, let \(u_i,v_j\) solve that system. Choose representatives \(G\) in \(\mathcal G\) for those lattice points, and use the cylinder lifts and the block operation \(M\) as above. The representatives on full slots extend to the fibrant slot model, so \(M\) is defined over the full block with those axes. Each resulting residual vector lies in \(N^\kappa D_0^{-1}(J\cap\mathbb Z^{t\cdot\#\nu})\). Use the private block to add its negative from \(J_0\). This makes every rational obstruction reading vanish. To construct the degree-\(d\) lift, first lift the maps of the target slots of the cylinders, using their relative dimension at most \(d\), and lift the cylinder homotopies from that end. Then lift the remaining \(V\)'s relative to the resulting axes and to the existing marks, again in relative dimension at most \(d\). The multiplied equation cells have zero integral obstruction because only the torsion could remain. This gives a lift to \(P_d\), and then to \(Y\) by the relative dimension bound.

All slot, block, pin, and reading data are fixed finite CW data for the target. Positive and negative pinch sums construct the varying coefficients effectively. They can be represented by finite simplicial diagrams with the same homotopy type and dimension, using simplicial mapping cones and products. Since the only cells above \(d+1\) belong to the marked section copy, restriction to the \((d+1)\)-skeleton of the pair preserves lift existence by gluing back the prescribed lift on the whole marked subspace. A reduction with an equation has total source dimension \(d+1\). This proves halting-hardness in the claimed dimension.

## Bilinear systems with pinned operands

Let \(U,V,W\) be finite-rank free abelian groups and let \(\beta:U\times V\to W\) be nonzero and bilinear over \(\mathbb Z\). Solvability of finite systems of equations
\[
\sum_\ell a_\ell\beta(u_\ell,v_\ell)=0
\]
is computably enumerable complete when operands may be variables or members of a fixed finite set of pinned operands. The pinned sets depend only on \(\beta\).

First quotient \(U\) and \(V\) by their left and right radicals. The quotients are free because the radicals are kernels of homomorphisms to free abelian groups. The induced pairing separates elements on each side. Solvability transfers in both directions by choosing integral representatives of the finitely many pins and lifting each unknown arbitrarily. Write \(e_i,f_j\) for bases of the quotients.

Form the adjoint ring
\[
R=\{(P,Q)\in\operatorname{End}(U)\times\operatorname{End}(V)^{\mathrm{op}}:
\beta(Pu,v)=\beta(u,Qv)\text{ for all }u,v\},
\]
where \(U,V\) now denote the quotients. Its additive group is free of finite rank and its identity is \((1,1)\). Both projections are injective by separation. Write \(C\) for its center. It is an infinite commutative unital ring, free of finite rank over \(\mathbb Z\), since distinct scalar multiples of the identity are distinct. By Garreta, Miasnikov and Ovchinnikov, a ring of integers \(\mathcal O_K\) of a number field is existentially interpretable in \(C\). Koymans and Pagano prove that \(\mathbb Z\) is Diophantine in \(\mathcal O_K\). The composition reduces Hilbert's tenth problem over \(\mathbb Z\) to polynomial solvability over \(C\). Any parameters in the two fixed interpretations give only a fixed finite set of constants in \(C\). [Garreta–Miasnikov–Ovchinnikov, Theorem 2.17(3)](https://arxiv.org/abs/1805.02573v2) and [Koymans–Pagano, Theorem 1.2](https://doi.org/10.1090/jams/1081).

Replace each equation over \(C\) by elementary arithmetic gates with fixed constants. Encode a ring variable \(X=(P_X,Q_X)\) by unknown columns \(x_i=P_Xe_i\) and \(y_j=Q_Xf_j\). The equations
\[
\beta(x_i,f_j)-\beta(e_i,y_j)=0
\]
put \(X\) in \(R\). For each pair \((P_T,Q_T)\) in a fixed additive basis of \(R\), add
\[
\beta(x_i,Q_T f_j)-\beta(P_Te_i,y_j)=0.
\]
By the adjoint identities the left hand side is \(\beta((P_TP_X-P_XP_T)e_i,f_j)\). Separation forces the commutator on \(U\) to vanish, and injectivity of the first projection forces the commutator in \(R\) to vanish. Commutation with a basis is equivalent to centrality.

For each gate write the equations below for all \(i,j\).

\[
\begin{array}{ll}
X_a+X_b=X_c &: \beta(x_{a,i},f_j)+\beta(x_{b,i},f_j)-\beta(x_{c,i},f_j)=0,\\
X_a X_b=X_c &: \beta(x_{b,i},y_{a,j})-\beta(x_{c,i},f_j)=0,\\
X_a=G &: \beta(x_{a,i},f_j)-\beta(P_Ge_i,f_j)=0.
\end{array}
\]

For multiplication the first term equals \(\beta(P_{X_a}P_{X_b}e_i,f_j)\). Separation and injectivity give the indicated arithmetic identity for each gate, and the identities imply the bilinear equations. The pins are chosen from the bases, their images under the fixed basis of adjoints, and the images associated with the fixed ring constants. Enumeration of integral variable assignments proves the upper bound, and the reduction from integer polynomial solvability proves completeness.

## References and verification

The argument uses effective Moore–Postnikov towers and relative obstruction theory, the affine-linear cup-tower construction and its scaled action, and Diophantine interpretation results for finitely generated rings. The cup-tower results are from *Rational H-spaces and the decidability of extension and lifting problems*, specifically Proposition 10.15, Lemma 10.17, Proposition 10.19, and Theorem 10.20. The proof uses these as mathematical inputs. The topology and computability theorem are presented as a written proof. The accompanying Lean theorem checks the cancellation calculation for a private correction block.

- Čadek, Krčál and Vokřínek, [Algorithmic solvability of the lifting-extension problem](https://arxiv.org/abs/1307.6444).
- Epelbaum, [Immersibility of manifolds is decidable in odd codimension](https://arxiv.org/abs/2406.07788).
- Manin, [Rational homotopy type and computability](https://arxiv.org/abs/2007.10632).
- Garreta, Miasnikov and Ovchinnikov, [Diophantine problems via bilinear maps](https://arxiv.org/abs/1805.02573).
- Koymans and Pagano, [Hilbert’s tenth problem via additive combinatorics](https://doi.org/10.1090/jams/1081).
-/

theorem exists_private_correction {S G : Type*} [AddCommGroup S] [AddCommGroup G]
    (j : S →+ G) (r : G) : (∃ s, r + j s = 0) ↔ r ∈ Set.range j := by
  constructor
  · rintro ⟨s, hs⟩
    refine ⟨-s, ?_⟩
    rw [map_neg]
    calc
      -j s = r - (r + j s) := by abel
      _ = r := by rw [hs, sub_zero]
  · rintro ⟨s, hs⟩
    refine ⟨-s, ?_⟩
    rw [map_neg, hs]
    abel
