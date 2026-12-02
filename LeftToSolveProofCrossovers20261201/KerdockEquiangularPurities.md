# Equiangular vectors with tunable Schmidt purity at the minimum ambient dimension of their Gram matrix

For every integer \(m\ge1\), put \(s=2^{2m-1}\) and \(k=\sqrt{2s}\). For every
\[
\frac12+\frac{3}{2(k+1)^2}\ \le p\le\ \frac12+\frac{5}{2(k+1)^2},
\]
there is a family of \(2s^2\) unit vectors in \(\mathbb C^2\otimes\mathbb C^{3s/2}\) with common off-diagonal overlap modulus \(1/(k+1)\) and common reduced purity \(p\). The entire signed Gram matrix is the same at every purity. Its rank is \(3s-1\), so an ambient space with a two-dimensional first factor must have second dimension at least \(3s/2\) to realize that Gram matrix. This theorem uses the specific signed Gram of the Erdős 1066 lift. It supplies a quadratic-size equiangular family and does not require tightness.

## The flat part

Use the \(s\) real flat Kerdock bases \(\{f_{a,L}\}_L\) in dimension \(2s\), indexed by \(a\in F=\mathbb F_{2^{2m-1}}\), as in the construction of complete real isoentangled bases. The vectors in one basis are orthonormal, and those in distinct bases have inner product \(\pm1/k\). Each flat vector has the same positive coordinate \(1/k\) at \((e,w)=(0,0)\), since its phase is a binary quadratic form plus a linear form. [Left to Solve proof](https://github.com/lefttosolve2/open-math-agents/blob/1167103595f12c3b1cb03036d8aea0c871919363/proofs/Erdos1066.erdos_1066.variants.higher_dim.lean)

The controlled signs and real rotation in [the companion proof](RealIsoentangledMUB.md) give a common real orthogonal transformation \(V_r=U D\) for each \(r\in[0,1]\). Take \(\sin^2(2\theta)=1/(1+r)\). Its computations for the flat bases give squared Bloch radius \(2/[s(1+r)]\) for every flat vector, because \(1-r\sin^2(2\theta)=\sin^2(2\theta)\). The Bloch vectors lie in the real \(XZ\) plane. This is the common-purity use of the diagonal phase method in the MathProofs harmonic construction. [Harmonic phase construction](https://github.com/Dugongue/MathProofs/blob/97cab48ab2ca92c0ba830a5573041cde985fef27/ETFAllDimensionsAllPurities.lean)

## Packing the tags

Split the second factor as \(\mathbb C^s\oplus\mathbb C^{s/2}\), and identify the \(s\) slopes bijectively with pairs \((\sigma,j)\in\{+,-\}\times\{1,\ldots,s/2\}\). For each slope let \(t_a=y_\sigma\otimes e_j\), where \(y_\sigma=(e_0\pm i e_1)/\sqrt2\) is the eigenvector of the Pauli matrix \(Y\) with eigenvalue \(\pm1\), respectively. These tags form an orthonormal basis of the second summand tensored with the qubit. Write \(\lambda=k/(k+1)\) and form
\[
 g_{a,L}=\sqrt\lambda V_r f_{a,L}\oplus\sqrt{1-\lambda}\,t_a.
\]
For distinct vectors in the same block the overlap is \(1-\lambda\). For vectors in different blocks it is \(\pm\lambda/k\). These values have the same modulus \(1/(k+1)\), reproducing the normalized signed Gram of the source lift. The tags here use \(s/2\) additional second-factor coordinates because two opposite Pauli eigenvectors fit over one coordinate.

The partial trace has no cross terms between the two second-factor summands. Hence its qubit Bloch vector is the sum of the individual Bloch vectors weighted by \(\lambda\) and \(1-\lambda\). The flat part lies in the \(XZ\) plane and the tag lies on the \(Y\) axis, so the squared radius is exactly
\[
\lambda^2\frac{2}{s(1+r)}+(1-\lambda)^2
=\frac{1+4/(1+r)}{(k+1)^2}.
\]
The purity is one half of one plus this radius. As \(r\) runs from 0 to 1 the purity runs continuously through the stated interval. For a pure bipartite state with first dimension two this determines both nonzero squared Schmidt coefficients.

## Rank of the signed Gram

The transformation \(V_r\) is invertible and the tags form an orthonormal basis, so it suffices to compute the rank with \(V_r=I\) and an abstract \(s\)-dimensional tag space. Write a vector orthogonal to every lifted vector as \((u,(z_a)_a)\). For each block, orthogonality says that \(\langle f_{a,L},u\rangle\) is constant in \(L\), equal to a fixed nonzero scale times \(z_a\). Because \(\{f_{a,L}\}_L\) is orthonormal, \(u\) is proportional to \(\sum_L f_{a,L}\). This sum equals \(k e_{(0,0)}\) in every block, by cancellation of nontrivial binary characters away from the zero coordinate. Thus \(u\) has one free scalar and all \(z_a\) are fixed by that scalar. Conversely such vectors are orthogonal to the lifted family. The orthogonal complement in dimension \(3s\) has dimension one, hence the Gram rank is \(3s-1\). Since \(s\) is even, the resulting lower bound on the second factor is \(\lceil(3s-1)/2\rceil=3s/2\), attained above.

This is a written proof. The common-purity interval is sufficient for this construction. The dimension minimum refers to the specified signed Gram, and the proof makes no claim about optimal purity ranges for other equiangular families. Searches located Kerdock-based line sets and the harmonic all-purity construction as relevant antecedents. Priority for this entanglement interpolation remains provisional. [Kerdock and real unbiased bases](https://doi.org/10.1016/j.ejc.2009.11.014)
