# Graph Isomorphism survives inside one geometric tensor orbit

Fix a finite field \(k=\mathbb F_q\) and a nonempty finite set \(P\) of primes, independently of the input graphs. Put \(M=\prod_{p\in P}p\) and \(N=2^{|P|-1}M\).

**Theorem.** There is a polynomial-time map \(G\mapsto T_G\) from simple graphs on \(n\ge3\) vertices to concise three-tensors over \(k\). For each \(n\), all the tensors belong to one explicitly specified geometric orbit. For every \(m\ge1\) and any two graphs on \(n\) vertices,
\[
 T_G\cong_{\mathbb F_{q^m}}T_H
 \quad\Longleftrightarrow\quad
 \gcd(m,M)>1\ \text{ or }\ G\cong H.
\]
Over degrees coprime to \(M\), every tensor transporter recovers a graph isomorphism, every graph isomorphism lifts, and its lift fibre has a known size. No marked basis is part of the tensor input. The family is polynomially recognizable up to \(k\)-isomorphism on raw inputs, and the encoded graph can be recovered up to isomorphism. Thus TI on this family is polynomial-time many-one equivalent to GI. Over every fixed degree with \(\gcd(m,M)>1\), one can also supply actual isomorphisms in polynomial time.

With \(P=\{2,3\}\), both the quadratic and the cubic probes always answer yes. By choosing one prime divisor of each of any prescribed finite list of degrees greater than one, one can make every probe on that list answer yes while retaining the exact base-field GI problem. Even the transporter counts at those extensions are independent of the input pair at a fixed graph order. This strengthens the usual reduction from GI to TI by leaving every source graph of the same order in the same geometric orbit. [Grochow–Qiao on GI and TI](https://arxiv.org/abs/1907.00309)

## 1. The common tensor template

Let \(D_n\) have \(n\) hubs and \(N\) twins for each unordered pair of hubs. Each twin is adjacent to the two hubs of its pair. There are no other edges. The graph is simple and has minimum degree two. Hubs have degree \(N(n-1)>2\), so every automorphism permutes the hubs and independently chooses bijections of matching twin blocks. The automorphism group is \((\mathfrak S_N)^{\binom n2}\rtimes\mathfrak S_n\), with the usual action on the pair index set.

Use three vector spaces with bases indexed by vertices \(v\), edges \(e\), and incidences \((v,e)\) of \(D_n\), respectively. Define
\[
 T_*=\sum_{v\in e}u_v\otimes w_e\otimes z_{v,e}.
\]
Each basis index occurs. Distinct rows in each flattening have disjoint support, so \(T_*\) is concise. Its third slice space is \(S=\operatorname{span}\{u_v\otimes w_e:v\in e\}\). The left idealizer consists of matrices \(A\) with \((A\otimes 1)S\subseteq S\), and the right idealizer is defined in the other mode. The left idealizer is the full diagonal algebra. An entry at \((v',v)\) can be nonzero only if the edge neighbourhood of \(v\) is contained in that of \(v'\). Distinct vertices share at most one edge and have at least two. The right idealizer is also diagonal because distinct edges have distinct two-element endpoint sets.

A transporter conjugates each idealizer. The primitive idempotents of the diagonal algebras are the axis projections, so the first two maps permute axis lines and scale their generators. The permutations preserve incidence and are exactly the permutations of vertices and edges of one automorphism of \(D_n\). Conversely every such permutation and every choice of vertex and edge scales preserve \(S\) and induce a unique third map. Its scale at the corresponding incidence is the inverse product of the first two scales. These arguments work after every field extension.

## 2. The cycle calculation

For each \(d\mid M\), take \(M/d\) cycles of length \(d\). Put them in \(\sigma_0\) if \(d\) has an even number of prime factors and in \(\sigma_1\) otherwise. Each permutation has size \(N\) and order dividing \(M\). If \(\gcd(m,M)=1\), taking \(m\)-th powers preserves their distinct types. If some \(p\in P\) divides \(m\), pair the terms at \(d\) and \(dp\) for \(p\nmid d\). Both terms give cycles of resulting length \(d/\gcd(d,m)\). Their multiplicities agree since \((M/d)\gcd(d,m)=(M/(dp))\gcd(dp,m)\). The types of the two powers therefore agree.

For \(P=\{2,3\}\) the types are \((6,1,1,1,1,1,1)\) and \((3,3,2,2,2)\). Their squares have type \((3,3,1,1,1,1,1,1)\), and their cubes have type \((2,2,2,1,1,1,1,1,1)\). [Lean-checked two-power comparison](CoprimeCycles.lean)

## 3. Frobenius descent stores the graph

Define \(\sigma_G\in\operatorname{Aut}(D_n)\) to fix the hubs and apply \(\sigma_b\) on the twins of pair \(Q\), with \(b=1\) if \(Q\in E(G)\) and \(b=0\) otherwise. It induces permutations on all three mode bases. In each mode use the semilinear operator \(F_G=\sigma_G F\), where \(F\) acts by the \(q\)-th power on scalars. This fixes \(T_*\) on the product of the modes.

Work over the fixed extension \(K=\mathbb F_{q^M}\). On a basis cycle of length \(d\) through \(e\), for each \(a\) in a fixed \(k\)-basis of \(\mathbb F_{q^d}\) take
\[
 \sum_{j=0}^{d-1}a^{q^j}\sigma_G^j(e).
\]
These vectors are invariant and form a \(K\)-basis of the cycle span. Indeed a relation on rows of their Moore matrix would give a nonzero polynomial \(\sum_j b_j X^{q^j}\) vanishing on the set of \(q^d\) linear combinations of the basis elements over \(k\), though its degree is at most \(q^{d-1}\). Taking all cycles gives explicit invariant bases. Write \(T_*\) in these bases to get \(T_G\) with coefficients in \(k\). The extension has constant degree and every mode has dimension \(O(n^2)\), so the basis changes and output take polynomial time. [Galois descent](https://stacks.math.columbia.edu/tag/0CDQ)

Over \(\mathbb F_{q^m}\), the transporter condition in the template bases is \(F_H^m g=gF_G^m\). In the invariant bases this is exactly the condition that the matrices have \(\mathbb F_{q^m}\) entries. In the template bases the permutation part \(\pi\) of any such transporter satisfies \(\pi\sigma_G^m=\sigma_H^m\pi\). Conversely any such permutation gives a transporter over \(\mathbb F_{q^m}\) by taking the scale factors to be one. Intertwining the vertex permutations also intertwines the induced edge and incidence permutations.

A hub permutation \(f\) extends to an intertwiner on \(D_n\) exactly when the two powered local permutations on \(Q\) and \(f(Q)\) are conjugate for every \(Q\). By the cycle calculation, when \(\gcd(m,M)=1\) this condition says precisely that \(f\) preserves graph adjacency. Otherwise every hub permutation is available. This proves the decision claim, and matching the local cycles provides the promised extension witnesses. Over \(K\) every tensor is isomorphic to \(T_*\).

## 4. The exact multiplicity

Write \(c_d(Q)\) for the number of \(d\)-cycles of the powered permutation on the source block for pair \(Q\). For an admissible hub permutation, the choices of the intertwiner on that block form a torsor for its local permutation centralizer. This contributes \(\prod_d d^{c_d(Q)}c_d(Q)!\) independent choices. Above each compatible permutation, the vertex and edge scales must satisfy the Frobenius equation along their cycles. For a cycle of length \(d\), the first scale is any nonzero scalar in \(\mathbb F_{q^{md}}\), with the rest uniquely determined. There are \(n\) fixed hub directions, and every twin cycle gives one vertex cycle and two edge cycles, since the two hubs of its pair are fixed. Thus the number of lifts of each admissible \(f\) is
\[
 L_m(G)=(q^m-1)^n
 \prod_{Q}\prod_{d\ge1}
 \left[d^{c_d(Q)}\,c_d(Q)!\,(q^{md}-1)^{3c_d(Q)}\right].
\]
The total count is \(|\operatorname{Iso}(G,H)|L_m(G)\) in coprime degree and \(n!L_m(G)\) otherwise. In the latter case each local cycle type, hence the whole count, depends only on \(q,n,P,m\). For a concrete witness the formulas describe reconstruction and a unique set of internal choices. Equivalently, quotienting by the kernel of the action on hubs gives exactly one class for each admissible hub permutation. This is the Lens witness criterion with a uniform, explicit fibre.

## 5. Recover the graph from the raw tensor

Compute the third slice subspace and test conciseness. Compute the idealizers by linear equations and extend scalars to \(K\). For each idealizer, test that its dimension is the mode dimension, its basis elements commute, and each satisfies \(X^{q^M}=X\). This last equation has distinct roots consisting of \(K\). Each basis operator is therefore diagonalizable. Successively split the joint eigenspaces, testing only the fixed set of field elements, and require one-dimensional joint blocks. The idealizer is a full split diagonal algebra exactly under these tests: the basis is then contained in the diagonal with equal dimension.

The joint eigenlines recover the first two axis sets. The slice space is a coordinate support subspace because it is closed under both families of axis projections. Read the bipartite support graph. In this graph require each column to designate two distinct rows, with no repeated endpoint pair. This recovers a simple graph \(D\) on the row axes. Test that its vertices of degree greater than two are precisely \(n\ge3\) hubs, and its other vertices are \(N\) twins for each hub pair, each joined to just those hubs. Ordinary entrywise Frobenius permutes the joint eigenlines, because the algebras and subspace are defined over \(k\). Require that it fix the recovered hubs and have one of the two designated cycle types on every twin block. Decode \(G\) from those types.

For sufficiency, normalize one nonzero ambient coordinate of one representative vector on each Frobenius orbit of row or column axes to one. If the line has orbit length \(d\), the normalized vector is fixed under return Frobenius, because its line is fixed and the chosen coordinate is still one. Its Frobenius images give a basis on the orbit with just the stipulated permutation and no extra scales. The third axis basis is determined by contracting against the duals of the first two bases at each incidence. Thus it is permuted by Frobenius as well. Conjugating these Frobenius-permuted bases to the ones in the construction provides an isomorphism over \(k\) to the computed \(T_G\). This proves recognition and graph recovery on raw tensors. The same construction extracts the hub permutation of a given transporter. If two input graphs have different orders they are nonisomorphic, and the cases of very small order can be decided directly and mapped to fixed yes or no pairs within the family.

## 6. The topology and group comparisons

Take \(q=p\ge5\) prime. Viewed as a bilinear table by dualizing the first two factors, the incidence tensor maps onto the third mode. The existing [Lens exact transporter construction](https://github.com/Dugongue/MathProofs/blob/main/ComplexityLensTensorCrossovers/README.md#exact-transporters-for-tensors-finite-postnikov-spaces-and-unmarked-groups) sends this table to a compact Postnikov presentation and to a compact finite-group presentation. At the base field, homotopy-equivalence classes between the resulting Postnikov models give exactly the tensor witnesses. Normalized group witnesses do likewise, with the known conjugation factor for unnormalized group isomorphisms. Thus GI, search, and exact counting with the stated factors also transfer to these compact models. A field probe means extending the coefficient tensors before making such a model.

The tensor descent, recognition algorithm, and witness count have written proofs. The twelve-point comparison is the supporting Lean result.
