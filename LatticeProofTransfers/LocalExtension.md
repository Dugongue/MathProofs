# Smooth extension families with the same point functor on every local ring

**Theorem.** There is an explicit affine scheme of finite presentation \(S\to\mathbb A^1_{\mathbb Z}\), smooth of fixed relative dimension, with two geometrically integral components in each geometric fiber. For \(e\in\mathbb N\), deciding whether \(S_e(\mathbb Z)\) is nonempty is computably enumerable complete. The fiber functors \(S_e(R)\) are all naturally isomorphic on commutative local rings with local homomorphisms and on all finite rings with unital homomorphisms. Every fiber has two explicit sections over \(\mathbb Z[1/2]\) and \(\mathbb Z[1/3]\).

These fibers are the extension degree schemes for a fixed finite simply connected simplicial pair of dimension four, a fixed finite integral target, and a computable family of boundary maps varying in one degree. Integral extension is computably enumerable complete. For the coefficient-natural three-type targets, the relative mapping spaces have a common weak homotopy type at each commutative local ring and a fixed natural component functor at arbitrary infinitesimal depth. The same conclusions hold at every finite ring.

## The two open curves

Let
\[
 V=D(y(y-2)) \subset \mathbb A^1_{\mathbb Z},\qquad
 W=D(y(y-4)) \subset \mathbb A^1_{\mathbb Z}.
\]
One has \(V(\mathbb Z)=\{1\}\) and \(W(\mathbb Z)=\varnothing\), since \(y\) and \(y-d\) must both belong to \(\{-1,1\}\). Over any local ring \(R\) there is a natural bijection \(W(R)\to V(R)\). If \(2\) is invertible, divide \(y\) by \(2\), using \(y-4=2(y/2-2)\). If \(2\) belongs to the maximal ideal, a point of either curve is exactly a unit \(y\), and the map is the identity. Local maps preserve both cases. The curves therefore have \(R\)-points even if the residue field is \(\mathbb F_2\).

## The two charts

Choose an integer polynomial \(F(e,x_1,\dots,x_n)\) whose integral zero sets encode halting on a nonnegative integer input \(e\). Substitute sums of four squares for natural witnesses if needed. Put \(a_e(x)=3F(e,x)\) over the parameter ring \(\mathbb Z[e]\), and set
\[
 P_e=D(z(z+a_e(x)))\subset\mathbb A^{n+1},\qquad
 Q_e=\{(x,z,u,v):zu+a_e(x)v=1\}\subset\mathbb A^{n+3}.
\]
Our family is
\[
 S_e=(P_e\times\mathbb A^1_s\times V)\ \coprod\ (Q_e\times W).
\]
The coordinate ring of a finite disjoint union of affine schemes is their product, so this gives a fixed affine template over the parameter line.

For an integer point the second component is empty. In the first, both \(z\) and \(z+3F(e,x)\) are \(\pm1\). Their difference is a multiple of \(3\), hence \(0\). Conversely if \(F(e,x)=0\), take \(z=y=1,s=0\). This proves the equivalence with the Diophantine decision. The second component supplies the two local sections directly. Take \(x=0,z=u=1,v=0\) in \(Q_e\). In \(W\), use \(y=2\) over \(\mathbb Z[1/2]\), where \(y(y-4)=-4\), and \(y=1\) over \(\mathbb Z[1/3]\), where \(y(y-4)=-3\). Choosing the first section at odd primes and the second at two gives a compatible profinite point.

The scheme \(P\) is open in relative affine space. The projection from \(Q\) to \((x,z)\) lands in the open \(D(z)\cup D(a)\). Over \(D(z)\) solve for \(u\) in terms of \(v\), and over \(D(a)\) solve for \(v\) in terms of \(u\). This gives a Zariski locally trivial affine-line bundle over a smooth open. The curves are smooth opens. Both components of \(S\) are smooth of relative dimension \(n+3\). Over any geometric parameter field the curves and \(P\) are nonempty affine-space opens because the polynomials inverted are monic in their respective last variables. The open base of \(Q\) is nonempty because it includes \(D(z)\). It is irreducible. A Zariski locally trivial affine-line bundle over it is integral, since its charts are integral and the nonempty charts intersect above the nonempty intersection of the bases. Products over the algebraically closed parameter field preserve integrality for these varieties. The argument covers characteristics two and three as well.

## Exact trivialization on local rings

Write \(a=a_e(x)\) after evaluation. There is a natural bijection
\[
 S_e(R)\ \cong\ R^n\times\{1,2\}\times R^\times\times R\times V(R)
\]
on commutative local rings and local unital homomorphisms. The \(x\) coordinates stay fixed. Keep \(y\) on the first component and use \(W(R)\to V(R)\) on the second. The middle coordinates obey
\[
\begin{array}{c|ccc}
&\text{label}&r&s\\ \hline
 P_e\times\mathbb A^1 &1& z&s\\
 Q_e,\ z\text{ a unit}&2&z&v\\
 Q_e,\ z\text{ a nonunit}&1&z-a&u .
\end{array}
\]
In the third row \(a\) is a unit by \(zu+av=1\), and \(z-a\) is a unit because \(z\) belongs to the maximal ideal. For the inverse at label \(1\), test \(r+a\). If it is a unit use the first row with \(z=r\). Otherwise use the third row with \(z=r+a\), \(u=s\), and \(v=(1-zu)/a\). In that case \(a\) is a unit since \(r\) is a unit. At label \(2\) use the second row with \(z=r\), \(v=s\), and \(u=(1-av)/z\). Apply the inverse \(V(R)\to W(R)\) in the last two cases. These formulas are inverse, and local maps preserve all the case tests.

Every finite commutative ring is a product of finite local rings. A unital map from such a product to a nonzero local ring chooses exactly one factor, by its action on the factor idempotents. The induced map of finite local rings is local because every element of the source maximal ideal is nilpotent. The factorwise bijections therefore form an isomorphism of functors on all finite rings. For the zero ring the empty factor product gives a singleton. If a finite local ring has residue field size \(q\) and maximal ideal size \(m\), the common point count is
\[
 2|R|^{n+1}|R^\times|\cdot
 \begin{cases}
 m(q-1) & \text{in residue characteristic }2,\\
 m(q-2) & \text{otherwise}.
 \end{cases}
\]
On \(\mathbb Z_p\) or \(\mathbb Q_p\) each formula and its inverse uses polynomial operations and inversion on clopen pieces, so the bijections are homeomorphisms. They also match the entire systems of point sets for \(\mathbb Z/p^k\mathbb Z\) and their reduction maps, for every \(k\ge 1\).

## Fixed four-dimensional extension

Use the exact affine realization by degree equations on a wedge of two-spheres with relative four-cells. To present the disjoint union of systems \(E_1(X)=0\) and \(E_2(Y)=0\), use an idempotent \(b^2=b\) and equations \(bE_1(X)=(1-b)E_2(Y)=0\), \((1-b)X=bY=0\). The ring is their coordinate-ring product. Adjoin inverses for the principal opens as additional variables with their defining equations. Run the exact affine construction on the one fixed template over the parameter line. In addition to the two fixed anchor spheres, mark one more two-sphere for the left copy of the parameter wire, with degree \(e\) in its left coordinate and zero in its right coordinate. Only this boundary degree varies, while all wire spheres and relative four-cell attachments are fixed. The integral finite target supplied by the exact affine realization gives the required relative classes. [Exact affine realization](https://github.com/Dugongue/MathProofs/blob/3e6026ff757584b2aa7016d311e224de834b51d1/Top10CrossoverProofs/UniversalRelativeMappingSchemes.md)

Let \(Y_R\) be the homotopy fiber of the cup map
\[
 K(R_{\rm add},2)^2\longrightarrow K(R_{\rm add},4).
\]
This coefficient-natural target gives the degree scheme over every \(R\). In the CW model the pair \((K,A)\) has relative cells only in dimensions two and four, with free relative cohomology in these degrees. By suspension adjunction the positive homotopy groups of the relative mapping spaces to the two Eilenberg–Mac Lane targets are \(H^{2-i}(K,A;R)^2\) and \(H^{4-i}(K,A;R)\) in degree \(i>0\), respectively. The first is weakly discrete, and each relevant component of the second has only \(H^2(K,A;R)\) in degree two. After choosing one nullhomotopy over a degree assignment with zero obstruction, its nullhomotopy space has the type of the based loop space of that component. The relative mapping space to \(Y_R\) is thus weakly equivalent, for each \(R\), to
\[
 \coprod_{s\in S_e(R)} K(H^2(K,A;R),1).
\]
The point-functor isomorphism matches all the components naturally and gives the displayed matching of weak types at each probe. The finite integral target comparison concerns relative classes. The weak-type claim uses the coefficient-natural three-types.

## Single Whitehead product

The same family also has a single-bracket realization. Compile its fixed polynomial template into a fixed bilinear pairing with two unit anchors. Each wire has a left and right copy. The equation for the anchor is \(u_0v_0=1\), agreement of wire values is \(u_i v_0=u_0v_i\), and multiplication is \(u_i v_j=u_kv_0\). Linear gates and constants are obtained by multiplying left wire expressions by \(v_0\), including the parameter requirement \(u_e v_0=e\). Normalize the witnesses by sending the two lists \((u,v)\) to \((v_0u,u_0v)\). The remaining parameter \(u_0\) may be any unit. With fresh output variables for circuit gates, all such auxiliary coordinates are determined by the normalized scheme coordinates. Thus the bilinear solution functor is \(R^\times\times S_e(R)\) over every commutative ring \(R\).

Use the determinant-one chart for this pairing in the single Whitehead-product realization. It gives one fixed finite 2-connected target \(Y\), or one fixed closed smooth 2-connected 12-manifold, and a primitive affine line \(j(e)\in\pi_5(Y)\). In the algebraic coefficient chart the ordered solutions of \([u,v]=j(e)\) are
\[
 \operatorname{SL}_2(R)\times R^\times\times S_e(R).
\]
Over \(\mathbb Z\) this describes actual homotopy factorizations, and over each prime localization it describes actual localized homotopy factorizations by naturality. Integral bracket factorization is halting-complete in this one fixed target, with a common ordered-factor functor on the local coefficient rings. [Single Whitehead product realization](https://github.com/Dugongue/MathProofs/blob/3e6026ff757584b2aa7016d311e224de834b51d1/ManinResearchFourDirections/SingleWhiteheadProduct.md)

## Relation to the source and earlier results

Anthropic's paper 2 uses complementary branches to recover a witness from a single measured observable. See Proposition 6.3 and Algorithm 6.4. Our transfer is the exhaustive unit test and the explicit recovery on each side. The prime split in Lemma 10.8 also motivates retaining the characteristic-two branch in the local test. [Anthropic, Paper 2, pinned release](https://github.com/anthropics/formal-math/blob/487d55985d80f85f6b749248c513ec43eae38336/lattices/papers/02-search-svp-to-sis-and-lwe.pdf)

The earlier bounded-probe construction partitions field points using \(H=0\) and \(H\) invertible, and uses \(H^M=0\) at a fixed nilpotence depth. Here the two-chart construction works at every depth and over local domains, with smooth fibers. The earlier Hopf and Whitehead results give fixed-pair halting families with coprime witnesses. Poonen's Lemma 4.1 gives a smooth geometrically integral generic fiber while preserving integral feasibility. We obtain smoothness at every prime, a common natural point functor on local probes, and a fixed topological realization simultaneously. Localization can turn a nonunit into a unit, so the naturality statement uses local homomorphisms. [Earlier bounded probes](https://github.com/Dugongue/MathProofs/blob/3e6026ff757584b2aa7016d311e224de834b51d1/AffineSchemeCrossovers/ProbeIndistinguishability.md) · [Poonen–Aschenbrenner, Lemma 4.1](https://math.mit.edu/~poonen/papers/automorphism-combined.pdf)

The main arguments are written proofs. The branch bijection was also enumerated on seven finite local rings for every coefficient \(a\), including a nonprincipal square-zero maximal ideal and mixed characteristic. Publication priority remains provisional.
