# Algebraic higher-order unbiased measurements have the exact spectral parent

Designolle and Farkas ask in Section VI how algebraic and spectral \(k\)-fold unbiased measurements are related beyond pairs, triples, and the binary regime. They also leave open the general maximal-eigenspace parent construction for algebraic \(k\)-fold unbiased measurements. The following answers the algebraic-to-spectral direction and the parent question at all orders and gives the full equivalence at order four using the arbitrary-rank four-setting rigidity result. [Designolle and Farkas, Theorems 3 and 8 and Section VI](https://arxiv.org/html/2609.20728v1).

**Theorem.** For any \(k,n\ge2\) and any outcome rank \(r\), every algebraic \(k\)-UM in the sense of Designolle and Farkas is spectral and satisfies their equation (17). In particular its generalized incompatibility robustness is exactly \(\lambda_{k,n}/k\), attained by the maximal-eigenspace parent.

For a tuple whose every proper subtuple is algebraic, the two definitions are equivalent. More generally, algebraic unbiasedness is equivalent to spectral unbiasedness of every subtuple. In particular, with the previously proved four-setting rigidity theorem, algebraic and spectral four-fold unbiasedness coincide without any additional hypothesis.

## The cycle identity and a scalar polynomial

Fix one selected outcome from each of the \(k\) settings. Let \(P_i=V_iV_i^*\), where \(V_i\colon\mathbb C^r\to\mathcal H\) is an isometry. Equal rank and heredity for algebraic unbiasedness are Designolle and Farkas's Theorem 3. For a subset \(J\) of the settings, let \(G_J=(V_i^*V_j)_{i,j\in J}\) and put \(K_{ij}=V_i^*V_j\) for distinct indices. The defining algebraic relation at an anchor \(i\in J\), when \(|J|=m\ge2\), is exactly
\[
C_{J,i}:=\sum_{(j_1,\ldots,j_{m-1})}
K_{ij_1}K_{j_1j_2}\cdots K_{j_{m-1}i}
=c_m I_r,\qquad c_m=\frac{(m-1)!}{n^{m-1}},
\tag{1}
\]
where the sum is over all orderings of \(J\setminus\{i\}\). Indeed compress the defining projection relation on both sides by \(V_i\). All shorter versions hold by heredity.

Define scalar polynomials \(p_0(z)=1\) and, for \(m\ge1\),
\[
p_m(z)=(z-1)p_{m-1}(z)-
\sum_{\ell=2}^m\binom{m-1}{\ell-1}c_\ell p_{m-\ell}(z).
\tag{2}
\]
The closed form is
\[
p_m(z)=\sum_{u=0}^m\binom{m}{u}(-1)^u\frac{(n)_u}{n^u}z^{m-u}
=z^{m-n}\mu_{m,n}(z),\qquad
(n)_u=n(n-1)\cdots(n-u+1).
\tag{3}
\]
To verify (3), formally sum permutation weights on \(m\) labels, giving a singleton cycle weight \(z-1\) and each cyclic ordering of \(\ell\ge2\) labels weight \(-n^{1-\ell}\). Grouping by the cycle containing one distinguished label gives (2), since a given \(\ell\)-element support has \((\ell-1)!\) cyclic orders. Expanding the singleton factors, choose \(m-u\) singleton labels contributing \(z\). A permutation on the other \(u\) labels contributes \((-1)^{\#\mathrm{cycles}}n^{\#\mathrm{cycles}-u}\). The sum of these weights is \((-1)^u(n)_u/n^u\) by the unsigned Stirling polynomial \(\sum_{\pi\in S_u}x^{\#\mathrm{cycles}(\pi)}=x(x+1)\cdots(x+u-1)\), at \(x=-n\). This proves the first equality. The second follows from the definition of \(\mu_{m,n}\); if \(m<n\), the division removes its forced zeros.

## Full resolvent from simple paths

Write \(R_J(z)=(zI-G_J)^{-1}\), a matrix over rational functions. We show that whenever (1) holds on all subsets of \(J\), every diagonal block of \(R_J\) equals \((p_{m-1}/p_m)I_r\), where \(m=|J|\). For all \(i,j\in J\) we have the stronger identity
\[
(R_J)_{ij}=\frac{1}{p_m(z)}
  \sum_{\gamma:i\to j\ \text{simple in }J}
  p_{m-|\gamma|}(z)K_\gamma .
\tag{4}
\]
Here \(|\gamma|\) counts vertices and \(K_\gamma\) is the ordered product along the path. There is one singleton path for \(i=j\), with weight \(I_r\); there are no other simple \(i\)-to-\(i\) paths. The formula uses Schur complementation and is a specialization of the general path-sum principle. [Giscard, Thwaite and Jaksch, matrix path-sums](https://arxiv.org/abs/1112.1588).

For the induction, the singleton inverse is \((z-1)^{-1}I_r\). For \(m\ge2\) Schur complementation gives
\[
((R_J)_{ii})^{-1}=(z-1)I_r-
 \sum_{u,v\in J\setminus\{i\}}K_{iu}(R_{J\setminus\{i\}})_{uv}K_{vi}.
\tag{5}
\]
By (4) on \(J\setminus\{i\}\), the terms on the right correspond to an anchored simple cycle on \(\ell\) vertices, with weight \(p_{m-\ell}/p_{m-1}\). The case \(u=v\) gives the two-vertex cycle. Group by the other \(\ell-1\) vertices and use (1) for that subset. Equation (2) gives \(((R_J)_{ii})^{-1}=(p_m/p_{m-1})I_r\). For \(j\ne i\) the first-row block inversion formula gives
\[
(R_J)_{ij}=(R_J)_{ii}\sum_{u\ne i}K_{iu}(R_{J\setminus\{i\}})_{uj}.
\]
Substitute the induction formula and prepend \(i\) to each path. The two denominators cancel to give (4). This proves both identities without commuting any of the operator-valued factors.

By the block determinant formula, the same calculation gives \(\det(zI-G_J)=p_m(z)^r\): the determinant of the complementary block is \(p_{m-1}^r\), and the determinant of its Schur complement is \((p_m/p_{m-1})^r\). For \(V=(V_1\ \cdots\ V_k)\) the selected sum is \(S=VV^*\) and \(G=V^*V\). Their nonzero spectra, with multiplicity, agree. Equivalently \(\det(zI_{nr}-S)=z^{(n-k)r}\det(zI_{kr}-G)\). By (3) this is \(\mu_{k,n}(z)^r\), the spectral definition.

## The conditional projector identity

The resolvent identity
\[
(zI-S)^{-1}=z^{-1}I+z^{-1}V(zI-G)^{-1}V^*
\]
and (4) give
\[
(zI-S)^{-1}
=\frac{I}{z}+
\frac{1}{z p_k(z)}
\sum_{\ell=1}^k p_{k-\ell}(z)
\sum_{\substack{i_1,\ldots,i_\ell\\\text{all distinct}}}
 P_{i_1}\cdots P_{i_\ell}.
\tag{6}
\]
The identification of each path word follows by multiplying its overlaps on the left by \(V_{i_1}\) and on the right by \(V_{i_\ell}^*\). Every setting occurs at most once in each word.

Let \(\lambda=\lambda_{k,n}>0\) and let \(\Pi\) be the top spectral projection of \(S\). The positive roots of \(\mu_{k,n}\) are simple as in the cited paper, so this projection has rank \(r\). It is also the residue of (6) at \(\lambda\). The coefficients in (6) are independent of the outcome string. Average over all outcomes in each setting. Independence and completeness replace each projection in a word by \(I/n\), so \(\mathbb E\Pi\) is scalar. Its trace is \(r\) in ambient dimension \(nr\), so \(\mathbb E\Pi=I/n\). If the outcome \(a\) in setting \(i\) is fixed, the same argument yields
\[
\mathbb E[\Pi\mid j_i=a]=\alpha I+\beta P_{a|i}
\]
with coefficients independent of \(i,a\). Indeed each word contains the fixed setting zero times or once, and the sums and weights are invariant under permuting the setting names.

For the top spectral projection \(\Pi_G\) of \(G\), (4) shows that every diagonal block is the same scalar times \(I_r\). Its rank is \(r\), so that scalar is \(1/k\). The identity \(V^*\Pi V=\lambda\Pi_G\) follows by mapping the positive eigenspaces by \(V\). Consequently compressing to \(P_{a|i}\) gives \(\alpha+\beta=\lambda/k\), while unconditional averaging gives \(\alpha+\beta/n=1/n\). Thus
\[
\mathbb E[\Pi\mid j_i=a]
=\frac{\lambda}{k}P_{a|i}
+\left(1-\frac{\lambda}{k}\right)\frac{I-P_{a|i}}{n-1}.
\]
This is the authors' exact equation (17). Their Theorem 8 gives the optimal parent and generalized robustness; equivalently the positive operators \(\Pi_{\vec\jmath}/n^{k-1}\) sum to \(I\), and the displayed marginals give the lower bound matching their selected-sum upper bound.

## The converse and order four

Suppose all proper subsets satisfy the algebraic identities and \(J\) itself has the spectral characteristic polynomial. We may apply (4) on every proper subset in (5). The only unknown terms are the cycles visiting all \(m\) vertices. Their scalar weight is \(p_0/p_{m-1}=1/p_{m-1}\). Hence
\[
((R_J)_{ii})^{-1}=\frac{1}{p_{m-1}(z)}
\bigl(p_m(z)I_r-(C_{J,i}-c_m I_r)\bigr).
\]
Since the complementary block has determinant \(p_{m-1}^r\), the full characteristic polynomial is \(\det(p_m(z)I_r-(C_{J,i}-c_m I_r))\). By spectral unbiasedness it also equals \(p_m(z)^r\). Substitution of a nonconstant polynomial is injective on scalar polynomials. Therefore \(C_{J,i}-c_m I_r\) has characteristic polynomial \(t^r\). This matrix is Hermitian, since reversal pairs every cycle product with its adjoint. It must be zero. This works for every anchor and outcome tuple. It proves the asserted converse under the proper-subset hypothesis, and induction proves the equivalence with spectral unbiasedness of every subtuple.

For \(m=4\), spectral unbiasedness gives \(\|S_{\vec\jmath}\|=\lambda_{4,n}\) for every outcome string. The Top 50 four-setting rigidity theorem then forces every triple of the four measurements to be a 3-UM. In that trusted theorem, the scalar quartic defining \(\lambda_{4,n}\) is the polynomial \(p_4\) of (3), and Theorem 3 of Designolle and Farkas identifies its 3-UM conditions with algebraic unbiasedness. All shorter subsets inherit the conditions. The converse just proved now applies. [Four-setting rigidity, Lean source](FourProjectiveMeasurements_ArbitraryRank_LowerBoundAndRigidity.lean).

## Scope

This answers the maximal-eigenspace parent question for every **algebraic** tuple. It also gives the whole algebraic-to-spectral implication and the full equivalence for four settings. Whether a general spectral tuple of five or more settings automatically has spectral proper subtuples remains outside this proof. The argument is conditional on the existence of a tuple meeting its hypotheses; it supplies no new nonbinary higher-order example. The universal optimization question over all projective tuples is separate. These new arguments are informal. The four-setting converse imports the earlier formal rigidity theorem.

**Update:** the reverse implication for five or more measurements is now proved: spectral and algebraic \(k\)-fold unbiasedness coincide for every \(k\), in [HigherOrderUnbiasedMeasurements.md](../HigherOrderMeasurementsAndAlgebra/HigherOrderUnbiasedMeasurements.md) and [DesignolleExtensions](../DesignolleExtensions/README.md).
