# Binary affine polar decoding after hyperplane-balanced erasures

Let \(V=\mathbb F_2^d\) with even \(d\ge4\), and let \(Q\) be a nondegenerate quadratic form. Its affine polar graph joins distinct \(x,y\) when \(Q(x+y)=0\). Put \(M=2^d\). Keep a set \(S\) of \(N\) vertices and allow at most \(e\) symmetric edge flips incident to each survivor. Define
\[
 B(S)=\min_H\min\{|S\cap H|,|S\setminus H|\},
\]
where \(H\) ranges over the affine hyperplanes of \(V\). This is the fewest survivors on either side of a hyperplane.

**Theorem.** Assume \(N>M/4\). For a specified positive integer \(D\), there is a deterministic polynomial-time recognition and reconstruction algorithm under the promise \(B(S)\ge D\) and \(8e<D\). The algorithm recovers the full model, survivor positions, erased vertices, and true survivor adjacencies without being given \(d\), the form type, or \(e\). An observed graph isomorphism extends uniquely to an affine isometry when both inputs satisfy the same promise. Moreover, no balance parameter need be specified if the promise is instead
\[
   8e<B(S),\qquad B(S)(N-B(S))>MN/16.
\]
Both statements allow complementary adjacency under a fixed common convention.

For any fixed limiting survivor density \(\rho\in[1/4,1]\), there are explicit observation families with \(N/M\to\rho\) and \(B(S)=N/2-o(N)\) in which exact reconstruction is impossible at \(e=N/16\). Thus the guarantee for such balanced erasures is asymptotically sharp, even with close to three quarters of the vertices erased. The erasure set is arbitrary subject to its hyperplane counts. The previous worst-case erasure bound requires \(r+8e<M/2\) for \(r=M-N\). [Grochow–Urisman, Question 1.9](https://arxiv.org/html/2606.26244v2#S1.SS3) [Earlier binary decoder](https://github.com/Dugongue/MathProofs/blob/e7b0b04d5f753fbd86b90d73b6c7ac0a73862ef8/GrochowUniverseThirdRound/AffinePolarDecoding.md) [Full-order switching sharpness](https://github.com/Dugongue/MathProofs/blob/e7b0b04d5f753fbd86b90d73b6c7ac0a73862ef8/GrochowUniverseFourthRound/BinaryAffineSharpThreshold.md)

## Recover enough exact row slopes

Let \(\beta\) be the polar form of \(Q\). Use zero on the diagonal and one for a nonedge, so the true row of a survivor \(x\) is \(a_x(y)=Q(x+y)\). Write \(\widetilde a_x\) for the observed row. The true pair difference is
\[
                  a_x(y)+a_z(y)=\beta(x+z,y)+Q(x)+Q(z).
\]
Its slope is \(v=x+z\). For two words, use the smaller of their ordinary Hamming distance and their distance after complementing one word. Distinct slopes of exact words have this distance at least \(B(S)\). In fact their affine linear difference has a nonzero linear part, and its level sets cut the survivor set into two hyperplane sides. Exact words of the same slope are equal up to complement.

The pair records are the words \(\widetilde a_x+\widetilde a_z\) for unordered pairs of distinct input vertices, with their endpoints. Their error from the corresponding exact words is at most \(2e\). Group the pairs by the distance threshold \(D/2\), using the distance modulo complement. Within a slope the distances are at most \(4e<D/2\). Between different slopes they are at least \(D-4e>D/2\). Thus the threshold gives exactly the classes of occurring slopes. Some slopes can have few or no pairs when the survivor set has density below one half.

A class of more than \(2e\) pairs gives its exact affine linear word, up to complement. Its pairs are vertex-disjoint since every point \(x\) has at most one partner of given slope, \(x+v\). Choose a reference record in the class and orient each record by the ordinary Hamming comparison with the reference and its complement. The correct alignment puts the exact words in agreement, leaving at most \(4e<N/2\) mismatches with the reference. The opposite orientation has distance greater than \(N/2\). Since the observed flips are symmetric, at a fixed column at most \(e\) rows have a wrong bit. At most \(e\) pairs in this matching are therefore wrong in that column. Coordinatewise majority recovers the exact affine word in the reference orientation. For an arbitrary survivor origin \(o\), add its recovered bit to every coordinate to get
\[
                      b_v(y)=\beta(v,y+o).
\]
This normalized word is independent of the reference orientation. It determines \(v\) injectively because the survivor set has a point on each side of every hyperplane and thus affinely spans \(V\).

Keep classes of more than \(D/4\) pairs. They all give exact words by \(8e<D\), and their slopes span \(V\). Otherwise they would lie in a linear hyperplane \(L\). Every cross pair between the two survivor sides of \(L\) has slope outside \(L\). There are at most \(M/2\) such slopes, each of class size at most \(D/4\) by the supposed containment. This yields at most \(MD/8\) cross pairs, whereas the hyperplane promise gives at least
\[
                    D(N-D)\ge DN/2>MD/8.
\]
This contradiction proves the spanning assertion. It avoids requiring a large class for every slope.

## Recover the coordinates and the quadratic form

The full order \(M\) is identified by \(M/4<N\le M\) because even dimensions give powers spaced by a factor of four. Use ordinary binary linear algebra to choose \(d\) independent normalized words \(b_{v_1},\ldots,b_{v_d}\) among the retained classes. The resulting coordinate label on every observed vertex is
\[
                    c(y)=(b_{v_1}(y),\ldots,b_{v_d}(y)).
\]
This is a linear coordinate system on \(y+o\), as the \(v_i\) form a basis and the polar form is nondegenerate. For each chosen class, take one of its pairs \(\{x,z\}\). Then \(c(x)+c(z)\) is the coordinate vector of \(v_i\). These \(d\) vectors form a basis in the recovered coordinates and specify the polar form: pairing the \(i\)-th such vector with any coordinate vector gives its \(i\)-th coordinate. This determines every entry of the polar matrix by linear algebra.

Now the exact values \(Q(x+o)\) are obtained for all observed vertices by taking the majority of
\[
          \widetilde a_x(y)+\widetilde a_o(y)+\beta(x+o,y+o)
\]
over the observed \(y\). The corresponding exact expression is constant in \(y\) by polarization, and at most \(2e<N/2\) entries can be wrong. Evaluate those norm bits at a basis from the affinely spanning survivor set. They determine the complete quadratic refinement of the recovered polar form, hence also all erased positions and the true adjacency.

For an arbitrary input, verify the output as an explicit affine model, with distinct survivor labels, nondegenerate polarization, the required hyperplane lower bound, and actual mismatch degree below \(D/8\). In particular one may evaluate all hyperplane cuts directly in the reconstructed coordinates. The order bound \(M<4N\) makes the field, coordinate, and hyperplane enumerations polynomial, as is brute force over all pairs of input pair records. Reject ties or malformed intermediate data if they fail the reconstruction. For any promised input the exact steps above recover its model. The classes and normalized words are intrinsic once an origin is chosen. Changing origins changes only the affine chart. Observed isomorphisms in the specified promise therefore extend to affine isometries, and the affine span of the survivors makes the extension unique.

## Recover without a balance parameter

Write \(D_*=B(S)\). If \(8e<D_*\) and \(D_*(N-D_*)>MN/16\), retain classes of more than \(N/8\) pairs after using threshold \(D_*/2\). This also gives exact words, since \(2e<D_*/4\le N/8\). The same cross-pair proof gives spanning: any hyperplane missing all retained slopes would allow at most \((M/2)(N/8)=MN/16\) cross pairs, contrary to the promise. Try the possible integer thresholds \(1\le D\le\lfloor N/2\rfloor\) and use this new size cutoff. Test each output against the promise using its actual \(B(S)\) and \(e\). The correct threshold occurs in this list.

To show uniqueness, suppose two putative models pass this verification with actual minima \(D_1\le D_2\). Their pair partitions are the two observed distance-threshold partitions for \(D_1/2\) and \(D_2/2\), respectively. The first refines the second since those thresholds are nested. Take the classes of size more than \(N/8\) for the finer partition. In each model the endpoint pairs in any such class all have one slope and form a matching, whether or not the first class fills the corresponding second class. The ordinary-distance alignment and coordinate majorities on this same class subset are exact in both models, as both have \(2e_i<N/8\). Their normalized words for a common input origin are therefore identical. In the finer model they span, and their independent words also give a basis in the second model because the restricted slope evaluation map there is injective. The construction of the coordinates and form now applies to the same words and endpoint pairs in both models, giving the same output up to the unique affine isometry. This also gives the extension statement for isomorphic observations under the parameter-free promise.

## Asymptotically matching ambiguous observations

First fix \(\rho\in(1/4,1]\). Write \(V=V_0\oplus W\) where \(V_0\) has three hyperbolic pairs and dimension six, \(W=\mathbb F_{2^k}^2\) as a binary vector space, and the two summands are orthogonal for \(Q\). The quadratic form on \(W\) can be nondegenerate of either sign. Put \(L=2^k\), let \(T\) be any specified subset of \(\mathbb F_L\) of size \(\lfloor\rho L\rfloor\), and let
\[
                  A=\{(u,v)\in\mathbb F_L^2:uv\in T\},\qquad S=V_0\times A.
\]
A nonzero product has \(L-1\) representations and zero has \(2L-1\). Thus \(|A|=(L-1)|T|+L\mathbf1_{0\in T}=\rho L^2+O(L)\). Also every nontrivial linear character on \(W\) has a sum over \(A\) of magnitude at most \(L\sqrt{|T|}\). To verify this, write \(\psi(z)=(-1)^{\operatorname{Tr}(z)}\) for the trace character. Fourier expansion gives
\[
 \sum_{u,v}\mathbf1_T(uv)\psi(au+bv)
   = L^{-1}\sum_{t\in\mathbb F_L}\widehat{\mathbf1_T}(t)
                     \sum_{u,v}\psi(tuv+au+bv).
\]
For \((a,b)\ne(0,0)\), the term \(t=0\) vanishes. For \(t\ne0\), summing one variable forces the other to one value and gives inner modulus \(L\). Cauchy–Schwarz and character orthogonality give \(\sum_t|\widehat{\mathbf1_T}(t)|\le L\sqrt{|T|}\). A nontrivial character with nonzero restriction to \(V_0\) vanishes entirely on summation over \(S\). For the other characters, the bound just proved is multiplied by 64. Hence every hyperplane cut of \(S\) differs from balance by \(O(M^{3/4})=o(N)\), as claimed. This implies the extra promise \(B(S)(N-B(S))>MN/16\) for all large \(k\), since \(N/M\to\rho>1/4\).

The full-order nonlinear relabeling on the first three hyperbolic pairs acts in \(V_0\) and preserves the survivor set. Its two induced models disagree precisely between first-bit-toggled fibers of the same three-coordinate map, each fiber having size \(N/8\). The survivor disagreement graph is thus a union of four \(K_{N/8,N/8}\). Split each into two \(N/16\)-regular halves and take the corresponding entries from the two true models to produce one observed graph. It is within \(N/16\) flips at each vertex of each true model, and their survivor adjacency matrices differ. Since \(N\) is a multiple of 64, the regular halves have the specified integer degree. This produces ambiguity with the same survivor set, the same form type, and the same hyperplane balance in both explanations. At such densities the sufficient flip budget approaches \(N/16\), proving asymptotic sharpness of its constant.

At the endpoint \(\rho=1/4\), choose \(T\) to be a linear subspace of binary codimension two in \(\mathbb F_L\), with \(L\ge4\). Then
\[
                 N=16L^2+48L,\qquad M=64L^2,\qquad B(S)=8L^2.
\]
Indeed, the Fourier transform of \(\mathbf1_T\) is \(L/4\) on the four characters trivial on \(T\), and zero elsewhere. The nonzero linear sums over \(A\) have absolute value at most \(3L/4\) by the expansion above, and attain that bound when \(a\ne0,b=0\) because all three inner sums equal \(L\). Multiply by 64 to get the maximum hyperplane imbalance sum \(48L\) in \(S\). The product formula for \(|A|\) gives the stated order and balance. The parameter-free promise's cross-pair condition holds since \(B(S)(N-B(S))-MN/16=192L^3>0\). The decoder succeeds for \(e<L^2\), and the same switching construction gives ambiguity at \(e=L^2+3L\). Thus the erased fraction can tend exactly to \(3/4\) and the guaranteed and ambiguous flip counts are within \(O(\sqrt M)\) of one another there.

## Larger erasures with two public bounds

The same construction of the decoder permits smaller surviving densities if a lower balance \(D\) and a positive upper edge budget \(E\) are specified. Assume
\[
             B(S)\ge D>8E,\qquad e\le E,\qquad D(N-D)>ME.
\]
There is no requirement \(N>M/4\) in this version. Use distance threshold \(D/2\) and keep classes of more than \(2E\) pairs. They are exact, and the cross-pair proof shows their slopes span, since a hyperplane missing them would give at most \((M/2)(2E)=ME\) cross pairs. The rank of their exact words gives \(d\), so the decoder obtains the full order without an order interval. Because \(E\ge1\), the promise forces \(M<N^2/4\), and outputs of implausible rank can be rejected before enumerating coordinates. Verification and uniqueness use the same specified thresholds in both candidate models. In particular at any fixed survivor density \(\rho>0\) and hyperplane balance \(N/2-o(N)\), this permits a public edge budget asymptotic to any constant multiple of \(N\) with constant below \(\min(1/16,\rho/4)\).

These are written proofs. The accompanying [finite controls](check_balanced_decoding.py) check 16 full reconstructions in two dimensions and both signs, including eight trials with absent slopes. They also check two further reconstructions below quarter survivor density, and 14 exact finite-field product-set balance instances including two endpoint cases.
