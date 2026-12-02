# One prescribed value of a two-output pairing

Let U and V be integral lattices. Fix B from U × V to an integral lattice of rank two. Each edge ij demands the single vector equality B(u_i,v_j) = c_ij. All reductions in this note preserve that syntax. Coefficients and bases describing B are fixed. Complexity is measured in the graph and the binary target coordinates.

## Pinning and restricting the two input lattices

Quotient U and V by their common left and right radicals. These are saturated kernels of integral linear maps. Integral vectors in the quotient lift, and the equality on every edge is preserved in both directions. Work in these quotient lattices.

Choose bases e_i and f_j. Introduce one vertex a_i on the left for each e_i and one vertex b_j on the right for each f_j. Prescribe the complete table B(a_i,b_j) = B(e_i,f_j). Then every solution has a simultaneous change of integral coordinates preserving B which sends these vertices to the chosen bases.

Indeed, let P and Q have the columns a_i and b_j. The table gives B(Px,Qy)=B(x,y) on the whole lattices. Rational nondegeneracy on each side shows that P and Q are rationally invertible. The injection x ↦ B(x,–) into a rational matrix space has a rational linear left inverse. Choose a common denominator h for it in the fixed bases. For every positive integer k the map B(P^(-k)x,–)=B(x,Q^k–) is integral for integral x, so hP^(-k) is integral for all k. Taking determinants gives |det P|^k ≤ h^(rank U). Hence P is unimodular, and the same proof applies to Q. Acting on all vertices by their respective inverses normalizes the table. This argument is also the frame lemma in the project's proof of Manin's conjecture. [Integral frame argument](https://github.com/Dugongue/MathProofs/blob/445a836/BilinearDiophantineUndecidability/PROOF.md)

One can now name **any fixed test vector** by a new vertex whose pairings against the entire opposite frame are specified individually. Nondegeneracy implies uniqueness. Given finite lists of rational test vectors S ⊂ V_Q and H ⊂ U_Q, clear denominators and pin those vectors. Restrict every variable on the left by zero edges to S, and every variable on the right by zero edges to H. The resulting variable lattices are exactly

    U' = U ∩ {x : B(x,S)=0},       V' = V ∩ {y : B(H,y)=0}.

Consequently every one-value instance for the restriction B on U' × V' reduces to one for B. The overhead is linear since all test lists depend only on B. If all restricted values lie on a rational output line, choose its primitive integral generator. The coefficient of this generator defines an ordinary scalar integral pairing on the actual lattices U' and V'. Its elementary divisors are computed on bases of these intersections. In particular a restriction of scalar rank at least three implies computably enumerable completeness by the scalar theorem. Rank two implies NP-hardness. Positive instances can always be enumerated over the integral vertex vectors. This argument permits finite-index gluing of lattices in rational coordinates.

## A regular pencil of sufficiently large degree

Assume a rational output change puts the two forms in the shape

    B(x,y) = (⟨x,y⟩, ⟨x,Ty⟩),

where the first pairing is perfect over Q and T ∈ End(V_Q). The statement is invariant under rational output changes, since the line test above uses the primitive generator in the original output lattice. Suppose there is an s-dimensional rational subspace Y with Y, TY, T²Y in direct sum and each of dimension s. Then the one-value problem contains a scalar restriction of rank exactly s.

Pin right test vectors spanning TY. The variable row space is X = (TY + T²Y)^⊥ with annihilator in the perfect pairing. For the variable columns, pin left test vectors spanning H = (Y + TY)^⊥. The permitted columns z satisfy z,Tz ∈ Y + TY. Write z = u + Tv with u,v ∈ Y. Since Tu ∈ TY, the condition on Tz implies T²v ∈ Y + TY. Directness and injectivity on Y give v = 0. Conversely every z ∈ Y is allowed. Thus the permitted column space is exactly Y. The second form vanishes on X × Y, and the first has rank s there because Y ∩ (TY + T²Y) = 0. The integral intersections span the rational spaces, proving the assertion.

If the minimal polynomial of T has degree at least 3s, rational canonical form gives a vector w whose first 3s consecutive iterates are independent. Take Y spanned by w,T³w,…,T^(3s−3)w. In particular **degree at least nine implies computably enumerable completeness**, and degree at least six implies NP-hardness. Three independent length-three chains also suffice whether or not the minimal polynomial has degree nine. This condition is effective by direct rational linear algebra when chains are supplied. The degree test alone is computable by finding the minimal polynomial. A regular square pencil admits a rationally invertible combination by evaluating its nonzero determinant polynomial on rational pairs. [Shitov's rank-three completion reduction](https://arxiv.org/abs/1611.01559)

## Independent columns with a shared row factor

For any scalar integral pairing D take

    B(x,(y,z)) = (D(x,y), D(x,z)).

One-value feasibility for B and for D are polynomial-time many-one equivalent. Split each right vertex into two scalar columns, assigning its two labels to the two columns on each incident edge. The column unknowns are independent, while the row vertices are shared. Conversely replace each scalar target c by (c,0) and extend a scalar solution by zero second columns. The same equivalence holds when it is the right factor that is shared. The scalar theorem therefore gives P at rank at most one, NP-completeness at rank two, and computably enumerable completeness in every higher rank. This includes any unequal elementary divisors of D.

A closely related mixed orientation construction has s independent scalar slots. In slot l either the row coordinate x_l is shared and the right coordinates are y_l,z_l, or the column coordinate y_l is shared and the left coordinates are x_l,w_l. Assume all these coordinates are independent integers. Let each first component be d_l x_l y_l and its second component d_l x_l z_l or d_l w_l y_l respectively, summed over slots, with all d_l nonzero. Prescribing (c,0) reduces scalar feasibility for diag(d_l) to the two-output problem. In every solution projection gives the scalar witness, and any scalar witness lifts by setting all w_l,z_l to zero. Thus any such mixed construction with s ≥ 3 is computably enumerable complete.

## Singular Kronecker blocks

For the integral block L_k of size k × (k+1), k ≥ 1, use the standard coordinates

    B(x,y) = (Σ x_i y_i, Σ x_i y_(i+1)).

This is the right singular Kronecker block up to the order and signs of the two slices. The transpose interchanges the two vertex sets. [Kronecker block conventions, Theorem 2.1](https://gauss.uc3m.es/fdopico/papers/laa2016-4.pdf)

Put m = ⌊(k+2)/3⌋. Restrict row variables to positions I = {1,4,…,3m−2}. For each gap between retained positions t and t+3, pin the test column e_(t+2). Its two zero outputs kill exactly the two gap coordinates. In a trailing gap of length one pin e_(k+1), killing row k. In a trailing gap of length two pin e_k, killing rows k−1 and k. The coordinates left free are exactly those in I. The pairs of column coordinates y_i,y_(i+1) for i ∈ I are disjoint, and each can be chosen independently. This restriction is the shared-row construction with m slots and unit coefficients. Consequently **L_k is NP-hard for k ≥ 4 and computably enumerable complete for k ≥ 7**. L_1 is in P.

More generally take an **integral** direct sum of such blocks of arbitrary sizes and orientations, optionally multiplying each block by its own nonzero integer. Pin within each block as above, transposing the pins for transposed blocks. Each retained row or column contributes a slot in the mixed orientation construction. If the sum of the numbers ⌊(k+2)/3⌋ is at least three, the one-value problem for the entire sum is computably enumerable complete. If the sum is two it is NP-hard. Extra common-radical coordinates do not affect these conclusions. Further integral direct summands can be suppressed by pinning zero-edge tests against a basis of the complementary left and right spaces after removing their radicals. The block statement uses integral direct-sum coordinates; a rational Kronecker decomposition by itself can leave congruence conditions between distinct slots.

All completeness claims in this note refer to decision problems on the full variable-size bipartite input. The thresholds for a single L_k are sufficient. The note gives no exact decidability threshold for L_2 through L_6. The proofs use the project's scalar Smith classification and its unweighted rank-two completion theorem. [Binary-label rank-two certificate](https://github.com/Dugongue/MathProofs/blob/4722427d389c0a47de59feb5c253af5d3d6e1a1c/ManinAIFrontiers/completion/BinaryEncodedLabels.md)
