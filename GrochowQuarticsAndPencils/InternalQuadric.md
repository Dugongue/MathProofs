# A high-rank internal quadratic factor removes a product

Let \(F\) be multilinear in four blocks over an algebraically closed field of any characteristic. Suppose it is the sum of three products of quadrics. If one of the six factors restricts on one block to a quadric of polar rank at least seven, then **\(F\) has ordinary partition rank at most two**. In particular, no factor in a minimal three-quadratic-product presentation of a strength-three \(F\) can have such a restriction.

Polar rank means the rank of \((u,v)\mapsto q(u+v)-q(u)-q(v)\); in characteristic two it is even. The argument specializes away the chosen product on a moving quadric. Its special fiber has no relation in the target multidegree. The determinant argument is adapted from the [strength-two proof](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/StrengthPartitionRank/StrengthTwoMultilinearForms.md).

The test also applies to \(\sum_{j=1}^6 c_jq_j\) whenever \(c_1c_4+c_2c_5+c_3c_6=0\), with the factors ordered as in the hyperbolic expression \(F=\sum_{j=1}^3q_jq_{j+3}\). A nonzero such coefficient covector is isotropic for the dual split quadratic form. Extend it to a hyperbolic basis of the dual six-space. In the corresponding expression for \(F\) it is one of the factors, so the same bound follows.

## The quadric and its linear sections

Write \(S\) for the polynomial ring on all blocks. Give weight zero to the distinguished block and weights \(1,5,25\) to the others. Write \(g_t\) for scaling a variable of weight \(w\) by \(t^w\). The total degree together with the weight determines the block multidegree in total degree at most four, by base-five expansion. Let \(\gamma=(1,1,1,1)\), of weight \(W=31\). Denote the chosen factor by \(q\), its restriction to the distinguished block by \(q_0\), and set
\[
 \mathcal A=k[[t]][X]/(g_t(q)),\qquad A=S/(q_0).
\]
The component \(A_\gamma\) is canonically \(S_\gamma\), since \(q_0\) is pure of degree two on one block. The same holds in every multidegree bounded by \(\gamma\).

The special ring \(A\) is factorial. Split off a hyperbolic pair from \(q_0\), writing it as \(ab+q'\) after a coordinate change. Such a pair exists over the algebraic closure, also in characteristic two: take an isotropic vector outside the polar radical, pair it to one with a second vector, and add a multiple of the first to make the second isotropic. The remaining polar rank is at least five. Both \(q_0\) and \(q'\) are irreducible, since the polar form of a product of linear forms has rank at most two. The element \(a\) is prime in \(A\), and inverting it solves for \(b\), giving a Laurent polynomial ring. Nagata's factoriality criterion gives the assertion.

Quotienting \(A\) by any two independent linear forms again gives a domain. In fact restriction to a codimension-two subspace lowers polar rank by at most four, leaving rank at least three. No new degree-one relations arise beyond the chosen linears. These statements apply to mixed linears as well.

Degree pieces of \(\mathcal A\), and of its quotient by two moving linear forms with independent reductions, are free over \(k[[t]]\). To see this, first eliminate the two linears by a coordinate change with unit determinant, when they are present. The remaining defining quadratic has nonzero reduction. Choose a direction where that reduction has nonzero value and use it as a coordinate axis. After division by a unit the relation is monic quadratic in that coordinate, so division gives a free graded basis. These quotients have the special fibers obtained by setting \(t=0\); their special fibers are domains. Thus orders of nonzero elements add under multiplication, and division of an element with zero reduction by \(t\) is well defined.

## Weighted normalization

We may assume \(F\ne0\). On \(\mathcal A\) the distinguished product vanishes, so \(\det M(t)=t^W F\) for a two-by-two matrix of the four remaining scaled quadrics, with one sign chosen for the determinant. Divide a row by \(t\) whenever its reduction is zero. If the two reduced rows are proportional over \(k\), cancel a row by constant subtraction before dividing. Do the same for columns. Write \(r_i,c_j\) for the accumulated shifts. An entry is \(t^{-r_i-c_j}g_t(f_{ij})\) in \(\mathcal A[t^{-1}]\) for an ordinary quadric \(f_{ij}\), and its nonzero reduction has weight \(r_i+c_j\). For this weight statement act by scaling the variables with a scalar \(s\) to their block weights and sending \(t\) to \(s^{-1}t\). This fixes every \(g_t(f)\) and preserves the relation. Thus proportional rows with a shared nonzero column have equal row shifts, and cancellation preserves the entry formula. The column argument is identical.

Each division lowers the determinant exponent \(N=W-\sum r_i-\sum c_j\) by one. The reduction of \(F\) is nonzero by the multidegree observation, so integrality forces \(N\ge0\). We finish with two independent rows and two independent columns over \(k\) after reduction. If \(N=0\), every nonzero determinant product has total degree four and weight \(W\); its entries are block-homogeneous. The two partition products lift directly to \(S\) in the multidegrees bounded by \(\gamma\). This proves the claim in this case.

## The rank-one leading matrix

For \(N>0\), the matrix of reductions has rank one over the fraction field of \(A\). By factoriality, write it \(uv^\mathsf T\) over \(A\): divide a nonzero column by the gcd of its entries, leaving a primitive vector whose polynomial multiples give the other columns. The vectors can be chosen homogeneous and their degrees sum to two. Constant degree on either side would make the reduced rows or columns dependent over \(k\); consequently each consists of two independent linear forms. Their entries are individually block-homogeneous because their products are, by additivity of the extreme degree in each block in a domain.

Lift \(u,v\) to moving linear vectors \(u(t),v(t)\). Whenever their outer product agrees with \(M(t)\) modulo \(t^m\), write \(E\) for the reduction of \(t^{-m}(M(t)-u(t)v(t)^\mathsf T)\). Initially \(m=1\). The degree-\(m\) coefficient of the determinant is
\[
 D(E)=u_2(E_{11}v_2-E_{12}v_1)-u_1(E_{21}v_2-E_{22}v_1).
\]
This calculation works over the moving quotient since the determinant of every outer product vanishes exactly. At \(m=N\) it follows that \(F\) modulo \(q_0\) belongs to \((u_1,u_2)\). Taking the component of degree \(\gamma\) gives two block slices, which lift to \(S_\gamma\).

For \(m<N\), \(D(E)=0\). With \(v^\perp=(v_2,-v_1)^\mathsf T\), coprimality of the independent linear entries of \(u\) gives \(Ev^\perp=u h\) for a quadric \(h\). If their linear spans differ, one entry of \(u\) survives modulo \((v_1,v_2)\). The domain property there implies \(h\in(v_1,v_2)\). Whenever this membership holds, express \(h=a^\mathsf T v^\perp\) with \(a\) linear. Each row of \(E-ua^\mathsf T\) is a polynomial multiple of \(v^\mathsf T\), by coprimality, so \(E=ua^\mathsf T+bv^\mathsf T\) with \(b\) linear. Lift these linear corrections and add \(t^m b,t^m a\) respectively to \(u(t),v(t)\), increasing the order of agreement.

If the initial spans agree, first make a constant invertible column change so \(u=v\); this only scales the determinant by a nonzero constant \(c\). The sole remaining case is \(h\notin(u_1,u_2)\). For the matrix \(J\) with rows \((0,-1),(1,0)\), one has \(Ju^\perp=u\); thus \(E=hJ+b u^\mathsf T\) by the same coprimality. In the quotient by the two moving entries of \(u(t)\), the leading term of the matrix is now \(t^m\bar h J\), where the bar denotes reduction modulo \((q_0,u_1,u_2)\). Its determinant has order \(2m\) there and leading coefficient \(\bar h^2\ne0\). It also equals \(ct^N F\). Hence \(N>2m\) is impossible. If \(N=2m\), then \(c\bar F=\bar h^2\ne0\) in this block-graded domain. A square homogeneous in each block must have an even degree in each block, by the highest- and lowest-degree argument; this contradicts \(\gamma\). If \(N<2m\), then \(\bar F=0\). It follows again that \(F\) in \(A\) belongs to the two block linears, and that two slices lift to \(S\).

Every absorbed correction increases \(m\), so the alternatives exhaust the determinant calculation. This proves the rank-two bound. It leaves open low-rank, nonzero internal restrictions in a general strength-three presentation. The argument above is a written proof.
