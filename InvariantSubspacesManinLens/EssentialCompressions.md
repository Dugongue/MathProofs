# Universal power compressions in tracial algebras

The effective power-compression proof constructs an isometry by controlling the tail of a particular ISP tower. A tracial criterion gives an additional conclusion for every operator in the indicated class. It connects the arithmetic moments to all the positive branches of the computable Cantor family.

**Theorem.** Let \(\mathcal A\subseteq B(H)\) be a unital complex \(C^*\)-algebra on a separable infinite-dimensional Hilbert space, with a faithful tracial state and \(\mathcal A\cap K(H)=0\). Suppose \(T\in\mathcal A\) is quasinilpotent. For \(m\ge1\), the following are equivalent.

1. \(T^m\ne0\).
2. There is \(\lambda_m>0\) such that for every \(m\)-tuple of contractions \(C_1,\ldots,C_m\) on any separable complex Hilbert space \(X\), there is a linear isometry \(J:X\to H\) with \(J^*T^jJ=\lambda_m C_j\) for \(1\le j\le m\).

In particular, universality for every finite list of initial powers is exactly nonnilpotence in this class.

## Proof

First the trace vanishes on every quasinilpotent \(x\in\mathcal A\). Here is a direct norm argument. For \(t\ge0\), put \(A_t=e^{t x^*}e^{tx}\), which is positive invertible and satisfies \(A_t'=x^*A_t+A_tx\). Differentiate the resolvent integral for the logarithm and use traciality to obtain
\[
\frac{d}{dt}\tau(\log A_t)
  =\int_0^\infty \tau\big((A_t+r)^{-1}A_t'(A_t+r)^{-1}\big)\,dr
  =\tau(A_t^{-1}A_t')
  =2\operatorname{Re}\tau(x).
\]
The resolvent integrand after differentiation is uniformly integrable on any compact time interval, because \(A_t\) is there bounded below by a positive scalar. The second equality uses \(\int_0^\infty (A_t+r)^{-2}\,dr=A_t^{-1}\). Since \(A_0=1\) and \(\log A_t\le 2\log\|e^{tx}\|\,I\), this proves \(t\operatorname{Re}\tau(x)\le\log\|e^{tx}\|\). For every \(\epsilon>0\), quasinilpotence gives \(\|x^n\|\le M_\epsilon\epsilon^n\) for all \(n\ge0\). Hence \(\|e^{tx}\|\le M_\epsilon e^{t\epsilon}\). Letting \(t\to\infty\), then \(\epsilon\to0\), and applying the same argument to all phase multiples of \(x\) yields \(\tau(x)=0\). In particular \(\tau(T^j)=0\).

Let \(T^m\ne0\). Write \(\mathbf T=(T,\ldots,T^m)\). Its joint essential numerical range \(W_e(\mathbf T)\) is the image under state evaluations of its tuple in the Calkin algebra. This is the joint state-space identity in equation (3.3) of Müller–Tomilov. Since \(\mathcal A\) embeds faithfully and unitally in the Calkin algebra and states extend from unital \(C^*\)-subalgebras, this set is exactly the compact convex set of moments from states on \(\mathcal A\). The faithful trace shows it contains zero. [Müller and Tomilov, *Joint numerical ranges and compressions of powers of operators*](https://arxiv.org/abs/1711.07931).

Suppose zero is not interior. A supporting real linear functional at zero would give complex numbers \(z_1,\ldots,z_m\), not all zero, with
\[
\operatorname{Re}\varphi(q(T))\ge0
\quad\text{for every state }\varphi,\qquad
q(z)=\sum_{j=1}^m z_j z^j.
\]
Then \(\operatorname{Re}q(T)\ge0\). Its trace is zero, so faithfulness implies \(\operatorname{Re}q(T)=0\). The operator \(q(T)\) is quasinilpotent by polynomial spectral mapping. A skew-adjoint quasinilpotent is zero since it is normal. If \(k\) is the least index with \(z_k\ne0\), then \(q(T)=T^k g(T)\) with \(g(0)\ne0\). By spectral mapping \(g(T)\) is invertible. Thus \(T^k=0\), contradicting \(T^m\ne0\).

Choose a rational \(r>0\) for which the points \(\pm r e_j,\pm ir e_j\), \(1\le j\le m\), all lie in the interior of \(W_e(\mathbf T)\). They belong to the infinite-rank joint numerical range by Müller–Tomilov (5.1). For this finite list of points, one can find mutually orthogonal infinite-dimensional spaces whose joint compression is their scalar block sum. Enumerate countably many desired unit vectors for each point. At each step intersect its infinite-rank compression space with the orthogonal complement of the finitely many earlier vectors and their images under \(T^a,(T^a)^*\), \(1\le a\le m\). This gives all the needed orthogonalities and scalar diagonals. Consequently there are isometries \(I_p:X\to H\), indexed by the \(4m\) points, with pairwise orthogonal ranges, \(I_p^*T^j I_p=p_j I\) and \(I_p^*T^j I_{p'}=0\) for \(p\ne p'\). [Source, equation (5.1) and Proposition 6.3](https://arxiv.org/abs/1711.07931).

Put \(X_j=(C_j+C_j^*)/2\), \(Y_j=(C_j-C_j^*)/(2i)\). Define positive operator weights by
\[
P_{\pm r e_j}=\frac{I\pm X_j}{4m},
\qquad
P_{\pm ir e_j}=\frac{I\pm Y_j}{4m}.
\]
They sum to \(I\). Thus \(J=\sum_p I_p P_p^{1/2}\) is an isometry and \(J^*T^jJ=\sum_p p_jP_p=(r/(2m))C_j\). This gives \(\lambda_m=r/(2m)\). Conversely, taking \(C_m=I\) forces \(T^m\ne0\).

## Consequences for the crossover

The CAR algebra on the Hilbert space of the [computable Cantor construction](DecidabilityProof.md) has a faithful trace, and its intersection with the compact operators is zero. The latter intersection is an ideal, so simplicity and the noncompact identity make it zero. The same statements hold for every infinite-dimensional simple unital AF algebra in a faithful representation on a separable Hilbert space. Every quasinilpotent transitive generator in such a representation therefore has the universal complex power compressions above, since a nilpotent operator on an infinite-dimensional Hilbert space has finite-dimensional polynomial orbits. The proof also applies to nontransitive nonnilpotent quasinilpotents in these representations.

On the explicit Cantor family, universality for all finite initial power lists, transitivity, fixed-vector cyclicity, and CAR generation hold on exactly the streams with infinitely many active couplings. The all-orders universality predicate on arbitrary valid fast norm names of quasinilpotent CAR operators is \(\Pi^0_2\)-complete, because the theorem identifies it with \(\forall m\ge1,\ \|T^m\|>0\), and the Cantor family gives hardness.

The real effective construction in the [Manin proof](ManinProof.md) supplies computable lattice embeddings and the integral witness correspondence. The tracial theorem supplies the same complex orthogonal compression conclusion for any eligible \(T\). In particular, each such \(T\) of nilpotency index greater than the length of the Manin tuple, or of infinite nilpotency index, also admits an abstract orthonormal lattice with the same exact integral polynomial moment fibers. To see this, compress to the finite tuple of real symmetric coefficient matrices, considered as complex matrices, and take the integer span of the resulting orthonormal vectors. This argument establishes existence of the lattice without a computability assertion for arbitrary \(T\).

These are written proofs. The numerical-range inputs come from the cited earlier paper.