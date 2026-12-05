# Field-natural contraction of the asymptotic tensor spectrum

**Theorem.** Let \(K\) be any field of characteristic zero, let \(k\ge 2\), and choose a tensor leg \(i\). The asymptotic spectrum \(\Delta_k(K)\), with the topology of pointwise convergence, strongly deformation retracts to the \(i\)-th flattening rank \(r_i\). The deformation is natural in field embeddings. In particular, for any embedding \(K\hookrightarrow L\) of characteristic-zero fields, the fiber over \(r_i\) of the restriction map \(\Delta_k(L)\to\Delta_k(K)\) is contractible. The subspace of \(\Delta_k(L)\) fixed by any collection of field automorphisms of \(L\) is contractible as well.

Vrana and Zuiddam prove contractibility over \(\mathbb C\). Zhou proves path-connectedness over arbitrary fields and distinguishes it from contractibility in Remark 4.14. The field-natural deformation below applies to arbitrary characteristic-zero fields, including fields with no embedding into \(\mathbb C\). The proof uses the semiring interpolation theorem of Vrana and Zuiddam. [Vrana–Zuiddam, Theorems 2.4, 2.10 and 3.1](https://arxiv.org/html/2611.34664v1) · [Zhou, Corollary 4.13 and Remark 4.14](https://arxiv.org/html/2611.38525v2)

## Tensors and the interpolation criterion

Write \(S_k(K)\) for the semiring of \(k\)-tensor classes under mutual restriction. The notation \(a\le b\) means that \(a\) is obtained from \(b\) by a product of \(K\)-linear maps, one per leg. Sum is direct sum, and multiplication is the Kronecker product. The integer \(m>0\) in this semiring denotes the \(k\)-leg diagonal tensor \(\sum_{j=1}^m e_j^{\otimes k}\). Spectral points are nonnegative real semiring homomorphisms monotone under restriction. Each \(r_i\) is a spectral point because it is the rank of a bipartite matrix flattening. For a nonzero tensor \(x\), the restriction \(1\le x\) gives \(f(x)\ge 1\).

We use the following case of the interpolation theorem. Let \(\mathcal A\) be a multiplicatively closed set of nonzero tensor classes containing the positive integers, with \(a\le x\) for some \(a\in\mathcal A\) for each nonzero \(x\). Suppose there are decompositions
\[
 a_{n,j}\le x^n\le \bigoplus_{j=1}^{q_n}a_{n,j},\qquad
 a_{n,j}\in\mathcal A,\qquad q_n^{1/n}\longrightarrow 1.
\]
If \(f,g\) are spectral points and, for all \(a\in\mathcal A\), \(n\ge 0\) and \(a^n\le b\oplus c\), one has
\[
 1\le \frac{f(b)}{f(a)^n}+\frac{g(c)}{g(a)^n},
\]
there is a spectral point \(H(f,g,t)\) taking the values \(f(a)^{1-t}g(a)^t\) on \(\mathcal A\) for every \(t\in[0,1]\). The criterion is Vrana–Zuiddam's cover property with factor \(1\). This extension is unique. Indeed, the displayed decompositions imply that the ratio of two spectral points agreeing on \(\mathcal A\), in either order, is at most \(q_n^{1/n}\) at \(x\). The restriction from the spectrum to the product of evaluation coordinates over \(\mathcal A\) is therefore an embedding: the spectrum is compact, since it is cut out by closed equalities and inequalities inside the product of the intervals \([0,R(x)]\), where \(R(x)\) is the ordinary tensor rank. [Vrana–Zuiddam, Definition 2.1 and Theorem 2.10](https://arxiv.org/html/2611.34664v1)

## Decomposition over the ground field

A representative is *concise* if its support spans each of its leg spaces. Every tensor class admits such a representative by shrinking all legs to their supports. Restrictions between equivalent concise representatives are invertible on all legs because each is surjective and mutual restrictions force equality of dimensions.

Define \(\mathcal A_i(K)\) to consist of the nonzero tensor classes having a concise representative invariant under a finite group acting on its legs, with an absolutely irreducible representation on leg \(i\). Products lie in \(\mathcal A_i(K)\). Use the product group on a Kronecker product and extend to an algebraic closure. The external tensor product of two irreducible modules for the two finite groups is irreducible for their product, because the linear spans of the two group images are the full endomorphism algebras by Burnside's theorem. Kronecker products of concise tensors are concise by multiplicativity of each flattening rank.

Every diagonal \(m\) lies in \(\mathcal A_i(K)\). Choose another leg \(j\). Let the signed permutation group act by the same signed permutation on \(i,j\) and by its underlying permutation on each remaining leg. Each diagonal term picks up the square of a sign, so this action fixes the diagonal tensor. On leg \(i\), invariant subspaces over an algebraic closure are coordinate subspaces, since half the difference between the identity and a coordinate sign flip is the projection to that coordinate. Transitivity of the permutations yields irreducibility. In particular \(1\in\mathcal A_i(K)\) restricts from every nonzero tensor.

For \(x\in V_1\otimes\cdots\otimes V_k\) let \(d_j=\dim_K V_j\), with \(x\ne 0\). Decompose each \(V_j^{\otimes n}\) as a sum of irreducible \(K[\mathfrak S_n]\)-modules for the action permuting the \(n\) factors. In characteristic zero the group algebra of \(\mathfrak S_n\) is split semisimple over \(\mathbb Q\) and remains split after scalar extension. Equivalently, the rational Specht modules become all the irreducible complex representations and remain absolutely irreducible over any characteristic-zero field. Therefore all of the chosen summands are absolutely irreducible over \(K\). [Vershik–Okounkov, Proposition 6.1](https://arxiv.org/abs/math/0503040)

The projections to these summands commute with \(\mathfrak S_n\) and are linearly independent in the corresponding endomorphism centralizer. A basis of the centralizer consists of the indicator matrices of the orbits on ordered pairs of basis words of length \(n\) on a \(d_j\)-letter alphabet. In fact, commutation with all permutation matrices is precisely the condition that matrix entries be constant on these orbits. A pair orbit is determined by the joint counts of the \(d_j^2\) ordered letter pairs. There are at most \((n+1)^{d_j^2}\) such count lists. Thus there are at most this many irreducible summands on leg \(j\).

Apply every tuple of leg projections to \(x^{\otimes n}\). The result is fixed by the simultaneous \(\mathfrak S_n\)-action because \(x^{\otimes n}\) and the projections are equivariant. Each nonzero projected tensor is concise on its projected leg spaces: its support on any leg is a nonzero \(\mathfrak S_n\)-submodule of that irreducible leg. In particular its class is in \(\mathcal A_i(K)\). Each projected tensor is a restriction of \(x^n\), and their sum in the original space is \(x^{\otimes n}\), a restriction of their direct sum. The number is positive and at most \((n+1)^{\sum_j d_j^2}\). This gives the required decompositions over \(K\).

## Cover with a singleton flattening rank

Let \(a\in\mathcal A_i(K)\) have a concise representative with \(i\)-th leg \(V\), \(\dim_K V=d\), and symmetry group \(G\). Suppose \(b\) is obtained by a linear map \(\pi\) of rank \(r\) on that leg, leaving the other legs unchanged. We first show that
\[
 f(b)\ge \frac{r}{d} f(a).
\]
For \(r=0\) this holds by nonnegativity. For \(r>0\), the subspace-translate bound for an irreducible finite-group representation gives at most \((d/r)(1+\log d)\) translates \(g_\ell\ker\pi\) with zero intersection. This bound holds over any field. For completeness, the average of \(\dim(U\cap gW)\) is at most \(\dim(U)\dim(W)/d\): the function
\[
 U\longmapsto d\sum_{g\in G}\dim(U\cap gW)-|G|\dim(W)\dim(U)
\]
is integer valued, bounded, invariant and supermodular. A maximizer of largest dimension contains all of its translates, by applying supermodularity to its sum and intersection with a translate. It is therefore either \(0\) or \(V\), and its value is zero. Applying the average bound successively with \(W=\ker\pi\) shrinks the intersection dimension at least geometrically by the factor \(1-r/d\). The claimed count follows by \(-\log(1-r/d)\ge r/d\), with one translate when \(r=d\). [Vrana–Zuiddam, Lemmas 3.6–3.7](https://arxiv.org/html/2611.34664v1)

The joint map on \(V\) with components \(\pi g_\ell^{-1}\) is injective and therefore has a left inverse. Each tensor obtained by \(\pi g_\ell^{-1}\) on leg \(i\) is equivalent to \(b\) by the simultaneous invariance of \(a\): the \(g_\ell\) action on other legs converts its coordinates to those of \(b\), up to the direction of the invertible change of coordinates. Apply the left inverse on leg \(i\) and the summing maps on the other legs to a direct sum of the resulting tensors. This recovers \(a\). Consequently,
\[
 f(a)\le (d/r)(1+\log d)\, f(b).
\]
Apply this inequality to \(a^n\) and \(\pi^{\otimes n}\), using the multiplicative closure of \(\mathcal A_i(K)\). Taking \(n\)-th roots gives the desired inequality since \((1+n\log d)^{1/n}\to1\).

Consider \(a\le b\oplus c\). Use concise representatives, and realize the restriction by legwise maps. The image of the \(i\)-th leg of \(c\) in that of \(a\) has dimension at most \(r_i(c)\). Quotient the \(i\)-th leg of \(a\) by this image. The resulting tensor \(a'\) is a restriction of \(b\), because the contribution of \(c\) is killed. If \(r_i(c)<d\), the quotient has rank at least \(d-r_i(c)\), giving
\[
 f(b)\ge f(a')\ge \bigl(1-r_i(c)/r_i(a)\bigr)f(a).
\]
If \(r_i(c)\ge d\), the same inequality follows from \(f(b)\ge0\). Rearrangement gives the cover property with \(g=r_i\) and \(n=1\). Apply the same argument to \(a^n\), including \(a^0=1\), and use multiplicativity to obtain it for every \(n\).

## Contraction and field naturality

For \(0\le t\le 1\) the criterion now gives a unique spectral point \(H_{K,i}(f,t)\) with
\[
 H_{K,i}(f,t)(a)= f(a)^{1-t}r_i(a)^t
 \qquad (a\in\mathcal A_i(K)).
\]
Joint continuity follows from continuity of these coordinates and the product embedding. Uniqueness shows that \(H_{K,i}(f,0)=f\), \(H_{K,i}(f,1)=r_i\), and \(H_{K,i}(r_i,t)=r_i\) for every \(t\).

For an embedding \(\iota:K\hookrightarrow L\), denote extension of tensor coefficients by \(\iota_*:S_k(K)\to S_k(L)\). It preserves restrictions, sums and products. Scalar extension preserves flattening rank and conciseness, and absolute irreducibility survives extension, so \(\iota_*\mathcal A_i(K)\subseteq\mathcal A_i(L)\). Therefore the pullback of \(H_{L,i}(f,t)\) and \(H_{K,i}(f\circ\iota_*,t)\) agree on \(\mathcal A_i(K)\). By uniqueness they agree everywhere. This proves naturality, yields the contraction on the fiber over \(r_i\), and preserves every field-automorphism fixed-point subspace throughout the deformation. \(\square\)

