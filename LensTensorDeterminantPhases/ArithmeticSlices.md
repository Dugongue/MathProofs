# Finite-field determinant comparison across extension degrees

Fix \(F=\mathbb F_q\), write \(F_n=\mathbb F_{q^n}\), and use ordered tensor modes. The following results are unconditional written proofs. They give exact extension-degree predicates and explicit reductions between stated finite-field slices. They concern comparisons on inputs defined over \(F\).

## 1. A uniform period over the whole geometric ordinary orbit

Let \(T\) be a tensor over \(F\), \(H\) its reduced ordinary stabilizer, \(J=H^\circ\), and \(\Gamma=H/J\) on geometric points. Let \(\sigma\) be \(q\)-Frobenius on \(\Gamma\), and \(\delta\) the three determinant characters. Define \(K=(\ker(\delta|_J)_{\mathrm{red}})^\circ\). The quotient \(J/K\) is a split torus and lies centrally in \(H/K\).

Indeed the map from \(J/K\) to the connected determinant image is an isogeny to a subtorus of \(\mathbb G_m^3\). Commutators land in a finite group, so the connected group \(J/K\) is commutative. Its connected unipotent radical maps trivially to the target torus, so the radical is trivial and \(J/K\) is a torus. An isogeny from a torus to a split torus identifies a finite-index sublattice of its character lattice on which Frobenius acts trivially. Hence Frobenius acts trivially on the whole lattice. Conjugation by any element of \(H\) acts trivially after composing with the determinant isogeny. Its difference from the identity takes values in a finite kernel and is trivial on the connected torus. Finally \(J(F_n)\to(J/K)(F_n)\) is onto by Lang's theorem on \(K\). Every Frobenius-fixed component of an ordinary transporter has an \(F_n\)-point by the same theorem on \(J\). Finite fields are perfect, so the reduced groups have the same points over every finite extension. [Lang, Algebraic Groups over Finite Fields](https://doi.org/10.2307/2372673)

Choose integral monomial coordinates putting the torus map in Smith form,
\[
(t_1,\ldots,t_r)\longmapsto (t_1^{s_1},\ldots,t_r^{s_r},1,\ldots,1).
\]
Set \(s\) to the least common multiple of the prime-to-characteristic parts of the \(s_i\), with value one if \(r=0\). This determines the connected determinant image at every extension. In particular it is independent of the choice of representatives of the disconnected components.

**Exact branch formula.** Let \(S\) be any rational tensor and \(u\in(F^\times)^3\) the prescribed determinant tuple. If the geometric ordinary transporter \(X=\operatorname{Iso}_{GL}(T,S)\) is empty, all extensions reject. Otherwise, for each Frobenius cycle of components of \(X\), choose one component \(C\), let \(f\) be its cycle length, and choose \(g_C\in C(F_f)\). Put \(Q=q^f\). Transform \(b=u\,\delta(g_C)^{-1}\) into the target Smith coordinates \(b_i\). Discard the branch if a coordinate beyond \(r\) is unequal to one. For \(\ell\) dividing the order of some \(b_i\) with \(i\le r\), let
\[
m_\ell=\max_{i\colon \,\ell\mid\operatorname{ord}(b_i)}
          \big(v_\ell(s_i)+v_\ell(\operatorname{ord}b_i)\big),
\qquad M_C=\prod_\ell\ell^{m_\ell}.
\]
Then this branch accepts precisely the multiples of
\[
f\,\operatorname{ord}_{M_C}(Q).
\]
Use \(\operatorname{ord}_1(Q)=1\). The full comparison accepts exactly the union of the branch sets. The second factor of each branch period divides \(s\).

For the proof, \(C\) is \(F_n\)-rational exactly when \(f\mid n\). Write \(n=f a\). Its rational points are exactly \(g_C J(F_n)\). The remaining equations are \(t_i^{s_i}=b_i\) in \(F_{fa}^\times\). Cyclicity says that each \(\operatorname{ord}(b_i)\) divides \((Q^a-1)/\gcd(s_i,Q^a-1)\). Equivalently \(Q^a\equiv1\bmod M_C\), giving the stated period. Each relevant prime \(\ell\) already divides \(Q-1\). Raising \(Q\) to the \(\ell\)-th power increases its congruence valuation by at least one, by the binomial expansion. Since \(\operatorname{ord}(b_i)\mid Q-1\), the order modulo \(\ell^{m_\ell}\) divides \(\ell^{v_\ell(s)}\). The formula applies to every component in the cycle because Frobenius preserves the rational prescribed tuple \(u\). Changing a lift changes its witness by an element of \(J(F_f)\), leaving the branch comparison unchanged. [Prior connected Smith spectrum, D23](https://github.com/Dugongue/MathProofs/tree/7ef213a28175aee57c1147319ccfd0c400e19c53/TISLAtlas200)

**One period for all rational targets.** Write \(d=\operatorname{ord}(\sigma)\) and \(e_\Gamma=\exp\Gamma\), with value one for the trivial group. Every branch period divides
\[
P_T=d\,e_\Gamma\,s.
\]
To see this, identify the transporter components with \(\Gamma\) after choosing a geometric ordinary transporter. Frobenius acts by \(\gamma\mapsto c\sigma(\gamma)\) for a single \(c\in\Gamma\). The \(d\)-th iterate is a left translation by an element of \(\Gamma\), whose order divides \(e_\Gamma\). Hence each component cycle length divides \(d e_\Gamma\); combine this with the bound on the connected factor. A refinement replaces \(d e_\Gamma\) by the least common multiple of the orders of elements in the coset \(\Gamma\sigma\subseteq\Gamma\rtimes\langle\sigma\rangle\). In particular the answer at degree \(n\) equals the answer at degree \(\gcd(n,P_T)\), for every rational target and every prescribed rational tuple, including special-linear comparison with \(u=1\). The proof uses geometric ordinary equivalence and permits targets in different rational ordinary orbits.

## 2. Primary spectra inside a rational ordinary orbit

Now assume \(T,S\) are ordinarily equivalent over \(F\). Fix a rational ordinary transporter and let \(u\) be its inverse determinant tuple, the required correction in \(H\). Write \(u=\prod_{\ell\mid q-1}u_\ell\) as the product of its primary parts. The full special-linear predicate at any degree is the intersection of the primary membership predicates \(u_\ell\in\delta(H(F_n))\). This follows because the determinant image is a subgroup of an abelian group, and the primary factors of an element are powers of that element. In particular independently obtained primary corrections can be multiplied. On the level of minimal periods the full spectrum is the divisibility-minimal subset of all least common multiples obtained by taking one period from each primary slice.

For the \(\ell\)-primary predicate consider only \(\ell\)-elements \(\gamma\in\Gamma\), including the identity. In any finite group the \(\ell\)-primary part of an element is a power congruent to one on the \(\ell\)-part of its cyclic order and zero on the complementary part. Applying it to a lift that already has prescribed \(\ell\)-primary determinant preserves that determinant. Its component becomes an \(\ell\)-element. Conversely, for any \(\ell\)-element component \(\gamma\) of Frobenius cycle length \(f_\gamma\), choose its lift in \(H(F_{f_\gamma})\) by Lang and take the \(\ell\)-primary part. This preserves the component and makes the determinant \(\ell\)-primary. Apply Section 1 to the correction relative to this lift. Every surviving branch now has minimum degree
\[
f_\gamma\,\ell^{a_\gamma},
\qquad 0\le a_\gamma\le v_\ell(s).
\]
The resulting union of divisibility progressions is exact.

Let \(d_\ell\) be the order of Frobenius acting on the set of \(\ell\)-elements of \(\Gamma\), and \(P_\ell=d_\ell\,\ell^{v_\ell(s)}\). The primary predicate depends exactly on the comparison at degree \(\gcd(n,P_\ell)\). When \(d_\ell\) is an \(\ell\)-power, every branch period is an \(\ell\)-power, so the predicate is either empty or the multiples of one \(\ell\)-power. This includes the cases in which Frobenius fixes all \(\ell\)-elements or \(\Gamma\) has order prime to \(\ell\). It gives a coprime-degree descent criterion directly from Frobenius action on the relevant components and the connected determinant map. Under the prior normal Hall hypothesis one also gets a principal primary spectrum by the norm argument, independently of the order of Frobenius on that Hall subgroup. [Prior coprime determinant norm transfer](https://github.com/Dugongue/MathProofs/tree/7ef213a28175aee57c1147319ccfd0c400e19c53/TISLNegativeAtlas)

## 3. Exact comparison across different extension and stabilization degrees

An instance of ordinary TI over a fixed extension \(E/F\), or an explicitly supplied extension of polynomial degree, reduces to ordinary TI over \(F\). Choose \(E=F[\alpha]\). View the input tensor as an \(E\)-bilinear map and restrict all three role spaces to \(F\). Add the multiplication-by-\(\alpha\) endomorphism in each role as a tensor-system relation. Commutation with these three endomorphisms forces every role map to be \(E\)-linear, so the isomorphisms of the system are exactly the \(E\)-linear isomorphisms of the original tensor. There are four relations of order at most three, and the fixed-relation compiler over \(F\) has polynomial size. [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4)

Consequently, on any source family with \(P_T\mid P\) for a fixed \(P\), the extension-comparison diagram on base inputs factors through the finite divisor lattice of \(P\), by literal equality of the yes predicates. In particular a reduction or algorithm on a fixed extension cell of degree coprime to \(P\) applies to the base cell. The comparison requires no recognition of \(P_T\) on a promised source family. For language restrictions one needs an efficient recognizer for the chosen source family, as in the Lens restriction rule. An extension accepting extra input tensors defined only over its own field makes a larger problem, and the arrow here uses the inclusion of the original base inputs.

There is a second, more flexible rule with an initial ordinary base comparison. Choose tests indexed by \(j\). A test compares the tensors over degree \(n_j\) after \(a_j\)-fold direct sum on two matrix modes with the third label space shared. The label role can vary with \(j\). If for every \(\ell\mid q-1\) at least one test satisfies
\[
\ell\nmid a_j\qquad\text{and}\qquad \gcd(n_j,P_\ell)=1,
\]
then ordinary equivalence over \(F\) and acceptance of all the stabilized extension tests are together equivalent to base special-linear equivalence.

For each accepted test, Krull–Schmidt gives an original ordinary transporter over the same label map, which already has determinant one in the label mode. Repetition raises the two other determinants to the \(a_j\)-th power. The strict determinant image of the two matrix modes is unchanged by repetition, by the semisimple norm formula for the ordered tuple endomorphism algebra. Thus the original two determinants to the \(a_j\)-th power lie in that strict correction subgroup. For \(\ell\nmid a_j\), powering by \(a_j\) is injective on the \(\ell\)-primary subgroup of its quotient. The original transporter can therefore be corrected to have trivial \(\ell\)-part on all three modes over the extension. By the ordinary base guard, this is equivalent to existence of the prescribed \(\ell\)-primary correction in \(H(F_{n_j})\). Section 2 descends the correction to \(F\), and multiplying the descended corrections gives a base special-linear witness. Conversely a base witness repeats and extends in every test. [Shared-label stabilization proof](https://github.com/Dugongue/MathProofs/tree/7ef213a28175aee57c1147319ccfd0c400e19c53/WideTensorDeterminantCancellation)

When all primary spectra are principal \(\ell\)-powers or empty, the same rule only needs one test with \(\ell\nmid a_j n_j\) for each \(\ell\). In particular **two tests with coprime products \(a_1n_1\) and \(a_2n_2\) suffice**. One may replace any of these extension predicates by a verified ordinary TI compiler for the applicable source family over that extension. The marked-generator construction brings every such ordinary output to \(F\); the existing ordered tensor-conjunction compiler joins the polynomial list into one ordinary instance. This gives a sufficient rule for combining verified cells on different fields and different stabilization degrees. The computational claim uses polynomially bounded output dimensions and extension degrees. [Prior ordinary conjunction](https://github.com/Dugongue/MathProofs/tree/7ef213a28175aee57c1147319ccfd0c400e19c53/TensorDeterminantConjunction)

## 4. Prior example with incomparable periods

The published finite étale multiplication example already realizes the extension spectrum \(\{n\ge1:\exists p\in R,\ p\mid n\}\) for any nonempty finite set \(R\) of distinct odd primes. The algebra is \(A=\prod_{p\in R}\mathbb F_{q^p}\) over an odd field. Composing its multiplication with an output determinant \(-1\) twist gives the ordinary-equivalent pair. The trace tensor \(\operatorname{Tr}_{A/F}(xyz)\) is the same ordered tensor in dual output coordinates via the nondegenerate trace pairing. This reformulation preserves all special-linear comparisons and gives the same example. [MathProofs, TISLTwoWorlds, Geometry and Descent](https://github.com/Dugongue/MathProofs/blob/main/TISLTwoWorlds/GeometryAndDescent.md)

In the trace coordinates the split coordinate permutation contributes its sign to the determinant product. After extension of degree \(n\), an odd transposition appears precisely when some Frobenius cycle length \(p\in R\) divides \(n\). The prior example accordingly shows why the mixed test rule needs its prime-specific hypothesis. A single order-two charge can disappear independently in distinct coprime odd extensions.


## Scope and verification

The Lens assessment separates order-theoretic propagation from the inputs that establish actual arithmetic arrows. The fixed finite cover theorem in Lean proves that one can select a bounded number of witnesses once coverage is given. The explicit period and primary criteria above supply a sufficient coverage condition for these comparisons. Section 1 extends the earlier connected Smith formula to disconnected stabilizers and to pairs without an ordinary rational witness, by analyzing every ordinary transporter component. Section 3 combines these degree laws with shared-label stabilization and scalar-field compilation. These are written results. Computing general geometric stabilizer components or a useful uniform \(P\) from unrestricted raw tensors is a separate algorithmic problem. [Phase-diagram framework](https://github.com/Dugongue/MathProofs/tree/7ef213a28175aee57c1147319ccfd0c400e19c53/ComplexityPhaseDiagrams)
