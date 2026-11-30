# Linear glue distance and polynomial canonization for symmetric circulants

Fix \(k\ge1\) and \(N=3^k\). On \(C=\mathbb Z/N\mathbb Z\) take a simple Cayley graph obtained by independently choosing each undirected nonzero step pair \(\{t,-t\}\) with probability one half, conditioned on choosing \(\{1,-1\}\). The condition makes every sample connected. For a binary adjacency \(A\), let its graph-glue distance mean
\[
 \delta_G=\min_{x\ne0}|\operatorname{supp}(x)\cup\operatorname{supp}(Ax)|.
\]
The support is counted in vertices.

**Theorem 1.** Every graph in this ensemble has a full Loos-compatible Riemannian symmetry system. With probability greater than \(1/3\), it simultaneously has \(\delta_G\ge N/32\) and all binary adjacency primary heads of rank at most three. When \(k\ge2\), the latter conclusion in this construction comes with a primary head of rank two and degree \(N/3\) whose primary projection separates all \(N\) sites. These graphs admit deterministic polynomial-time ordinary isomorphism decisions, witness recovery, exact counts, and canonization directly from adjacency. The algorithm uses the separating primary condition, which is polynomially recognizable, and needs no supplied Cayley coordinates or test of the distance.

The probability statement is an existence result and gives a sampler with constant success probability. The deterministic comparison and canonization algorithms act on all graphs passing the stated separating test. No success certificate for the linear glue distance is needed by those algorithms.

## Compatible reflections

The vertex reflection at \(x\) is \(z\mapsto 2x-z\); the edge reflection at the unordered pair \(\{x,y\}\) is \(z\mapsto x+y-z\). Each map preserves a Cayley graph with symmetric step set. Since \(N\) is odd, the vertex reflection fixes just \(x\), and the edge reflection exchanges its endpoints. All maps have order two. An affine map \(z\mapsto \epsilon z+b\), \(\epsilon\in\{1,-1\}\), conjugates a reflection with intercept \(c\) to the reflection with intercept \(\epsilon c+2b\). This sends either form of the reflection to the reflection at the transported center. Hence all Loos equations hold. This uses the midpoint realization in [Pongnakintr, Riemannian Symmetric Graphs, Proposition 6.2 and Section 6.2](https://hexagonmath.org/2611.01261v2). The same check applies on an arbitrary odd-order abelian Cayley group, without the primitive-action condition used elsewhere in that paper.

## Binary Fourier factors

Identify binary site vectors with \(R=\mathbb F_2[X]/(X^N-1)\). Adjacency acts by multiplying by a random step polynomial \(a\), fixed under \(X\mapsto X^{-1}\), with identity coefficient zero. In any inversion-fixed step polynomial, the paired coefficients cancel under evaluation at \(1\), so \(a(1)\) is exactly its identity coefficient.

For each \(j\ge1\), \(\operatorname{ord}_{3^j}(2)=2\cdot3^{j-1}\). Indeed a power of two equal to \(1\) modulo \(3^j\) has even exponent. For that exponent \(2u\), the valuation of \(4^u-1\) at \(3\) is \(1+\nu_3(u)\): it is one when \(3\nmid u\) by the geometric sum, and cubing a number equal to \(1\) modulo \(3\) increases this valuation by one, because the other factor \(w^2+w+1\) has valuation one. The cyclotomic factor \(\Phi_{3^j}\) is therefore irreducible over \(\mathbb F_2\), since the Frobenius orbit of a primitive \(3^j\)-th root has full size \(2\cdot3^{j-1}\). The squarefree factorization gives
\[
 R\cong \mathbb F_2\ \times\  \prod_{j=1}^k E_j,\qquad
 E_j=\mathbb F_{2^{\,2s_j}},\qquad s_j=3^{j-1}.
\]
Inversion \(X\mapsto X^{-1}\) is a nontrivial involution on each \(E_j\), since a primitive odd-order root of order greater than one differs from its inverse. Its fixed field there is \(K_j=\mathbb F_{2^{s_j}}\). The trivial factor is \(a(1)=0\). Thus, before conditioning on the step \(1\), the \(a_j\) are independently uniform in \(K_j\). This follows also directly because the original step choices are uniform on the entire binary space of inversion-fixed polynomials with \(a(1)=0\), which the Chinese remainder decomposition identifies with \(\{0\}\times\prod_j K_j\).

## A linear lower bound on glue support

For an input \(x\ne0\), let \(j\) be the highest field factor in which it has a nonzero component, and let \(j=0\) denote the case in which only the trivial factor is active. Both \(x\) and \(Ax\) are periodic with period dividing \(M=3^j\): multiplication by \(X^M-1\) vanishes on those active factors, which means that a shift by \(M\) fixes the coefficient vectors. Their support fraction in length \(N\) is precisely the corresponding two-coordinate support fraction in a period of length \(M\).

A nonzero pair of period \(M\le27\) cannot have support fraction below \(1/32\) since its period support is nonempty. Now fix \(j\ge4\). For any candidate pair of repeated period vectors \((x,y)\) with \(x_j\ne0\), the equality \(y=Ax\) requires a specific \(a_j=y_j/x_j\). Its unconditioned probability is at most \(2^{-s_j}=2^{-M/3}\). The number of candidates with support at most \(M/32\) in one period is bounded by
\[
 \sum_{t\le M/32} \binom Mt 3^t
 \ \le\ \left(96^{1/32}\frac{33}{32}\right)^M
 \ <\ 2^{9M/32}.
\]
For the middle step weight each term by \((1/96)^{t-M/32}\ge1\) and complete the binomial sum. For the strict inequality use \(96<2^7\) and \(33/32<2^{1/16}\), the latter following from \((1+1/32)^{16}\le e^{1/2}<2\). A union bound over the possible highest factors shows
\[
 \Pr[\delta_G<N/32]\le
 \sum_{j\ge4}2^{-5\,3^j/96}<
 \sum_{j\ge4}2^{-3^j/20}<\tfrac1{15}.
\]
For the last inequality use \(3^j\ge81(j-3)\) and sum the resulting geometric series with ratio \(2^{-81/20}<1/16\). This argument handles \(j=0\) and every lower-order factor as above, with no asymptotic exception.

## Bounded heads and one projection separating the sites

For \(j\ge2\) the unique maximal proper subfield of \(K_j\) is \(\mathbb F_{2^{s_j/3}}\). The probability that \(a_j\) fails to have field degree \(s_j\) is \(2^{-2\,3^{j-2}}\). Summing over \(j\ge2\) gives at most \(1/4+1/63\), by using \(3^{j-2}\ge3(j-2)\) when \(j\ge3\). Combining with the earlier failure bound gives a sum less than
\[
 \frac1{15}+\frac14+\frac1{63}=\frac{419}{1260}<\frac13.
\]
The event that step \(1\) is chosen has probability one half. Conditioning on it at most doubles the probability of the union of the two failures, so both conclusions hold together with probability greater than \(1/3\).

Suppose every \(a_j\) for \(j\ge2\) has full field degree. On \(E_j\), multiplication by the scalar \(a_j\) has minimal polynomial \(f_j\) of degree \(s_j\) and gives exactly two simple \(\mathbb F_2[A]\)-summands, since \(E_j\) is two-dimensional over \(K_j\). The irreducible degrees for \(j\ge2\) are distinct, and all exceed one. The degree-one primary spaces, coming only from the trivial summand and \(j=1\), have combined dimension three. These are semisimple blocks as well, proving the rank bound. If \(k\ge2\), the highest-degree factor \(f_k\) canonically identifies \(E_k\) as a primary subspace of adjacency. Under the Chinese remainder coordinates, the projection of a site vector \(X^t\) to this factor is its value \(\zeta_N^t\) at a primitive \(N\)-th root of unity. These \(N\) values are distinct. Thus this one low-head projection separates the sites.

## A general single-primary canonization theorem

**Theorem 2.** Fix a constant \(b\). Let a binary operator \(A\) on the site space of a graph be computable from adjacency by an isomorphism-equivariant polynomial-time rule. Suppose some primary projection has head rank at most \(b\) and sends different site vectors to different vectors. This condition is testable in polynomial time. The graph admits deterministic polynomial-time canonization, ordinary isomorphism decision and witness recovery, and exact isomorphism counts on this class.

Factor the characteristic polynomial over \(\mathbb F_2\), construct the primary projectors by the polynomial Chinese remainder theorem, and compute head dimensions and projected site equality by Gaussian elimination. Select the first usable irreducible factor according to a fixed ordering of binary polynomials. Its label is intrinsic. Write \(U\) for that primary module, \(\pi\) for its projection, \(f\) for its irreducible polynomial, and \(r\le b\) for its head rank.

The projected site vectors span \(U\), so there is an ordered \(r\)-tuple of them that gives a residue basis of \(U/f(A)U\). Such a tuple generates the full module: if \(W\) is its module span, then \(U=W+f(A)U\), and iterating the equality through powers of \(f(A)\) gives \(U=W\) by nilpotence on \(U\). Enumerate all such tuples, at most \(N^b\). From a tuple obtain an ordered binary basis of \(U\) by greedily taking independent vectors from its \(A\)-powers in a fixed order, using powers below \(N\). For that chart, express every \(\pi(e_v)\) in the obtained basis, and sort sites by their distinct coordinate strings. The set of resulting ordered adjacency matrices is invariant under graph isomorphism: it transports \(A\), \(\pi\), all enumerated tuples and their ordered power bases. The least ordered adjacency matrix is a canonization, since every candidate is a relabeling of the input. A minimizing tuple supplies an explicit isomorphism onto the canonical form.

To find and count all isomorphisms of two equal-sized graphs in this class, choose one generating tuple on the source and try every target image tuple. Every actual isomorphism induces a module map that is determined by these images. Recover the only possible map from the fixed source power basis, check commutation with the operators and check where all projected sites go. Since projections are injective and give finite sets of equal size, checking the resulting bijection against adjacency gives exactly the isomorphisms. Each successful image tuple identifies exactly one bijection, giving the exact count. If the selected irreducible differs between the inputs, no isomorphism exists. The finite field factorization and all linear operations here have polynomial bit complexity at fixed base field.

For Theorem 1 with \(k\ge2\) take the actual binary adjacency as the operator and \(b=2\). For \(k=1\) direct comparison on three vertices suffices. If \(\delta_G\ge N/32\), the short-word Lens charts with any fixed support cutoff are empty for sufficiently large \(N\). The separating primary gives a canonical route on this class anyway. Also, a decomposition \(A=R+S\) with \(R\) symmetric of fixed rank \(u\) and \(S\) of fixed row weight \(v\) would give \(\delta_G\le(u+1)(v+1)\): a dependent set of at most \(u+1\) columns of \(R\) yields a nonzero \(x\) with \(Rx=0\), and the symmetric sparse matrix \(S\) contributes at most \(v(u+1)\) output positions. Thus the rank-plus-sparse criterion also fails here for fixed bounds when \(N\) grows.

## Exact ordinary automorphism group and unique full system

**Theorem 3.** Suppose \(N=3^k\ge9\) and the top step scalar \(a_k\) has full field degree \(s_k=N/3\). Then the entire ordinary automorphism group of the graph is the dihedral action \(t\mapsto \epsilon t+b\) on \(C\), and the graph admits exactly one ordinary full Loos-compatible system. That system is constructible in deterministic polynomial time from raw adjacency. The lower step scalars need no full-degree promise for this theorem.

The top factor \(E=E_k\) is intrinsically a primary space in this case, because the minimal polynomial of \(a_k\) has larger degree than any factor from the lower summands. Write \(K=\mathbb F_2[a_k]=K_k\), let \(z\mapsto\bar z\) be inversion on the primitive root extended as the nontrivial \(K\)-automorphism of \(E\), and put \(H=\{\zeta_N^t:t\in C\}\). The norm \(z\bar z\) equals \(1\) on \(H\). Every graph automorphism commutes with \(A\), hence induces a \(K\)-linear invertible map on \(E\), and it preserves \(H\) by the intrinsic site projection. A \(K\)-linear map of the two-dimensional space \(E\) has the unique form
\[
 L(z)=u z+v\bar z,\qquad u,v\in E.
\]
Indeed these expressions form a four-dimensional \(K\)-space of maps: if the expression is identically zero, evaluating at \(1\) gives \(u+v=0\), and evaluating at a \(z\notin K\) then gives \(u=v=0\).

For every \(z\in H\), the equation \(L(z)\overline{L(z)}=1\) gives
\[
 (u\bar v)z^4+(u\bar u+v\bar v-1)z^2+v\bar u=0.
\]
Here \(\bar z=z^{-1}\), and the equation follows by multiplying the norm identity by \(z^2\). Since \(|H|>4\), each coefficient vanishes. Thus \(u=0\) or \(v=0\). The nonzero coefficient lies in \(H\), since it is \(L(1)\). On site projections this is a rotation \(\zeta_N^t\mapsto\zeta_N^{t+b}\) or reflection \(\zeta_N^t\mapsto\zeta_N^{b-t}\). Those maps all preserve the undirected Cayley adjacency. Since the primary projection separates sites, the group of graph automorphisms is exactly this dihedral group and has order \(2N\).

Its only involutions are the reflections, since \(N\) is odd. For a vertex \(x\) the unique one fixing it has intercept \(2x\), and for an edge \(\{x,y\}\) the unique one exchanging endpoints has intercept \(x+y\). These witnesses form the compatible system proved above, so its ordinary uniqueness follows. Theorem 2 enumerates the ordinary automorphisms from raw adjacency in polynomial time; selecting the local witnesses from that list constructs the unique full system without a supplied chart. In addition, any isomorphism between two graphs satisfying the top-degree condition must conjugate their cyclic rotation subgroups, since the rotations are exactly the odd-order elements of their dihedral groups. In cyclic coordinates an isomorphism therefore has the form \(t\mapsto at+b\) for a unit \(a\) modulo \(N\), and occurs exactly when the multiplier sends one step set to the other.

## Scope and sources

Circulant graph isomorphism in supplied cyclic coordinates already has polynomial algorithms, and the prior graph-code literature constructs and studies high-distance additive codes from circulant adjacency. The conclusions here are the joint probability bound for linear graph-glue distance and a separating binary primary, the explicit compatible reflections, the raw-adjacency canonization theorem with no cyclic coordinates, and the resulting exact dihedral group and unique full system from the top-degree condition. They do not classify arbitrary high-distance Riemannian symmetric graphs or settle general graph isomorphism. The arguments are informal, and priority for the combined conclusions is unverified. [Muzychuk and Ponomarenko, Testing isomorphism of circulant objects in polynomial time](https://doi.org/10.1016/j.jcta.2019.105128) · [Grassl and Harada, New self-dual additive \(\mathbb F_4\)-codes constructed from circulant graphs](https://arxiv.org/abs/1509.04846) · [Shi, Wu and Solé, Asymptotically Good Additive Cyclic Codes Exist](https://arxiv.org/abs/1709.09865)
