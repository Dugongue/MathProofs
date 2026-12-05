# Exact observation horizons for stationary quantum memory

For \(D\ge2\), let \(H_\rho(D)\) and \(H_{\rm supp}(D)\) be the shortest uniform block lengths whose exact density matrix or support determines the entire stationary output of a primitive pure-ancilla quantum Markov chain of memory dimension at most \(D\). Then
\[
D^2-2D+2\le H_\rho(D)\le H_{\rm supp}(D)\le D^2+2D-2,\qquad D^2-D+1\le H_{\rm supp}(D).
\]
Both leading constants are \(1\). The lower bounds use binary outputs and a common known memory channel and stationary state. All arguments here are written proofs.

See also [binary irreducible memories including periodic chains](Periodic.md) and [statistical phase discrimination](Statistics.md).

## Upper bound

With \(K_w=K_{w_n}\cdots K_{w_1}\) and faithful stationary state \(\sigma\), the block entries are \(\rho_n(w,v)=\operatorname{Tr}(K_w\sigma K_v^*)\). This Gram formula and invertibility of \(\sqrt{\sigma}\) identify the support with \(\{\sum_w\operatorname{Tr}(XK_w)|w\rangle:X\in M_d\}\), the open-boundary matrix-product subspace.

For a primitive tuple, the primitive-channel criterion gives a finite first length \(i\) at which exact-length words span \(M_d\). Shitov's published bound gives \(i\le d^2+2d-3\) for \(d\ge2\). Dimension one already has full span at length one. If two sources have the same support at length \(n\ge\max(i_1,i_2)+1\), place the common support-complement projector at each shift on a sufficiently large ring. Both periodic trace matrix-product vectors have zero energy. The periodic parent-Hamiltonian uniqueness theorem makes them proportional. Their normalized ring states converge locally to their respective stationary outputs, since the transfer power on the complement of a fixed observed interval converges to \(X\mapsto\operatorname{Tr}(X)\sigma\). Thus all stationary marginals agree. The full-output identification theorem then gives the Kraus gauge class.

[Sanz et al., Proposition 3](https://arxiv.org/abs/0909.5347) · [Shitov, published bound](https://doi.org/10.1007/s00023-026-01728-6) · [Pérez-García et al., Theorem 10](https://arxiv.org/html/quant-ph/0608197) · [Guţă and Kiukas, Theorem 2](https://arxiv.org/abs/1402.3535).

## Lower bounds

On the cyclic basis \(e_0,\ldots,e_{D-1}\), put \(h=D-2\), \(c=3/5\), \(s=4/5\). Let \(K_0\) be the cyclic shift with edge out of \(h\) weighted by \(c\), and set \(K_1=zs|e_0\rangle\langle e_h|\), \(|z|=1\). These operators specify an isometry since \(c^2+s^2=1\). The channel is independent of \(z\). Incoming-edge balance gives the faithful stationary state \(\sigma=\operatorname{diag}(q,\ldots,q,c^2q)\) with \(q=(D-1+c^2)^{-1}\).

Let \(b(w)\) count shortcuts. A nonzero entry requires common start and end indices, hence \(b(w)\equiv b(v)\pmod D\) by counting the cyclic advances of \(1\) for each ordinary edge and \(2\) for each shortcut. Shortcuts must be at least \(D-1\) steps apart. Below \(L=(D-1)^2+1\), the two counts must coincide. The entries therefore have no phase dependence. At \(L\) only the pair \(w=(10^{D-2})^{D-1}1,\ v=0^L\) can have different counts. From \(h\) both reach \(0\), and \(\rho_L(w,v)=r z^D\), where \(r=q s^D c^{D-1}\). For \(\omega^D=1\), conjugation by \(\operatorname{diag}(\omega^j)\) followed by the common phase \(\omega^{-1}\) takes \(z\) to \(\omega z\). Thus \(z^D\) is the exact parameter. All spectra and basis-diagonal probabilities are phase-independent, since changing \(z\) acts by the product unitary \(\operatorname{diag}(1,z)^{\otimes n}\).

For the support, let \(i=D(D-1)\) and let \(R_n\) be the span of words with a shortcut. With \(a\) the zero-cycle distance from \(x\) to \(h\) and \(b=y\) the zero-cycle distance from \(0\) to \(y\), a matrix unit for \((x,y)\) belongs to \(R_n\) precisely if \(n-a-b-1\in\langle D-1,D\rangle\). Each such walk has a first shortcut and can insert ordinary or shortcut return cycles of these lengths at \(h\). The greatest integer outside the semigroup is \(F=D^2-3D+1\): the least represented member in each residue \(j\bmod (D-1)\), \(0\le j\le D-2\), is \(jD\). In particular all units occur in \(R_n\) for all sufficiently large \(n\), proving primitivity.

At \(n=i\) only \(a=b=D-1\) is missing. The matrix \(K_0^i\) is invertible diagonal and supplies the missing component \((D-1,D-1)\). At \(i-1\) for \(D\ge3\), at least two distinct pairs attain \(F\) and only one all-zero word is available. For \(D=2\) there are only two words at length one. Full span persists by right multiplication by \(K_0\), so the exact spanning length is \(i\). Padding by zeros proves \(K_0^n\notin R_n\) for every \(n\le i\). At those lengths every shortcut word has count in \(\{1,\ldots,D\}\), with that count uniquely determined by its endpoints. Relations among words are unchanged by phase, since every endpoint group is scaled by the same phase and \(K_0^n\) is independent. The support, as the orthogonal complement of the conjugated relation space, is independent of \(z\). At \(i+1\) all pairs occur in \(R_n\). Express \(K_0^{i+1}\) using one shortcut word per endpoint pair. Each nonzero coefficient corresponds to the endpoint pair of an all-zero path and therefore to a positive shortcut count divisible by \(D\). The count is at most \(D+1<2D\). The relation to the all-zero word determines \(z^D\). Thus the support horizon is exactly \(i+1\) for this family.

## A qubit obstruction

Let \(U=\left(\begin{smallmatrix}3/5&-4/5\\4/5&3/5\end{smallmatrix}\right)\), \(A_0=U|0\rangle\langle0|\), \(A_1=zU|1\rangle\langle1|\), and \(\sigma=I/2\). The common channel is unital. The four two-letter words are nonzero multiples of the four \(U|i\rangle\langle j|\), so the channel is primitive with span length two. Nonzero entries require common first symbols and common last symbols. All one- and two-site marginals are consequently phase-independent. At length three the entry \((010,000)\) is a nonzero constant times \(z\). Hence \(H_\rho(2)\ge3\), and the extra site above the span length can be necessary even for full density data.

## Binary classical readout

In the cyclic construction, measure \(X\) at every output site and compare \(z^D=1\) with \(z'^D=-1\). All shorter records remain identical. At length \(L\), the all-plus probability differs by \(4r/2^L\), since the only differing entries are \((w,v)\) and its conjugate. Thus the quadratic lower bound also holds for equivalence of stationary binary hidden quantum Markov models with conditional operators \((K_0\pm K_1)/\sqrt2\).


## Exact qubit horizon

In fact \(H_\rho(2)=H_{\rm supp}(2)=3\). The span of a primitive qubit Kraus tuple contains an invertible matrix. To see this, if every element is singular, transform a nonzero rank-one element to \(E_{11}\) by invertible row and column operations. For every other element \(B\), \(\det(E_{11}+tB)=0\) gives \(B_{22}=0\), and then \(B_{12}B_{21}=0\). A linear subspace contained in the union of two linear subspaces lies in one of them, so the original span has a common image line or a common kernel line. Either line is invariant. With an invertible member, the bound of Sanz et al. gives \(i\le 5-r\) where \(r\) is the Kraus span dimension. If \(i\le2\), the parent theorem applies to the three-site support. Otherwise \(i=3,\ r=2\), and the two-letter span has dimension three. Indeed the dimensions must strictly grow until full, since equality of consecutive dimensions forces equality after multiplication by the invertible element and prevents further growth.

Choose physical linear combinations \(A,B\) spanning the Kraus space with \(T=\operatorname{Tr}A\ne0\), \(\operatorname{Tr}B=0\). Such a choice exists because if both were traceless, their squares and anticommutator would be scalar and the two-letter span would have dimension at most two. If \(B\) were invertible, then \(B^2\) would supply \(I\), \(A^2\) would supply \(A\), and \(AB+BA=T B+\xi I\), with \(\xi=\operatorname{Tr}(AB)\), would supply \(B\). The four matrices \(I,A,B,AB\) span the algebra they generate by Cayley–Hamilton and the anticommutator relation. By irreducibility this would give full span at length two. Hence \(B^2=0\). We have \(\xi\ne0\), since in coordinates with \(B=E_{12}\), \(\xi=0\) makes \(A\) upper triangular.

Put \(\Delta=\det A\). The only three-letter relation modulo the words containing \(BB\), normalized to have coefficient \(1\) on \(A^3\), is
\[
 A^3-\frac{T^2-\Delta}{\xi}ABA+
 \frac{\Delta}{\xi}(A^2B+BA^2)+\frac{\Delta^2}{\xi^2}BAB=0 .
\]
The identities \(ABA=\xi A+\Delta B,\ BAB=\xi B,\ A^2B+BA^2=T\xi I+(T^2-2\Delta)B\) verify the relation. The span dimension four and the three relations from \(BB\) give its uniqueness.

Equal three-site supports force equal one- and two-site supports by partial trace. They therefore give the same one-letter relations, the same \(B^2=0\) under the chosen linear combinations, and the same three-letter relation. In particular the ratios \(\Delta/\xi\) and \(T^2/\xi\) agree. Rescale one tuple by a common nonzero scalar to match \(T,\Delta,\xi\). In bases where \(B=E_{12}\), both \(A_{21}\) equal \(\xi\). Conjugation by \(\left(\begin{smallmatrix}1&u\\0&1\end{smallmatrix}\right)\) matches \(A_{11}\), as \(\xi\ne0\), and equality of trace and determinant then matches the other entries. Thus the original normalized tuples are related by a simultaneous similarity and one scalar. For trace-preserving tuples, the similarity implies the original dual channel has \(S^*S>0\) as an eigenvector, with eigenvalue the inverse squared scalar modulus. Pairing with the faithful stationary state gives eigenvalue \(1\), and primitivity makes \(S^*S\) scalar, so the similarity is unitary up to scale. The two models give identical output. If a compared tuple has earlier span onset, its two-site rank detects the difference, and a dimension-one tuple has rank one at three sites. This proves the three-site upper bound for all primitive models of dimension at most two.
