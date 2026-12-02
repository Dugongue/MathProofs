# Full finite compressions and optimal partial-transpose probes

The cyclic blocks in [Claude's Hilbert-space invariant-subspace paper](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/isp-hilbert-spaces/paper.pdf) can realize every matrix on the preceding block using a specified list of exactly \(d^2\) compressed powers, where \(d\) is the preceding dimension. The endpoint weights can be held fixed at \(3/5,4/5\). Below, \(\mathbb C\) is the rank field, including for the real version of the tower.

**Theorem 1.** The quasinilpotent contraction \(T\) of the [tensor-power extension](https://github.com/Dugongue/MathProofs/blob/main/HilbertGrochowCrossovers/TensorPowers.md) can be chosen with the following property. On every finite tower block \(K_n\), the compressions of the powers of \(T\) span \(B(K_n)\). For a transition of dimension \(d\) to \(dD\), a basis of \(d^2\) compressed powers on the preceding block has exponents
\[
\begin{split}
\mathcal E_{\rm low}&=\{jd+k:0\le j\le d-2,\ 1\le k\le d-1\},\\
\mathcal E_{\rm high}&=\{d(D-1)+k:-(d-1)\le k\le d-1\}.
\end{split}
\]
In particular, every exponent is positive and at most \(dD-1\). The corresponding compressions of powers of the finite block \(S\) already form a basis.

**Theorem 2.** On \(M=K_n^{\otimes r}\), put \(m=\dim M\) and fix \(1\le k\le m\). Exactly \(k(2m-k)\) product probes of the form \(\bigotimes_{j=1}^r p_j(T)\) suffice to detect every nonzero \(F\in B(M)\) whose rank is at most \(k\) after at least one partial transpose, where a probe tests the trace pairing. The probes can be chosen from an explicit list of dyads by solving linear systems in the finite block at the next step and protecting the resulting finite detection margin. In a real rational tower the polynomial coefficients can be integers. The number is optimal among all complex linear trace tests on \(B(M)\).

## Exact compressions in a cyclic basis

Use the notation of the paper's finite step. The old block \(t\) on \(K\) has cyclic basis \(b_i=t^i e\), \(0\le i<d\). On \(K^D\), \(x=t\otimes1\), \(x\) commutes with \(y\), and the new cyclic basis is
\[
S^{i+jd}[e]_0=\varepsilon^j g_{ij},\qquad
g_{ij}=x^iy^j[e]_0,\qquad S^d=\varepsilon y.
\]
The operator \(y\) acts by \(-t\) on the first-slot component, by \(t\) on the last-slot subspace, and moves forward by at most one slot with a uniform positive forward shift \(\rho\). In the complex scalar construction \(\rho\) is its subdiagonal weight. In the real paired construction, a conjugate pair \(u,\bar u\) has group block
\[
\begin{pmatrix}0&-|u|^2t^2/\rho\\ \rho I&2\operatorname{Re}(u)t\end{pmatrix}.
\]
Both constructions admit \(D\ge2d+1\) by zero padding. They give \(\operatorname{ran}S^{d^2}\perp K_-\) and \(K_+\subseteq\ker S^{d^2}\), where \(K_\pm\) are the first and last slots. Embed \(K\) by \(Jb=a[b]_0+b'[b]_{D-1}\) with \(a,b'>0\), \(a^2+(b')^2=1\), and \(a\ne b'\). Write \(\mathcal C(A)=J^*AJ\), viewed in the old cyclic basis.

For an offset \(\ell\) with \(|\ell|\le d-1\), let \(U_\ell\) be the full truncated shift on the corresponding diagonal, sending \(b_i\) to \(b_{i+\ell}\) when \(0\le i+\ell<d\) and to zero otherwise. Set \(U_\ell=0\) for other offsets.

For a high exponent \(h=d(D-1)+\ell\) in the displayed list, \(h\ge d^2\). The first output slot is zero and the last input slot is killed. Starting from \([b_i]_0=S^i[e]_0\), the output reaches the last slot precisely when \(0\le i+\ell<d\). If \(i+\ell<0\), its cyclic expression has \(y\)-exponent \(D-2\), too few steps to reach the last slot. If \(i+\ell\ge d\), it vanishes by nilpotence. In the remaining case its last component is \((\varepsilon\rho)^{D-1}b_{i+\ell}\), by taking the forward shift at every step. Thus
\[
\mathcal C(S^{d(D-1)+\ell})=a b'(\varepsilon\rho)^{D-1}U_\ell .
\]

To compute the low powers, first record the cyclic coordinates of the last slot. In the scalar construction the product of the factors \(y-u x\) for the first \(D-1\) multipliers sends \([b_i]_0\) to \(\rho^{D-1}[b_i]_{D-1}\). Each factor kills its current-slot quotient and advances the input by one slot with weight \(\rho\). In the paired real construction group the factors corresponding to a pair into the quadratic \(y^2-2\operatorname{Re}(u)xy+|u|^2x^2\). It kills its two-slot quotient by the companion identity. It advances a vector in the first slot of this group by precisely two slots with coefficient \(\rho^2\), since the only contribution two slots ahead is the two successive forward shifts. The same argument works for all groups in sequence. The endpoint singleton \(+1\) is omitted in both cases. In \((\mathbb C[x]/(x^d))[y]\), multiplication of this monic product by \(y-x\) gives \(y^D\), by the multiplier identity. Division by the monic \(y-x\) and \(x^d=0\) identify the product as \(\sum_{u=0}^{d-1}x^u y^{D-1-u}\). Thus
\[
[b_i]_{D-1}=\rho^{-(D-1)}
\sum_{u=0}^{d-1-i}g_{i+u,D-1-u}.
\]

Take a low exponent \(h=jd+k\) from the list, and set \(\ell=j+k-d+1\). On first-slot input \([b_i]_0\), the first component of \(S^h[b_i]_0\) is \((-\varepsilon)^j b_{i+j+k}\) if \(i+k<d\), and \((-\varepsilon)^{j+1} b_{i+\ell}\) if \(i+k\ge d\). Exponents outside \(0,\ldots,d-1\) give zero. This follows by dividing \(h+i\) by \(d\) and taking the first component of \(g\), where \(y\) acts by \(-t\). The term with offset \(j+k\) equals the full shift \(U_{j+k}\) with its displayed coefficient, since every valid output of that shift occurs before the carry. The term of offset \(\ell\) is its suffix with input indices \(i\ge d-k\).

On last-slot input, use the expansion above. Acting on \(g_{i+u,D-1-u}\) advances its cyclic index by \(jd+k\). A last-slot contribution requires that the new \(y\)-index be \(D-1\). There are two possibilities. For \(u=j\) and no carry, the contribution is \(\varepsilon^j b_{i+j+k}\) when this power of \(t\) is in range. For \(u=j+1\) and a carry, the contribution is \(\varepsilon^{j+1} b_{i+\ell}\) for \(i+\ell\ge0\) and \(i\le d-2-j\). The factor \(\rho^{D-1}\) from reaching the last slot cancels the same factor in the denominator. Thus the term of offset \(\ell\) here is a prefix ending at input \(i=d-2-j=k-\ell-1\). The off-diagonal block from first input to last output gives zero at all low exponents because \(h+i<d(D-1)\). The block from last input to first output also vanishes, because the last slot lies in \(\operatorname{ran}S^{dD-d^2}\subseteq\operatorname{ran}S^{d^2}\).

Subtract the known multiple of \(U_{j+k}\) from the low compression and divide by \((b')^2\varepsilon^{j+1}\). On diagonal \(\ell\) we get a prefix plus a suffix with coefficient
\[
\eta_k=(-1)^{j+1}a^2/(b')^2 .
\]
For a fixed diagonal let \(L=d-|\ell|\) be its number of cells, order them by input index, and write \(P_t\) for the first \(t\) cells, with \(P_0=0\) and \(P_L=U_\ell\).

If \(\ell\ge0\), then \(k=\ell+1,\ldots,d-1\), and both the prefix and suffix have length \(t=k-\ell=1,\ldots,L-1\). If \(\ell=-v<0\), then \(k=1,\ldots,L-1=d-v-1\). The valid input indices are \(v,\ldots,d-1\), so the prefix ending at \(k+v-1\) and the suffix starting at \(d-k\) both have length \(t=k\). Thus in both cases the vectors modulo \(U_\ell\) are \(P_t-\eta_k P_{L-t}\) for \(1\le t<L\), and \(t\mapsto L-t\) is an involution.

The \(P_1,\ldots,P_{L-1}\) form a basis modulo \(U_\ell\). On a two-element orbit of the involution, the new change-of-basis determinant is \(1-\eta_k\eta_{k'}\), nonzero since every \(|\eta_k|=a^2/(b')^2\ne1\). A fixed point has the nonzero factor \(1-\eta_k\). Together with \(U_\ell\), the resulting vectors therefore span the whole diagonal. This applies to all offsets. For \(d=1\) the single high exponent already suffices. There are \((d-1)^2\) low and \(2d-1\) high exponents, all distinct. Their count equals the dimension \(d^2\), proving the asserted finite basis.

## Passing to the limit and the diagonal Schur commutant

Use the first-round tensor tower with unequal weights \(a,b'\) fixed, for example \(3/5,4/5\). Its weighted endpoint maps \(\pi_-/a,\pi_+/b'\) have probabilities \(a^2,(b')^2\) and fix the previous block. Their average of \(V^*V\) is the sum of the endpoint projections. Their norms are at most \(\max(1/a,1/b')\). These are the properties required by the fiber averaging, with the chosen closeness threshold decreased according to that bound in order \(r\). The finite Reach lemma uses nonzero endpoint images and the step's Split lemma still approximates the identical orthogonal endpoint placements. The original convergence and quasinilpotence bounds therefore permit the same tower with these weights.

At each completed step the basis of compressed powers has a nonzero determinant in a fixed coordinate system. This property is open in the finitely many compressed coefficients. Since for contractions \(S,T\) the power error against the amplified \(S\) is bounded by the exponent times \(\|T-\widehat S\|\), the next and remaining norm tolerances can ensure that this determinant stays nonzero. The added bound is a strictly positive tail bound depending only on a completed finite step. It enters alongside the prior Reach, Split and power budgets. This proves Theorem 1.

The same proof allows interleaving other finite transitions, including the positive-endpoint transitions for [analytic germs](AnalyticFunctions.md). It suffices to take a cofinal sequence of the \(-1,+1\) endpoint transitions. Each supplies full compression on its predecessor, and full compression on any earlier subspace follows by extending its desired operator by zero on the orthogonal complement before compressing. For a fixed analytic germ \(f\), bounded strong convergence of polynomials of \(f(T)\) to \(T\) implies strong convergence of their finite powers. Consequently the finite compressions of polynomials of \(f(T)\) are dense in the finite compressions of polynomials of \(T\). The compressed polynomial image is a finite-dimensional linear subspace, so it is closed and has the same full span.

For \(M=K_n^{\otimes r}\), compressing \(p(T)^{\otimes r}\) to \(M\) gives \(A^{\otimes r}\) for \(A=P_{K_n}p(T)|_{K_n}\), and \(A\) ranges over \(B(K_n)\). Polarization shows that these powers span the permutation-invariant tensors in \(B(K_n)^{\otimes r}\). Under the natural identification with \(B(M)\), permuting the factors is conjugation by the tensor permutations. Thus the span of diagonal polynomial compressions is the full permutation commutant. Equivalently, every matrix action on a Schur multiplicity space can be prescribed independently of the actions on the other spaces, using a linear combination of diagonal powers. This is the finite compression counterpart of the [closed invariant decompositions](SchurSectors.md).

## Optimal detection under every partial transpose

Fix compatible orthonormal coordinate bases on \(K_n\), and number multi-indices in \(M\) by base-\(d\) encoding \(i=\sum_{j=1}^r i_j d^{j-1}\), with \(d=\dim K_n\). For \(s,t\in\mathbb C\) take the product dyad whose trace with \(F\) is
\[
P_F(s,t)=\sum_{i,h=0}^{m-1}F_{i,h}s^i t^h .
\]
It has row vector of entries \(s^i\) and column vector of entries \(t^h\), hence each factor is a dyad with the corresponding local powers of \(s^{d^{j-1}}\) and \(t^{d^{j-1}}\).

The following is the staggered Vandermonde construction of Forbes and Shpilka, with an added partial-transpose property. On slope \(t=2^j s\), for \(j=0,\ldots,k-1\), take any \(2m-1-2j\) distinct nonzero integer choices of \(s\). Suppose every test vanishes. By induction the restrictions to the first \(j\) slopes vanish identically. Each anti-diagonal with at most \(j\) cells then vanishes entrywise. To see this, the slope identities are moment equations on its entries with nodes \(2^h\), and the first as many equations as there are cells give an invertible Vandermonde matrix. Therefore \(P_F(s,2^j s)\), after dividing by \(s^j\), is a polynomial of degree at most \(2m-2-2j\). The \(2m-1-2j\) sampled zeros make it identically zero, completing the induction.

It follows that every nonzero anti-diagonal of \(F\) contains at least \(k+1\) nonzero cells. Otherwise its support, of size at most \(k\), would again be killed by the first corresponding Vandermonde equations. For any partial transpose, swapping the \(j\)-th row and column digits preserves the sum \(i+h\) and permutes the cells of each anti-diagonal. The first nonzero anti-diagonal after this permutation therefore has at least \(k+1\) nonzero cells. Pick their rows in increasing order and their columns in decreasing order. The resulting square matrix is triangular with nonzero diagonal, since entries above its diagonal have lower \(i+h\). Thus \(\operatorname{rank}(F^\Gamma)\ge k+1\) for every partial transpose \(\Gamma\). This degree-order argument uses the same sample list for all \(\Gamma\).

The finite compression basis realizes every local dyad in this list by a polynomial in a later finite block \(S\). If the predecessor of that block is larger than the desired \(K_n\), first extend the local dyad by zero on the orthogonal complement of \(K_n\). In a rational tower the coordinate changes between nested blocks can be rational, and the coefficients are found by rational linear algebra. Clearing the denominators of each polynomial scales the probe by a nonzero number and gives integer coefficients. For each fixed finite-stage list take the minimum, over Frobenius-unit \(F\) whose rank is at most \(k\) after any partial transpose, of the maximum absolute trace pairing with the list. This set is a finite union of compact determinantal sections, and the preceding argument makes the minimum strictly positive. A small enough next-stage tail preserves at least half this margin. Indeed polynomial evaluation at the limit differs in norm from evaluation at the amplified finite block by a factorwise power telescope, and \(|\operatorname{Tr}(DF)|\le \sqrt m\,\|D\|\,\|F\|_{\rm F}\). At each completed \(-1,+1\) transition with predecessor \(K_N\), impose these guards for all support levels \(n\le N\), all \(r\le N+1\), and all the relevant finite rank thresholds. Each list uses the desired support dimension \(m=\dim(K_n^{\otimes r})\). Thus the imposed conditions are finite at each step, and every \(n,r,k\) is covered eventually.

The count is \(\sum_{j=0}^{k-1}(2m-1-2j)=k(2m-k)\). The affine determinantal variety of complex \(m\times m\) matrices of rank at most \(k\) has dimension \(k(2m-k)\): over an invertible \(k\times k\) minor, the other entries of the corresponding \(k\) rows and columns determine the matrix by the Schur complement. The lower rank locus has smaller dimension. Thus fewer homogeneous linear conditions leave a nonzero common zero on this variety, by projective dimension. This proves optimality even without applying any partial transpose. If one wants simultaneous recovery of matrices of rank at most \(h\) in one specified transpose pattern, use the threshold \(k=\min(2h,m)\) and apply detection to differences. ∎

The ordinary-rank dyad list and its cardinality are from Forbes–Shpilka, Construction 5.9 and Theorem 5.10. The additions here are its simultaneous partial-transpose property and its realization by powers of a single invariant-subspace counterexample. The anti-diagonal rank test is related to the totally nonsingular subspaces of Cubitt, Montanaro and Winter. The realizations extend the rank-one probes from the previous [Grochow rank 2 crossover](https://github.com/Dugongue/MathProofs/blob/main/HilbertGrochowCrossovers/TensorPowers.md). [Forbes–Shpilka](https://arxiv.org/abs/1111.0663) · [Cubitt–Montanaro–Winter](https://arxiv.org/abs/0706.0705)

The proof is written. [The Lean companion](PartialTransposeCorner.lean) verifies the digit-swap degree identity and the rank lower bound from a first occupied anti-diagonal over an arbitrary field. Both passed a fresh import and transitive axiom audit in Lean 4.33.0. The exact finite arithmetic companion checks the compressed matrix formulas and the full \(d^2\) rank in 48 scalar or paired-block instances over \(\mathbb F_{257}\).
