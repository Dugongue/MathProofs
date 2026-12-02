# Exact Polynomial Calculus degree for simultaneous matrix similarity

Fix a field \(F\), a positive dimension \(n\), and two ordered tuples \(A=(A_1,\ldots,A_m)\) and \(B=(B_1,\ldots,B_m)\) in \(M_n(F)\). Consider the ordinary Polynomial Calculus (PC) system \(XA_i=B_iX\) for all \(i\), together with \(XY=YX=I_n\). The tuple entries may be arbitrary. All unknowns are entries of \(X,Y\), and degree is the largest actual total degree of a proof line.

## Theorem

Over an algebraic closure \(K\) of \(F\), view the tuples as modules \(M,N\) over \(K\langle x_1,\ldots,x_m\rangle\), with the displayed matrices specifying the actions. Let \(a_U,b_U\) be the multiplicities of indecomposable type \(U\) in their Krull–Schmidt decompositions. If the multiplicities agree, no refutation exists. Otherwise, write \(H=\{X\in M_n(F):XA_i=B_iX\text{ for every }i\}\). The minimum degree is two exactly when some \(C,D\in M_n(F)\) satisfy
\[
 XC=DX\quad(X\in H),\qquad \operatorname{tr}C\ne\operatorname{tr}D.
\]
If the test fails, the minimum is \(\max\{3,\min_{U:a_U\ne b_U} d_U\}\). Writing \(r=\min(a_U,b_U)\) and \(g=|a_U-b_U|\), the value \(d_U\) is \(0\) for \(r=0\), \(2\) for \(r>0\) in characteristic zero, and \(\min(r+2,2p^{v_p(g)})\) for \(r>0\) in characteristic \(p>0\).

For commuting triples with unequal annihilator ideals in \(F[x_1,x_2,x_3]\), a polynomial relation of degree at most \(n\) and at most \(n+1\) monomials witnesses a degree-two refutation. It can be found in polynomially many field operations from lists of at most \(3n\) relations per input.

## Exact degree proof

The one-matrix result supplies the rectangle formula \(d_U\) for independent rectangular matrices \(P,Q\) with \(PQ\) and \(QP\) both constrained to identities of different dimensions. It also supplies the disjoint-system lemma. A union on disjoint variables has minimum refutation degree equal to the minimum among its components, with cancellations that lower the degree allowed. [Rectangular inverse formula and disjoint-system lemma](https://github.com/Dugongue/MathProofs/blob/49b403aaa638d5456774ed5aa18eb171040060e5/GeneralCongruenceSparseConjugacy/ConjugacyDegree.md)

Bounded-degree derivability descends under field extension. For fixed degree \(d\) iterate the following operation starting from the span of axioms of degree at most \(d\). Intersect with polynomials of degree at most \(d-1\), adjoin all variable multiples, and take their span together with the preceding space. The operations commute with extension of scalars and stabilize in finite dimension. Thus membership of one descends. Independent constant basis changes on \(M,N\) induce homogeneous linear substitutions, preserving bounded derivability in both directions because multiplication by a linear form can be simulated by a sum of variable multiplications.

In indecomposable coordinates, specialize the components of \(X,Y\) between copies of the same type to scalar matrices tensored with \(\operatorname{id}_U\). Fix the scalar matrices to identities on types of equal multiplicity. Specialize between different types to zero. All intertwiner equations vanish, and each nonzero inverse equation is part of the corresponding type's rectangle, including a nonzero constant if a type is missing. The substitution sends every variable to a variable or constant and cannot increase degree. Different rectangles use disjoint variables. This proves the lower bound \(\min d_U\). Equal multiplicities give an invertible intertwiner and hence a solution.

For the upper bound the identity
\[
 A_iY-YB_i=Y(XA_i-B_iX)Y+(I-YX)A_iY+YB_i(XY-I)
\]
derives every reverse intertwiner equation in degree three. Project \(X\) onto \(\operatorname{Hom}(M,N)\) and \(Y\) onto \(\operatorname{Hom}(N,M)\) by linear maps. The entries of each error are linear combinations of its respective intertwiner equations, so substituting the projections into the inverse equations costs degree at most three.

There is a multiplicative \(K\)-linear map
\[
 \operatorname{End}(M\oplus N)\longrightarrow\prod_U M_{a_U+b_U}(K).
\]
It takes a block between identified copies of \(U\) to its residue in the local ring \(\operatorname{End}(U)\) modulo the radical and kills blocks between inequivalent types. The local ring follows from Fitting's lemma. Its residue division algebra is \(K\) because it is finite-dimensional over \(K\) and \(K\) is algebraically closed. Composing maps from one indecomposable to an inequivalent one and back gives a nonunit, since a unit composition would split a summand. This verifies multiplicativity. The projections of the two corner identities are the respective ordinary identities. Use linear coordinate functionals of this map, extended to all matrices, on the projected inverse equations. For each type these yield its rectangle equations in homogeneous linear forms. The corresponding optimal rectangle proof can now be simulated in degree \(\max(3,d_U)\). In a missing-type corner this directly gives a constant.

In degree two, the span of usable axioms and all variable multiples of the linear intertwiner equations contains all consequences unless it already refutes the system. Indeed its degree-one part lies in the original linear span. The inverse equations have only bidegrees \((1,1),(0,0)\) in \(X,Y\), and the variable multiples have \((2,0)\) or \((1,1)\), so cancellations produce no new linear lines. Degree one alone cannot refute homogeneous equations.

A scalar combination of inverse equations has the form \(\operatorname{tr}(C(YX-I))-\operatorname{tr}(D(XY-I))\). Its bilinear part is \(\operatorname{tr}(Y(XC-DX))\). It is cancellable by variable multiples of the linear axioms precisely when its restriction to \(X\in H\) vanishes for all \(Y\). For the reverse implication, each coefficient of \(Y\) belongs to the annihilator of \(H\), which is the span of the linear axioms. By nondegeneracy of the matrix trace pairing, vanishing is equivalent to \(XC=DX\) for all \(X\in H\). The surviving constant is \(\operatorname{tr}D-\operatorname{tr}C\). This proves the degree-two criterion and the exact formula.

## Commuting triples

For a commuting tuple \(T\) set \(a=\dim_F F[T]\). Select a monomial basis \(S\) by greedily evaluating the monomials in graded lexicographic order. The set \(S\) is an order ideal of monomials. If a monomial is skipped, its evaluation is a linear combination of earlier evaluations. Multiplying this identity by another monomial preserves the strict order, so every multiple of a skipped monomial is skipped. Every element of \(S\) has degree at most \(a-1\), since each chain of divisors lies in \(S\).

For every \(s\in S\) and variable \(x_j\) with \(x_js\notin S\), retain the relation obtained by subtracting from \(x_js\) its unique evaluated expansion in \(S\). These at most \(ma\) relations generate the annihilator ideal. Modulo their ideal, induction on the factors expresses every monomial in \(S\), by replacing each variable times a basis monomial using a retained relation when needed. A resulting combination of \(S\) has zero evaluation precisely when every coefficient is zero.

Lin's Gerstenhaber theorem gives \(a\le n\) for three commuting matrices over every field. Thus degree \(n-1\) suffices for the basis search and degree \(n\) for the relations. The number of candidate monomials in three variables through that degree is polynomial in \(n\), and each retained relation has at most \(n+1\) monomials. If two annihilator ideals differ, some retained relation \(f\) from one list fails at the other tuple. Each entry of \(Xf(A)-f(B)X\) is a scalar combination of forward intertwiner equations, by telescoping products one generator at a time. If \(f(A)=0\) and \(f(B)\ne0\), a nonzero row \(r\) of \(f(B)\) gives \(rX=0\). Derive the \(j\)-th entry of \(rXY=r\) from \(XY=I\) for any \(r_j\ne0\). The \(Y\)-multiples of \(rX=0\) give \(r_j=0\) in degree two. If \(f(B)=0\) and \(f(A)\ne0\), multiply the relation \(Xf(A)=0\) by using \(YX=I\) and a nonzero column of \(f(A)\). This gives the same bound. [Lin's theorem](https://hexagonmath.org/2611.01040v1) · [Pinned Left to Solve formalization](https://github.com/lefttosolve2/open-math-agents/blob/1167103595f12c3b1cb03036d8aea0c871919363/proofs/Gerstenhaber.finrank_adjoin_triple_le.lean)

The main theorem generalizes the one-matrix result to arbitrary simultaneous similarity systems. The compact three-generator certificate uses the imported dimension bound and does not require a matrix decomposition. Both results are written proofs. The exact-degree calculation uses the prior written rectangular inverse theorem. [Original one-matrix question](https://arxiv.org/html/2305.19320#S7.SS3)
