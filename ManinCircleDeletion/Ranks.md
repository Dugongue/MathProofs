# Exact relative ranks and integral torsion on the same marked loops

This section uses the polynomial nilmanifold in the one-circle theorem. Write \(V_{\mathbb Z}\) for its integer coefficient lattice, \(d=\operatorname{rank}V_{\mathbb Z}\), and \(r\) for the number of polynomial rows. Set \(C=\Lambda M_{[\gamma]}\) for the full Lipschitz-loop component of any specified marking \(\gamma=\gamma_{e,n}\), and \(C_L=C\cap\Lambda_LM\). Given a closed subgroup \(E\) of the designated defect torus, let \(Y_E=C\cap\Lambda(D+E)\), with \(Y_{E,L}=Y_E\cap C_L\). All loops are topologized by uniform convergence and all homology is singular homology. The arguments also compute the homology of the full continuous loop spaces by the same normalization.

Write \(q=\dim E\), \(b=d-r+q\). The components of \(D+E\) are the central translates of the flat \(b\)-torus corresponding to \(E^\circ\), the identity component. If \(E\) is finite, \(Y_E\) is empty exactly on the negative instances of the original test. If \(E\) has positive dimension, \(Y_E\) is nonempty on every marking. Over every field \(\mathbb F\) the **entire** relative group has rank
\[
\dim_{\mathbb F}H_i(C,Y_E;\mathbb F)=
\begin{cases}
\binom di&Y_E=\varnothing,\\
0&Y_E\ne\varnothing,\ i=0,\\
\aleph_0&Y_E\ne\varnothing,\ 1\le i\le b+1,\\
\binom di&Y_E\ne\varnothing,\ i\ge b+2.
\end{cases}                                                   \tag{1}
\]
A binomial coefficient above the top degree is zero. The same formula gives the integral free ranks. In particular, the integral first group on positive instances is free of countably infinite rank. Positive instances also exhibit an explicit split finite torsion subgroup in degree \(b\), described below.

## Exact coordinates on the torus-component maps

Put \(F=V_{\rm const}\cap\operatorname{Lie}(E^\circ)\), regarding the Lie space of the defect torus as a subspace of the constant coefficient rows. Then the lattice \(F_\mathbb Z=F\cap\mathbb Z^r\) is saturated of rank \(q\), and the full real plane of a target torus is
\[
W_E=\{f\in V:f(0)\in F\}.
\]
Its lattice intersection is denoted \(W_{E,\mathbb Z}\). The allowed winding set is
\[
S_E=\{w\in\mathbb Z^k:P(w)-c\in F_\mathbb Z\}.
\]
Indeed a target winding is precisely \(P(X+w)-c\) for such a \(w\); evaluation of the leading linear coefficients \(2\beta(w,X)\) uniquely recovers \(w\), by the trivial radical of the polar form. Central translations of the target tori preserve windings. Hence the components of \(Y_E\) are indexed by \(S_E\times(E/E^\circ)\), each homotopy equivalent to \(W_{E,\mathbb Z}\backslash W_E\). The deformation affinely straightens a lifted path to the straight segment of the same displacement, keeping its starting point in the flat target. In particular, the same deformation works at fixed \(L\) on every winding whose straight segment has Lipschitz constant at most \(L\). These are exactly the windings visible at that level.

The ambient space \(C\) is homotopy equivalent to \(T^d=V_\mathbb Z\backslash V\) by taking the lifted initial point \(g=(a,-w)\) modulo the lattice centralizer \(V_\mathbb Z\), then forgetting \(w\). The section and controlled prefix homotopy of the polynomial nilmanifold give the inverse. For the copy of a winding on the identity target, an initial point represented there by \((v,0)\) corresponds to the lift \((\tau_{-w}v,-w)\). Multiplication on the left by the deck element \((0,w)\) recovers \((v,0)\), and the prescribed monodromy matches because \(\tau_w(P-c)=P(X+w)-c\). Accordingly the map of the winding torus to \(T^d\) induces the sublattice
\[
J_w=\tau_{-w}W_{E,\mathbb Z}=\{f\in V_\mathbb Z:f(w)\in F_\mathbb Z\}.
\]
A translated target torus has the same sublattice map, with a central translation of \(T^d\); that translation is homotopic to the identity. The lattice \(J_w\) is saturated of rank \(b\) because it is the kernel of the surjective evaluation \(V_\mathbb Z\to\mathbb Z^r/F_\mathbb Z\). Surjectivity follows by choosing constant polynomials.

For \(R=\mathbb Z\) or any field, let \(\psi_i\) denote the map
\[
\bigoplus_{(w,\eta)\in S_E\times(E/E^\circ)}\bigwedge^i(J_w\otimes R)
    \longrightarrow \bigwedge^i(V_\mathbb Z\otimes R)
\]
that sums the exterior powers of the inclusions. Set \(\psi_{-1}=0\) with zero domain. The long exact sequence gives a short exact sequence from \(\operatorname{coker}\psi_i\) to \(H_i(C,Y_E;R)\) to \(\ker\psi_{i-1}\). The latter is free over \(R\), so this sequence splits abstractly, and the coker is the canonical image of absolute homology. This gives the integral group, including its torsion, in terms of explicitly specified integer matrices. The same description can be obtained by replacing the inclusion by its mapping cylinder and using the straightening on every winding component. It does not require that the loop-space inclusion be a cofibration.

On any positive instance there are countably infinitely many \(w\). To see this in the original target, fix an original witness for the arithmetic polynomial. Both prime-power bypass inputs then vary freely, since the product still vanishes. On a positive-dimensional enlargement choose one primitive circle and fix one Bézout witness so that the selector is zero. Again the two old bypass inputs vary freely: the masked circuit has its output multiplied by zero. In both cases use the anchor \(t=1\), fixed \(u=N,\ h=0,\ z=Ne_1\), and let the circuit supply all wire coordinates as integer polynomials in the free inputs. This gives an integer polynomial family \(w(p_1,p_2)\), with the two selected coordinates equal to \(p_1,p_2\). The target with finite \(E\) has no other possible arithmetic answers than the original target. As soon as the sum in degree zero is nonempty it is onto. For \(1\le i\le b+1\) the domain of \(\psi_{i-1}\) has countably infinite rank, while its codomain is finite, proving the middle line of (1). For \(i\ge b+2\) both domains vanish. In degree one, as soon as \(S_E\ne\varnothing\), choose two witnesses \(w,w'\) whose first bypass coordinates differ by one. The kernel \(J_w\) maps onto \(\mathbb Z^r/F_\mathbb Z\) by evaluation at \(w'\): for a representative constant vector \(a\), the polynomial \(a(X_j-w_j)\) has values \(0,a\) at the two evaluations. Thus \(J_w+J_{w'}=V_\mathbb Z\). This kills the degree-one coker integrally and proves the assertion about freeness of \(H_1\).

## Explicit factorial torsion

Set \(c_E=r-q\) and \(D_E=c_E(s-1)\) in this section. The unreleased square row ensures \(c_E>0\). For any positive target the canonical absolute image in \(H_b(C,Y_E;\mathbb Z)\) has the split summand
\[
\bigoplus_{\nu_1+\nu_2\le D_E}
        \mathbb Z/(\nu_1!\nu_2!)\mathbb Z .                     \tag{2}
\]
Terms of order one are zero. In particular there is a cyclic direct summand of order \(D_E!\). This gives genuine integral torsion on the same nilmanifold even though the total vector-space ranks in (1) are identical over all fields.

To prove (2), choose unimodular coordinates in the constant rows so that the first \(c_E\) rows give coordinates on \(\mathbb Z^r/F_\mathbb Z\), and use the same transformation in every monomial coefficient. With one orientation on \(V_\mathbb Z\), volume duality identifies \(\bigwedge^b V_\mathbb Z\) with \(\bigwedge^{c_E}V_\mathbb Z^*\). Under this duality the top exterior image of \(J_w\) is generated by
\[
\alpha(w)=\bigwedge_{l=1}^{c_E} \operatorname{ev}_{w,l},
\]
where the covectors evaluate the specified rows. Indeed the joint evaluation is onto, so a basis of \(J_w\) followed by lifts of the target coordinate basis is unimodular, and the dual wedge pairs with the same quotient directions. In these coordinates a coefficient of \(\alpha(w)\) is, up to sign, the product of one evaluated monomial from each row. By distributing a multi-index \(\nu\) of total degree at most \(D_E\) among the \(c_E\) rows, with each row degree at most \(s-1\), this includes a coefficient equal to \(w_{j_1}^{\nu_1}w_{j_2}^{\nu_2}\), where \(j_1,j_2\) are the two bypass input coordinates. Integer combinations therefore give a linear functional \(\lambda_\nu\) on the entire exterior lattice satisfying
\[
\lambda_\nu(\alpha(w))=(w_{j_1})_{\nu_1}(w_{j_2})_{\nu_2}.
\]
Here \((x)_m=x(x-1)\cdots(x-m+1)\), with \((x)_0=1\). For every integer \(x\), including negative \(x\), \(m!\) divides \((x)_m\), by the integral binomial identity. Thus reducing the two-variable value modulo \(\nu_1!\nu_2!\) yields a homomorphism on the coker.

Use the polynomial witness family \(w(p_1,p_2)\) and take the divided forward difference
\[
v_\nu=
 \frac{\Delta_1^{\nu_1}\Delta_2^{\nu_2}
       [\alpha(w(p_1,p_2))]\big|_{(p_1,p_2)=(0,0)}}
      {\nu_1!\nu_2!}.
\]
Every coordinate of the bracket is an integer polynomial in \(p_1,p_2\). For one monomial \(p^j\) the \(m\)-th forward difference at zero is \(m!\) times the number of partitions of a \(j\)-element set into \(m\) nonempty blocks: the difference formula is inclusion-exclusion for functions onto an \(m\)-element set. It is also valid for \(m=0\) with the usual empty conventions. Expanding any bivariate integer polynomial as monomials proves that \(v_\nu\) is integral. Its multiple by \(\nu_1!\nu_2!\) is a finite sum of image generators \(\alpha(w)\). On the other hand \(\lambda_\mu(v_\nu)=1\) if \(\mu=\nu\), and zero otherwise. For one variable the \(m\)-th difference of \((p)_j\) at zero is \(m!\delta_{jm}\): a lower degree vanishes, strict higher falling factorials vanish at every argument from \(0\) to \(m\), and equality leaves just the endpoint. Taking products gives the assertion. Therefore the map of the coker to the group in (2) splits by the classes of \(v_\nu\). The relative exact sequence transports the split summand to \(H_b(C,Y_E;\mathbb Z)\).

## Same cycles through the rank test and all enlargements

The following fixed classes have quantitative death scales, and use the very same cycles for every \(E\). Let \(J\subset V_\mathbb Z\) be the lattice of polynomial vectors divisible by the formal variable \(X_h\), where the unreleased constraint is \(h^2=0\). It is primitive and has rank
\[
j=r\binom{k+s-2}{s-2}.
\]
This counts monomials of total degree at most \(s-2\) after division by \(X_h\). Each admissible \(w\) has \(h=0\), so \(J\subseteq J_w\) for every enlargement. Denote its real torus by \(T_J=J\backslash(J\otimes\mathbb R)\).

At either short marked evaluation \(w_*\) of the main theorem take the marked section with arbitrary lifted initial coordinate \(a\in T_J\), using the same left-translated endpoint path as for \(a=0\). Over a ring \(R\) the resulting marked subgroup is the image of \(H_i(T_J;R)\) in relative homology. As long as no allowed winding is visible in \(C_L\), projection after evaluation to the coordinate subtorus \(T_J\) gives a left inverse on homology. In particular the classes are split and have rank \(\binom ji\), independent of characteristic. This applies to each original negative input at every larger scale and on positives until the first target winding.

For a positive instance choose an admissible \(w\) of least sup norm. Its winding polynomial is \(P(X+w)-c\). The constant coordinate of any such polynomial is \(O(1+\|w\|^2+N^2)\); the linear coordinates have norm \(O(\|w\|)\). More precisely any target winding supplies a bound \(\|w\|\le C L\) at Lipschitz scale \(L\) because the polar map is injective and the length in the flat target equals its intrinsic length. Thus reaching a target requires scale at least \(c(1+\|w\|)\). Conversely a winding of norm \(\|w\|\) has \(h=0\) and \(|u|=N\), so already absorbs \(N\). Its constant term either vanishes in the intact target or is exactly the defect vector \(2ty'\), of size \(O(\|w\|)\). The straight target path therefore has Lipschitz size \(O(1+\|w\|)\), uniformly in \(E\). The section sweeps from \(w_*\) to \(w\) leaving \(a\in T_J\) fixed, with Lipschitz bound \(O(1+\|w\|)\) by the weighted path estimate. At the endpoint \((a,-w)\) projects to the target torus, since \(\tau_w a\in W_E\). The prescribed short path straightens to the flat winding path by the controlled prefix homotopy. This takes place equivariantly under \(J\). Hence **the whole marked subgroup in every degree** dies by \(C(1+\|w\|)\). The estimates prove that the first vanishing of each nonzero marked class, in every degree, is comparable to the same least winding-witness scale.

This gives the following exact and quantitative rank conclusions. In the intact target, or in any finite central enlargement, the eventual marked rank in degree \(i\) is \(\binom ji\) on a negative input and zero on a positive input. For finite central enlargements the same class in fact dies at exactly the same scale as for the intact target, in every degree. To see this, work at any fixed scale and apply exactness at absolute homology. The image of the homology of \(Y_{E,L}\) is the sum of images of the finitely many translated copies of \(Y_{0,L}\). These images are identical because central translations furnish homotopies through isometries preserving both the level and the free component. The marked classes come from absolute homology, so their kernels agree exactly. After any fixed circle release the same classes die at scale \(\Theta(N)\) for all inputs. The lower bound is the unreleased \(|u|=N\) check on every possible winding. The upper bound is the linear circuit witness and the preceding homotopy. For any finite list of distinct markings the eventual rank is \(\binom ji\) times the number of negative inputs. Their conjugacy classes are distinct: equality of the linear coefficients forces zero translating vector by the polar map, then the marked constants \(c(e,n)\) recover the input.

The same construction preserves the earlier absolute transient topology. Put \(S=|K|\sqcup|K|\), or use the signed flag complex in each copy. At the short sections take the parameter space \(T_J\times S\), with initial torus coordinate \(a\in T_J\). At the intermediate scale \(cN^{2/s}\), the two independent evaluation coordinates supply a homotopy left inverse: project to \(T_J\), and use the sign and cut-off projection to the flag complex in the other coordinate. There is still no target winding at these scales once \(N\) is sufficiently large, even after any enlargement, by the unreleased \(|u|=N\) check. The same split integral groups thus occur in the relative filtration. At the absolute merge scale \(CN^{2/s}\) the homotopy in the real coordinate collapses the entire \(S\)-parameter while retaining \(a\). The kernel of \(H_i(T_J\times S;R)\to H_i(T_J;R)\) consequently dies at that scale. The common torus classes then follow the arithmetic death test above. This exhibits both distinct time scales on one explicitly parametrized family and works integrally and over all fields.

For any prime \(\ell\le D_E\), there is a strict characteristic jump in the rank of the **image of absolute** \(H_b\) in this relative group. Indeed this finite-dimensional image over a field is \((\operatorname{coker}\psi_b^{\mathbb Z})\otimes\mathbb F\), since tensor product is right exact and the displayed exterior lattice maps reduce by scalar extension. Its dimension in characteristic \(\ell\) exceeds its dimension in characteristic zero by at least the number of pairs \((\nu_1,\nu_2)\) with \(\nu_1+\nu_2\le D_E\) and \(\max(\nu_1,\nu_2)\ge\ell\), by (2). This finite image comparison is distinct from the countably infinite total ranks in (1).
