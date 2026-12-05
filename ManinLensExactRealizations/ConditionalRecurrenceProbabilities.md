# Conditional recurrence probability and category

Let \(X=2^{\mathbb N}\). Equip a second copy of Cantor space with fair-coin measure \(\mu\). There are one smooth volume-preserving cube diffeomorphism \(F\), equal to the identity near the boundary, and one rational open slab \(O\) with the following property. Marked starts \(m_e(x,z)\) have separate literal Cantor coordinates \(x,z\), one rational coordinate coding the program \(e\), and all other coordinates fixed. Define
\[
 R_e(x)=\{z:F^n(m_e(x,z))\in O\text{ for infinitely many }n\},\qquad
 p_e(x)=\mu(R_e(x)).
\]
The functions \(p_e\) are exactly the functions \(f:X\to[0,1]\) with uniformly effective \(G_\delta\) weak upper cuts \(\{f\ge a\}\) for rational \(a\). Equivalently they are the decreasing pointwise limits of uniformly effectively lower semicontinuous functions \(f_j:X\to[0,1]\). Each can be realized with the precise compact fiber
\[
 R_e(x)=\{z:B(z)\le f(x)\},\qquad B(z)=\sum_{i\ge0}z(i)2^{-i-1}.
\]
For effective \(\Sigma^0_3\) sets \(P\) and effective \(\Pi^0_2\) sets \(Q\), one program gives \(\{p_e>0\}=P\) and \(\{p_e=1\}=Q\) exactly when \(Q\subseteq P\).

The same system classifies probability and category jointly. Given such a function \(f\), an effective \(\Sigma^0_3\) set \(N\), and an effective \(\Pi^0_2\) set \(C\), one program realizes \(p_e=f\) and has \(N\) as the nonmeager-fiber locus and \(C\) as the comeager-fiber locus exactly when
\[
 \{f=1\}\subseteq C\subseteq N.
\]
This joint realization may use noncompact fibers. One fixed rational piecewise-affine bi-Lipschitz cube homeomorphism also satisfies these theorems.

## Universal binary verifier

Use the reversible prefix-table construction for the preceding cube result, replacing its closed-relation interpreter with a verifier of a sequence of open tests on two binary input tapes. Its index \(e\) enumerates the cylinders of effective opens \(U_j\) uniformly in \(j\). At stage \(j\), dovetail enumeration of cylinders in \(U_j\) with comparisons of their finite prefixes to the inputs. When a match is verified, signal one checkpoint and advance to \(j+1\). Each comparison uses finitely many input bits. The machine remains at any failed stage without signalling. Thus it signals infinitely often exactly when \((x,z)\in\bigcap_j U_j\).

Each tape is split into two stacks. A microstep acts by finite product-prefix changes, and pushes its branch identifier onto an extra history stack, giving disjoint target rectangles. Deterministic control gives disjoint source rectangles. Reserve a spare control cylinder and pair the complementary rectangles after subdivision. The resulting fixed finite prefix table is a Cantor-product homeomorphism. Its designated starts follow only the prescribed interpreter branches, and an open slab isolates the checkpoint control cylinder.

Each prefix substitution is positive diagonal affine on its rational rectangle. The following extensions implement the prescribed affine box maps.

To realize finitely many such affine box maps at once, first consider one axis. An increasing rational piecewise-affine homeomorphism \(g\) of the line can send a chosen interval \(I\) affinely onto \(I'\) while being the identity outside a larger interval \(I_0\). In the remaining coordinates choose a nonnegative rational piecewise-affine function \(\rho\), supported in a slightly larger box than the projections to be moved, with value at least \(\sup|g-\mathrm{id}|\) on those projections. The map in the changing coordinate can be written
\[
s\longmapsto \operatorname{median}\bigl(s-\rho(z),\,g(s),\,s+\rho(z)\bigr),
\]
where \(z\) denotes the remaining coordinates, left fixed. This agrees with \(g\) on the box and is the identity outside the prescribed support. For fixed \(z\) it is strictly increasing and onto: each of the three functions is strictly increasing and equal to a bounded perturbation of \(s\), and the median is monotone in each argument. It is a rational piecewise-affine homeomorphism, with a finite rational affine inverse obtained on its pieces.

Shrink the source boxes about their centers to a common small cube, move them one at a time along rational axis-parallel polygonal paths to distinct parking centers, then move them to the target centers and expand them. The finite center paths can be chosen to avoid the other stationary centers in dimension at least two. Plan all paths before choosing the common small side length; positive clearance along these finitely many compact paths ensures that the motion supports miss every box then stationary. Shrinking and expansion use supports near the disjoint source and target boxes respectively. Each step uses the preceding coordinate construction, and its restriction on the moving box is affine with positive diagonal part. This gives the specified affine map on every original box. Everything is the identity near the boundary. A finite piecewise-affine homeomorphism of the cube with affine inverse pieces is bi-Lipschitz.

## A smooth conservative version

Enlarge the dimension by one and put the Cantor carrier in the hyperplane with new coordinate \(1/2\). On each source box of the prefix table, prescribe additionally the affine map in the new coordinate that fixes \(1/2\) and scales by the reciprocal of the positive determinant of that branch. Then the affine map on the enlarged box has determinant one. Choose each auxiliary source interval short enough that its corresponding target interval remains inside the cube. The source and target boxes are separately disjoint, since disjointness already holds in the symbolic coordinates.

The same finite shrink, move and expand operation has a smooth version which is affine on neighborhoods of these boxes. For a one-coordinate change, interpolate the interval endpoints linearly between source and target. The unique affine scalar velocity of those moving endpoints gives a time-dependent affine vector field in that coordinate. Multiply it by a smooth bump which is one on the full swept box in space-time and vanishes outside its allowed support. For every initial point of the moving box the prescribed affine motion solves this ODE, hence equals the supported flow by uniqueness. The supports again avoid all stationary boxes. Composing these diffeomorphisms gives a smooth \(F_0\) equal to the specified determinant-one affine map on a neighborhood of each original source box, and identity near the cube boundary.

Let \(\Omega\) be the cube interior with the disjoint closed source boxes removed. It is bounded, open and connected. Let \(f=\det DF_0\). The function is smooth and strictly positive, equal to one on a neighborhood of the source boxes and outside a compact subset of the cube interior. Since \(F_0\) maps the cube onto itself, total volume is preserved in the integral, and subtracting the source boxes where \(f=1\) gives \(\int_\Omega f=\operatorname{vol}(\Omega)\). PaperLib's \(\texttt{exists\_diffeomorph\_det\_fderiv\_eq}\) provides exactly a smooth diffeomorphism \(\Psi\) with determinant \(f\) in \(\Omega\) and support in a compact subset of \(\Omega\); the statement needs no regularity of the boundary of \(\Omega\). Then \(F_0\circ\Psi^{-1}\) is volume-preserving by the chain rule and leaves the constructed affine restrictions unchanged. The extra coordinate remains fixed on the invariant Cantor carrier. [PaperLib Dacorogna–Moser](https://github.com/google-deepmind/formal-papers/blob/642cfe616ff9cac7357068d0bb3f4043ef4a7be6/PaperLib/Analysis/Calculus/DacorognaMoser.lean) · [Teixeira, compact support for Dacorogna–Moser](https://arxiv.org/abs/1608.06213)

## Exact probability functions and compact fibers

For each index \(e\), the preimage of the checkpoint at time \(n\) on the marked carrier is effectively clopen, computed by composing the finite prefix table. Let \(W_j\) be the union of these preimages over \(n\ge j\). For an effective open \(W\) in the product, \(x\mapsto\mu(W_x)\) is effectively lower semicontinuous. The finite cylinder approximants to \(W\) give computable locally constant dyadic section measures increasing to it. Continuity of finite measure from above now gives \(p_e(x)=\inf_j\mu((W_j)_x)\).

If \(f=\inf_j f_j\) for a sequence as in the theorem, then \(\{f\ge a\}=\bigcap_{j,k}\{f_j>a-2^{-k-1}\}\). Conversely let \(\{f\ge a\}=\bigcap_j U_{a,j}\) for rationals \(a\in[0,1]\). The function equal to \(1\) on \(U_{a,j}\) and \(a\) elsewhere is effectively lower semicontinuous and lies above \(f\). Whenever \(f(x)<a\), one such function takes value \(a\) at \(x\). Taking finite minima over these functions gives a decreasing sequence converging to \(f\).

Program the verifier with
\[
 U_j=\{(x,z):B(z)<f_j(x)+2^{-j-1}\}.
\]
These are uniformly effective open sets. A valid strict test is witnessed by a rational \(q\) with \(B(z)<q+2^{-j-1}\) and \(q<f_j(x)\). If \(B(z)\le f(x)\), every test holds with strict slack. If \(B(z)>f(x)\), eventually \(f_j(x)+2^{-j-1}<B(z)\). The intersection is exactly the claimed closed sublevel on every witness tape. The pushforward of \(\mu\) by \(B\) is uniform measure on \([0,1]\), by checking dyadic intervals. The countably many double binary representations have measure zero and are included according to their value. Thus the fiber mass is exactly \(f(x)\), including at \(0,1\).

The bounds for \(\{f>0\}\) and \(\{f=1\}\) follow by weak rational cuts. Conversely, write \(P=\bigcup_{k\ge0}P_k\) with uniformly effective \(G_\delta\) sets \(P_k\), and take
\[
 f=\tfrac12\,1_Q+\sum_{k\ge0} 2^{-k-2} 1_{Q\cup P_k}.
\]
Each indicator has a decreasing approximation by indicators of effective open sets. Using their \(j\)-th approximants gives a decreasing sequence of effectively lower semicontinuous weighted sums. Increasing finite partial sums verify effective lower semicontinuity, and the geometric tails justify convergence. This \(f\) has \(P,Q\) as its positive and full sets.

## Joint probability and category

For any effective \(G_\delta\) relation \(R=\bigcap_j W_j\), its section \(R_x\) is comeager exactly when each \((W_j)_x\) is dense. A section is nonmeager exactly when it is comeager in some basic clopen cylinder, by the Baire property. Relative density in a fixed cylinder asks that every basic subcylinder intersect the open section, a countable intersection of effective open tests on \(x\). Thus the comeager and nonmeager loci have the asserted levels. A full-probability section meets every basic cylinder and is consequently a dense \(G_\delta\), hence comeager. These give the displayed compatibility condition.

For sufficiency, construct an effectively lower semicontinuous function \(h\) on the witness space with uniform distribution and closed nowhere dense sublevels at every \(t<1\). Partition witness positions into successive blocks of lengths \(j+1\), \(j\ge1\). Let \(K_n\) require every block with index \(j\ge n\) to contain a one. The \(K_n\) are increasing, effectively closed and nowhere dense, with
\[
 m_n:=\mu(K_n)=\prod_{j\ge n}(1-2^{-j-1})\longrightarrow 1.
\]
Put \(K_0=\varnothing\) and \(m_0=0\). The masses of \(K_n\) intersected with cylinders are uniformly computable from the finitely many constrained blocks and the geometric tail estimate. For \(D_n=K_n\setminus K_{n-1}\), let
\[
 H_n(t)=\mu\{z\in D_n:B(z)\le t\}.
\]
This is computable continuous. The values at dyadic rationals use the computed cylinder masses. The variation between \(t\) and \(t'\) is bounded by \(|t-t'|\), since \(B\) is uniformly distributed.

Set \(h(z)=m_{n-1}+H_n(B(z))\) on \(D_n\), and \(h=1\) elsewhere. The cumulative distribution function of the atomless measure \(B_*(\mu|_{D_n})\) pushes that measure to ordinary interval measure on \([0,m_n-m_{n-1}]\). Indeed, an interior level \(u\) has a last preimage \(t\) under the continuous nondecreasing cumulative function, and its sublevel has mass \(H_n(t)=u\). The endpoints follow by continuity and atomlessness. The translated intervals \([m_{n-1},m_n]\) concatenate to give the uniform distribution. For \(t<1\), choose \(M\) with \(m_M>t\). The sublevel equals
\[
 \bigcup_{n=1}^{M} K_n\cap\{z:m_{n-1}+H_n(B(z))\le t\}.
\]
This follows directly on each layer: a point in an earlier layer has \(h\le m_{n-1}\), and a point in a layer after \(M\) has \(h\ge m_M\). The formula is a closed subset of \(K_M\). For rational \(t<1\), \(M\) is found by computable search and the complement of the formula is effectively open. This establishes the sublevel and lower-semicontinuity claims.

The relation \(R_{\mathrm{mass}}=\{(x,z):h(z)\le f(x)\}\) is effective \(G_\delta\). For every rational \(a\in[0,1]\), require \(h(z)\le a\) or \(f(x)\ge a\). The former is effectively closed and the latter uniformly effective \(G_\delta\). This gives mass \(f(x)\) and contributes a compact nowhere dense section when \(f(x)<1\), or the whole section when \(f(x)=1\).

Let \(Z=2^{\mathbb N}\setminus\bigcup_n K_n\), a comeager null effective \(G_\delta\). Write \(N=\bigcup_{j\ge0}N_j\) with uniformly effective \(G_\delta\) pieces. Take disjoint nonempty clopen cylinders \(V_j=[0^{j+1}1]\), reserving \([1]\). The relation \(\bigcup_j(N_j\times V_j)\) is effective \(G_\delta\): require \(z\in\bigcup_j V_j\) and require \(z\notin V_j\) or \(x\in N_j\) for every \(j\). Define
\[
 R_{\mathrm{cat}}=(X\times Z)\cap
 \left((C\times 2^{\mathbb N})\cup\bigcup_j(N_j\times V_j)\right).
\]
Its sections are null. They are comeager on \(C\), comeager in some \(V_j\) and empty in \([1]\) on \(N\setminus C\), and empty off \(N\). The union with \(R_{\mathrm{mass}}\) is effective \(G_\delta\) and has the desired mass and category everywhere. On \(N\setminus C\), \(f(x)<1\) makes the mass contribution meager even inside the reserved cylinder. Off \(N\) the whole section is nowhere dense. The binary verifier realizes this union.

The theorem classifies all conditional return-probability functions and their possible joint category loci in one conservative system. It uses literal fair-coin witnesses on a marked section. The smooth dynamics also preserves ambient Lebesgue measure. A Lean audit of the new theorem has not been performed.
