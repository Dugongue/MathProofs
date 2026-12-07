# A determinant test for central simple multiplication tensors

Let \(k\) be a number field given by an explicit power basis. There is a deterministic polynomial-time many-one reduction from isomorphism with prescribed mode determinants to ordinary tensor isomorphism over \(k\) on all tensors ordinarily equivalent to multiplication tensors of central simple \(k\)-algebras. This class is deterministically recognizable in polynomial time. No multiplication table, ordinary transporter or étale generator needs to accompany the input. For actual multiplication tensors, the determinant-one test reduces to equality of one scalar computed from each multiplication table, followed by the ordinary comparison.

## Canonical volume and its computation

For \(A\) of degree \(d\), write \(\dim_k A=d^2\). Call \(u\in A\) a maximal étale generator when its minimal polynomial is separable of degree \(d\). Such an element is diagonalizable with \(d\) distinct eigenvalues over a splitting field containing its eigenvalues. Put \(E=k[u]\) and
\[
\beta_u(y,z)=\operatorname{Trd}_{A/k}\big(u(yz-zy)\big).
\]
This is an alternating form, including in characteristic two. Its radical is \(E\). Indeed after diagonalizing \(u\), the only nonzero pairs of off-diagonal matrix units are
\[
\beta_u(E_{ij},E_{ji})=\lambda_i-\lambda_j\qquad(i<j).
\]
All diagonal matrix units lie in the radical, and the off-diagonal part is nondegenerate.

Order the diagonal units first, then the consecutive pairs \(E_{ij},E_{ji}\) for \(i<j\) in lexicographic order. Let \(\Omega_{\rm mat}\) be the volume form taking value one on this basis. It is preserved by conjugation: left multiplication by a matrix \(P\) has determinant \((\det P)^d\), and right multiplication by \(P^{-1}\) has determinant \((\det P)^{-d}\). Over a splitting field every automorphism of the matrix algebra is inner. Thus the pullback of \(\Omega_{\rm mat}\) along a splitting isomorphism is independent of that isomorphism.

For a list \(y_1,\ldots,y_{d(d-1)}\) giving a basis modulo \(E\), define a \(k\)-volume form by
\[
\Omega_A(1,u,\ldots,u^{d-1},y_1,\ldots,y_{d(d-1)})
  =(-1)^{d(d-1)/2}\operatorname{Pf}\big(\beta_u(y_i,y_j)\big).
\]
The formula is independent of the choice of this quotient basis by the change-of-basis law of the Pfaffian. To check independence of \(u\), work over a splitting field and diagonalize \(u\) by an inner conjugation. For the ordered off-diagonal pairs, the Pfaffian is \(\prod_{i<j}(\lambda_i-\lambda_j)\). The determinant of the power basis in the ordered diagonal basis is the Vandermonde \(\prod_{i<j}(\lambda_j-\lambda_i)\). The displayed sign makes these equal. Thus the form agrees with the pullback of \(\Omega_{\rm mat}\), independently of \(u\). It follows that every algebra isomorphism \(A\to B\) carries \(\Omega_A\) to \(\Omega_B\). The degree-one case has an empty Pfaffian with value one.

The computation needs neither a splitting field nor division by \(d\). Linear algebra gives the direct sum \(A=E\oplus [u,A]\), as seen after diagonalization. Reduced trace vanishes on \([u,A]\) and is ordinary étale algebra trace on \(E\). The latter trace is computed as the trace of the multiplication matrix in the power basis. This gives every entry of \(\beta_u\) from the multiplication table. Extend the power basis to an ordered basis, compute the Pfaffian by alternating Gaussian elimination, and divide by the determinant of this basis change to obtain the scalar \(\omega_A=\Omega_A(\text{input basis})\). The Pfaffian elimination uses only nonzero \(2\)-by-\(2\) alternating pivots and works in characteristic two. The bit complexity over number fields is polynomial, using exact linear algebra and the usual determinant-size bounds for minors. [Voight, Quaternion Algebras, §§7.7–7.8](https://link.springer.com/chapter/10.1007/978-3-030-56694-4_7)

## Finding a generator deterministically over a number field

Choose an integral power-basis order \(R=\mathbf Z[\theta]\subset k\), by rescaling the specified generator if needed. Solve for the unit of \(A\), and invert a nonzero rational integer \(M\) clearing denominators of the multiplication table and of the unit. Use these tables as a unital \(R[1/M]\)-algebra.

Compute the determinant \(\Delta\ne0\) of the map
\[
A\otimes A^{\rm op}\longrightarrow\operatorname{End}_k(A),
\qquad a\otimes b\longmapsto (x\mapsto axb).
\]
The map is invertible by central simplicity. Choose a rational prime \(p>d\) avoiding \(M\), the discriminant of the order, and the norm to \(\mathbf Q\) of a nonzero numerator of \(\Delta\) in \(R\). All integers in this exclusion test have polynomial bit length. At most their total bit length many distinct primes can be excluded, and an initial interval of polynomial size contains more candidate primes, so this prime can be found by deterministic enumeration.

Factor the defining polynomial of \(R\) modulo \(p\), and take one residue field \(\kappa\). The algebra over \(\kappa\) is central simple because its left-right map is still an isomorphism. It splits over the finite field. Rónyai’s deterministic factoring-oracle algorithm supplies a matrix presentation over \(\kappa\). The factoring oracle costs polynomial time here. For a squarefree polynomial \(f\) over \(\kappa\), compute the fixed subalgebra of \(z\mapsto z^p\) on \(\kappa[t]/(f)\) by \(\mathbf F_p\)-linear algebra. This fixed algebra is one copy of \(\mathbf F_p\) per irreducible factor. Gcds with the fixed basis elements minus each scalar in \(\mathbf F_p\) distinguish and recover all factors. Squarefree decomposition and the inverse Frobenius on the finite coefficient field handle repeated and purely inseparable steps. The runtime is polynomial in \(p\), the degree of \(f\) and the bit length of \(\kappa\), which suffices for the chosen \(p\). [Ivanyos–Kutas–Rónyai, introduction and reference 21](https://arxiv.org/abs/1508.07755) · [Central simplicity via the left-right map](https://people.math.ethz.ch/~knus/papers/thesevilla.pdf)

Lift the preimage of \(\operatorname{diag}(0,1,\ldots,d-1)\) to the original basis of \(A\), using the residue representation. The first \(d\) powers of this lift \(u\) are independent because an appropriate minor stays invertible in the residue field. The reduced characteristic polynomial bounds the degree of the minimal polynomial by \(d\). Solving for the unique relation of degree \(d\) using the same invertible minor shows its coefficients are integral at the selected place and that its reduction is the squarefree minimal polynomial of the chosen diagonal element. Hence \(u\) has a separable minimal polynomial of degree \(d\). No splitting of \(A\) over its ground field is used in this step.

## Reduction to ordinary tensor isomorphism

Use the multiplication notation \(T_A(x,y)=xy\) and write an ordinary transporter as invertible \(k\)-linear maps \(f,g,h:A\to B\) with \(h(xy)=f(x)g(y)\). Set \(a=f(1)\), \(b=g(1)\). Then \(h(x)=f(x)b=a g(x)\), so right multiplication by \(b\) and left multiplication by \(a\) are invertible, and \(a,b\) are units. The map
\[
\sigma(x)=a^{-1}h(x)b^{-1}
\]
is a unital algebra isomorphism: substituting \(f(x)=a\sigma(x)\), \(g(y)=\sigma(y)b\) into the multiplication relation yields \(\sigma(xy)=\sigma(x)\sigma(y)\). Conversely any such \(\sigma,a,b\) give a transporter. Taking determinants gives
\[
\frac{\det f\,\det g}{\det h}
  =\det\sigma
  =\frac{\omega_A}{\omega_B}.
\]
The relation to the covariant tensor action takes inverse transposes on the two input modes, which preserves the determinant-one condition.

A special-linear transporter therefore requires equal volume coordinates. If they agree and an ordinary transporter exists, its induced algebra isomorphism \(\sigma\) already has determinant one, so \((\sigma,\sigma,\sigma)\) is a special-linear transporter. This proves the reduction on the stated class. It applies to associative central simple algebras that are split or nonsplit, and compares algebras presented in unrestricted bases. The proof does not supply a reduction for arbitrary tensors.

The same argument gives arbitrary prescribed determinant triples over number fields in the bilinear-map convention. For \((c_1,c_2,c_3)\), first require \(s=c_1c_2/c_3=\omega_A/\omega_B\). The other two conditions are
\[
c_1/s,\ c_2/s\in\big(\operatorname{Nrd}(B^\times)\big)^d,
\]
because left and right regular determinants both equal the \(d\)-th power of the reduced norm. The Hasse–Maass–Schilling theorem says that the reduced norm image consists of elements positive at every quaternionic real place of \(B\). Distinguish the two real cases by the signature of the reduced trace form \(\operatorname{Trd}(xy)\), whose positive index minus negative index is \(d\) in the real split case and \(-d\) in the quaternionic case. Indeed the real split diagonal coordinates contribute \(d\) positive directions and each off-diagonal pair contributes one positive and one negative direction. In the quaternionic case each diagonal quaternion contributes one positive and three negative directions, while each off-diagonal pair contributes four of each. Factor the two degree-\(d\) power equations over \(k\) and inspect their \(k\)-roots. Exact real sign tests on algebraic numbers and congruence diagonalization determine the required signatures and root signs. These operations have polynomial bit complexity. If the tests pass, output the same ordinary TI comparison. [Lenstra, Factoring polynomials over algebraic number fields](https://ir.cwi.nl/pub/2541/2541D.pdf) [Hasse–Maass–Schilling norm theorem, Theorem 2 in Goldstein–Schacher](https://msp.org/pjm/2018/292-2/pjm-v292-n2-p06-s.pdf)

## Recognizing and normalizing a raw tensor

For a bilinear map \(T:X\times Y\to Z\) with equal mode dimension \(n=d^2\), compute by a linear system
\[
D_T=\{(P,Q)\in\operatorname{End}_k(X)\times\operatorname{End}_k(Y):
                   T(Px,y)=T(x,Qy)\text{ for all }x,y\}.
\]
This is a unital algebra for the product \((P,Q)(P',Q')=(P'P,QQ')\). The defining identity gives \(X\) a right action and \(Y\) a left action of \(D_T\) and makes \(T\) balanced for these actions. The tensor is ordinarily equivalent to central simple multiplication if and only if the products span \(Z\) and \(D_T\) is central simple of dimension \(n\). Indeed for multiplication in an algebra \(A\) the defining identity forces \(P=R_a,Q=L_a\), by evaluation at the unit, and the assertions follow. In the converse direction, every unital module of dimension \(n\) over the central simple algebra \(D_T\) is regular. This follows from the Artin–Wedderburn description and the fact that all simple right modules are isomorphic, and likewise for left modules. Then \(X\otimes_{D_T}Y\) has dimension \(n\), and its map to \(Z\) induced by \(T\) is an isomorphism by the spanning condition. This proves the characterization. Testing central simplicity uses the same left-right map as above.

To normalize effectively one needs cyclic vectors \(x_0\in X\) and \(y_0\in Y\). Take a small good prime and residue field for \(D_T\) by the construction above, also avoiding denominators in the two module actions. In the resulting split matrix algebra find matrix units \(E_{ij}\) with the same finite-field factoring algorithm. For a basis \(w_1,\ldots,w_d\) of \(E_{11}Y_\kappa\), the element \(\sum_i E_{i1}w_i\) generates \(Y_\kappa\): its images under \(E_{kl}\) are \(E_{k1}w_l\), which form a basis. For a basis \(v_1,\ldots,v_d\) of \(X_\kappa E_{11}\), use \(\sum_i v_i E_{1i}\); its products by the matrix units form a basis of the right module. Lift these two vectors to the original spaces. They remain cyclic because the two orbit matrices have invertible determinants modulo the selected prime.

The slice maps \(R_T:X\to Z\) and \(L_T:Y\to Z\) defined by \(R_T(x)=T(x,y_0)\), \(L_T(y)=T(x_0,y)\) are invertible. In fact \(a\mapsto T(x_0,a y_0)\) identifies \(D_T\) with \(Z\), and the two slice maps correspond to the regular module identifications. On \(Z\) put
\[
m_T(z,w)=T(R_T^{-1}z,L_T^{-1}w).
\]
Under the identification just given, the product is the product of \(D_T\), since \(T(x_0a,b y_0)=T(x_0,(ab)y_0)\). Thus \(m_T\) is a central simple multiplication table, and \((R_T,L_T,I)\) is an ordinary transporter from \(T\) to its table. The same process applies to a second recognized tensor \(S\).

For a prescribed tuple \((c_1,c_2,c_3)\) in the bilinear-map convention from \(T\) to \(S\), conjugation by the two normalization transporters gives the tuple
\[
\left(c_1\frac{\det R_S}{\det R_T},
      c_2\frac{\det L_S}{\det L_T},c_3\right)
\]
from \(m_T\) to \(m_S\). Apply the multiplication-table determinant tests to this tuple. On a failure output a fixed ordinary NO instance. Otherwise output the original raw pair, since the ordinary comparison is unchanged by the two invertible normalizations. All recognition and normalization operations are polynomial in the dense input encoding. This gives one ordinary TI instance over the original field.

## Products with split center over number fields

The same deterministic many-one conclusion holds for raw multiplication isotopes of products of central simple \(k\)-algebras, equivalently semisimple algebras with center a product of copies of \(k\). The recognition test from the previous section applies blockwise. Compute the center by linear equations and its primitive idempotents by factoring the minimal polynomial of a separating center element. For a proposed split center of dimension \(t\), take the curve \(\sum_{j=0}^{t-1} z^j c_j\) in the coordinates of a center basis \((c_j)\). Over a split center each difference of two evaluations on it has at most \(t-1\) zeroes, so testing more than \((t-1)\binom t2\) distinct values finds a separating element. Require its powers to span the center and its minimal polynomial to split into distinct linear factors over \(k\), and interpolate its primitive idempotents. Require each block \(D_i\) to be central simple, and the corresponding summands of \(X,Y\) to have dimension \(\dim_k D_i\). Then both modules are regular on each block, and full output support again identifies \(X\otimes_{D_T}Y\) with \(Z\). Perform the small-prime cyclic-vector construction on each block and add the resulting vectors to normalize the tensor. These tests characterize the split-center semisimple locus.

The left and right unit determinant images of the normalized target are identical. Let \(d_i\) be its block degrees, \(g=\gcd_i d_i\), and \(e_i=d_i/g\). Let \(R\) consist of those real places at which every block with odd \(e_i\) is quaternionic. The exact common image is
\[
\left\{w^g : w\in k^\times,\ w_v>0\text{ for all }v\in R\right\}.
\]
For necessity write \(w=\prod_i u_i^{e_i}\), using reduced norms \(u_i\) that are positive at their respective quaternionic places. For sufficiency choose \(b_i\in\mathbf Z\) with \(\sum_i b_i e_i=1\). At each real place choose signs \(\epsilon_i\) that are positive on quaternionic factors and whose \(e_i\)-weighted product is the sign of \(w\). Such signs exist by the definition of \(R\). By weak approximation choose \(a_i\in k^\times\) with the sign of \(\epsilon_i/w^{b_i}\) at each real place. Then \(a=\prod_i a_i^{e_i}\) is totally positive. Put \(u_i=w^{b_i}a_i a^{-b_i}\). Each \(u_i\) has the required signs and \(\prod_i u_i^{e_i}=w\). The global reduced norm theorem realizes every \(u_i\). Thus each of the two unit determinant conditions reduces to factoring a degree-\(g\) polynomial and checking signs of its \(k\)-roots.

For the algebra-isomorphism determinant condition, order both block lists using an arbitrary degree-compatible reference matching. If there is no such matching, return NO. The volume formula on each block fixes the product of the internal isomorphism determinants, independent of the actual matching. Include the two changes from the normalized input bases to the ordered block bases and call this common scalar \(s_0\). The only remaining multiplier is the sign of the permutation of the odd-dimensional blocks. Compare the required \(s=c_1c_2/c_3\) to \(\pm s_0\).

Here is how to enforce the required sign in one ordinary comparison, rather than querying a matching oracle. Let \(W\) be ordinary TI of the whole normalized tables and use \(E_{ij}\) for ordinary TI of the indicated source and target block. These predicates test algebra isomorphism by the unit argument above. If \(W\) holds, the allowable block matches are complete bipartite components of equal sizes indexed by algebra isomorphism types. A duplicate isomorphism type among the odd source blocks allows either sign, by exchanging them. The duplicate predicate is a positive disjunction of ordinary comparisons. When there is no duplicate odd type and \(W\) holds, each odd source block has a unique match. For each \(i<j\) among these source blocks, its inversion bit and its complement are positive disjunctions of conjunctions \(E_{ir}\land E_{js}\) over \(r>s\) and \(r<s\), respectively. A balanced parity tree using both signs at each gate gives both parity formulas of polynomial size and logarithmic depth. Accept the requested parity or the duplicate branch, in either case requiring \(W\) and the two unit tests.

For completeness, positive bounded-fan-in formulas of logarithmic depth in ordinary TI comparisons compile into one polynomial-size ordinary TI comparison over \(k\). Encode an ordered pair of bilinear maps by a triangular algebra with six scalar idempotents \(1,\ldots,6\). The two maps occupy corner triples \((1,2,3)\) and \((4,5,6)\), with the two input corners in successive positions and the product corner joining the endpoints. Insert a scalar corner between \(3\) and \(4\). Handle comparisons with zero-dimensional modes separately before the construction, so all six operand corners have positive dimension. All other products of off-diagonal corners are zero. The directed corner graph has a unique topological order and is connected. After conjugating primitive idempotents by a radical unit, an algebra isomorphism preserves the order and intertwines precisely the two maps independently. Connectivity makes each such algebra centrally indecomposable. Hence conjunction compares the encoded ordered pairs \((x,u)\) and \((y,v)\), and disjunction compares the product encoding \(\{(x,u),(y,v)\}\) with \(\{(x,v),(y,u)\}\). A matching of the two factors in the latter exists exactly when at least one original comparison holds. Use multiplication tensors as the ordinary TI outputs. The algebra dimensions grow by a fixed factor per level times the initial total dimensions, which is polynomial at logarithmic depth. This proves the split-center extension.

The rational split-center product reduction and finite-field semisimple reductions already use isotopy normalization and orientation of simple blocks. The calculation here gives the block volume directly over its number field and treats the joint real sign restrictions for products over arbitrary number fields. The single central simple case needs only the original ordinary comparison after its arithmetic tests.

This is a written proof of the reduction. Neither the computation of canonical volume nor the complete reduction is presented as Lean-verified.

