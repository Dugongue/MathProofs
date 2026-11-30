# A decidable four-dimensional pocket of extension into the two-sphere

Let \((X,A)\) be a finite simplicial pair of dimension at most four. An input map \(f:A\to S^2\) is simplicial after compatible subdivision, with a fixed triangulated target \(S^2\). Form the rational relative cup-product map
\[
 \mu:\operatorname{Sym}^2 H^2(X,A;\mathbb Q)\longrightarrow H^4(X,A;\mathbb Q).
\]

**Theorem.** If \(\dim_{\mathbb Q}\operatorname{im}\mu\le 1\), then existence of an extension of \(f\) to \(X\) is uniformly decidable. The test recognizes the promise, permits arbitrary torsion and any boundary map, and permits arbitrary rank of \(H^4(X,A;\mathbb Q)\). It translates the set of realizable relative primary classes bijectively to a disjoint union of solution sets of single integral quadratic equations. In this statement, two extensions represent the same primary class if their maps to \(K(\mathbb Z,2)\) are homotopic relative to \(A\). The compiler also distinguishes finite from infinite numbers of primary classes and computes the exact number in the finite case. If the rational cup-product image is zero and \(H^4(X,A;\mathbb Z)\) has no torsion, the decision and primary-class count algorithms run in polynomial bit time.

This gives a genuine decision tier exclusion inside dimension four. Under the stated promise the Halting-complete tier is empty, even when the integral cup-product image is infinite. The unrestricted dimension-four problem is undecidable. [Čadek, Krčál, Matoušek, Vokřínek and Wagner](https://arxiv.org/abs/1302.2370)

## Translate the boundary value and the obstruction together

Write \(K_n=K(\mathbb Z,n)\). A simplicial model for \(P_3(S^2)\) is the strict homotopy fibre of the cup square \(K_2\to K_4\). In degree \(m\), \(K_n\) consists of the integral normalized \(n\)-cocycles on \(\Delta^m\). The cochain model of the fibre consists of pairs \((u,v)\) with \(\delta u=0\) and \(\delta v=u\smile u\), with \(v\) an integral \(3\)-cochain. Indeed coboundary from the contractible simplicial group of all \(3\)-cochains to the group of \(4\)-cocycles is a fibration, since it is surjective on every simplex. Equivalently this is the usual cocycle model of a principal Postnikov stage. The \(S^2\) Postnikov invariant is the generator \(u^2\) of \(H^4(K_2;\mathbb Z)\), as follows from the Hopf circle action on \(S^3=S(\mathbb C^2)\): its Borel sphere bundle over \(BS^1\) is \(S(L\oplus L)\), with Euler class \(c_1(L)^2\), and its total space is homotopy equivalent to \(S^2\). [Rubio–Sergeraert on the sphere Postnikov stages](https://www-fourier.ujf-grenoble.fr/~sergerar/Papers/Postnikov.pdf)

The map \(j:S^2\to P_3(S^2)\) can be modeled by a fixed orientation cocycle on the triangulated sphere and the zero \(3\)-cochain. To see it is the Postnikov map, the projection classifies the orientation class, and every lift of this primary map to the third stage is homotopic over it since \(H^3(S^2;\mathbb Z)=0\). Write the resulting boundary datum \(j f\) as \((u_A,v_A)\). We use arbitrary \(v_A\) in the calculation, even though it is zero for the fixed sphere model.

Find a \(2\)-cocycle \(u_0\) on \(X\) restricting to \(u_A\) by solving an integral linear system. Its absence means no extension. If it exists, the relative homotopy classes of primary continuations are exactly the classes of \(u_0+z\) for \([z]=a\in H^2(X,A;\mathbb Z)\). This follows from representability of relative cohomology by the cocycle model and the abelian-group structure on maps to \(K_2\), after subtracting \(u_0\). Pick any cochain \(v_0\) extending \(v_A\). Then define
\[
 o(a)
 =[(u_0+z)\smile(u_0+z)-\delta v_0]
 \ \in H^4(X,A;\mathbb Z).
\]
The cochain in brackets restricts to zero on \(A\) by the boundary equation. Its class vanishes exactly when there exists a relative \(3\)-cochain \(w\) with \(\delta w=(u_0+z)^2-\delta v_0\). In that case \(v_0+w\) is the desired secondary witness. Relative cup products and graded commutativity give the exact expansion
\[
 o(a)=o(0)+2[u_0]\smile a+a\smile a .
\]
In particular, the potentially nonzero primary class on \(A\) contributes to the linear term and does not affect the quadratic part. This formula is independent of the representative \(z\). The occurrence of \(\delta v_0\) retains the specified boundary lift rather than merely its primary class.

Every \(P_3(S^2)\)-continuation of \(jf\) lifts to a genuine continuation of \(f\) up to the fixed-boundary homotopy classes relevant here. In a fibration replacement of \(j\), the fibre is \(3\)-connected, so obstructions start in relative degree five, above the dimension at hand. The lift at \(A\) is specified by \(f\) and the constant homotopy to \(jf\). Including the sphere into that fibration replacement and then projecting back to \(S^2\) produces an actual extension restricting to \(f\). Conversely composing any sphere extension with \(j\) gives a third-stage continuation. Thus \(o(a)=0\) is necessary and sufficient for precisely that primary class to occur in a genuine sphere extension.

This is the exact transfer test on primary witnesses. Over each admissible primary class the forgetting map has a nonempty fibre. After identifying extensions with the same relative primary class, that fibre is a single witness class. The raw maps and the finer homotopy classes have more information. For a fixed third-stage map extending the boundary, relative classes of lifts *over that map* form a torsor for \(H^4(X,A;\mathbb Z/2)\), using the first nonzero fibre group \(\pi_4(S^2)=\mathbb Z/2\) and the fact that the base is simply connected. Homotopies of the third-stage map fixed on \(A\) can identify further lift classes. Consequently the sphere-to-third-stage map is onto on relative homotopy classes, with a nonempty finite fibre over each third-stage class, a quotient of the displayed torsor by the lower loop action. No equality of the full homotopy-class counts is needed for the decision theorem.

## Exact reduction to single quadratic equations

Put \(V=H^2(X,A;\mathbb Z)\) and \(W=H^4(X,A;\mathbb Z)\). Use integral Smith normal forms to compute invariant-factor presentations
\[
 V=\mathbb Z^n\oplus T_V,\qquad W=\mathbb Z^m\oplus T_W .
\]
Cocycles for generators and the simplicial cup product determine the affine-quadratic function \(o\) in these coordinates. Let \(L\subseteq\mathbb Z^m\) be the saturation of the subgroup generated by the free components of products \(a\smile b\). The rank condition is precisely \(\operatorname{rank}L\le1\). Its saturation is essential: \(\mathbb Z^m/L\) is free, so we can extend a basis of \(L\) to an integral basis of \(\mathbb Z^m\). There is no finiteness hypothesis on the full group's cup-product image.

Let \(M\) be the exponent of \(T_W\), using \(M=1\) for a trivial group. Enumerate the finitely many branches consisting of one torsion value \(t\in T_V\) and one free residue \(\rho\in(\mathbb Z/M)^n\). In each branch write \(a=(\rho+My,t)\), \(y\in\mathbb Z^n\), choosing a fixed representative of \(\rho\). The \(T_W\) component of \(o(a)\) is constant in the branch. Every difference term has a factor \(M\) by the additive linear term and bilinearity of the cup product. Discard the branch if that component is nonzero.

The component of \(o\) in the free complement of \(L\) is affine-linear, because all quadratic cup products lie in \(L\). Solve its zero equations integrally. A failed linear solve kills the branch, and a successful solve yields \(y=y_0+Bz\), where the columns of \(B\) are a lattice basis of the integer homogeneous kernel; \(z\in\mathbb Z^k\) parametrizes that lattice bijectively. Substitute this expression into the \(L\)-component. If \(L=0\) there is no residual equation. If \(L\) has rank one there remains one integral polynomial \(Q(z)\) of degree at most two. The theorem of Grunewald–Segal decides the existence of integer solutions of each \(Q\), with zero, constant, or affine-linear cases also covered directly. This gives a terminating uniform decision procedure. It also recovers an extension when desired: obtain a primary witness from a successful branch, solve the integral cochain equation for its secondary witness, and either construct a lift by cellular obstruction theory or enumerate simplicial extensions up to the prescribed boundary homotopy and use the homotopy extension property. [Grunewald–Segal, quadratic integral solvability](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/how-to-solve-a-quadratic-equation-in-integers/8A32C96D9C99FD9389B240556129893C)

The branch parametrizations are injective and their images are disjoint: each \(a\) uniquely determines \(t\) and \(\rho\), and within a branch the kernel basis determines \(z\) uniquely. The arithmetic translation therefore gives an exact bijection on the primary witness classes, preserving their count including the countably infinite case. The strengthened integral quadratic algorithm determines whether a single \(Q(z)=0\) has finitely many integer solutions and lists them if finite. This proves the count claim. In the torsion-free \(W\), rank-zero case, all equations on the free part of \(V\) are affine-linear and the torsion subgroup \(T_V\) maps trivially to \(W\). Smith normal form then counts the primary classes as zero, countably infinite, or \(|T_V|\), according to whether the linear system is inconsistent, consistent with nonzero kernel, or has a unique free solution. The cochain matrices and evaluated cup products have polynomial bit size, as do the Smith transformations and their outputs. [Grunewald–Segal, finite versus infinite solution sets](https://doi.org/10.1515/crll.2004.023) · [Kannan–Bachem on polynomial Smith normal form](https://doi.org/10.1137/0208040)

## A rank-one four-dimensional example with an infinite cup-product image

Take \(A=S^3\) and attach one \(4\)-cell to \(S^2\vee A\) by \(\eta-\iota_A\), where \(\eta:S^3\to S^2\) is the Hopf generator and \(\iota_A\) is the inclusion of \(A\). The quotient \(X/A\) is homotopy equivalent to \(\mathbb{CP}^2\), so its relative cup-product image is infinite and has rational rank one. A boundary map representing \(N\eta\) extends iff \(d^2=N\) for some integer \(d\). Indeed any extension on \(S^2\vee A\) has a degree \(d\) on the sphere summand, and a degree-\(d\) self-map of \(S^2\) induces multiplication by \(d^2\) on \(\pi_3(S^2)\), by the Hopf invariant. The attaching map must go to zero, exactly the displayed equation. Maps with distinct \(d\) give distinct primary classes. The CW pair can be represented by a finite four-dimensional simplicial pair using a simplicial representative of the attaching map and its mapping cylinder, keeping \(A\) a subcomplex. The promise is sensitive to the span of the quadratic cup-product outputs rather than just to the dimension or the finiteness of those outputs.

## The number-of-equations boundary

The translation gives a uniform correspondence for every integer \(r\ge0\). Allow the rank of the rational relative cup-product image to be at most \(r\). After separating the finitely many torsion residue branches and imposing the affine-linear equations, at most \(r\) integral quadratic equations remain in each branch, one per basis vector of \(L\). Conversely, every system of at most \(r\) integral quadratic equations is represented by a four-dimensional relative sphere-extension problem meeting that rank promise, with an exact bijection on primary classes.

For the converse write the equations as
\[
 Q_j(x)=\sum_i a_{j,i}x_i^2+\sum_{i<\ell} a_{j,i\ell}x_i x_\ell
   +\sum_i b_{j,i}x_i+c_j=0 .
\]
Start with a wedge of the pin \(A=S^2_0\) and one \(2\)-sphere \(S^2_i\) for each variable. Use the identity as the boundary map. Let \(\iota_i\) be the sphere inclusions, \(\eta_i=\iota_i\eta\), and choose compatible signs so that the Whitehead square \([\iota,\iota]\) in the target is \(2\eta\). Attach the \(j\)-th \(4\)-cell by the class
\[
 2\sum_i a_{j,i}\eta_i+\sum_{i<\ell} a_{j,i\ell}[\iota_i,\iota_\ell]
    +\sum_i b_{j,i}[\iota_i,\iota_0]+2c_j\eta_0 .
\]
A based map of the wedge with degrees \(x_i\) on the variable spheres sends this attaching map to \(2Q_j(x)\eta\), by the Hopf invariant, bilinearity and naturality of the Whitehead product, and the fact that the pinned degree is \(1\). It extends over all the \(4\)-cells precisely when all equations hold. Because no \(3\)-cells were added, the degrees \(x_i\) classify all relative primary classes: values on the variable spheres are arbitrary, and a primary continuation into \(K(\mathbb Z,2)\) extends uniquely up to relative homotopy over each \(4\)-cell. The number of \(4\)-cells bounds \(\dim H^4(X,A;\mathbb Q)\), so it bounds the cup-image rank. The attaching maps can be constructed effectively by sums and Whitehead products of the fixed basic maps, and then replaced by simplicial representatives with finite mapping cylinders. This establishes the correspondence without an efficiency assertion on this reverse compiler. The Whitehead construction is the classical mechanism behind the dimension-four hardness theorem. [Čadek, Krčál, Matoušek, Vokřínek and Wagner, §§4.2 and 5.1](https://arxiv.org/abs/1302.2370)

Consequently, for each \(r\), decidability at cup-image rank at most \(r\) is equivalent to decidability of systems of at most \(r\) integral quadratic equations. The topological-to-arithmetic direction uses finitely many parallel instances of the arithmetic solver. The converse uses one finite pair and its pinned map per arithmetic input. In particular, a Halting-hard family inside a fixed rank bound would give an equally hard arithmetic problem under a computable finite disjunction of at most \(r\)-equation tests.

## Recovering the third-stage class count

A refinement recovers exactly the number of relative homotopy classes of \(P_3(S^2)\)-continuations, rather than just primary classes. Fix a realizable primary \(a\) and write \(\alpha=[u_0]+\operatorname{im}(a)\in H^2(X;\mathbb Z)\). Its secondary classes over a fixed representative of the primary map form a torsor for \(H^3(X,A;\mathbb Z)\), by the principal \(K(\mathbb Z,3)\) fibre. Relative loops of the primary map form \(H^1(X,A;\mathbb Z)\). Their action on this torsor is translation by \(2\alpha\smile H^1(X,A;\mathbb Z)\). Indeed a loop is represented over \(X\times S^1\) by a cohomology change \(y\times [S^1]\) vanishing on \(A\times S^1\) and \(X\times\{*\}\). Under the cup-square map, subtracting the constant-loop value gives \(2(\alpha\smile y)\times[S^1]\). The square of the change vanishes because \([S^1]^2=0\). Identifying the integer cohomology of the circle with its degree-one generator computes the monodromy as claimed. Equivalently this is the \(\pi_1\) action in the homotopy-fibre sequence of the fixed-boundary mapping spaces.

The third-stage classes above \(a\) therefore form a torsor for
\[
 H^3(X,A;\mathbb Z)\big/\big(2\alpha\smile H^1(X,A;\mathbb Z)\big).
\]
The quotient is given by integer matrices, so its cardinality is computable. If the primary count is infinite then the third-stage class count is infinite. Otherwise enumerate all primary classes by the quadratic algorithm and add these quotient cardinalities. The sphere class count is finite exactly when this third-stage class count is finite, since each third-stage class has a finite, nonempty fibre of sphere classes as proved above.

These are written proofs. The claim uses the classical Postnikov model and the integral quadratic decision algorithms cited above.
