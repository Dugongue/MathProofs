# Decoding normal syndromes of random cubic tensors

Fix a finite field \(k=\mathbb F_q\), put \(V_i=k^n\) for \(1\le i\le3\), and set \(W=V_1\otimes V_2\otimes V_3\). For \(A=(A_1,A_2,A_3)\) write

\[
D_A=A_1\otimes I\otimes I+I\otimes A_2\otimes I+I\otimes I\otimes A_3,
\quad d_T(A)=D_AT,
\quad N_T=W/\operatorname{im}d_T.
\]

The three mode ranks of \(E\) are the dimensions of the three images of \(E\) under contraction in the other two modes. Thus \(E\) lies in the tensor product of its three mode supports. The results below apply to the full normal quotient \(N_T\) in any explicit quotient coordinates.

**Theorem.** Let \(1\le s\le C\log_q n\) for a fixed constant \(C\). There is a \(\prod_i\mathrm{GL}(V_i)\)-invariant class of cubic tensors of uniform density \(1-q^{-\Omega(n)}\) on which all of the following hold.

1. For every choice of the distinguished mode \(i\), each coset of \(\operatorname{im}d_T\) contains at most one tensor with mode ranks at most \(s^2\) in mode \(i\) and at most \(s\) in both other modes.
2. Given the coset explicitly, a Las Vegas algorithm decides whether this representative exists and finds it when it does, in expected polynomial time. The same class of tensors works for every coset and all three modes. There is also a deterministic algorithm on a possibly basis-dependent, efficiently recognizable class of displayed tensors with the same density bound.
3. Ordinary TI queries on polynomial-size tensors over \(k\) can compare exact normal syndromes or named subspaces of syndromes alongside comparison of the base tensors. On the class in part 1, comparison of supplied bounded-rank syndromes also compares their actual representatives.

The proof uses the fixed-space estimate and eigenvalue-deficit counting from the random stabilizer theorem. The additional step is a restriction to a constant number of randomly chosen contractions, which keeps enough rank to invert the derivative when the contractions kill the error. [Random stabilizer theorem, §1](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/LatticeProofTransfers/TensorStabilizers.md)

## 1. Rank on selected contractions

For an \(n\times n\) matrix \(A_i\) define

\[
j(A_i)=n-\max_{\lambda\in\overline{k}}\dim_{\overline{k}}\ker(A_i-\lambda I).
\]

If \(j=\max_i j(A_i)>0\), choose a mode \(a\) attaining \(j\). With the other modes grouped, \(D_A=A_a\otimes I+I\otimes B\) for an operator \(B\) on \(k^{n^2}\). The fixed-space estimate gives

\[
\operatorname{rank} D_A\ge jn^2.
\]

For clarity, for any square operator \(C\) on an \(h\)-dimensional space, the kernel of \(A_a\otimes I_h+I_n\otimes C\) is an intertwiner space between \(-A_a^{\mathsf T}\) and \(C\). Over \(\overline k\), a Jordan block of \(C\) of length \(u\) receives a space of dimension at most \(u(n-j)\), since \(-A_a^{\mathsf T}\) has at most \(n-j\) blocks at the matching eigenvalue. Summing over the blocks gives kernel dimension at most \(h(n-j)\). Passing to \(\overline k\) preserves matrix rank.

Choose two distinct modes \(b,c\), and in each choose an ordered set of \(r=8\) independent covectors. Let \(\pi\) record all contractions by these covectors in either mode, keeping both other indices. Select one of \(b,c\) different from \(a\). Its output projection in the grouped coordinates above is \(I_n\otimes P\) with \(P:k^{n^2}\to k^{rn}\) surjective. Choose a section \(J\) of \(P\). The restriction of this part of \(\pi D_A\) along \(I_n\otimes J\) is

\[
A_a\otimes I_{rn}+I_n\otimes(PBJ).
\]

Applying the kernel estimate now gives \(\operatorname{rank}(\pi D_A)\ge jrn\). This bound holds for every allowed choice of covectors. For a scalar triple whose scalars sum to a nonzero element, \(D_A\) is a nonzero multiple of the identity. One of the two output projections then gives \(\operatorname{rank}(\pi D_A)\ge rn^2\).

At most \(q^{3+6nj}\) triples have maximum deficit \(j\). For \(j<n/2\), each factor has an eigenspace of dimension greater than \(n/2\) for one eigenvalue. Frobenius conjugacy forces that eigenvalue to lie in \(k\). Subtracting it leaves a rank-at-most-\(j\) matrix, which can be specified by an \(n\times j\) times a \(j\times n\) factorization. The bound also holds when \(j\ge n/2\), by the count \(q^{3n^2}\) of all triples. For a fixed contraction choice, \(\pi d_T(A)=0\) has probability \(q^{-\operatorname{rank}(\pi D_A)}\) for uniform \(T\). Therefore the probability that the contraction choice fails to make \(\pi d_T\) injective modulo the scalar triples of sum zero is at most

\[
\varepsilon_n
=q^3\frac{q^{-2n}}{1-q^{-2n}}+q^{3-8n^2}.
\]

## 2. Uniqueness and decoding

Fix a mode order for the bounds \((s^2,s,s)\). A difference of two such tensors has ranks at most \((2s^2,2s,2s)\). The number of tensors with these larger bounds is at most

\[
q^{\,n(2s^2+4s)+8s^4}.
\]

To count them, choose three linear maps into the whole mode spaces from spaces of these three prescribed smaller dimensions, and then choose the tensor in their product. For each fixed candidate \(E\) and nonscalar \(A\), the condition \(D_AT=E\) has probability at most \(q^{-jn^2}\). A scalar triple of nonzero sum contributes probability \(q^{-n^3}\). The zero-sum scalar triples contribute only the zero tensor. The union bound for a nonzero vector of these ranks to lie in \(\operatorname{im}d_T\) is at most

\[
q^{\,n(2s^2+4s)+8s^4}
\left(q^3\frac{q^{-(n^2-6n)}}{1-q^{-(n^2-6n)}}+q^{3-n^3}\right).
\]

For \(s=O(\log_q n)\), the bound is \(q^{-n^2+O(n\log^2 n+\log^4 n)}\). Apply it in all three mode orders to get uniqueness of the representative.

Here is a deterministic contraction search that certifies uniqueness and also permits an exact negative answer. Fix an auxiliary subspace \(F_i\subset V_i^*\) of dimension \(t=2s+r\) in each mode. For every pair \(b,c\) of distinct modes, choose every \(r\)-dimensional subspace of \(F_b\) and every \(r\)-dimensional subspace of \(F_c\), and use their bases as the covectors in §1. Call the triple \((F_1,F_2,F_3)\) good for \(T\) if all the resulting \(\pi d_T\) maps are injective modulo the zero-sum scalar triples. A good triple is verifiable by polynomially many rank checks. Indeed, there are at most \(3q^{2rt}\) contraction choices, which can be enumerated by taking full-row-rank \(r\times t\) coordinate matrices. With \(r=8\) and \(s=O(\log_q n)\) this bound is polynomial in \(n\).

For any tensor \(E\) with supports of dimension at most \(2s\) in modes \(b,c\), each selected window intersects the annihilator of the corresponding support in dimension at least \(r\). Thus at least one enumerated contraction kills \(E\). For a good triple, if two candidate errors with the stated bounds have the same syndrome, pick such a contraction for their difference. Since that difference is a derivative and a good contraction kills only the zero derivative, the errors coincide. This uses only the two bounds in modes \(b,c\).

Given a representative \(Y\) of the syndrome, take the pair \(b,c\) of modes with bound \(s\). At each enumerated contraction \(\pi\), solve \(\pi d_T(A')=\pi Y\) when consistent. Check whether \(Y-d_T(A')\) has the required mode ranks. Any passing residual is a representative. Conversely, if \(Y=E+d_T(A)\) for an allowed \(E\), the good triple contains a contraction killing \(E\). Its restricted equation is consistent. Every solution there differs from \(A\) by zero-sum scalars and gives residual \(E\). Exhausting the family without a passing residual proves absence of a representative.

For any fixed window triple, the failure probability over uniform \(T\) is at most \(3q^{2rt}\varepsilon_n\), by §1 and a union bound. Taking the windows to be the first \(t\) coordinate covectors in each mode gives the deterministic algorithm on an efficiently recognizable class of displayed arrays with this density bound.

For the invariant version, use uniformly random, independent \(t\)-dimensional windows. The expected fraction of bad window triples of a uniform \(T\) is at most \(3q^{2rt}\varepsilon_n\). The fraction is invariant under basis changes, since the maps on the mode spaces send derivative images to derivative images and transport the allowed windows and contractions by dual pullback. Markov's inequality bounds the density of tensors where the fraction exceeds \(1/2\) by \(6q^{2rt}\varepsilon_n=q^{-\Omega(n)}\). For each source outside this invariant exceptional set, and for every one of its ordinary targets, draw independent window triples until a good one passes its rank checks. At most two trials are needed in expectation. Every passed check certifies both the positive and negative conclusions of the subsequent deterministic search. The same test works for all cosets, so its guarantee is uniform in the supplied syndrome.

## 3. What ordinary TI can compare

Write \(\rho(g)=g_1\otimes g_2\otimes g_3\) for the action of a transporter. For \(g:T\to T'\), the equation

\[
d_{T'}(g_i A_i g_i^{-1})=\rho(g)d_T(A)
\]

induces an isomorphism \(g_N:N_T\to N_{T'}\). Given tensors \(E,E'\), a single ordinary TI query of polynomial size can test whether there is a transporter \(g:T\to T'\) with \(g_N[E]=[E']\). To construct the query, use the multisorted linear model with the three mode spaces, the spaces \(V_1\otimes V_2\) and \(W\), and their canonical bilinear tensor-product maps. These maps force the induced action to be \(\rho(g)\) on \(W\). Include the quotient \(N_T\) and its quotient map, and include the designated elements \(T\) and \([E]\) as images of \(1\) under linear maps from a copy of \(k\) with its multiplication. A linear automorphism of that copy preserving multiplication fixes \(1\). This forces exactly the stated conditions. For a named subspace of the quotient, use an injective inclusion map from a named sort instead. All spaces and maps are polynomial in \(n\) and all function arities are at most two. The reduction of such linear-model isomorphism to TI uses the same coefficient field. [Grochow–Qiao, Theorem 7.3](https://epubs.siam.org/doi/10.1137/21M1441110)

If the target belongs to the high-density class and both supplied perturbations have the indicated mode ranks, then the equality \(g_N[E]=[E']\) forces \(\rho(g)E=E'\) by part 1. On the scalar-stabilizer class the induced action \(g_N\) is independent of the ordinary transporter, since scalar triples of product one act as the identity on \(W\). This makes the query a well-defined equality test for a specified target syndrome.

## 4. Recovery from a batch of exact syndrome readouts

Suppose the target is ordinarily equivalent to a known source and belongs to the high-density class. If exact values of \(g_N\) on the following explicitly chosen list of syndromes are supplied, polynomial-time randomized decoding recovers an ordinary transporter and its determinant class. For logarithmic \(s\), the list has \(O(n/\log^2 n)\) entries.

Fix source mode bases \(e_{i,1},\ldots,e_{i,n}\). Begin with \(e_{1,1}\otimes e_{2,1}\otimes e_{3,1}\) and the \(3(s-1)\) tensors obtained by replacing the basis vector in one mode by \(e_{i,u}\) for \(2\le u\le s\). Decode their exact transported tensors by the theorem. Choose representatives \(v_i\) for the three lines recovered from the first decoded tensor and let its scalar relative to \(v_1\otimes v_2\otimes v_3\) be \(a\in k^\times\). For an actual transporter there are scalars \(c_i\) with \(g_i e_{i,1}=c_i v_i\) and \(a=c_1c_2c_3\). Contract the other rank-one tensors against linear functionals taking value one on the two unchanged \(v_j\). After dividing by \(a\), this recovers \(h_i e_{i,u}\) for \(1\le u\le s\), where \(h_i=c_i^{-1}g_i\).

For each mode \(i\), divide its remaining indices into batches of size at most \(s^2\). In the other two modes \(j,k\), index a batch by distinct pairs \((u,v)\in\{1,\ldots,s\}^2\). Use the probe

\[
\sum_{(u,v)}e_{i,\ell(u,v)}\otimes e_{j,u}\otimes e_{k,v},
\]

with the factors in their mode order. Its mode ranks have the prescribed bounds. Its decoded transported tensor is

\[
a\sum_{(u,v)}h_i e_{i,\ell(u,v)}\otimes h_j e_{j,u}\otimes h_k e_{k,v}.
\]

The already recovered vectors \(h_j e_{j,u}\) and \(h_k e_{k,v}\) are each linearly independent lists. Contract against their linear duals and divide by \(a\) to read the missing columns. This uses a total of \(1+3(s-1)+3\lceil(n-s)/s^2\rceil\) syndromes. The recovered triple \((a h_1,h_2,h_3)\) is an ordinary transporter. On a square source with scalar ordinary stabilizer it gives the desired determinant class by quotienting its three determinants by the triples \((\alpha^n,\beta^n,(\alpha\beta)^{-n})\).

The syndrome readout is an explicit additional input to this recovery procedure. The ordinary TI query in §3 verifies a proposed syndrome. Constructing the readouts from polynomially many decision queries for typical square sources remains open.
