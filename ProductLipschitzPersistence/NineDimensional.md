# Uniform Lipschitz persistence for \(S^6\times S^3\) into \(SU(6)/(SU(3)\times SU(3))\)

Let \(X=S^6\times S^3\) and \(Y=SU(6)/(SU(3)\times SU(3))\), with the block inclusion and fixed metrics. For each parameter dimension \(r\), there is \(C=C(X,Y,r)\) such that every continuous family \(F:Z\times X\to Y\) over a finite simplicial pair \((Z,B)\) with \(\dim Z\le r\) and every component of \(Z\) meeting \(B\) is homotopic relative to \(B\times X\) to a family with spatial Lipschitz constant at most \(C(L+1)\), provided the slices over \(B\) are \(L\)-Lipschitz. It follows that all finite bars in each fixed degree of the \(\log_+\operatorname{Lip}\) filtration have uniformly bounded length, across all mapping components.

The target is simply connected and has the two-stage minimal model
\[
 dx=dy=0,\qquad du=x^2,\quad dv=xy,\quad dw=y^2,
 \qquad |x|=4,\ |y|=6,\ |u|=7,\ |v|=9,\ |w|=11 .
\]
The Massey class \([xv-uy]\) is nonzero, so \(Y\) is nonformal and nonscalable. The first nonclosed generator is in degree seven, and the source has dimension nine. The term \(dv=xy\) gives a nonzero rational Whitehead bracket between degrees four and six. The evaluation kernel of \(\pi_6\operatorname{Map}(S^3,Y)\to\pi_6(Y)\) is \(\pi_9(Y)\), which has positive rank. The stabilizer inclusion on \(\pi_3\) sends \(\mathbb Z^2\) to \(\mathbb Z\) by addition, with infinite kernel. The proof below uses the differential forms directly. [Amann, Appendix A](https://arxiv.org/html/1206.0786#A1) · [Block–Manin–Weinberger, Question 1.3](https://arxiv.org/html/2505.16907v2#S1.SS3)

## Prepare the family and the spatial operators

Write \(R=L+1\). Fix a smooth Euclidean embedding of \(Y\) and a smooth neighborhood retraction. Smooth the Euclidean coordinate functions of \(F\) in the spatial variable on the fixed smooth manifold \(X\), using a finite atlas, chart convolution, and a partition of unity. These operators approximate a continuous compact family uniformly and preserve an \(O(R)\) spatial derivative bound on its \(L\)-Lipschitz slices. For example, differentiating the chart convolutions on these slices costs \(O(L)\), and the fixed partition-of-unity terms cost \(O(1)\) on a bounded image. For a fixed smoothing scale the spatial derivatives depend continuously on the parameter. On each parameter simplex, use simplex Bernstein interpolation of these spatially smoothed samples in the parameter variable, followed by the neighborhood retraction. The interpolation agrees across faces because a face sees only its own samples. Uniform approximation holds for sufficiently fine parameters, and on \(B\) the spatial derivative bound survives because every coefficient is a convex combination of samples on \(B\). After retraction, the prepared family \(F_{\rm p}\) is smooth spatially, piecewise smooth in the parameter, and has spatial cost \(O(R)\) on some neighborhood \(N_0\) of \(B\). Its short-geodesic homotopy to \(F\) has the same cost on \(B\), since there both endpoints are \(O(R)\)-Lipschitz. We preserve the prepared boundary exactly during the model argument and append this controlled boundary homotopy at the end.

Take pullbacks of a fixed smooth minimal model of \(Y\) by \(F_{\rm p}\). We use the generator letters for these forms as well. The horizontal part of a form means its component of parameter degree zero. Fix the spatial Hodge contraction \(K\) and harmonic projection \(P\) on \(X\), with \(d_XK+Kd_X=1-P\). The operators are bounded for spatial coefficient sup norms on this fixed manifold: the projection is finite rank and the order \(-1\) operator \(K\) has a locally integrable kernel. Apply them coefficientwise to parameter families, with the product signs on mixed forms, so \(dK+Kd=1-P\) also on the full product. The spatial \(y\)-class is fixed on each parameter component. Its harmonic representative \(a_y\) is a multiple of the fixed degree-six sphere volume form (take the product metric for this choice). The coefficient is \(O(R^6)\), since the class can be measured at a prepared low slice. The cohomology facts used below are
\[
 H^4(X)=H^7(X)=0,\qquad H^3(X)=\mathbb R,\quad
 H^6(X)=\mathbb R,\quad H^9(X)=H^3(X)H^6(X)=\mathbb R .
\]

## Straighten the lower primitive and bound the top primitive preliminarily

With a separate auxiliary parameter \(t\), set
\[
 x_t=P(x)+d(t^4Kx),\qquad
 y_t=a_y+P(y-a_y)+d(t^6K(y-a_y)).
\]
These are closed and start at the given forms at \(t=1\). Extend to \(u,v,w\) by integrating the \(dt\) component of their displayed differentials, starting at their given values. The Cartan homotopy formula checks that the new assignments satisfy the differential equation. The horizontal \(x_t\) is \(t^4x_{\mathrm{hor}}\). In the \(x_t^2\) differential, the horizontal \(dt\) contraction is \(8t^7(Kx)_{\mathrm{hor}}\wedge x_{\mathrm{hor}}\), so the horizontal assignment for \(u_t\) is
\[
 t^8u_{\mathrm{hor}}+(1-t^8)\bigl(u_{\mathrm{hor}}
                    -(Kx)_{\mathrm{hor}}\wedge x_{\mathrm{hor}}\bigr).
\]
The parenthesis is horizontally closed and exact because \(H^7(X)=0\). Subtract the full differential of its spatial \(K\)-primitive multiplied by \(1-t^8\), leaving \(u_{t,\mathrm{hor}}=t^8u_{\mathrm{hor}}\) exactly and preserving the generator equations. On \(N_0\), \(x,y,u\) now have their ordinary degree bounds and the \(v\)-form has preliminary bound \(O(R^{10})\).

Pull back onto a graph \(t=t(z)\) equal to one near \(B\) and supported well inside \(N_0\). The bounds for \(x,y,u\) now hold throughout the entire family, because outside the support the horizontal \(x,u\) are zero and \(y=a_y\). Consider also the full \(t=0\) model before taking the graph. Its horizontal \(v\)-class changes along the parameter only within the image \([a_y]\cdot H^3(X)\), by the parameter-degree-one part of \(dv=xy\). In particular, if \(a_y=0\), that class is constant and has size \(O(R^{10})\), by evaluation at a prepared low slice.

Otherwise \([a_y]\cdot H^3(X)=H^9(X)\). Choose a cutoff \(\xi=1\) on a neighborhood of the support of \(t(z)\), supported in \(N_0\). Choose a spatially closed three-form \(h_x(z)\) such that, with the sign of the interval convention,
\[
 [h_x(z)\wedge a_y]=(\xi(z)-1)[(v_0)_{\mathrm{hor}}].
\]
Use multiples of the fixed degree-three sphere volume form. Add the full \(d(s h_x)\) to \(x\) along a second auxiliary homotopy and integrate on \(u,v,w\). Wherever \(h_x\) is nonzero, the horizontal \(x\) is zero and \(y=a_y\). Thus the horizontal \(u\) does not change and the horizontal \(v\) changes by \(h_x\wedge a_y\). On \(N_0\) this product has norm \(O(R^{10})\), since the product of the two scalar coefficients is the coefficient of the displayed bounded cohomology class. The size of \(h_x\) separately affects only mixed coefficients. Outside \(N_0\), the new \(v\)-class is zero.

In both cases the horizontal \(v\)-class is now bounded throughout. Replace its exact part away from a low neighborhood of \(B\) by subtracting the full differential of its \(K\)-primitive, with a parameter cutoff. Horizontally this interpolates between the actual top form and its projected representative in a region in \(N_0\) where both are \(O(R^{10})\). The form \(v_{\mathrm{hor}}\) is now \(O(R^{10})\) everywhere and is still \(O(R^9)\) near \(B\), where the construction retained the prepared pullback.

## Top-degree corrections that preserve the lower primitive

In the interiors of the spatial top simplices choose two disjoint small coordinate balls per simplex, allowing both coordinate orientations. Precompose the prepared family and its algebraic modification by a fixed smooth spatial squeeze collapsing neighborhoods of these balls to points and equal to the identity near all simplex faces. Its fixed Lipschitz homotopy to the identity will be restored on the parameter boundary. All horizontal positive-degree forms, in particular \(x,y\), vanish on the balls.

In one oriented ball choose compactly supported forms \(\beta_x,\beta_y\) of degrees three and five with
\[
 \beta_x=\chi\,dx_1\wedge dx_2\wedge dx_3,\qquad
 d\beta_y=dx_4\wedge\cdots\wedge dx_9
 \quad\text{on the support of }\chi ,
\]
where \(\chi\) is a compactly supported nonnegative bump with positive integral. A cutoff of a coordinate primitive gives \(\beta_y\). Then \(\int\beta_x\wedge d\beta_y\ne0\), while \(\beta_x\wedge d\beta_x=0\) and \((d\beta_x)^2=0\). Along a further auxiliary interval \(s\), add \(d((s\lambda)^4\beta_x)\) and \(d((s\lambda)^6\beta_y)\) to \(x,y\), then integrate on \(u,v,w\). There are no background horizontal \(x,y\) terms in this region. The horizontal transgression of \(x^2\) vanishes, so the horizontal \(u\) is unchanged. The horizontal simplex integral of \(v\) changes by
\[
 \lambda^{10}\int\beta_x\wedge d\beta_y .
\]
The two \(ds\)-contraction terms have coefficients \(4s^9\) and \(6s^9\) and equal integrals by integration by parts.

Denote the current \(v_{\mathrm{hor}}\) integral on a top simplex by \(I_\sigma(z)\). It is \(O(R^{10})\) in general and \(O(R^9)\) near \(B\). Choose a cutoff \(\chi_B\) equal to one near \(B\) and supported where the latter bound holds. Use the two orientations to realize the positive and negative parts of the target correction \((\chi_B-1)I_\sigma\). The initial amplitude choices are the nonnegative tenth roots of the required parts divided by the absolute fixed bubble integral. They are continuous, \(O(R)\), and zero on a neighborhood of \(B\). Refine the parameter triangulation and approximate each by nonnegative piecewise linear interpolation of its vertex samples. Uniform continuity yields arbitrarily small uniform error, and a finer triangulation keeps the approximants identically zero on a smaller neighborhood of \(B\). Choose the approximation error small enough that the change of each tenth power, times the fixed absolute bubble integral, is at most one. This is possible by the derivative bound \(10(M+1)^9\) on a fixed range of amplitudes \([0,M+1]\) containing the \(O(R)\) amplitudes. The resulting assignments are face-compatible and piecewise smooth. The new simplex integrals are \(O(R^9)\) and all generator bounds other than the horizontal pointwise bound on \(v\) are already ordinary.

## Compatible primitives and realization

On each spatial top simplex subtract from \(v_{\mathrm{hor}}\) the Whitney top form with the same integral. The resulting top form has integral zero and pulls back to zero on each face by degree. The simplex Dupont contraction gives a primitive of it that also pulls back to zero on each face, by the contraction identity and face naturality. Thus the primitives fit as piecewise forms across all spatial simplices, and depend compatibly on parameter faces. Add the negative full differential of these primitives to the \(v\)-assignment, with a parameter cutoff vanishing near \(B\) and transitioning strictly inside the region where bubbles vanish and \(v_{\mathrm{hor}}\) is already \(O(R^9)\). Horizontally this replaces \(v\) by its Whitney form away from the boundary region. The Whitney form is \(O(R^9)\) by the integral bound and the fixed triangulation. The change preserves every generator equation, since it is exact and no generator differential involves \(v\). The horizontal \(w\)-form is zero by dimension, and the remaining horizontal assignments have their ordinary bounds \(O(R^{|\cdot|})\).

All modifications were made by algebraic homotopies, with exact agreement at the prepared and squeezed parameter boundary. Stretch only the parameter metric, enough to bound all mixed coefficients at their ordinary scales and to make the prescribed boundary family \(O(R)\)-Lipschitz in the product metric. Subdivide the stretched parameter simplices edgewise at mesh comparable to one and use a fixed product subdivision with the spatial simplices. This gives uniformly bounded simplex geometry. Apply ordinary relative shadowing to obtain an actual family of spatial cost \(O(R)\) in the required relative homotopy class.

Undo the squeeze and the preparation on an external collar of the prescribed parameter boundary, at the controlled spatial cost already noted. More explicitly, the preliminary homotopy from the obtained family to the original one has a controlled boundary track from the squeezed prepared slices to the original prescribed slices. Append exactly that track as collar data. At homotopy time \(t\), use its remaining part \(t+(1-t)s\) at collar coordinate \(s\), so the outer boundary stays fixed. The homotopy extension property supplies a parameter map from the original pair to the collar enlargement carrying \(B\) to the outer copy, homotopic to inclusion along the collar. Pullback incurs no spatial cost. The final family is homotopic to the original relative to \(B\). [Block–Manin–Weinberger, ordinary relative shadowing](https://arxiv.org/html/2505.16907v2#S6.SS2) · [Dupont, Simplicial de Rham cohomology](https://doi.org/10.1016/0040-9383(76)90038-0)

A finite singular bounding chain gives a finite parameter complex of dimension at most \(i+1\) in homological degree \(i\), by identifying equal singular faces and retaining the supporting boundary maps. Its components disjoint from the prescribed boundary can be discarded. Apply the family bound to replace it by a bounding chain at level at most \(C(L+1)\), with identical boundary. For \(L\ge1\), this is a shift by at most \(\log(2C)\) in the log-Lipschitz parameter, proving the stated finite-bar bound.

The filling theorem is a written proof. The auxiliary Lean file checks the monomial degrees and cocycle coordinates of the displayed minimal model. [Lean source](ModelCheck.lean)
