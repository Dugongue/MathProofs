# Graph isomorphism at three arithmetic levels of one integral tensor family

## Theorem

For each \(n\ge 3\) there is a deterministic polynomial-time construction sending two simple graphs \(X,Y\) on the same \(n\) vertices to one integral three-tensor \(T_{X,Y}\). Its three modes are ordered. The output consists only of its integer entries. It carries no designated axes, external volume forms, marked tensors, or named vertices. It is concise and absolutely indecomposable over \(\mathbb Q\).

1. Over \(\mathbb Z\), ordinary and determinant-one tensor isomorphism both give exactly simultaneous isomorphism of \(X,Y\). Every simultaneous graph isomorphism lifts, and the complete integral witness spaces are described below.
2. Over \(\mathbb Q\), ordinary and determinant-one tensor isomorphism both give exactly isomorphism of \(X\). Over an arbitrary characteristic-zero field \(E\), the same statement holds if \(E\) contains none of \(\mathbb Q(\sqrt{13}),\mathbb Q(\sqrt{17}),\mathbb Q(\sqrt{221})\). If it contains any of them, every permutation of the \(n\) hubs lifts to a determinant-one transporter.
3. All the tensors of order \(n\) lie in one special-linear orbit over every \(\mathbb Z_p\), including the ramified primes. Consequently they lie in one special-linear orbit over \(\widehat{\mathbb Z}\), over every \(\mathbb Z/m\mathbb Z\), and over every commutative ring of positive characteristic. They also lie in one special-linear orbit over \(\mathbb R\).

The construction combines the rational incidence palette with conductor gluing. The published [Burnside graph tensors](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/ComplexityLensCrossovers/BurnsideDescent.md) distinguish graphs over \(\mathbb Q\) and identify them over its completions. The earlier [conductor genus](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/GrochowFarDAG/ConductorGenus.md) records graph isomorphism over \(\mathbb Z\) in a family already equivalent over \(\mathbb Q\). The [Klein-four multiplication pair](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/DickeAndIsomorphismMethods/GEOMETRY.md#5-integral-representatives-and-the-modulus-test) gives ordinary integral local equivalence for a fixed rationally inequivalent pair. Here a single indecomposable tensor simultaneously retains one graph over \(\mathbb Q\), recovers a second graph over \(\mathbb Z\), and identifies all pairs under genuine determinant-one maps over all finite local rings.

## 1. The rational incidence template

Let \(K=\mathbb Q(\sqrt{13},\sqrt{17})\) and let \(G=\operatorname{Gal}(K/\mathbb Q)\simeq C_2^2\). Use the following two \(G\)-sets, each of cardinality \(N=10\):
\[
P_0=(G/1)\sqcup 6(G/G),\qquad
P_1=\left(\bigsqcup_{\substack{J\le G\\ |J|=2}}G/J\right)\sqcup 4(G/G).
\]
They are inequivalent under \(G\), since their orbit sizes differ. Under any order-two subgroup they both have six fixed points and two orbits of length two. Every element of \(G\) acts by an even permutation on both sets. A nonidentity element acts by two transpositions on the regular orbit of \(P_0\), and swaps the entries in exactly two of the three coset sets in \(P_1\). In each palette set designate two distinct globally fixed points with labels \(+\) and \(-\). At least two more globally fixed points remain undesignated.

The common bipartite graph \(D\) has the \(n\) hubs and a block of \(N\) twins at each unordered hub pair \(B\). Each twin is adjacent to both hubs of its pair. Let \(V,W,I\) index the vertices, edges, and incidences of \(D\). The graph is connected. The hub degree is \(d_0=N(n-1)>2\), and the twins have degree two.

For \(X\), let \(G\) fix the hubs and act on each twin block by \(P_j\), where \(j=1\) for an edge in \(X\) and \(j=0\) otherwise. Choose identifications of the palette sets with the template blocks and transport the two designations along these identifications. The actions on \(W,I\) are induced from the action on \(D\).

Use the bilinear convention for the three-tensor. In coordinate-function bases over \(K\), its split bilinear table is
\[
\beta(a,b)_{(v,e)}=a_v b_e\qquad(v\in e).
\]
This is multiplication after pulling back along the two incidence projections. These operations are \(G\)-equivariant, so \(\beta\) descends to the invariant \(\mathbb Q\)-spaces. In the covariant three-tensor convention the input modes are dualized. The determinant-one conditions are the same, since dualizing replaces an input change of basis by its inverse transpose.

We recall the recovery argument to identify the witnesses without using supplied marks. In the covariant tensor, the third slice space is spanned by \(u_v\otimes w_e\) for \(v\in e\). Its left and right idealizers are exactly the diagonal algebras. A possible off-diagonal entry on vertices would require inclusion of two distinct edge neighborhoods, impossible since each vertex has at least two neighbors and two distinct vertices share at most one edge incident to both. On edges it would require inclusion of two distinct two-element endpoint sets. A transporter conjugates these algebras and so permutes their primitive idempotent lines. It preserves the incidence support, hence its two permutations come from one automorphism \(\pi\) of \(D\). It permutes the hubs by some \(f\), and bijects each twin block \(B\) with the block \(f(B)\).

In the bilinear convention, all such split transporters consist of \(\pi\), nonzero vertex scalars \(u_v\), and nonzero edge scalars \(w_e\). They send a vertex and an edge coordinate to their permuted locations with scales \(u_v,w_e\) respectively, and the incidence at \((v,e)\) with scale \(u_vw_e\). This follows by applying the table equation to the basis vectors. Over any extension \(E/\mathbb Q\), a transporter over \(KE\) is defined over \(E\) exactly when \(\pi\) intertwines the restricted Galois actions and the scalars are equivariant. Here the acting subgroup \(H\le G\) is the image of \(\operatorname{Gal}(KE/E)\). A scalar on an \(H\)-orbit is one value in the fixed field of its point stabilizer, with the other values its conjugates. Thus if \(H=G\), the possible \(f\)'s are exactly the isomorphisms of \(X\), and if \(H\) is proper all \(f\)'s are possible. The fixed field in \(K\) of this restriction image is \(K\cap E\), which proves the stated field threshold. These conditions are unchanged by conjugating the embedding of \(K\).

The tensor is concise because the rows in every flattening are nonzero and have disjoint supports. Its geometric centroid is scalar. Comparing actions in the first two covariant tensor modes at the independent incidence coefficient \((v,e)\) forces their two endomorphisms to scale the respective lines \(u_v,w_e\) by the same scalar. Connectedness makes it one scalar on all lines, and conciseness forces the third action to agree. A nontrivial direct sum would give a nontrivial centroid idempotent by taking the three summand projections.

## 2. The maximal-order lattices and a split conductor

For \(S=V,W,I\), write
\[
R_S=(\mathcal O_K^S)^G.
\]
The action on functions combines the coordinate permutations with Galois on values. Each orbit contributes a copy of the ring of integers of its point-stabilizer fixed field. In particular \(R_S\) is free of rank \(|S|\) over \(\mathbb Z\). The rationalization of \(R_S\) is the invariant \(\mathbb Q\)-space in the previous section. To see the split identification on an orbit, take the embeddings of its fixed field into \(K\). Extending an invariant power basis of a primitive element yields an invertible Vandermonde matrix on the conjugates. The incidence projections and multiplication preserve the lattices \(R_S\).

For any \(p\), fix a prime of \(K\) over \(p\), put \(L=K_{\mathfrak p}\), and let \(H\) be the decomposition subgroup. There is a natural description
\[
R_S\otimes\mathbb Z_p\simeq(\mathcal O_L^S)^H .
\]
Indeed flat base change commutes with taking invariants by the finite kernel definition. The ring \(\mathcal O_K\otimes\mathbb Z_p\) is the product of the rings of integers of the completions at primes over \(p\). The Galois group acts transitively on these primes, so an invariant tuple is determined by its value at the chosen prime, with equivariance under its stabilizer. This works also at ramified primes.

The prime \(\ell=53\) splits completely in \(K\). The roots modulo \(53\) of \(T^2-13\) and \(T^2-17\) include \(15\) and \(21\), respectively, and both are simple. Choose an embedding at this prime. We have \(R_S/\ell R_S\simeq\mathbb F_\ell^S\), with the coordinates labeled by the split template.

Define \(a_Y\in(\mathbb F_\ell^\times)^V\) as follows. At the \(+\) and \(-\) designated twins of each pair in \(Y\), give it values \(2\) and \(2^{-1}\), respectively. Give it value \(1\) everywhere else, including all hubs. This assigns a nonzero value to every coordinate and has product \(1\). The values \(1,2,2^{-1}\) belong to three distinct classes modulo signs in \(\mathbb F_{53}^{\times}\).

Define \(M_V,M_W,M_I\) as the inverse images of the following lines in \(R_V/\ell R_V,R_W/\ell R_W,R_I/\ell R_I\):
\[
\mathbb F_\ell a_Y,\qquad
\mathbb F_\ell\mathbf 1,\qquad
\mathbb F_\ell\bigl(a_Y(v)\bigr)_{(v,e)\in I}.
\]
Multiplying the pullbacks of the first two lines lands in the third. Thus \(\beta\) restricts to a bilinear map \(M_V\times M_W\to M_I\) of free integral lattices. This is \(T_{X,Y}\) in integral bases, with the orientation convention below. The lattices have full rank and become \(R_S\otimes\mathbb Z_p\) at every \(p\ne\ell\).

Each mode has a fixed coordinate \(s_0\) which supplies a direct summand \(\mathbb Z\) of its \(R_S\). For an explicit basis, start with orbit-field integral bases and put this coordinate first. Choose the generator of the designated line with value \(1\) at \(s_0\). Lift it to \(e_{s_0}+\sum_{i>0} c_i b_i\), with \(0\le c_i<\ell\) in the other basis coordinates, and complete by the vectors \(\ell b_i\). These vectors form a basis of the line preimage. All orbit-field bases and their multiplicative data come from the fixed number field \(K\). Their coordinate reductions at \(\ell\) can also be fixed in advance. The numbers of indices, matrix entries, and basis changes are polynomial in \(n\) and the coefficient bit lengths are polynomial. Correcting the orientation only changes the sign of one basis vector in each mode.

## 3. Orientations and local equivalence

Fix coordinate orders on the split template. All three ordered top exterior products are Galois invariant. This holds on vertices by the even palette actions, and on edges and incidences by the two copies of each preceding permutation in the construction. More generally for any automorphism \(\pi\) of \(D\), its edge and incidence permutations are even. For edges, permuting blocks of size \(2N\) is even, each twin permutation occurs twice, and exchanging hub ends within a pair has sign \((-1)^N=1\). The incidence permutation consists of two copies of the edge permutation, distinguished by hub and twin ends.

Every local decomposition subgroup is proper in \(G\). At \(13\), the other radicand \(17\) is \(2^2\) modulo \(13\), and at \(17\), the radicand \(13\) is \(8^2\) modulo \(17\). Thus Hensel's lemma splits one quadratic at each of those primes. At \(2\), the substitution \(1+8t\) reduces the equation \(x^2=17\) to \(t+4t^2=1\), which has a simple root modulo \(2\). At every other finite place the two quadratic extensions are unramified or trivial, so their compositum has cyclic Galois group. Both radicands are positive, giving a trivial real decomposition subgroup.

At \(p\ne\ell\), fix every hub and choose \(H\)-equivariant bijections between the source and target twin blocks, which exist even if the two colors differ. The local maximal-order descriptions show that the resulting permutation induces an integral transporter with all scales \(1\). It may be chosen even on vertices by transposing two \(H\)-fixed target twins in one block. This makes all three split determinants one.

At \(\ell\), identify the source and target with the split template and fix the hubs and all its coordinates. Choose \(\ell\)-adic unit scales \(u_v\) lifting the ratios \(a_{Y'}(v)/a_Y(v)\) modulo \(\ell\). Set all hub scales to \(1\). The product of the residue ratios is \(1\). Adjust one twin unit by the inverse of the full product of the chosen lifts, which is \(1\) modulo \(\ell\). The resulting \(u_v\) have product \(1\). Set all \(w_e=1\). The residue lines then match and the incidence scales are \(u_v\) at the incidences based at \(v\). Their product is \(\prod_v u_v^{\deg(v)}=1\) since all hubs have scale \(1\) and the twins have degree two. This is an integral local transporter of determinant one in each split mode.

For clarity, the previous computation transfers to ordinary, unmarked integer bases as follows. Denote the descended rational volume in each mode by \(\tau_S\). An integral basis of \(M_S\) has wedge \(\lambda_S\tau_S\) for a nonzero rational \(\lambda_S\). For two outputs of the same order, the displayed local integral transporters have split determinant one at every prime. Comparing primitive local bases then implies that the ratio of their two \(\lambda_S\)'s is a \(p\)-adic unit for every \(p\), hence a rational sign. Orient all integer bases so that \(\lambda_S>0\). Their comparison now has split determinant exactly equal to the determinant in the standard integer tensor coordinates. Thus the local witnesses just constructed are actual determinant-one matrices in those coordinates. Taking their product over \(p\) gives a single witness over \(\widehat{\mathbb Z}\), and reduction gives compatible witnesses for every modulus. These witnesses can be base-changed to any commutative ring of positive characteristic. Over \(\mathbb R\) the split template applies directly.

This orientation also proves the field part with determinant one. For any admissible hub permutation, take equivariant bijections on the twin blocks and give all scales \(1\). Transposing two fixed twins if necessary yields an even vertex permutation. The field transporter then has all three determinants one in the chosen tensor coordinates. The conductor lines play no role after rationalizing.

## 4. Exact integral witnesses

An integral transporter determines a rational one, so its permutation is \(G\)-equivariant and its hub map \(f\) is an isomorphism of \(X\). All of its vertex and edge scalars are global units in the corresponding orbit fields. At each \(p\ne\ell\), this follows from preservation of the full coordinate-order lattices after the equivariant permutation. At \(\ell\), every individual projection of each line-preimage lattice to a split coordinate is onto \(\mathbb Z_\ell\), since the displayed line generators have no zero coordinates. Therefore any scale preserving such projections is a unit at every prime above \(\ell\) as well. Conversely orbit-field units preserve the full maximal-order lattices under an equivariant permutation.

At the conductor, preservation of the first line says that for some \(\lambda\in\mathbb F_\ell^\times\)
\[
\bar u_v\, a_Y(v)=\lambda a_{Y'}(\pi v)\qquad(v\in V).
\]
A hub has rational unit scale \(\pm1\) and both its weights are \(1\), so \(\lambda=\pm1\). Every globally fixed vertex also has rational unit scale. The distinct sign classes of \(1,2,2^{-1}\) imply that the permutation preserves the weights at each fixed vertex. Nonfixed vertices all have weight \(1\) and stay nonfixed. Consequently on a block with an edge of \(Y\), its two distinct designated weights must be preserved. On a nonedge block every weight is \(1\). It follows that \(f\) is simultaneously an isomorphism on \(Y\).

The second line condition says that \(\bar w_e=\mu\) for all \(e\). There is a globally fixed edge, so \(\mu=\pm1\). The third line condition now follows from the first two and the multiplication rule for incidence scales. We obtain the full description. Choose a simultaneous graph isomorphism \(f\). Choose a \(G\)-equivariant bijection on each twin block preserving the two distinct weights if the block is an edge of \(Y\). Then choose one common sign \(s\) for the vertex scales and one common sign \(t\) for the edge scales, and multiply them by arbitrary elements of
\[
U_V=\ker\bigl(R_V^\times\longrightarrow(R_V/\ell R_V)^\times\bigr),
\qquad
U_W=\ker\bigl(R_W^\times\longrightarrow(R_W/\ell R_W)^\times\bigr),
\]
respectively. All the choices are independent and unique before imposing determinants. These scalars preserve the line lattices, including the incidence line, so the construction is sufficient as well as necessary.

The norm of each orbit-field unit congruent to \(1\) modulo \(\ell\) is \(+1\). It is an integer sign and is \(1\) modulo \(\ell\), as all conjugate reductions are \(1\). Each vertex or edge orbit has a single degree in the product formula for the incidence determinant. Thus the two principal-congruence unit factors contribute determinant one to all modes. Since \(N\) is even, \(|V|\equiv n\bmod2\) while \(|W|\) and \(|I|\) are even. The three determinant-one constraints reduce to the single equation
\[
\epsilon_V(\pi)s^n=1,
\]
where \(\epsilon_V(\pi)\) is the vertex permutation sign. With \(n\) odd this determines \(s\). With \(n\) even it requires even \(\pi\), and transposing two unweighted, globally fixed twins pairs the two permutation signs for each simultaneous \(f\). In particular every such \(f\) lifts.

For a fixed simultaneous \(f\), the number \(P\) of allowed block-bijection choices is the product of the following factors, where the row gives \(X\)'s edge bit and the column gives \(Y\)'s:
\[
\begin{array}{c|cc}
 &0&1\\\hline
0 &4\cdot6!&4\cdot4!\\
1 &2^3\cdot4!&2^3\cdot2!
\end{array}
\]
The regular \(G\)-orbit has four equivariant automorphisms, each index-two orbit has two, and fixed points can be permuted freely except where the two distinct weights pin them. Thus the ordinary fiber is a disjoint union of \(4P\) copies of \(U_V\times U_W\), and the determinant-one fiber consists of \(2P\) such copies. This describes the full fibers even when the congruence unit groups are infinite.

## 5. Consequences for counting orbits inside the family

Fixing \(Y\) empty gives Graph Isomorphism over \(\mathbb Q\) within one profinite special-linear orbit. Fixing \(X\) empty gives Graph Isomorphism over \(\mathbb Z\) within one rational special-linear orbit, again with all finite comparisons positive. More generally, for fixed \(X\) the integral orbits among the displayed tensors in its rational class are the orbits of \(\operatorname{Aut}(X)\) on simple graphs \(Y\) on the same vertex set. For \(n\ge7\) take the asymmetric tree with a central vertex and three paths of distinct lengths \(1,2,n-4\). Then all \(2^{\binom n2}\) choices of \(Y\) produce distinct integral orbits among the outputs inside that one rational orbit. They still have identical local determinant-one class at all primes.

The pair construction and these consequences are deductive written proofs. The referenced public files supply the preceding field and conductor designs. The simultaneous integral/rational classification, balanced local maps, and integral witness spaces above are the new proven scope. No external priority or formal kernel verification is claimed.
