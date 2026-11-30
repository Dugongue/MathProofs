# Retraction hardness for marked spheres in one closed manifold

There is a fixed closed simply connected smooth stably parallelizable eight-manifold \(M\) and a computable family of smooth embeddings \(i_n:S^2\hookrightarrow M\) with the following properties.

1. The set of \(n\) for which \(i_n\) has a continuous left inverse is computably enumerable complete. This is also the exact set of \(n\) for which \(i_n^*:H^*(M;\mathbb Z)\to H^*(S^2;\mathbb Z)\) has a unital graded ring section.
2. All the markings \(\Sigma i_n:S^3\to\Sigma M\) are equivalent as based maps under self-homotopy equivalences of the fixed space \(\Sigma M\). A single map \(\Sigma M\to S^3\) is a left inverse up to homotopy for every suspended marking. Each suspended inclusion has a strict continuous left inverse.
3. The degrees of restrictions \(f i_n\), over all continuous \(f:M\to S^2\), form \(\mathbb Z\) on retraction inputs and \(\mathbb Z\setminus\{-1,1\}\) on the other inputs. The cohomology restriction has a graded ring section over \(\mathbb Q\) and a single graded ring section over \(\widehat{\mathbb Z}=\prod_\ell\mathbb Z_\ell\). The latter induces compatible ring sections over every \(\mathbb Z/m\).

This extends the Complexity Lens suspension and retraction results to a simply connected source and target. The degree tests build on the sphere-attachment method and the use of rational denominator witnesses in the existing project. The new integral marking, all-degree construction, suspension equivalence, and closed-manifold realization are proved below. [Lens coprime-denominator construction](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/ComplexityLensSynthesis/NilmanifoldRetracts.md) · [Earlier suspension result](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/ComplexityLensCrossovers/Suspension.md) · [Lens sphere cup-square tests](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/ComplexityLensQuadraticCollapse/Topology.md) · [Earlier closed-manifold mapping-scheme realization](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/Top10CrossoverProofs/UniversalSixManifoldMappingSchemes.md)

## A fixed system with one varying linear marking

Fix a computably enumerable complete set \(K\subseteq\mathbb N\). The same DPRM input as in the earlier Lens construction gives an integer polynomial \(P(t,\mathbf y)\) with \(n\in K\) exactly when \(P(n,\mathbf y)=0\) has an integer solution. Use new scalar inputs \(x,b_1,\ldots,b_4\). Fix an integer arithmetic circuit that first forms \(z=2+b_1^2+\cdots+b_4^2\), computes \(xz-1\), and multiplies it by \(P(t,\mathbf y)\). Use \(x\) only in the product \(xz\).
Introduce a homogenizing coordinate \(a\), a coordinate for each wire, and two auxiliary coordinates \(u,w\). A constant wire \(z=c\), an addition \(z=x_1+x_2\), a multiplication \(z=x_1x_2\), and the output requirement \(h=0\) are imposed by
\[
a(z-ca)=0,\quad a(z-x_1-x_2)=0,\quad az-x_1x_2=0,\quad h^2=0,
\]
respectively. Include the two extra equations \(au=t^2\) and \(aw=u^2\). All equations are homogeneous integral quadrics; call the resulting fixed list \(Q_j=0\). Define the varying integer functional
\[
\lambda_n=(1+n^2)a-2nt+u.
\]

If the equations hold over \(\mathbb Z\) and \(\lambda_n=1\), multiplication by \(a\) and the relation \(au=t^2\) give
\[
a=a^2+(t-na)^2.
\]
Since \(a^2-a\geq 0\) at every integer \(a\), this gives \(a=0\) or \(1\), and \(t=na\). If \(a=0\), the equation \(aw=u^2\) gives \(u=0\) and then \(\lambda_n=0\). Thus \(a=1\) and \(t=n\). The gate equations now evaluate the circuit over the integers. Here \(z\geq 2\), so the factor \(xz-1\) cannot be zero at an integer \(x\). The output constraint gives an integer solution of \(P(n,\mathbf y)=0\). Conversely such a solution, together with \(a=1,x=0,b_i=0,u=n^2,w=n^4\) and the actual wire values, solves every equation and has \(\lambda_n=1\). In particular the unit degree on the single marking encodes \(n\in K\).

For every integer \(m\geq 2\), choose \(b_i\in\mathbb Z\) with \(\sum_i b_i^2=m-2\), using the four-square theorem. Take \(a=1,t=n,\mathbf y=0,x=1/m,u=n^2,w=n^4\) and evaluate the circuit. Then \(z=m\), the factor \(xz-1\) vanishes, and the only possibly nonintegral wire is \(x\) itself. All coordinates belong to \(m^{-1}\mathbb Z\). Scaling every coordinate by \(m\) preserves the homogeneous quadrics and gives an integer solution with \(\lambda_n=m\). Negation yields the solutions of degree \(-m\), and the zero vector gives degree zero. Negation also exchanges the two unit degrees. If an integer solution of degree one exists, scaling it yields every integer degree. This proves the complete integer spectrum of \(\lambda_n\) on the fixed quadrics.

## Realizing the equations by sphere maps

Let \(V\) be the wedge of one oriented \(S^2\) for each of the coordinates, and let \(\iota_i\) denote its sphere inclusions. Pick the Hopf generator \(\eta\in\pi_3(S^2)\) with Whitehead square \(2\eta\) in compatible conventions. For each quadric
\[
Q_j=\sum_i c_{ji} x_i^2+\sum_{i<k}c_{jik}x_i x_k
\]
attach one four-cell along
\[
\phi_j=\sum_i 2c_{ji}\,\iota_i\eta+\sum_{i<k}c_{jik}[\iota_i,\iota_k].
\]
This fixes a single simply connected finite CW complex \(X\). On \(V\), a based map \(f:V\to S^2\) with degrees \(\mathbf d\) exists for every integral assignment. Postcomposition with a degree \(d\) sphere map multiplies the Hopf invariant by \(d^2\), and Whitehead products are bilinear and natural. Thus \(f\phi_j=2Q_j(\mathbf d)\eta\) in \(\pi_3(S^2)=\mathbb Z\). The map on \(V\) extends across all four-cells exactly when all the quadrics hold.

The same equations describe square-zero integral classes on \(X\). Cellular cohomology identifies \(H^2(X;\mathbb Z)\) with all degree vectors, and \(H^4(X;\mathbb Z)\) has the four-cell dual basis. For the \(j\)-th cell, the map from the cone attachment of \(\phi_j\) to the cone attachment of \(f\phi_j\) is the identity on the relative top cell and is \(f\) on the wedge. The defining cup-square formula for the Hopf invariant therefore gives \(2Q_j(\mathbf d)\) as the evaluation of the square on this cell. It follows that a class in \(H^2(X;\mathbb Z)\) is the pullback of the orientation generator of \(S^2\) under some map \(X\to S^2\) exactly when its square is zero.

The suspension of each Whitehead product is zero, and the suspension of the Hopf map has order two. Every \(\Sigma\phi_j\) is therefore nullhomotopic. Suspending the attaching cofiber presentation gives a homotopy equivalence
\[
\Sigma X\simeq\bigvee_i S^3\ \vee\bigvee_j S^5
\]
whose identification on \(\Sigma V\) is the inclusion of the corresponding \(S^3\) summands, up to based homotopy. In particular there is a map \(R_X : \Sigma X\to S^3\) that has degree one on the \(u\)-sphere and degree zero on the other suspended coordinate spheres.

## One closed ambient manifold

Use an eight-dimensional handlebody \(W_2\) built as the boundary connected sum of one \(S^2\times D^6\) for each coordinate. It is simply connected, has a stable framing, and has a wedge of two-spheres as a homotopy model. Its handle decomposition uses a zero-handle and two-handles. It follows from the dual handle decomposition, with relative handles of indices six and eight, that \(\partial W_2\to W_2\) is an isomorphism on \(\pi_3\).

Represent the finitely many attaching classes \(\phi_j\) by disjoint smooth embedded \(3\)-spheres in \(\partial W_2\). Every class lifts to the boundary by the preceding connectivity statement. General position gives embeddings with disjoint images because \(3+3<7\), and the basepaths may be ignored when performing the attachments because the spaces are simply connected. Each oriented normal \(4\)-plane bundle on \(S^3\) is trivial since \(\pi_2(SO(4))=0\). Attach four-handles along these spheres. Their framings can be chosen to extend the stable framing: for any framing the obstruction on a four-handle is a class in \(\pi_3(SO)\), and changing the attachment framing changes it by the stabilization of a class in \(\pi_3(SO(4))\). This stabilization is onto by the fibration \(SO(4)\to SO(5)\to S^4\) and stabilization in ranks at least five. The resulting fixed \(W\) is stably parallelizable and homotopy equivalent to \(X\) with the coordinate sphere classes preserved.

Let \(M\) be the smooth double of \(W\), with inclusion \(k:W\to M\) of the first copy and folding map \(b:M\to W\) satisfying \(bk=1\). The boundary of \(W\) is connected because the sphere surgeries on the connected boundary of \(W_2\) have codimension four and connected complements. Van Kampen gives simple connectivity of \(M\). The rounded boundary model \(M=\partial(W\times[0,1])\) gives stable parallelizability. The handle decomposition on the double has indices among \(0,2,4,6,8\), from the first copy and the dual handles of the second. Its integral cellular homology is free, and the same even-dimensional chain description can be used with arbitrary coefficients.

For each \(n\) choose a smooth embedded sphere in the interior of \(W_2\subset W\) with homology class
\[
v_n=(1+n^2)e_a-2n e_t+e_u,
\]
where \(e_i\) denotes the coordinate homology basis. Explicit representatives use the required numbers of oriented parallel copies of the coordinate spheres in the interiors of the \(S^2\times D^6\) pieces, joined into a single sphere by tubes along disjoint arcs forming a tree. The sphere on the \(u\)-coordinate appears once and can retain a common based point away from the tubes. These representatives can be specified uniformly in \(n\) in fixed product charts. For an effective PL encoding, choose parallel copies at distinct rational points of the disk charts, join the selected copies by PL arcs in general position, and use their oriented tubes. The choices can be made by finite subdivision in the fixed charts, with disjointness following from their codimensions. Rounding the PL tubes gives the smooth representatives in the same homotopy classes. The finite handlebody and its chart data are fixed independently of \(n\). Composing with \(k\) gives the embeddings \(i_n\) in \(M\). The input can equivalently be \(n\) or the displayed homology vector with the fixed coordinates.

## Exact retractions and coefficient-ring sections

Restricting any map \(M\to S^2\) to \(W\) gives a map out of \(X\) up to homotopy. Its degree on \(i_n\) is the evaluation on \(v_n\), namely \(\lambda_n\) of its degree vector. Conversely any map out of \(X\) yields a map \(M\to S^2\) using the folding map and \(W\simeq X\), with that same degree. A map of degree one on \(i_n\) restricts to a map homotopic to the identity of \(S^2\), so the homotopy extension property for the smooth embedding makes it a strict left inverse. Thus the hard set of indices is exactly \(K\). In particular it is computably enumerable complete in the specified input encoding.

A graded ring section is the same as a square-zero class \(\alpha\in H^2(M;\mathbb Z)\) with \(\langle\alpha,i_{n*}[S^2]\rangle=1\), because \(H^*(S^2;\mathbb Z)\) is generated by one degree-two square-zero element. If such a class exists, its restriction to \(W\) has zero square and the same evaluation. The cup-square calculation on \(X\) gives the corresponding degree-one map, and hence a retraction. A retraction induces a ring section by pullback. This proves the stated exact characterization in the fixed ambient cohomology ring.

The integral degree spectrum above is also the topological spectrum, by the same map correspondence. In particular there are maps \(F_{n,q}:M\to S^2\) with restriction degree \(q\), for \(q=2,3\). Write \(\omega\) for the orientation cohomology class of the target. Over any coefficient ring in which \(q\) is a unit, \(q^{-1}F_{n,q}^*\omega\) has square zero and evaluates to one on the marking. This gives the rational section and supplies a section over every \(\mathbb Z_\ell\) by taking \(q\ne\ell\). The finite cellular complexes and the coefficient projections identify \(H^*(M;\widehat{\mathbb Z})\) with the product of the \(\mathbb Z_\ell\)-cohomology groups as rings, and similarly for the sphere. The tuple of the chosen normalized classes then gives a single profinite-coefficient ring section. Its images under reduction of coefficients give all the finite cyclic-ring sections, compatibly under divisibility. These statements use actual sphere maps before changing coefficients, so they also hold in every algebra over any of those coefficient rings.

## Equivalence of all suspended markings

Use the folding map \(b\), a chosen based homotopy equivalence \(W\to X\), and \(R_X\) to define \(R : \Sigma M\to S^3\). The degree \(u\)-coordinate of every \(v_n\) is one, so \(R\Sigma i_n\) is based homotopic to the identity of \(S^3\). This is one common homotopy left inverse. For each individual inclusion, suspension preserves its cofibration property, and the homotopy extension property yields an exact left inverse.

In fact let \(j:S^3\to\Sigma M\) be the suspension of the \(u\)-coordinate sphere in the first copy of \(W\), with the same basepoint. Let \(j_n=\Sigma i_n\). In the group of based homotopy classes of maps out of a suspension, use the pinch operation to define
\[
[F_n]=[\mathrm{id}_{\Sigma M}]+[(j_n-j)\circ R]\quad\text{in }[\Sigma M,\Sigma M]_*.
\]
Here \(j_n-j\) is first formed in \([S^3,\Sigma M]_*\). Since \(j\) is a suspension map, precomposition by \(j\) preserves the pinch operation, and \(Rj\simeq\mathrm{id}\). Thus \(F_n j\simeq j_n\). On reduced integral homology the correction term vanishes outside degree three. In degree three it is \(h\mapsto R_*(h)([j_n]-[j])\). Since \(R_*\) takes both \([j_n]\) and \([j]\) to one, this operator has square zero. Adding it to the identity is a homology automorphism. The suspension \(\Sigma M\) is simply connected, so homology Whitehead makes \(F_n\) a based homotopy equivalence. Consequently all the once-suspended marked pairs have the same homotopy type, as do their once-suspended homotopy cofibers.

The theorem and its consequences are written mathematical proofs. The construction reuses the project’s existing arithmetic and cup-product inputs. It uses no numerical experiments, solver search, or new literature comparison.
