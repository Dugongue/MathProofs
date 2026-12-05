# Exact entanglement of separated intervals in stationary quantum chains

## Theorem

Let a primitive pure-ancilla quantum Markov source have finite memory dimension \(D\), Kraus matrices \(K_i\), memory channel \(\mathcal E(X)=\sum_iK_iXK_i^\ast\), and faithful stationary memory state \(\sigma\). Let \(L\) be a length at which the Kraus words span \(M_D(\mathbb C)\). Retain an arbitrary ordered list of disjoint consecutive intervals, each of length at least \(L\), and let \(g_i\) be the number of omitted sites in the \(i\)-th intervening gap.

The joint reduced density matrix is equivalent under injective local linear filters, with one filter per interval, to the tensor product of the Choi states of \(\mathcal E^{g_i}\) arranged along the path of retained intervals, together with two local end factors. Each interval carries the two adjacent virtual ends. The filters, and their local inverses on the supports, are explicit in the Kraus matrices. As a consequence:

- For every partition of the intervals into groups, the state is separable across that partition if and only if every gap joining different groups has an entanglement-breaking transfer \(\mathcal E^{g_i}\).
- For every bipartition of the intervals, the state is PPT if and only if every crossing transfer \(\mathcal E^{g_i}\) has a PPT Choi matrix. Its Schmidt number equals that of the tensor product of the Choi states of the crossing transfers, with each factor oriented to the sides of the cut.
- For two intervals of lengths at least \(L\), the exact gap at which separability starts is the entanglement-breaking index of \(\mathcal E\). The exact gap at which PPT starts is the first power with PPT Choi matrix. Both indices are finite and computable on algebraic input.
- There are primitive chains whose individual sites separated by one omitted site are PPT entangled. There are also primitive chains of memory dimension two and physical dimension four whose exact entanglement-breaking gap is arbitrarily large.

The forward separability and PPT implications hold even when some retained intervals are shorter than \(L\).

## Block congruence

Use computational bases on the two virtual ends of a physical interval. For a word \(w=i_1\cdots i_\ell\) let \(K_w=K_{i_\ell}\cdots K_{i_1}\), and set
\[
  \Gamma_\ell(e_p\otimes e_q)=\sum_{|w|=\ell}(K_w)_{q,p}|w\rangle.
\]
The transfer associated with forgetting a gap is exactly \(\mathcal E^{g}\). Write its unnormalized Choi matrix with input first,
\[
 J_g=\sum_{q,q'}|q\rangle\langle q'|\otimes
                \mathcal E^{g}(|q\rangle\langle q'|).
\]
If there are \(r\) retained intervals of lengths \(\ell_1,\ldots,\ell_r\), their stationary density matrix is exactly
\[
  \rho=
   \left(\bigotimes_{i=1}^r\Gamma_{\ell_i}\right)
   \left(\sigma\otimes J_{g_1}\otimes\cdots\otimes J_{g_{r-1}}\otimes I_D\right)
   \left(\bigotimes_{i=1}^r\Gamma_{\ell_i}^\ast\right).
\tag{1}
\]
Virtual factors are ordered by the left and right endpoints of successive intervals. To check (1), each bra and ket of the first left endpoint receives \(\sigma_{p,p'}\). Each block factor supplies \((K_w)_{q,p}\overline{(K_{w'})_{q',p'}}\). Between blocks, the coefficient from \(J_g\) is \([\mathcal E^g(|q\rangle\langle q'|)]_{p_{\rm next},p_{\rm next}'}\). Finally the identity on the right end traces out the final memory, contracting \(q=q'\) there. These are the coefficients obtained by applying the source isometry and tracing the omitted sites. The formula holds also with gap zero, using the unnormalized maximally entangled rank-one matrix for \(J_0\).

The spanning assumption is equivalent to injectivity of \(\Gamma_L\), since its rows are those matrix coefficients. Full spanning persists at each larger length: multiplying length-\(\ell\) words on the right by each \(K_i\) spans every \(X\in M_D\) because \(X=\sum_i(XK_i^\ast)K_i\). Primitivity guarantees a finite such \(L\) by quantum Wielandt, and on algebraic input one can compute it by exact rank checks at successive word lengths. An explicit linear left inverse for each \(\Gamma_\ell\), \(\ell\ge L\), is \((\Gamma_\ell^\ast\Gamma_\ell)^{-1}\Gamma_\ell^\ast\). Thus (1) gives local filters in both directions, rescaled to be valid trace-nonincreasing operations and normalized after success. The two boundary matrices and each \(J_g\) can freely be normalized before (1), because the normalization changes only the overall positive scalar of this local filter relation.

## Separability and PPT for all cuts

Fix a partition of the retained intervals into groups. If every gap crossing between groups has a separable Choi state, tensor their separable decompositions and place the other gap factors wholly inside their groups. Together with the end factors this gives a separable decomposition of the virtual product across the groups. Applying a local filter per interval gives the forward implication without any injectivity hypothesis. Conversely, for injective blocks apply the inverse filters and locally trace everything except the two ends of any crossing gap. Separability across the groups then implies separability of that Choi state. A channel has separable Choi matrix exactly when it is entanglement breaking. In one direction apply the defining property to a maximally entangled input. In the other, a separable expansion \(J=\sum_k A_k\otimes B_k\) gives \(\mathcal E(X)=\sum_k\operatorname{Tr}(A_k^\top X)B_k\), a measure-and-prepare map after normalizing the nonzero \(B_k\).

For a bipartition, each local filter preserves PPT, since partial transposition replaces the filter on the transposed side by its complex conjugate. Thus the product is PPT if each crossing factor is PPT, and inversion followed by local trace gives the converse. For the Schmidt number, local filters and local trace do not increase it. The noncrossing gap factors and end factors can be prepared within their respective sides of the cut and thus do not affect the Schmidt number. This proves the stated equality, without requiring multiplicativity of Schmidt number across tensors of crossing factors.

In particular, if \(\mathcal E^g\) is entanglement breaking, any two finite regions with every site of the first to the left of every site of the second and with exactly \(g\) interstitial sites have a separable reduced state. Enlarge them to the corresponding consecutive hulls and apply the forward implication and local trace. Conversely, once both chosen intervals are at least \(L\), the obstruction from the gap Choi state is recovered exactly. Thus the index is also the sharp universal two-region distance criterion, using the number of omitted sites as the gap convention.

## Exact thresholds and examples

The channel powers converge to \(X\mapsto\operatorname{Tr}(X)\sigma\). Thus the normalized Choi states converge to \((I_D/D)\otimes\sigma\), which lies in the interior of the separable set. For instance apply invertible local filtering to a separable ball about the maximally mixed state. Hence an entanglement-breaking power exists, and all subsequent powers are entanglement breaking by local postcomposition. PPT has the same monotonicity. For algebraic coefficients, an exact PPT test uses principal minors. An exact separability test expresses a finite convex combination of pure product states of length at most \(D^4\) by Carathéodory's theorem, and then uses real quantifier elimination on real and imaginary coordinates. Testing successive \(g\) terminates. This gives an algorithm for the sharp gap from the Kraus matrices. It also applies if only exact stationary marginals are originally given under a dimension bound, using finite quantum-memory reconstruction to supply an equivalent tuple.

An explicit family with arbitrarily large gap uses \(\mathcal E_t(X)=tX+(1-t)\operatorname{Tr}(X)I_D/D\), \(0<t<1\). Its normalized Choi matrix at power \(g\) is
\[
 t^g|\Phi_D\rangle\langle\Phi_D|+(1-t^g) I_{D^2}/D^2 .
\]
It is separable exactly when \(t^g\le1/(D+1)\). For necessity, partial transpose has antisymmetric eigenvalue \((1-t^g)/D^2-t^g/D\), which is negative above the threshold. For sufficiency at the threshold, the state is \((I_{D^2}+D|\Phi_D\rangle\langle\Phi_D|)/(D(D+1))\), the normalized average of \(|u\rangle\langle u|\otimes|\overline u\rangle\langle\overline u|\) over Haar unit vectors \(u\). This identity follows by partial transpose from the Haar average of the two identical copies, which is the normalized symmetric projector. Mix with the maximally mixed state below the threshold. For each \(0<t<1\) the Choi matrix is positive definite, so its Kraus matrices span at length one. The physical dimension can be \(D^2\). Taking \(D=2\) and \(t\uparrow1\) gives arbitrarily large exact gaps already for individual sites.

For a PPT entangled example, choose a \(3\)-by-\(3\) PPT entangled state from a real unextendible product basis. Mix it with a sufficiently small positive multiple of \(I_9/9\): this preserves PPT, and preserves entanglement because the separable set is closed. The resulting \(\eta\) is positive definite. Write its first marginal as \(\eta_A\) and replace \(\eta\) by the filtered state
\[
  (\eta_A^{-1/2}\otimes I_3)\eta(\eta_A^{-1/2}\otimes I_3)/3.
\]
This preserves PPT and entanglement and gives input marginal \(I_3/3\), hence is the normalized Choi matrix of a channel. Positive definiteness shows the Choi matrix dominates a strictly positive multiple of \(I_9\). Subtracting that multiple yields a completely positive difference, so the channel sends every nonzero positive operator to a positive definite one. It is primitive, and again its Kraus matrices span at length one. For the stationary pure-ancilla source made from those matrices, sites separated by a single omitted site have a PPT entangled marginal by (1). The source can be chosen algebraic by selecting a sufficiently small rational mixing parameter and taking algebraic matrix square roots.

## Sources and verification

Ferydouni, Jackson and Scalet establish uniform sudden death of entanglement in normal matrix product states by proving the entanglement-breaking implication and the existence of an entanglement-breaking power. The exact converse for long blocks, the multi-interval filter equivalence, and the sharp PPT and Schmidt-number classification above follow by retaining and inverting the virtual-boundary maps. The method uses finite stationary reconstruction of the transfer in the portfolio, and connects it to entanglement between observed regions, which is a different question from the earlier undecidability constructions with postprocessed output. The paper by Hanson, Rouzé and Stilck França gives prior, more general theory of entanglement-breaking indices. This is a written proof and publication priority for the stated extension remains provisional. [Ferydouni–Jackson–Scalet](https://arxiv.org/html/2610.17038v1#S3) · [Sanz et al.](https://arxiv.org/abs/0909.5347) · [Hanson–Rouzé–Stilck França](https://arxiv.org/abs/1902.08173) · [Unextendible product bases](https://arxiv.org/abs/quant-ph/9808030) · [Finite stationary reconstruction](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/InvariantConjectures/Quantum.md)
