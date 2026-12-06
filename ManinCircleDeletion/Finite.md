# Finite central enlargements and filtered relative homology

Let \(Y_L\) be the marked winding subspace in the intact torus at level \(L\), and let \(X_L\) be the whole marked free-loop sublevel. For a finite central subgroup \(F\) of order \(m\) in the defect torus, the enlarged winding subspace \(Y^F_L\) is a disjoint union of \(m\) copies of \(Y_L\). The following comparison applies in every degree, at every scale, over any coefficient ring. It also applies to the component group of a disconnected positive-dimensional closed enlargement, with its identity component used as the reference torus.

Choose one path of central translations from the identity to each coset representative. At the chain level use the translate to identify each summand of \(C_*(Y^F_L)\) with \(C_*(Y_L)\). The component inclusion maps \(f_{\eta,L}\) are naturally chain homotopic to the identity-component inclusion \(f_{0,L}\): the prism homotopy stays at level \(L\) because central translations are isometries, and all prisms commute with raising \(L\). It follows that the mapping cone of the sum of the \(f_{\eta,L}\) is naturally chain isomorphic, after the standard change of variables using these homotopies, to the cone of the map \((x_\eta)_\eta\mapsto f_{0,L}(\sum_\eta x_\eta)\). Explicitly for homological cone differential \((b,a)\mapsto(db+fa,-da)\), if \(f-g=dH+Hd\) the map \((b,a)\mapsto(b+Ha,a)\) identifies the cone of \(f\) with the cone of \(g\). Change domain coordinates to \((\sum_\eta x_\eta,(x_\eta)_{\eta\ne0})\). The resulting chain complex is the reference cone plus \(m-1\) copies of the shifted singular chains of \(Y_L\).

Singular relative chains are quasi-isomorphic to the cone of the inclusion because the inclusion on singular chains is injective. Thus as persistence modules
\[
 H_i(X_L,Y^F_L;R)\ \cong\
 H_i(X_L,Y_L;R)\ \oplus\
 H_{i-1}(Y_L;R)^{\oplus(m-1)} .
\]
The isomorphism restricts to the identity on the images of absolute homology. Its auxiliary choices are just coset representatives and the translation paths. This gives the exact effect of the finite enlargement on the whole module, and proves that all the marked relative deaths from absolute cycles agree at precisely the same scales.

In the torus model each summand \(H_{i-1}(Y_L;R)\) is free on the \((i-1)\)-dimensional exterior generators of the winding tori visible at \(L\). Each such torus appears at the length of its straight winding and persists at larger levels, by affine straightening of its lifted paths. So finite enlargement adds explicit infinite bars. It leaves all finite bars of the relative module unchanged wherever interval decomposition is used, including after fixed smoothing. The splitting also shows a discontinuity of the marked death-time test in the Hausdorff topology: on a negative marking, finite cyclic subgroups of any one release circle converge to the circle, and every finite subgroup leaves the distinguished classes eternal. At the circle limit those classes die at the sharp linear scale for the same marking family.

