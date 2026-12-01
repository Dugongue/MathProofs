# Polynomial Calculus under changes of coefficient algebra

Let PC mean ordinary Polynomial Calculus over a field \(k\), with its usual total degree. All matrix equations below stand for their scalar coordinate equations over \(k\). We include the two inverse equations and specify separately when we also include a reverse intertwiner. The degree of a satisfiable system is taken to be infinity. A linear substitution simulates a PC proof within its original degree once the substituted axioms have been derived. Multiplication by a linear form is implemented by scalar combinations of multiplications by single variables. Replacing linear coordinates in a degree-at-most-two polynomial costs degree at most \(\max(2,d+1)\) when the discarded linear coordinates have derivations of degree \(d\).

## P1. Exact restriction of scalars for module-valued quiver representations

**Theorem.** Let \(R\) be a finite-dimensional associative unital \(k\)-algebra, possibly noncommutative. Let \(A,B\) be representations of a finite labelled quiver by finite-dimensional right \(R\)-modules and \(R\)-linear arrows. At vertex \(v\) use coordinates on \(\operatorname{Hom}_R(A_v,B_v)\) and \(\operatorname{Hom}_R(B_v,A_v)\) for \(X_v,Y_v\). The system has forward arrow equations \(X_t A_a=B_a X_s\) and both inverse equations. Form a quiver over \(k\) by restricting scalars and adding a loop at each vertex for right multiplication by every member of a fixed \(k\)-basis of \(R\). Use unconstrained field-linear \(X_v,Y_v\), forward arrow and loop equations, and both inverse equations. If the two systems have degrees \(D_R,D_k\), then
\[
 D_R\le D_k\le\max(4,D_R).
\]
The two degrees agree whenever \(D_R\ge4\). If reverse equations for just the new loops are supplied in the field system, then \(D_R\le D_k\le\max(2,D_R)\), so the degrees agree for every instance of ring degree at least 2. These results hold with the scalar field equations when \(k\) is finite.

**Proof.** A field-linear map is in the specified \(R\)-linear Hom space precisely when it satisfies the loop equations, by linearity in the basis of \(R\). Substituting the coordinate embeddings of both Hom spaces makes the loop equations zero and sends the remaining field axioms to the original axioms, up to fixed linear combinations. The original arrow and inverse coordinates can be taken in their respective Hom spaces, or in the ambient field-linear matrix spaces, because a fixed coordinate map and its left inverse convert the two presentations. This proves the lower bound.

Choose a linear projection onto each \(R\)-linear Hom space. The components of \(X-\pi X\) are linear combinations of forward loop equations. At a vertex write \(P,Q\) for the loop matrices at the source and target. The reversed linear equation follows in degree 3:
\[
 P Y-Y Q
 =Y(XP-QX)Y-(YX-I)PY+YQ(XY-I).
\]
Consequently the components of \(Y-\pi'Y\) follow in degree 3, or in degree 1 if reverse loops are supplied. Replacing the coordinates in the two inverse equations in degree 4 yields the projected inverse equations. Projecting forward arrow equations only costs degree 1. With the reverse loops supplied both types of linear error cost degree 1, so the simulation needs a degree cap of only \(\max(2,D_R)\). This floor can matter. For \(R=k\times k\) and a single vertex with the two different one-dimensional simple modules, the ring Hom spaces are both zero and an inverse equation is the constant \(-1\). In the field system the scalar variables vanish by loop equations. The contradiction still needs a quadratic inverse equation, because the linear equations alone are homogeneous. The proof gives the same conclusions with finite-field equations: under any linear coordinate change over \(\mathbb F_q\), \(l^q-l\) is a linear combination of the original coordinate field equations. ∎

## P2. Frobenius scalarization of matrix-tuple congruence

**Theorem.** Let \(R\) be a finite-dimensional commutative unital \(k\)-algebra with a \(k\)-linear \(\lambda:R\to k\) for which \((u,v)\mapsto\lambda(uv)\) is nondegenerate. Let \((A_i),(B_i)\) be labelled tuples of square matrices over \(R\) of equal dimension. Assume \(A_0,B_0\) invertible. Write \(D_R\) for the PC degree of \(X^{\mathsf T} B_i X=A_i\), \(XY=YX=I\) over the \(k\)-coordinates of \(R\). On \(R^n\) considered as a \(k\)-space, replace every form \(M\) by the scalar form \(\Gamma(M)(u,v)=\lambda(u^{\mathsf T}Mv)\). For each \(k\)-basis member \(a\) of \(R\), add the labelled form pair \(\bigl(\Gamma(A_0)L_a,\Gamma(B_0)L_a\bigr)\), where \(L_a\) is multiplication by \(a\). If \(D_k\) is the PC degree of the resulting field congruence problem with both inverse axioms, then
\[
 D_R\le D_k\le \max(4,D_R).
\]
These systems are equisatisfiable over any field extension of \(k\). The degree bounds also hold with the scalar field equations over a finite field.

**Proof.** Fix bases and let \(H\) be the nonsingular matrix of \((u,v)\mapsto\lambda(u^{\mathsf T}v)\). If \(\rho(M)\) is the matrix of multiplication by \(M\) on \(R^n\), then \(\Gamma(M)=H\rho(M)\). The map \(\Gamma\) is injective. For any ring-linear \(P\),
\[
 \rho(P)^{\mathsf T}\Gamma(M)\rho(P)=\Gamma(P^{\mathsf T} M P).
\]
The same formula holds for a matrix with indeterminate ring coefficients. The conversion \(\rho\) handles multiplication and both inverse equations. Moreover \(\Gamma(M)L_a=\Gamma(Ma)\). Substitution of the ring coordinates therefore sends every field axiom to a fixed linear combination of ring axioms, which gives the lower degree bound and one direction of the solution statement.

For the reverse transfer, put \(C=\Gamma(A_0)\) and \(B=\Gamma(B_0)\). We have \(B L_a=L_a^{\mathsf T}B\) and \(CL_a=L_a^{\mathsf T}C\) by commutativity in \(R\). Subtract the base congruence line multiplied on the right by \(L_a\) from the corresponding marked line. Its result is \(M=X^{\mathsf T}B(L_a X-XL_a)\). Thus
\[
 L_aX-XL_a
 = B^{-1}Y^{\mathsf T}M
 - B^{-1}(XY-I)^{\mathsf T}B(L_aX-XL_a)
\]
is a degree-3 PC derivation of ring linearity for \(X\). The identity
\[
 X^{\mathsf T}B-CY=(X^{\mathsf T}BX-C)Y-X^{\mathsf T}B(XY-I)
\]
gives the linear equation \(Y=C^{-1}X^{\mathsf T}B\) in degree 3. The map \(X\mapsto C^{-1}X^{\mathsf T}B\) sends ring-linear maps to ring-linear maps. Indeed its commutator with \(L_a\) is \(C^{-1}(X^{\mathsf T}L_a^{\mathsf T}-L_a^{\mathsf T}X^{\mathsf T})B\), with the order corresponding to \(Y L_a-L_aY\). This expresses each coordinate of the requisite commutator for \(Y\) as a fixed linear combination of the derived degree-3 equations.

Project both matrices onto the space of ring-linear maps, which is \(\rho(\operatorname{Mat}_n(R))\), and replace the original field variables by the projected coordinates. The linear projection errors follow from the commutator equations. Degree 4 suffices to derive the projected quadratic equations. The left inverses of \(\Gamma\) and \(\rho\) extract the ring-coordinate axioms. This proves the upper bound. The projection errors vanish at any solution of the field system, so its projected solution recovers an actual ring congruence. The pairing stays nondegenerate and the calculations remain valid after field extension. The finite-field substitution observation from P1 applies here. This theorem applies, for example, to \(R=k[t]/(t^s)\) with \(\lambda\) the coefficient of \(t^{s-1}\) and to tensor products of such algebras. It also permits singular and nonsymmetric forms at every label other than the invertible anchor. ∎

## P3. Degree transfer to an extension quiver for square-zero deformations

**Theorem.** Let \(Q\) be a finite labelled quiver, \(R=k\oplus M\) a finite-dimensional commutative square-zero extension with \(M^2=0\), and \(A,B\) two representations on free \(R\)-modules. Assume their reductions have been identified with the same semisimple representation \(S=\bigoplus_i S_i\otimes k^{m_i}\), where the \(S_i\) are pairwise nonisomorphic simple \(kQ\)-modules and \(\operatorname{End}_Q(S_i)=k\). From the deformations one can construct two representations \(E(A),E(B)\) on the spaces \(k^{m_i}\) of a finite labelled quiver, using linear algebra over \(k\). For the forward-intertwiner and two-inverse encodings the respective degrees \(D_R,D_E\) satisfy
\[
 D_E\le D_R\le\max(4,D_E).
\]
With forward and reverse intertwiner equations in both systems, the degrees agree. The systems are equisatisfiable, also after base-field extension. The bounds remain valid with scalar field equations over a finite field.

**Proof.** Write \(S_a\) for a residual arrow. For each pair \((j,i)\) consider the linear map
\[
 d_{ij}:\bigoplus_v\operatorname{Hom}_k((S_j)_v,(S_i)_v)
 \longrightarrow\bigoplus_{a:s\to t}\operatorname{Hom}_k((S_j)_s,(S_i)_t),
 \qquad (dZ)_a=Z_t (S_j)_a-(S_i)_a Z_s .
\]
Choose a complement \(C_{ij}\) to its image in the arrow space and a basis for that complement. Choose a basis of \(M\). For each basis direction of \(M\) and each pair \((j,i)\), project the perturbations of \(A,B\) onto \(C_{ij}\), with the multiplicity matrices as coefficients. Under the fixed direct sum, the residual deformation differential is the direct sum of the maps \(d_{ij}\) tensored with \(\operatorname{Mat}_{m_i\times m_j}(k)\). A change of basis \(I+Z\) with coefficients of \(Z\) in \(M\) changes an arrow perturbation by exactly \(dZ\). Choose independent such changes for \(A,B\), making each perturbation equal to its complement representative. These changes of basis induce invertible linear substitutions of all intertwiner and inverse coordinates, preserving PC degrees.

Add an arrow \(j\to i\) for each chosen basis position of \(M\otimes_k C_{ij}\). Its matrices in \(E(A),E(B)\) are the corresponding coefficients in the complement representatives. At the level of residual matrices, Schur's lemma says all endomorphisms of \(S\) are uniquely \(\bigoplus_i I_{S_i}\otimes P_i\). Projection to this space costs degree 1 on the forward variables \(X_0\), because residue forward equations linearly cut out the space. For \(Y_0\) the analogous projection costs degree 3 by the identity of P1 in rectangular form, with \(Y_t,X_t\) on the target side and \(X_s,Y_s\) on the source side, or degree 1 when reverse equations are supplied.

After projecting \(X_0\), the coefficient of a direction \(\eta\in M\) in each forward ring equation is
\[
 (X_{0,t}A_{1,a}-B_{1,a}X_{0,s})+(dX_1)_a.
\]
Project onto the complement. The \(dX_1\) part vanishes, while the remaining coefficient at the arrow \(j\to i\) is exactly \(P_i E(A)_a-E(B)_aP_j\). The same calculation with reversed input applies to reverse equations when supplied. After projection of \(X_0,Y_0\), residue inverse axioms give both inverse families on the multiplicity spaces. Extract an entry along any nonzero vertex coordinate of \(S_i\) to read each matrix entry. The highest cost is replacing a quadratic factor using a linear error of degree 3; hence \(D_R\le\max(4,D_E)\). With reverse equations supplied, both linear errors have degree 1 and the derivation is degree-exact.

Conversely, substitute \(X_0=\bigoplus_i I_{S_i}\otimes P_i\) and similarly for \(Y_0\), with zero positive-order parts of \(X,Y\) in the chosen gauges. Residue arrow equations vanish, first-order equations are fixed linear combinations of the new arrow equations, and the two ring inverse families become repetitions of the multiplicity inverse equations. This gives \(D_E\le D_R\). The same two maps on solutions prove equisatisfiability. All homogeneous linear kernels and chosen complements used in the proof commute with extension of the ground field, which proves the base-change claim. Finite-field equations behave as in P1. In particular, if the characteristic is zero and the deformations are geometrically nonisomorphic, the characteristic-zero quiver bound gives polynomial-size degree-at-most-4 refutations over any fixed finite-dimensional square-zero coefficient algebra under the split semisimple residue hypothesis. This inference uses the existing quiver bound, while the transfer proof above supplies the required coefficient-system derivation. ∎

The coefficient-coordinate proof systems build on [Galesi, Grochow, Pitassi and She, On the Algebraic Proof Complexity of Tensor Isomorphism](https://arxiv.org/abs/2305.19320), especially Open Question 7.3, and the existing [MathProofs degree-three quiver argument](https://github.com/Dugongue/MathProofs/tree/main/MatrixIsomorphismPC). Isomorphism over coefficient rings is studied in [Grochow, Qiao, Stange and Sun, Part V](https://opus.lib.uts.edu.au/rest/bitstreams/37685156-7657-483d-a63e-685b39abbb1f/retrieve). The three main theorems here have written proofs. Publication priority is unverified.
