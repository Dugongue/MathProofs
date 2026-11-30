# Frobenius trace comparisons for transporter families

Axiom's Ramanujan–Petersson proof matches arithmetic power sums with Frobenius traces on an open parameter curve, then separates the relevant magnitudes using Weil II. These results use the trace-comparison step for finite witness families. [Axiom technical report, pp. 5–7](https://github.com/AxiomMath/RamanujanPetersson/blob/dd91d581966c5c49e9b1221afe2530e326718dba/TechnicalReport.pdf)

## 1. Exact recovery of joint transporter counts

**Theorem.** Let \(U/\mathbb F_q\) be a smooth geometrically connected affine curve with smooth compactification of genus \(g\) and \(s\) geometric boundary points. Let \(T_i\to U\), for \(1\le i\le h\), be finite étale covers of degrees \(m_i\), tamely ramified at the boundary. Write \(\Omega_i\) for their geometric fibers and \(G\trianglelefteq \Gamma\le\prod_i S_{\Omega_i}\) for the geometric and arithmetic monodromy groups on their disjoint union. Fix a representative \(\sigma\in\Gamma\) of geometric Frobenius in the cyclic quotient \(\Gamma/G\). For \(u\in U(\mathbb F_{q^r})\), put \(w_i(u)=|T_{i,u}(\mathbb F_{q^r})|\).

Let \(N_{\mathbf j}(r)\) count the \(u\) with \(w_i(u)=j_i\) for all \(i\), and let \(\pi_{\mathbf j}(r)\) be the fraction of \(\sigma^rG\) whose fixed-point counts on the \(\Omega_i\) are exactly \(\mathbf j\). Then
\[
\left|q^{-r}N_{\mathbf j}(r)-\pi_{\mathbf j}(r)\right|
\le (2g+s-1)q^{-r/2}\prod_i {m_i\choose j_i}2^{m_i-j_i}.
\]
Every probability is a multiple of \(1/|G|\). Thus one recovers the histogram by rounding to that grid when the error is less than \(1/(2|G|)\). The grid \(1/\prod_i m_i!\) also works, with the corresponding error threshold. A run of \([\Gamma:G]\) sufficiently large consecutive extension degrees recovers the histogram for every residue class. The grid using factorials follows from Lagrange's theorem. A zero entry excludes the corresponding outcome throughout its residue class, including smaller extensions. Every positive entry is realized on every extension in its class once the error is less than \(1/|G|\).

For example, finite étale algebras over \(U\) have finite étale unital-isomorphism functors. The orientation-preserving subfunctor is also finite étale for orientations descended from ordered geometric primitive idempotents. For simultaneous tests represented by such covers, select the tuples \(\mathbf j\) on which their existence answers or exact witness counts disagree. Vanishing of those histogram entries in all residue classes is equivalent to agreement at every finite-field point of \(U\).

**Proof.** For nonnegative integers \(k_i\le m_i\), form the product over \(U\) of the covers of ordered distinct \(k_i\)-tuples in each fiber. Each is the complement of the pairwise diagonals in the \(k_i\)-fold fiber power, and the zero-fold power is \(U\). The product is finite étale and tame. Its fiber is \(\Omega(\mathbf k)=\prod_i\Omega_i^{\underline{k_i}}\) and its rank is \(R_{\mathbf k}=\prod_i(m_i)_{k_i}\), where \((x)_k=x(x-1)\cdots(x-k+1)\). For a prime \(\ell\) different from the characteristic, its \(\mathbb Q_\ell\) permutation sheaf has local trace \(\prod_i(w_i(u))_{k_i}\), the number of ordered tuples fixed pointwise.

The Grothendieck–Lefschetz trace formula expresses the sum of local traces using compactly supported cohomology. Degree zero vanishes for the lisse sheaf on the affine curve. Degree two is the space of \(G\)-coinvariants with a Tate twist \((-1)\). Averaging over \(G\) identifies coinvariants with invariants and commutes with \(\sigma\), so the degree-two trace is
\[
q^r\,\frac{1}{|G|}\sum_{\gamma\in \sigma^rG}
        \prod_i (|\Omega_i^\gamma|)_{k_i}.
\]
The sheaf has finite monodromy and weight zero. Weil II bounds every eigenvalue on degree one by \(q^{1/2}\) in absolute value. The tame Grothendieck–Ogg–Shafarevich formula gives
\[
b_1=b_2+(2g+s-2)R_{\mathbf k}\le (2g+s-1)R_{\mathbf k},
\]
since the Swan conductors vanish and \(b_2\le R_{\mathbf k}\). After division by \(q^r\prod_i k_i!\) the binomial moments differ by at most
\[
(2g+s-1)q^{-r/2}\prod_i {m_i\choose k_i}.
\]
[Trace formula](https://stacks.math.columbia.edu/tag/03UG) · [Deligne, Weil II, §3.3](https://www.numdam.org/item/PMIHES_1980__52__137_0/) · [Grothendieck–Ogg–Shafarevich in the curve case](https://arxiv.org/abs/math/0402010)

Apply
\[
\mathbf 1_{\{w=j\}}=\sum_{k=j}^m(-1)^{k-j}{k\choose j}{w\choose k}
\]
in each coordinate. The right side vanishes for \(w<j\), and for \(w\ge j\) it equals \({w\choose j}(1-1)^{w-j}\). The total error in each coordinate uses
\[
\sum_{k=j}^{m}{k\choose j}{m\choose k}={m\choose j}2^{m-j}.
\]
This proves the estimate. If a histogram entry is zero, every element of the coset avoids the specified tuple. Each point over the relevant extension has Frobenius in that coset, so avoids the tuple as well. Conversely, a positive entry eventually produces a positive count on any sufficiently large extension in its class. This proves the claims about agreement.

The result uses effective Frobenius equidistribution. Its specific outputs are the joint binomial error bound and the exact rounding criterion for simultaneous witness counts.

## 2. Identical determinant-filtered witness counts over every finite fiber

**Theorem.** For every odd prime power \(q\), there are two families \(A,B\) of six-dimensional finite étale multiplication tensors over \(U=\mathbb A^1_{\mathbb F_q}\setminus\{0,1\}\) with the following properties.

- Over \(\mathbb F_q(t)\) the tensors are nonisomorphic under the unrestricted three-factor action.
- For every extension \(\mathbb F_Q/\mathbb F_q\) and every \(t\in U(\mathbb F_Q)\), the tensors are isomorphic in the determinant-one action. For each specified determinant triple in \((\mathbb F_Q^\times)^3\), the number of transporters from \(A_t\) to \(B_t\) equals the number from \(A_t\) to itself in the chosen bases.
- There are \((Q-4-\chi_Q(-1))/4\) split parameters, where \(\chi_Q\) is the quadratic character. The other \((3Q-4+\chi_Q(-1))/4\) parameters have common splitting type \(1^2 2^2\). The determinant-one count is \(360(Q-1)^{10}\) on split parameters and \(8(Q-1)^2(Q^2-1)^4\) on type \(1^2 2^2\).

**Proof.** Put \(R=\mathbb F_q[t,1/(t(t-1))]\). The extension \(E=R[\sqrt t,\sqrt{t-1}]\) is a finite étale Klein-four torsor. It has degree four even over \(\overline{\mathbb F_q}(t)\), since valuations at 0 and 1 detect two independent square classes. Set
\[
A=E\times R\times R,\qquad
B=R[\sqrt{t}]\times R[\sqrt{t-1}]\times R[\sqrt{t(t-1)}].
\]
Their generic field degree partitions are \(4+1+1\) and \(2+2+2\). The two standard linearly equivalent Klein-four actions have these orbit decompositions. Every nonidentity element has cycle type \(1^2 2^2\) on both six-point sets. Thus every fiber Frobenius has the same cycle type in the two actions, giving a finite-field algebra isomorphism. [Lin–Shinder–Zimmermann, Example 2.4](https://api.algebraicgeometry.nl/Article/20075/2023-6-024.pdf) · [Finite étale algebras and Galois sets](https://stacks.math.columbia.edu/tag/04JI)

Order the primitive idempotents of both split algebras over the torsor. Every Klein-four element permutes the idempotents of each algebra with even sign. The ordered wedges therefore descend to \(R\)-generators of the determinant lines of \(A\) and \(B\). There are explicit bases with these volumes. Set \(a=\sqrt t\) and \(b=\sqrt{t-1}\), and order the embeddings of \(E\) by \((a,b),(-a,b),(a,-b),(-a,-b)\). With the basis \(1,a,b,ab\), the evaluation matrix has determinant \(16t(t-1)\) by the four-by-four sign matrix. Adjoin the two unit basis vectors for the two copies of \(R\) in \(A\). For \(B\) take the three standard quadratic bases \(1,a\), \(1,b\), and \(1,ab\), with positive square-root choice first in each pair of embeddings. The evaluation matrix has determinant \((-2a)(-2b)(-2ab)=-8t(t-1)\). In either list, divide its first vector by the displayed determinant, a unit in \(R\), so the wedge becomes the chosen primitive-idempotent wedge. A geometric unital algebra isomorphism now has determinant \(+1\) or \(-1\), according to its permutation sign. In a finite fiber the algebra isomorphisms are the bijections intertwining the two Frobenius permutations. Exactly half have each sign. Composition with any transposition in the split case, or a flip within a two-cycle in type \(1^2 2^2\), switches sign and commutes with Frobenius.

In the bilinear multiplication convention, a tensor transporter is a triple of linear bijections with \(h(xy)=f(x)g(y)\). With \(u=f(1)\) and \(v=g(1)\), one has \(h(x)=ug(x)=vf(x)\). Thus \(u,v\) are units by surjectivity of their multiplication maps, and
\[
(f,g,h)=(m_u\varphi,m_v\varphi,m_{uv}\varphi)
\]
for the unital algebra isomorphism \(\varphi=(uv)^{-1}h\). Substitution proves the converse, and the formulas recover all three parameters. This proves generic tensor nonisomorphism. [Grochow–Qiao, tensor isomorphism and algebra isomorphism](https://doi.org/10.1137/21M1441110)

For a finite étale algebra over \(\mathbb F_Q\), the norm on units is onto because each finite field factor has a surjective norm. Each norm fiber has size \(U_Q/(Q-1)\), where \(U_Q\) is the number of units. If the prescribed determinant triple is \((a,b,c)\), the determinant of the unital part must be \(ab/c\). The count is zero if \(ab/c\notin\{\pm1\}\), and otherwise equals
\[
\frac12|\operatorname{Iso}_{\rm alg}(A_t,B_t)|\left(\frac{U_Q}{Q-1}\right)^2.
\]
This is because for each unital part of sign \(ab/c\), the first two determinant equations prescribe independent norms of \(u,v\) and the third follows. The same argument works for \((A_t,A_t)\), whose local algebra type is identical. The split type has \(U_Q=(Q-1)^6\) and \(6!\) algebra isomorphisms. The other type has \(U_Q=(Q-1)^2(Q^2-1)^2\) and \(2!\,2!\,2^2=16\) algebra isomorphisms, by permuting equal-degree factors and choosing field automorphisms. These give the two determinant-one formulas. Conversion to the three-mode tensor convention carries each prescribed determinant triple bijectively to a prescribed triple and preserves determinant-one witnesses.

The split parameters are precisely the \(t\ne0,1\) for which both \(t,t-1\) are squares. Their number is
\[
\frac14\sum_{t\ne0,1}(1+\chi_Q(t))(1+\chi_Q(t-1))
=\frac{Q-4-\chi_Q(-1)}4.
\]
The two individual character sums restricted to \(t\ne0,1\) are \(-1\) and \(-\chi_Q(-1)\). The sum \(\sum_t\chi_Q(t(t-1))\) is \(-1\) because the number of solutions to \(y^2=t(t-1)\) is \(Q-1\) by the invertible change of coordinates \((2t-1-2y)(2t-1+2y)=1\). The excluded parameters contribute zero to this last sum. Subtracting the split count from \(Q-2\) gives the other count.

The permutation-character relation is classical. Earlier project work uses the same orbit partitions for locally isomorphic number-field algebras and cubic forms. The scope here is the determinant-filtered three-tensor witness equality over the entire finite-field family, with explicit fiber counts. [Earlier number-field construction](https://github.com/Dugongue/MathProofs/blob/main/TensorFormQuestions/RingAndLocalGlobal.md)

Both proofs are informal.
