# Logarithmic-degree stable-map fibres for every multiplication cover of a fixed elliptic curve

Set \(E/\mathbb Q\) to be \(y^2+y=x^3-x\), write \(O\) for its origin, and put \(P=(0,0)\). For \(m\ge2\) let \(k=\lfloor\log_2 m\rfloor+1\) and \(d_m=k+2\). Degree below means degree for a single very ample polarization. All stable-map spaces below are coarse spaces with two ordered markings, and include every curve class of the given degree.

**Theorem.** There exists one smooth, projective, geometrically integral, canonically polarized variety \(Y/\mathbb Q\) with a very ample line bundle, and for each \(m\) two computable morphisms \(S_m,T_m:E\to Y\) with disjoint images, with the following properties. Let \(M_{m,d}(Q)\) be the fibre of evaluation over \((S_m(Q),T_m(Q))\).

1. Over every characteristic-zero extension \(K/\mathbb Q\) and for every \(Q\in E(K)\),
   \[
   M_{m,d}(Q)(K)\ne\varnothing
   \quad\Longleftrightarrow\quad d\ge d_m\ \text{and}\ Q\in[m]E(K).
   \]
2. In degree \(d_m\), pull the evaluation space back to \(E\) along \((S_m,T_m)\) and take its reduction. As an \(E\)-scheme this is **the multiplication cover \([m]:E\to E\)**. At each \(Q\), the reduction of the original individual fibre is \([m]^{-1}(Q)\) over its ground field.
3. At \(Q=P\) the minimum-degree reduced fibre consists of one closed point of degree \(m^2\). For every \(d\ge d_m\), the least closed-point degree and the index of \(M_{m,d}(P)\) both equal \(m^2\). This holds for **every** \(m\ge2\), with no primes excluded.
4. The order of growth in \(m\) is optimal among all fixed projective targets with very ample degree polarization and finite minimum-degree fibre, by the exponential upper bound in Section 7.

For example \(m=6\) gives geometric degree 5 and least residue degree 36. The control marks in this example are \([3]P=(-1,-1)\) and \([6]P=(6,14)\) on the displayed Weierstrass model. For \(m=15\) the numbers are 6 and 225. The construction uses ordinary binary input; the assertion of effectivity on rational marks concerns computability. It makes no polynomial-bit claim for the coordinates of \([m]P\).

## 1. A fixed algebraic graph with six transitions

Every coordinate in the following description is on \(E\), except for the indicated two-element flags. All products, disjoint copies, endpoint maps and digit choices are fixed over \(\mathbb Q\). Put \(A=\{0,1\}\times E^3\). A parameter \(\alpha=(\eta,L,H,Q)\in A\) is carried unchanged by every edge. There are two endpoint types \(S(\alpha),T(\alpha)\). A configuration has a flag \(i\in\{0,1\}\) and coordinates
\[
 (\alpha,z,c,u_2,v_2,u_3,v_3).
\]
The flag \(i\) is its colour in a bipartite graph. The start endpoint has colour 1 and the terminal endpoint has colour \(1-\eta\). Vertex types are disjoint.

* **Enter.** For every \(z\), join \(S(\alpha)\) to the colour-0 configuration with this \(z\) and all five clock and arithmetic coordinates zero.
* **Advance.** Choose \(b_2\in\{0,1\}\), \(b_3\in\{0,1,2\}\). From a configuration of either colour pass to the opposite colour, preserving \((\alpha,z)\), replacing \(c\) by \(c+P\), and simultaneously making the updates
  \[
    (u_r,v_r)\longmapsto [r](u_r,v_r)+[b_r](P,z),\qquad r=2,3.
  \]
* **Exit.** Join a colour-\(\eta\) configuration to \(T(\alpha)\) precisely when \(c=L,\ u_2=u_3=H,\ v_2=v_3=Q\).

Edges may be traversed in either direction. Each family of edges is the image of a projective parameter space in the product of the two colour classes. For an advance its old configuration determines the new one; its parameter space is a product of elliptic curves on each flag component. For an exit the free variables are \(\alpha,z\). An entry is also parameterized by \(\alpha,z\). Thus the union of pairs of endpoints is closed. Use its reduced structure. A forward pair determines its digit in each radix, since distinct digits add distinct multiples of the nontorsion point \(P\) to \(u_r\). The clock distinguishes a forward from a reverse description, since \(2P\ne O\).

For input \(m,Q\) take \(\alpha=(k\bmod2,[k]P,[m]P,Q)\). Varying \(Q\) gives the two morphisms of the theorem. Over any extension the clock of a walk starting in the entry configuration is an integral multiple of \(P\). A walk connecting the marked endpoints can be trimmed to the part from its last departure from \(S\) before the first arrival at \(T\). Immutability ensures these are the only endpoint vertices with this parameter. The intervening steps are advances or their reverses, all with the same \(z\). Their signed count is exactly \(k\) since \(P\) has infinite order. Consequently the length is at least \(k+2\), and equality permits exactly \(k\) forward advances. At equality the binary and ternary strings are forced: starting at zero, their Horner evaluations give \(m\), and a length-\(k\) expansion in either radix is unique, including leading zeros. Both exist since \(m<2^k\le3^k\). For \(m=6\), the simultaneous strings are binary 110 and ternary 020. The three prefix values are \(1,3,6\) and \(0,2,6\), respectively. The \(v_r\) tracks then end at \([m]z\). Conversely each \(z\) with \([m]z=Q\) produces exactly one shortest walk. All statements are invariant under base-field automorphisms.

## 2. Why arbitrary detours still require genuine division

For a single radix \(r\), after \(B\) reverse advances there is an integer \(a\) for which
\[
 [r^B](u_r,v_r)=[a](P,z).
\]
Initially \(a=0\). A forward step with digit \(b\) replaces \(a\) by \(ra+br^B\). A reverse step replaces \(a\) by \(a-br^B\) and \(B\) by \(B+1\), whatever preimage was chosen. Thus the assertion holds even on torsion. At the exit \(u_r=[m]P\), so the first coordinate and nontorsion of \(P\) give \(a=mr^B\). The second gives
\[
 [r^B](Q-[m]z)=O.
\]
This holds for both \(r=2\) and \(r=3\). Bézout's identity gives \(Q=[m]z\). The argument applies to an arbitrary field-valued walk. In particular, allowing a longer walk never allows an additional residue field. A single binary counter would only force the displayed power-of-two annihilation. For an explicit failure in an abelian group, take \(G=\mathbb Z\oplus\mathbb Z/2\), control \(P=(1,0)\), candidate \(z=(1,0)\), and desired output \(Q=(6,1)\). After the forward binary word for 6, take an extra forward zero and then traverse a zero backwards. The last preimage may change the data value from \((6,0)\) to \((6,1)\) while fixing the control value. Yet \(Q\notin[6]G\). The ternary counter excludes this walk.

## 3. Realizing each graph edge by a degree-one curve

Let \(V_0,V_1\) be the projective disjoint unions of vertex varieties of each colour, and \(R\subset V_0\times V_1\) the closed relation just constructed. Embed \(V_i\subset\mathbb P(U_i)\) by fixed very ample bundles. Place them in complementary subspaces of \(\mathbb P(U_0\oplus U_1)\). For each \((v_0,v_1)\in R\) take the line \(\langle v_0,v_1\rangle\). Their union \(Z\), with reduced structure, is closed: it is the image of the projective bundle of lines in the sum of the two pulled-back tautological line bundles on \(R\). Every vertex used as a mark is on one of the lines.

For an interior point of a line, projection to each summand gives its two endpoints uniquely. Two distinct such lines can meet only at a common endpoint. The intersection of \(Z\) with either coordinate subspace consists of vertices. Over an algebraically closed extension consider a morphism from \(\mathbb P^1\) to \(Z\). If its image stays in a coordinate subspace it is constant, because the vertex varieties are products of elliptic curves or points. Otherwise both projections are defined on a dense open and extend to morphisms from \(\mathbb P^1\) by properness. They are constant for the same reason. Hence every nonconstant rational curve has one of the joining lines as its reduced image. This complementary-subspace construction uses one line per original edge.

We include the smooth-envelope construction to specify where low-degree maps can go. Write the ambient space of \(Z\) as \(\mathbb P^M\). Choose finitely many degree-\(a\) forms generating its ideal sheaf, for \(a>M+1\); twisting sufficiently high and taking all degree-\(a\) multiples of homogeneous ideal generators suffices. Write \(s\) for their number. Take an elliptic curve \(C/\mathbb Q\), \(N>s+M\), and \(X=\mathbb P^M\times C^N\), with slice \(F=\mathbb P^M\times\{0\}\). Lift the forms to \(s\) sections of the same very ample line bundle \(\mathcal O(a)\boxtimes H^b\) for a sufficiently high power of a very ample \(H\) on \(C^N\), using a trivialization at 0. Their common zero scheme \(Y\) intersects \(F\) in \(Z\) scheme-theoretically.

Here are details that ensure a smooth choice over \(\mathbb Q\). At points of \(Z\), variations with zero prescribed restriction give arbitrary first derivatives in the \(N\) normal directions, because base sections separate first jets at 0 and spatial degree-\(a\) forms generate their fibres. The bad \(s\)-by-\(N\) derivative matrices have codimension \(N-s+1>\dim Z\). Outside \(F\), variations vanishing to second order along \(F\) separate first jets: use the square of a base section vanishing at 0 and nonzero at the point, times a jet-separating remaining power and the spatial forms. Requiring all values to vanish and the derivative to have rank less than \(s\) then has codimension \(\dim X+1\) for each point. Both incidence counts exclude the bad choices on a nonempty open of the parameter affine space. Rational tuples are dense there. The smooth intersection has codimension \(s\) wherever nonempty, and contains the marked locus. It is geometrically connected: in the Koszul resolution, the negative powers of the ample cutting bundle have cohomology zero in degrees less than \(\dim X\) by Serre duality and Kodaira vanishing, and \(s<\dim X\). Thus \(H^0(\mathcal O_{Y_{\overline{\mathbb Q}}})=\overline{\mathbb Q}\). Smoothness gives geometric integrality. Adjunction gives ample canonical bundle since \(as>M+1\) and the canonical bundle of \(C^N\) is trivial. Use the restriction of \(\mathcal O(1)\boxtimes H'\) for a very ample \(H'\) as the degree polarization. Each joining line has degree one. All fixed choices can be made effectively by projective elimination, enumeration of rational sections and the smoothness test; it also suffices to fix any one such rational choice before varying \(m\).

A connected geometric genus-zero stable map with one marking in \(F\) is entirely in \(F\). Its projection to \(C^N\) is constant on every irreducible component, with the constants equal across nodes. Its image in \(Y\) thus lies in \(Z\).

## 4. All coarse points and the minimum fibre

Over an algebraic closure, take the ordered path in the source dual tree connecting the components carrying the two ordered marks. A nonconstant component on this path maps onto a joining line and has positive integral degree. Constant components contribute equality of the adjacent evaluations. An image line containing an endpoint mark has that vertex as an endpoint. Consecutive distinct lines in the path meet at a common vertex. Compress runs of identical lines and omit steps whose two boundary vertices coincide. The resulting graph walk has length at most the number of nonconstant path components, which is at most the degree.

This argument also extracts a walk over \(K\) from a **coarse** \(K\)-point. Its geometric isomorphism class is invariant under the absolute Galois group. Any isomorphism preserving the ordered marks preserves every position on their dual-tree path, so the reduced image line at each nonconstant position is Galois invariant. Its two endpoints are uniquely recovered by intersection with the two fixed complementary subspaces, hence both are \(K\)-points. All recovered configurations and \(z\) are defined over \(K\). Characteristic zero ensures the separable closure suffices. This avoids any need to descend an unmarked side branch or a choice of parametrization.

Conversely a \(K\)-division point gives the canonical graph path and its chain of \(k+2\) lines over \(K\). Glue copies of those lines at successive vertices and mark the two outer endpoints. To achieve any \(d>k+2\), replace one component map by a degree-\(d-(k+2)+1\) self-cover of its line fixing the two distinguished rational endpoints, using a power map in a coordinate with those points at 0 and infinity. This proves assertion 1.

At degree \(k+2\) all inequalities are equalities. Every nonconstant component is on the marked path, maps with degree one and advances one edge. A contracted subtree away from the path would have an unmarked unstable leaf. A contracted path component would thus have at most two special points, including the end case of one marking and one node. The two marks cannot lie on the same constant component because their evaluations differ. Hence there are no contracted components. Each degree-one parametrization is unique up to the marked isomorphism, and each successive node maps to the unique intersection of its lines. The entire set of geometric points is therefore canonically identified with \([m]^{-1}(Q)\). The identification is Galois equivariant. The proper finite-type coarse fibre with this finite set of geometric points has finite reduction, which in characteristic zero is étale. This proves the individual reduced-fibre assertion over \(K\).

## 5. The relative cover

For fixed \(m\) let \(B\) be the reduction of the pullback of two-point evaluation in degree \(d_m\) along \(Q\mapsto(S_m(Q),T_m(Q))\). Then \(B\to E_Q\) is finite by properness and quasi-finiteness; here \(E_Q\) denotes the parameter copy of \(E\). We construct a morphism from another copy \(E_z\) to \(B\) over \(Q=[m]z\). The shortest digit strings are fixed. At every step the two endpoints of a line are morphisms in \(z\), given by group operations, in complementary projective subspaces. Their two tautological line bundles give a family of projective lines with two disjoint endpoint sections. Glue successive bundles along the matching sections and mark the two outer sections. Locally this gluing gives ordinary nodes over the base and a flat family of chains; all components map isomorphically to their lines. The family gives the asserted morphism to the coarse pullback, factoring through its reduction since \(E_z\) is reduced.

The morphism is bijective on geometric points by Section 4, so \(B\) is irreducible, reduced and dominates \(E_Q\). A finite dominant map of integral curves to the smooth curve \(E_Q\) is flat, by torsion-freeness over the local discrete valuation rings. Its generic rank is \(m^2\): its generic algebra is reduced and separable in characteristic zero and its geometric generic fibre has \(m^2\) points. Every geometric fibre has this same number of points, hence flatness and the rank imply that each has length one at each point. Thus \(B\to E_Q\) is finite étale. The map from \([m]:E_z\to E_Q\) to this cover is a morphism of finite étale covers bijective on every geometric fibre. It is an isomorphism. This proves assertion 2 and leaves open the nilpotent structure before reduction.

## 6. The closed-point degree for composite multipliers

Jones and Rouse's Example 5.4 treats exactly \(y^2+y=x^3-x\) and \(P=(0,0)\). It records that \(P\) generates \(E(\mathbb Q)\) and verifies surjectivity of the affine arboreal representation for **each** prime \(\ell\), including 2. In particular all geometric points of \([\ell^e]^{-1}(P)\) form one orbit of size \(\ell^{2e}\). [Jones and Rouse, Example 5.4 and Corollary 5.3](https://arxiv.org/pdf/0706.2384)

Let \(z\) be any geometric \(m\)-division point of \(P\). For each \(\ell^e\Vert m\), the point \([m/\ell^e]z\) is an \(\ell^e\)-division point defined over \(\mathbb Q(z)\). The field tower implies \(\ell^{2e}\mid[\mathbb Q(z):\mathbb Q]\). These divisors are pairwise coprime, so their product \(m^2\) divides the field degree. The orbit of \(z\) is contained in an \(m^2\)-element set, giving the reverse inequality. Thus every orbit has size \(m^2\), and there is exactly one. This argument requires no independence of the prime-power splitting fields.

In any higher degree, apply assertion 1 over the residue field of any closed point. That field contains an \(m\)-division point and its degree is divisible by \(m^2\). The padding construction produces a point over the field of such a division point, itself of degree \(m^2\). Its image is closed with residue degree dividing \(m^2\), hence of degree exactly \(m^2\). This proves assertion 3. In particular, increasing geometric degree never supplies a rational witness over \(\mathbb Q\) when \(m\ge2\).


## 7. A logarithmic lower bound on every fixed projective target

The degree order above is optimal even if the target construction can be changed. Embed any fixed projective variety \(X\subset\mathbb P^M\) by the very ample bundle defining degree, and let \(D\ge2\) bound the degrees of a fixed finite list of homogeneous equations cutting it out. Over an algebraically closed field of characteristic zero, fix two distinct points. Suppose their minimum two-point genus-zero stable-map degree is \(d\) and the corresponding fibre has finitely many geometric points. Their number is at most
\[
 2^{d-1}D^{2(M+1)d}.
\]

Indeed, consider the ordered path between the marks in the dual tree. Erase any off-path branches, contract the resulting unstable constant components and keep the two endpoint evaluations. Equivalently, take the nonconstant components of the path and glue them in order at their original boundary evaluations, retaining the distinguished preimages of the entry and exit points on each component. These special points are distinct on each retained source component. Distinct endpoint evaluations guarantee that at least one component remains. An off-path positive degree would now give a smaller degree for the same marks. An all-contracted off-path subtree has an unstable unmarked leaf. Thus minimality implies that the original source is a chain of nonconstant components. A retained contracted component on the chain would itself be unstable.

For an ordered composition \(d=d_1+\cdots+d_t\) of positive degrees, put the two distinguished points of each component at \(0,\infty\). Describe its map by \(M+1\) homogeneous binary forms of degree \(d_i\) with no common zero. Take their coefficients as affine variables, leaving harmless parametrization and scalar redundancies. There are \((M+1)(d+t)\le2(M+1)d\) variables. For each defining polynomial \(F\) of \(X\), substitute the tuple of forms and set each coefficient equal to zero. These equations have degree \(\deg F\) in the unknown coefficients, independently of \(d_i\). Matching the evaluations at successive nodes uses the two-by-two minors of endpoint vectors, of degree two. Prescribed outer endpoints give linear equations. Base-point freeness is an open condition. On that open, the maps from the fixed marked chain give an algebraic family, hence a morphism to the coarse evaluation fibre. Every geometric point with this ordered composition occurs.

In \(n\) affine variables a zero set cut out by any finite number of polynomials of degree at most \(D\) has at most \(D^n\) irreducible components. For a proof, give each irreducible component \(V\) the weight \(\deg(V)D^{\dim V}\), using its projective closure to define degree. Intersect with the equations successively. A contained component keeps its weight. A proper hypersurface intersection drops dimension by one, and the sum of the degrees of its components is at most \(D\deg V\) by projective Bézout. Discarding redundant components can only lower the sum. The initial weight is \(D^n\). Passing to an open subset cannot increase the number of components. Each irreducible component of the open parameter space maps to a single point of the finite geometric fibre. There are \(2^{d-1}\) ordered compositions. Summing the bound proves the assertion.

Consequently, realizing the reduced \(m\)-division fibre, which has \(m^2\) geometric points, forces
\[
 d\ \ge\ \frac{2\log m}{\log 2+2(M+1)\log D}.
\]
The constant depends only on the fixed embedded target. This proves optimal logarithmic growth, without asserting an optimal leading constant or an optimal ambient dimension.
