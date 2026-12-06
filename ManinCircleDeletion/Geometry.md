# Sharp one-circle release widths and compact torus targets

Use the fixed polynomial-translation nilmanifold and original marked loops below. Let \(N=1+e+n\), and let \(\mu(e,n)\) be the minimum sup norm of an intact integral circuit witness, with \(\mu=\infty\) on negative instances. For primitive \(v\in\mathbb Z^a\), let \(D_v\) be the flat torus formed by adjoining the defect circle of direction \(v\) to the intact torus \(D\). Write \(W_v(e,n)\) for the infimum of the widths of homotopies from either prescribed marked loop to a loop in \(D_v\). Width bounds the Lipschitz constant in the loop variable on the unit-length circle.

Realizing the dot-product mask by its single quadratic row gives
\[
W_v(e,n)\asymp N+\min\{\mu(e,n),\|v\|_\infty\},
\tag{1}
\]
uniformly in the marking and slope. On positive instances the exact optimal width equals the intact width for sufficiently large slopes. For \(a\ge2\), the least width on a negative instance among circle targets within Hausdorff distance \(\varepsilon\) of the full defect enlargement is \(\asymp N+\varepsilon^{-(a-1)}\). Two circles that separately cost \(\asymp N+m\) can have union costing \(\asymp N\). An arbitrary compact central target has a variational formula in terms of the lengths of its rectifiable winding loops.

## 1. Fixed construction and path estimates

Let \(F_0(E,J,y)\) be the fixed integral polynomial for the chosen computably enumerable relation, including the optional factor \((2+p^2)q-1\) for modular witnesses. Introduce defect vectors \(Y',Z'\), compute \(d=1-\langle Y',Z'\rangle\), and impose \(dF_0(dE,dJ,y)=0\) by a fixed circuit. Compute the two masked input wires before evaluating \(F_0\). Homogenize with a variable \(t\), include \(t^2=1\) and \(2tE=2e,\ 2tJ=2n\), and double mixed rows for integral polarization. The optimized quadratic realization encodes the mask as the single row
\[
2td-2t^2+2\sum_i y'_i z'_i=0.
\tag{2}
\]
Here \(y',z'\) are the homogenized vectors, so \(Y'=y'/t,\ Z'=z'/t\). Optionally include the Boolean row \(2d(d-t)=0\), restricting the dehomogenized mask \(d/t\) to \(0,1\). This row has integral symmetric polarization and is compatible with both the intact witnesses and the \(d=0\) bypass. The intact system sets every defect row \(2ty'_i\) to zero. Write \(Q(x)\) for all these homogeneous rows, \(b(e,n)\) for their target, and \(x\) for all circuit and mask variables. This system expresses the prescribed relation and \(\|b(e,n)\|=O(N)\). Include the original auxiliary rows
\[
\begin{split}
 P(x,u,h,z)&=\bigl(Q(x),u^2,h^2,(2hx_i)_i,\sum_j z_j^2,
                   (2z_i z_j)_{\{i,j\}\text{ a nonedge}}\bigr),\\
 c(e,n)&=\bigl(b(e,n),N^2,0,0,N^2,0\bigr).
\end{split}
\tag{3}
\]
The last rows refer to a fixed nonempty finite flag complex, and \(z=Ne_1\) always satisfies them. The polarization \(P(w)=\beta(w,w)\) has zero radical, as follows from the \(h^2,u^2,\sum z_j^2,2hx_i\) rows.

Let \(k\) be the number of variables of \(P\). Let \(V\) consist of row-vector polynomials of degree at most \(s-1\) in \(k\) variables, for \(s\ge3\), and let \(V_{\mathbb Z}\) be its integral coefficient lattice. Write \(\tau_w f(X)=f(X+w)\). Use \(G=V\rtimes_\tau\mathbb R^k\), \(\Gamma=V_{\mathbb Z}\rtimes_\tau\mathbb Z^k\), and \(M=\Gamma\backslash G\) with a fixed left-invariant Riemannian metric. The marking has monodromy \(\gamma=(P-c,0)\). The zero-constant polynomial subspace \(D_0\) gives the embedded flat torus \(D\), and the constant defect-row directions give the independent central torus \(A=\mathbb R^a/\mathbb Z^a\). Their sum \(D+A\) is a fixed embedded flat torus identified with \(D\times A\) by addition. Measure curves in \(A\) using its Euclidean flat metric.

Give degree-\(i\) coefficients weight \(s-i\), and give translations weight one. There is a continuous path assignment \(B(f,w)\) from the identity to \((f,w)\) with Lipschitz constant at most a fixed multiple of
\[
 |w|+\sum_{I,j}|f_{I,j}|^{1/(s-|I|)}.
\tag{4}
\]
The translates of top-degree polynomials span \(V\). Their span is translation invariant and closed under differentiation, and every smaller monomial is a derivative of a top-degree monomial. Realize each such translate by a translation, a top-degree straight segment, and the inverse translation. Products add the resulting polynomials. Choose fixed words giving the positive and negative unit monomials. Scaling translations by \(r\) and degree-\(i\) coefficients by \(r^{s-i}\) is an automorphism and multiplies speed in each moving direction by \(r\). Scale the unit words by the required roots, concatenate on fixed time slots, and append a translation. Each word collapses at a zero coefficient. Conversely, a path of length \(L\) from the identity has translation \(O(L)\) and degree-\(i\) coefficients \(O((1+L)^{s-i})\). Along arclength its bounded left velocity polynomial is translated by \(O(L)\), so its degree-\(i\) derivative is \(O((1+L)^{s-1-i})\).

At starting lift \(g=(0,-w)\), the conjugated displacement polynomial is
\[
 P(X+w)-c=P(X)+2\beta(w,X)+P(w)-c.
\tag{5}
\]
The translate of \(B\) by \(g\) projects to the section loop at \(w\). The prescribed loops are the sections at \(w_0=(0,\pm N,0,Ne_1)\) and have Lipschitz constant \(O(N^{1/(s-1)})\) by (4). For a loop throughout this free class, lift it with monodromy \(\gamma\) and take the negative translation coordinate of its starting lift. This evaluation is independent of the starting lift because the lattice centralizer of \(\gamma\) has zero translation, by the zero radical of \(\beta\), and it is continuous by local path lifting. An opposite-sign homotopy must cross \(u=0\), where the constant \(u^2\) residual has magnitude \(N^2\). The coefficient estimate gives the lower width \(\Omega(N^{2/s})\). The straight segment between evaluations and (4) give the matching upper bound. Changing the target therefore leaves the ordinary opposite-sign width \(\asymp N^{2/s}\).

## 2. Winding lengths of compact central targets

For nonempty compact \(F\subset A\), put \(D_F=D+F\). Let \(\ell_F(m)\) be the infimum of lengths of rectifiable loops in \(F\) with winding \(m\in\mathbb Z^a\), with empty infimum \(\infty\). In particular \(\ell_F(0)=0\). Let \(\mathcal S_{e,n}\) consist of integer \(x\)-vectors satisfying all circuit rows except the zero-defect rows. Then for any fixed circuit encoding the mask,
\[
 W_F(e,n)\asymp
 \inf_{x\in\mathcal S_{e,n}}
 \left(N+\|x\|_\infty+\ell_F(2ty')\right).
\tag{6}
\]
Both sides are infinite in exactly the same cases. The relative degree-zero marked class dies at a level precisely when its path component meets the target loop space at that level, by the exact sequence of the pair and the description of singular \(H_0\).

To prove the lower bound, a terminal loop in \(D_F\) lifts within the polynomial subspace and has integral winding polynomial \(P(X+w)-c\) for some integral \(w=(x,u,h,z)\). Indeed its winding element is a lattice conjugate of \(\gamma\), and conjugating a polynomial by an element of \(\Gamma\) translates the polynomial by an integer vector. The nondefect constant rows vanish, so \(|u|=N\), \(h=0\), and \(x\in\mathcal S_{e,n}\). Its linear coefficients include \(2u\) and every \(2x_i\), as seen using the \(h\)-column of \(2hx_i\). The norm of its winding polynomial is at most a fixed multiple of the intrinsic length in \(D+A\), which equals the ambient curve length. The projection to \(A\) also has length at most a fixed multiple of this length and has winding \(2ty'\). This proves the lower bound.

For the upper bound take an admissible \(x\) and an arclength-parametrized central loop of length \(\ell\) and winding \(2ty'\). Set \(w=(x,\pm N,0,Ne_1)\), preserving the initial sign. Along the straight segment from \(w_0\) to \(w\), write \(R=N+\|x\|_\infty\). The constant term in (5) is \(O(R^2)\) and the linear terms are \(O(R)\). Thus the section yields width \(O(R)\) by (4) and \(s\ge3\). At \(w\), pair the straight winding of the nonconstant part of (5) in \(D\) with the given central loop in \(F\). This has Lipschitz constant \(O(R+\ell)\) since the nonconstant part has norm \(O(R)\). Its initial point differs from that of the section by a central translation because \(w\) is integral. Central translation acts by ambient isometries and has an isotopy from the identity through central translations.

After translating the section to this initial point, connect the terminal loop to the section at width \(O(R+\ell)\). For its lift \(\eta\) starting at \(g\), replace its prefix through \(\eta(r)\) by \(gB(g^{-1}\eta(r))\), then follow the remaining tail, assigning them half the unit interval each. Remove endpoint pauses by continuous reparametrization. Each prefix has length \(O(R+\ell)\), so (4) and the coefficient bounds give the required width. The construction is continuous and preserves the endpoint monodromy. Taking infima proves (6).

With the Boolean row and the direct mask (2), define
\[
\sigma_2(F)=\inf_{v\in\mathbb Z^a\ {\rm primitive}}\ell_F(2v).
\]
Then (6) simplifies to \(W_F\asymp N+\min(\mu,\sigma_2(F))\). In the mask-\(1\) branch, an admissible witness becomes an intact one by setting both defect vectors to zero and retaining the old circuit wires. In the mask-\(0\) branch, \(Y'\) is necessarily primitive since \(\langle Y',Z'\rangle=1\), and the central winding is \(2Y'\). Conversely any primitive \(v\) can serve as \(Y'\) in a mask-\(0\) witness of norm \(O(N+\|v\|_\infty)\) by the Bézout construction below. Each loop of winding \(2v\) has length at least \(2\|v\|_\infty\). This proves the simplification. Thus on a negative input a nonempty compact central target works exactly when it carries a rectifiable loop of winding twice a primitive vector.

For \(a\ge3\) this criterion distinguishes smooth embedded circles with nonzero winding. For \(q=2\) or \(3\), take the image of the embedded circle
\[
r\longmapsto \left(qr,\tfrac12+\delta\cos(2\pi r),
                        \tfrac12+\delta\sin(2\pi r),0,\ldots,0\right)
                        \pmod{\mathbb Z^a},
\]
with \(0<\delta<1/4\). The last two varying coordinates distinguish all parameters modulo \(1\). The full winding image is \(q\mathbb Z e_1\). For \(q=2\), the curve itself supplies the required winding and gives marked width \(\asymp N\). For \(q=3\), the winding image contains no twice-primitive vector, so every negative instance retains infinite width.

## 3. The arithmetic cutoff for one circle

Put \(V_v=\|v\|_\infty\). A representative in \(D_v\) with zero defect winding gives an intact witness. One with nonzero defect winding has \(y'\in\mathbb Z v\setminus\{0\}\), because \(\mathbb R v\cap\mathbb Z^a=\mathbb Z v\). Its norm is at least \(V_v\). Formula (6) proves the lower bound in (1).

For the upper bound choose an intact witness of least norm or use the following bypass. There is a Bézout vector \(z'\) with \(\langle v,z'\rangle=1\) and \(\|z'\|_\infty=O_a(V_v)\). In fact, choose \(j\) with \(|v_j|=V_v\). Starting with any Bézout vector, replace its non-\(j\) coordinates by representatives modulo \(V_v\) of size at most \(V_v/2\). The sum over these coordinates stays \(1\) modulo \(V_v\). Recover the last coordinate by division by \(v_j\), giving magnitude at most \(1+(a-1)V_v/2\). The extended Euclidean algorithm makes this selection effective. This elementary bound is also covered by the general theory of small integer linear-system solutions. [Borosh, Flahive, and Treybig](https://doi.org/10.1016/0012-365X(86)90138-X)

Take \(t=1,\ y'=v\), this Bézout choice of \(z'\), and set all original hidden inputs to zero. Row (2) holds with \(d=0\). The two masked input wires are zero, all values in the old circuit are fixed constants, and the only other varying wires are the original visible inputs \(e,n\). Hence \(\|x\|_\infty=O(N+V_v)\), and the straight circle loop of winding \(2v\) has length \(O(V_v)\). Formula (6) gives the uniform linear bound. Taking the better of the intact and bypass choices proves (1).

Write \(W_0\) for the intact width and \(W_v^\times\) for the infimal width to a representative in \(D_v\) with nonzero defect winding. Then
\[
W_v=\min(W_0,W_v^\times).
\tag{7}
\]
For any terminal zero-defect-winding loop in \(D_v\), lift it to a path \(\eta\) with period displacement \(p\in D_0\) and interpolate linearly to \(\eta(0)+rp\). The original and straight paths are Lipschitz with the original bound in the flat metric. The interpolation also respects the bound in the ambient metric on the circle, because curve length on every subarc agrees for both metrics and the shorter domain arc bounds distance. The straight final loop lies in a central translate of \(D\) and can be moved into \(D\) through central isometries. Intact representatives already have zero defect winding. Taking infima proves (7).

In the model (2), \(W_v^\times\asymp N+V_v\). Its lower bound holds for any fixed circuit encoding the mask. Therefore, on a positive input, \(W_v=W_0\) exactly at every sufficiently large \(V_v\). At any fixed finite width on a negative input, only finitely many slopes can reach their enlarged targets.

For a closed subgroup \(E\le A\), write \(\lambda(E)\) for the least sup norm of a nonzero vector in the winding lattice of its identity component, with \(\lambda=\infty\) if \(E\) is finite. Then in the model (2) one has \(W_E\asymp N+\min(\mu,\lambda(E))\). Every loop in \(E\) lies in a translate of its identity component. Every winding vector of that subtorus is realized by a straight loop, and a shortest nonzero vector is primitive because the lattice is a real subspace intersected with \(\mathbb Z^a\). Central translation carries each component to the identity component at unchanged scale. The exact width for a finite subgroup is \(W_0\).

## 4. Sharp Hausdorff instability and two-circle cooperation

The intrinsic product metric on the fixed embedded compact torus \(D+A\) and the ambient distance restricted to it are comparable. Locally this follows from smooth embedded charts and equivalence of tangent norms. Away from a neighborhood of the diagonal it follows from compactness. Consequently the ambient Hausdorff distance from \(D_v\) to \(D+A\) is comparable to the covering radius \(\rho(v)\) of the circle \(C_v=\mathbb Rv/\mathbb Zv\) in \(A\).

Suppose \(a\ge2\). A circle of Euclidean length \(|v|_2\) is covered by \(O(|v|_2/\rho+1)\) radius-\(\rho\) balls with centers on it. When \(\rho=\rho(v)\), the radius-\(2\rho\) balls at those centers cover the torus. Small balls have volume \(O_a(\rho^a)\). Hence \(\rho(v)\gtrsim V_v^{-1/(a-1)}\), with a fixed adjustment for large radii.

For the matching construction take \(v_m=(1,m,\ldots,m^{a-1})\) for integers \(m\ge2\). Given a point in \(A\), start with a parameter equal to a lift of its first coordinate. At step \(j\), for \(1\le j<a\), change the parameter by at most \(1/(2m^j)\) to match the coordinate with multiplier \(m^j\) modulo \(1\). All subsequent changes perturb that coordinate by at most \(\tfrac12\sum_{h\ge1}m^{-h}=1/(2(m-1))\). The first coordinate has the same error bound. Thus \(\rho(v_m)=O_a(m^{-1})\). On negative instances every circle costs at least a fixed multiple of \(N+V_v\), while these slopes attain this cost using \(z'=e_1\). It follows that the least width among all circle targets within Hausdorff distance \(\varepsilon\) of the full enlargement is \(\asymp N+\varepsilon^{-(a-1)}\) for sufficiently small \(\varepsilon>0\). The full torus has width \(\asymp N\) since it contains the first coordinate circle. Thus on each fixed negative input the widths diverge along every sequence of single-circle targets converging to \(D+A\), whose own width is finite.

For the finite union take \(v=(m,1,0,\ldots,0)\) and \(w=(m,-1,0,\ldots,0)\), with \(m\ge2\). Traverse \(C_v\) from zero to parameter \(1/(2m)\). This reaches the point on \(C_w\) with parameter \(-1/(2m)\). Follow \(C_w\) from there back to zero. This closed path has winding \(e_1\), since its lifted displacement is \(v/(2m)+w/(2m)=(1,0,\ldots,0)\). Its length is \(\sqrt{1+m^{-2}}\). Repeating it realizes \(2e_1\) at uniformly bounded length. Choose \(y'=z'=e_1\) for the bypass and apply (6) with \(F=C_v\cup C_w\). The resulting union target has width \(\asymp N\) on every input. On negatives each separate circle costs \(\asymp N+m\). The short winding in the union belongs to neither constituent's winding lattice.

## 5. The binary-product representation

Formula (6), the lower bound in (1), and exact stabilization via (7) hold for any fixed circuit encoding the mask. The Hausdorff and two-circle conclusions also hold when the dot product is computed by its individual product wires and their sum. The chosen bypasses for these conclusions have exactly one nonzero product of value \(1\). The uniform linear upper bound of (1) for all slopes uses (2), a valid single homogeneous row with integral symmetric polarization. It is a fixed choice made when forming \(Q\).

For the conventional binary-product realization, define
\[
B(v)=\min_{\langle v,Z'\rangle=1}
\max\left\{\|v\|_\infty,\|Z'\|_\infty,\max_i|v_iZ'_i|\right\}.
\]
The least width to a terminal representative with \(d=0\) is \(\asymp N+B(v)\). Indeed \(d=0\) forces \(Y'=\pm v\), because \(Y'\in\mathbb Z v\) and \(\langle Y',Z'\rangle=1\). The gradient rows read the individual product wires, giving the lower bound. Conversely all partial sums in the dot product are bounded by \(aB(v)\), while the masked inputs vanish and the old circuit wires have fixed values. This gives the upper bound by (6). The linear-size Bézout selector implies \(B(v)=O_a(V_v^2)\).

This quadratic worst case occurs on any instance where \(F_0(de,dn,\cdot)\) has no integer zero for every nonzero \(d\in\mathbb Z\), since every successful enlargement must then use \(d=0\). One can arrange such an instance at \((0,0)\) by reserving a negative index in the universal relation. Take \(v=(F_{j+1},F_j,0,\ldots,0)\) with Fibonacci numbers \(F_j\). By Cassini's identity the first Bézout coefficient is congruent to \((-1)^jF_{j-1}\) modulo \(F_j\). Its absolute value is at least \(F_{j-2}\) for \(j\ge3\). Hence the first product wire has size \(\gtrsim V_v^2\), and \(B(v)\asymp V_v^2\) on these slopes. Thus the distinction between the two fixed realizations is essential for the joint exponent.

If the Boolean row is retained in the binary-product model, \(W_v\asymp N+\min(\mu,B(v))\) on every input. The mask-\(0\) branch has the bypass cost just proved, and the mask-\(1\) branch can be made intact by resetting the defect vectors and the dot-product wires to zero.
