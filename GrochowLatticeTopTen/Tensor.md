# Almost-all symplectic three-tensor isomorphism over finite fields

**Theorem.** Let \(q\) be any prime power and let \(n\) be positive and even. There is a deterministically recognizable, \(\mathrm{Sp}_n(\mathbb F_q)^3\)-invariant class \(\mathcal C_{n,q}\) of \(n\times n\times n\) tensors. Its fraction among uniform tensors is at least
\[
 \begin{cases}
1-O(\log n/\sqrt n)&q\text{ odd},\\
1-O((\log n)^2/n)&q\text{ even}.
\end{cases}
\]
as \(n\to\infty\), with an absolute constant independent of \(q\). With the first tensor in this class and an arbitrary second tensor, equivalence is decidable deterministically in \(\operatorname{poly}(n,\log q)\) bit time. A transporter can be found in Las Vegas expected polynomial time. Every stabilizer in this class consists of the triples of scalar signs of product one, of order four in odd characteristic and order one in characteristic two.

This proves the symplectic branch of the previously missing finite-field covariant density assertion. In particular it gives an almost-all algorithm for a problem whose worst-case version is ordinary-TI-complete by the symplectic padding equivalence. The characteristic-two branch uses the alternating form space rather than the full self-adjoint space. The method groups the recovery data by nondegenerate primary sectors and corrects the dependence between sectors by conditioning on cross-pairings, following the successive compatibility idea from the lattice paper. [Anthropic, paper 1, §§10, 35–37](https://github.com/anthropics/formal-math/blob/487d55985d80f85f6b749248c513ec43eae38336/lattices/papers/01-quasi-polynomial-quantum-algorithms.pdf) · [Chen–Grochow–Qiao–Tang–Zhang, classical-group tensor isomorphism](https://doi.org/10.1007/s00037-026-00294-x) · [Li–Li–Qiao–Tao–Wang, Theorem 1.4 for orthogonal actions in odd characteristic](https://arxiv.org/html/2604.00591v2)

## 1. Recovery on an explicit class

Write \(k=\mathbb F_q\) and let \(J\) denote a standard nonsingular alternating form in each mode. Let \(F_i(T)\) be the mode-\(i\) flattening. In its column indices use the remaining modes in increasing order. Define
\[
 K=F_2(T)(J\otimes J)F_2(T)^{\mathsf T}J,\qquad
 L_{i,t}=F_i(T) B_{i,t} F_i(T)^{\mathsf T}J,\quad i\in\{1,3\},\quad 0\le t<n,
\]
where \(B_{i,t}\) is the product form on the two remaining modes, with \(J K^t\) in slot 2 and \(J\) in the other slot. An isometry triple \((P_1,P_2,P_3)\) conjugates \(K\) by \(P_2\) and \(L_{i,t}\) by \(P_i\). For example \(P_2^{\mathsf T}J(P_2 K P_2^{-1})^t P_2=JK^t\), and the other tensor factor cancels through its isometry identity. All formulas work in characteristic two.

Recognize \(T\) if \(F_2(T)\) has rank \(n\) and each list \((L_{i,t})_t\) generates \(\operatorname{Mat}_n(k)\) as a unital algebra. Multiplying generators onto a growing span and row-reducing computes the algebra in polynomial time: a proper increase adds a dimension and there are at most \(n^2\) dimensions. The recognition condition is invariant.

For comparison with \(T'\), solve \(M L_{i,t}(T)=L_{i,t}(T')M\) by linear algebra for the two outer slots. The kernel of a nonzero solution is invariant under the full matrix algebra, so each nonzero solution is invertible. Once one exists, the space is its scalar line, since every other solution differs from it by an endomorphism commuting with \(\operatorname{Mat}_n(k)\). Pick nonzero solutions \(M_1,M_3\), if possible. The full row rank of \(F_2(T)\) implies that at most one \(M_2\) takes the middle flattening of \((M_1,I,M_3)T\) to \(F_2(T')\). Solve those linear equations and require \(M_2\) invertible. Every isometric transporter is a scalar correction of this triple, with three nonzero scalars of product one, by the two outer lines and uniqueness of the middle map.

Check \(M_i^{\mathsf T}JM_i=d_iJ\) for nonzero scalars \(d_i\). A scalar correction exists exactly when all three \(d_i\) are squares and \(\prod_i d_i=1\). Indeed choose roots of \(d_i^{-1}\), whose product has square one. In odd characteristic change the sign of one root if needed. In characteristic two the product already equals one. Testing squares is deterministic by powering, extracting them is deterministic in characteristic two and Las Vegas polynomial by finite-field square-root extraction in odd characteristic. For self-comparison, the outer solutions are scalar and the middle one is forced to be the inverse product, giving the stated stabilizers.

## 2. Two random symplectic operators generate the full algebra

For a symplectic space of dimension \(n\), write \(\omega\) for its form and \(\mathcal L_n\) for the operator space defined as follows. In odd characteristic require \(\omega(u,Xv)\) to be symmetric, equivalent to \(X^*=-X\). In characteristic two require it to be alternating, a subspace of \(X^*=X\). Its dimension is \(n(n+1)/2\) or \(n(n-1)/2\), respectively. The operator \(K\) above lies in this space, as do all contributions to \(L_{i,0}\) from a nondegenerate symplectic summand of the middle space.

**Lemma.** For \(n\ge12\), two independent uniform elements of \(\mathcal L_n\) generate the full matrix algebra except with probability \(O(n^2 q^{-n/8})\), uniformly in \(q\).

First consider a common invariant subspace \(U\), of dimension \(a\) and radical dimension \(r=\dim(U\cap U^\perp)\). Put \(b=a(n-a)-r(r-1)/2\). There are at most \(16q^b\) such subspaces. Indeed, the number of totally isotropic \(r\)-spaces is
\[
 q^{rn-(3r^2-r)/2}\frac{c_n}{g_r c_{n-2r}},
 \qquad c_e=\prod_{j=1}^{e/2}(1-q^{-2j}),\quad
 g_r=\prod_{j=1}^r(1-q^{-j}).
\]
Count ordered isotropic frames by choosing the next vector in the perpendicular of the existing span and outside that span, then divide by the number of bases of an \(r\)-space. After choosing the radical, choose a nondegenerate \((a-r)\)-space in the symplectic quotient. Symplectic bases show that the number of these is \(q^{(a-r)(n-a-r)}c_{n-2r}/(c_{a-r}c_{n-a-r})\). The product gives the claim, using \(c_e\ge2/3\) and \(g_r\ge1/4\), which follow by the product bound \( \prod (1-z_j)\ge1-\sum z_j\), treating the first factor of \(g_r\) separately.

The condition \(XU\subset U\) says that \(\omega(-,X-)\) vanishes on \(U^\perp\times U\). Write \(U=R\oplus U_0\), \(U^\perp=R\oplus D\), where \(R\) is the radical. The independent entries forced to be zero are the \(R\times R\) symmetric or alternating block, the \(R\times(U_0\oplus D)\) entries, and the \(D\times U_0\) entries. Thus the codimension is \(b\) in odd characteristic and \(b-r\) in characteristic two. Since \(U^\perp\) is also invariant for every such \(X\), it suffices to sum over \(a\le n/2\). In odd characteristic \(b\ge a(n-a)/2\). In characteristic two the exponent for the number of subspaces times the probability of preservation by both matrices is
\[
 b-2(b-r)=-a(n-a)+(r^2+3r)/2\le-a(n/4-3/2)\le-n/8.
\]
Here \(r\le a\), \(a\le n/2\), and \(n\ge12\). This proves the reducible-algebra bound.

If the generated algebra acts irreducibly, its commutant is a finite division ring and hence a field \(E=\mathbb F_{q^e}\), with \(e\mid n\). The generated algebra is \(\operatorname{End}_E(k^n)\): its radical annihilates its faithful simple module, and the semisimple algebra has just one simple factor. A proper algebra therefore has \(e\ge2\). The adjoint preserves \(E\), acting either trivially or by its order-two automorphism \(\sigma\), in which case \(e\) is even.

For completeness, fix an embedding of \(E\). Trace duality defines an \(E\)-valued form \(h\) by
\[
 \operatorname{Tr}_{E/k}(a h(u,v))=\omega(au,v)\quad(a\in E).
\]
It is nonsingular, \(E\)-linear in the first argument, \(\sigma\)-linear in the second and skew-Hermitian for \(\sigma\). For trivial \(\sigma\) it is alternating also in characteristic two: for any \(a\), \(\omega(av,v)=\omega(\sqrt a\,v,\sqrt a\,v)=0\), so trace duality forces \(h(v,v)=0\). Thus for each adjoint type all embeddings lie in one symplectic conjugacy orbit, by equivalence of the resulting \(E\)-alternating forms or, after scalar rescaling when needed, \(E\)-Hermitian forms. Their commuting isometry group is the corresponding \(E\)-isometry group. It suffices for upper bounds to count embeddings rather than their images.

For the trivial adjoint case, the number of embeddings is at most \(2q^{n^2(1-1/e)/2}\) from the symplectic orders in dimensions \(n\) and \(n/e\). The subspace of \(\mathcal L_n\) commuting with \(E\) has \(k\)-dimension \((n^2/e+n)/2\) in odd characteristic and \((n^2/e-n)/2\) in characteristic two. Count symmetric or alternating forms over \(E\), respectively. For the latter assertion, if \(X\) is \(E\)-linear and \(\omega(u,Xv)\) is alternating, the same square-root argument proves \(h(v,Xv)=0\). The resulting probability for each \(e\), including the embedding count, is at most \(2q^{-n^2(1-1/e)/2}\).

For the nontrivial adjoint case, the embedding count is at most \(2q^{(n^2+n)/2-n^2/(2e)}\). The unitary centralizer in dimension \(m=n/e\) has order at least \((2/3)(q^{e/2})^{m^2}\), by the standard count of unitary bases and \(\prod_{j=1}^m(1-(-1)^j(q^{e/2})^{-j})\ge2/3\). Skew-adjoint or self-adjoint \(E\)-linear conditions bound the corresponding \(k\)-dimension of \(\mathcal L_n\) by \(n^2/(2e)\), since Hermitian and skew-Hermitian \(m\)-square matrix spaces have dimension \(m^2\) over the fixed field. Thus the probability for each \(e\), after counting embeddings, is at most \(2q^{-n^2(1-1/e)/2+3n/2}\), using the worse characteristic-two sign. This is at most \(2q^{-n^2/8}\) for \(n\ge12\). Summation over \(e\) proves the lemma.


## 3. The random Grams and conditioning on a sector

Use total variation on finite probability spaces. View a middle slice as a matrix \(M\) from the outer coordinates, and let \(\langle M,N\rangle\) denote the nonsingular bilinear pairing on flattened matrices with form \(J\otimes J\). This pairing is symmetric in odd characteristic and alternating in characteristic two.

For one symplectic pair of middle slices \(M,N\), its contribution to the first outer Gram, before right multiplication by \(J\), is up to a common sign
\[
 M J N^{\mathsf T}-N J M^{\mathsf T}=M J N^{\mathsf T}+(M J N^{\mathsf T})^{\mathsf T}.
\]
It is symmetric in odd characteristic and alternating in characteristic two. The corresponding formula in the third mode uses the transposed slices, which have the same rank estimates. A nonzero additive character on the Gram space is parameterized by its linear functional followed by a fixed nontrivial character of \(k\). On the displayed contribution the linear functional is bilinear in \(M,N\), of rank \(rn\) where \(r\) is the rank of its coefficient form in the outer variable. To see this, in odd characteristic represent the functional by trace pairing with a symmetric coefficient matrix, dividing off-diagonal coefficients by two. The bilinear coefficient is the Kronecker product of twice that matrix with \(J\). In characteristic two the off-diagonal coefficients give an alternating matrix directly, and the coefficient is its Kronecker product with \(J\). The rank is unchanged by transposing either factor.

For independent uniform \(M,N\) on the full matrix space, the character average is \(q^{-rn}\). Indeed, sum first over \(N\), where character orthogonality leaves precisely those \(M\) in the left kernel. When both slices are constrained to a fixed codimension-\(a\) subspace of the matrix space, the rank loses at most \(2a\). This follows by extending bases and deleting \(a\) rows and \(a\) columns in the bilinear coefficient matrix. The number of coefficient forms of rank \(r\) is at most \(4q^{nr-r(r-1)/2}\), by choosing their kernel and then counting arbitrary symmetric forms on the quotient. The kernel count uses the Gaussian binomial and \(g_r\ge1/4\).

Consequently the partial outer Gram of \(a\) independent slices, where \(a\ge2\) is even, has distance at most \(2q^{-(a-1)n/2}\) from uniform in \(\mathcal L_n\). For clarity, Parseval bounds four times squared total variation by the sum of squares of all nontrivial character averages. There are \(a/2\) independent pairs, so this sum is at most \(4\sum_{r\ge1}q^{-(a-1)nr-r(r-1)/2}\). The sum is at most \(8q^{-(a-1)n}\). When the \(n-a\) remaining slices are independent uniform on a fixed codimension-\(a\) subspace, the analogous bound is
\[
 \frac12 q^{\,n(n+1)/4-((n-a)/2)(n-2a)}\le q^{-n^2/8}
 \qquad(2\le a\le n/16,\ n\ge8).
\]
Here it suffices to bound the number of characters by \(q^{n(n+1)/2}\) and each character by the worst permitted rank.

The middle operator \(K\) itself is within \(q^{-n^2/8}\) of uniform in \(\mathcal L_n\), for \(n\ge2\). In characteristic two, split the nonsingular alternating column form \(J\otimes J\) into \(n^2/2\) symplectic pairs. The same character argument gives an average at most \(q^{-n^2/2}\) for each nontrivial character. In odd characteristic diagonalize the nonsingular symmetric column metric. For one column, the square root of the Gauss sum bound gives a normalized magnitude \(q^{-r/2}\) for a rank-\(r\) test. Indeed the one-variable Gauss sum has squared normalized magnitude \(1/q\), by the change of variables \((x,y)\mapsto(x-y,x+y)\) in its squared sum and character orthogonality. Diagonalize the coefficient form for the other variables. The \(n^2\) independent columns then give the same bound \(q^{-n^2/2}\). Parseval and \(n(n+1)/2\) as an upper bound on the space dimension prove the variation claim.

Now fix a nondegenerate \(a\)-space \(W\) in the middle mode, with \(a\) even and \(2\le a\le n/16\). Use a symplectic basis adapted to \(W\oplus W^\perp\). Write \(M_1,\dots,M_a\) for the slices on \(W\) and \(N_1,\dots,N_{n-a}\) for the others. The event \(K(W)\subseteq W\) is exactly
\[
 \langle M_i,N_j\rangle=0\quad\text{for every }i,j.
\]
This follows by testing the off-diagonal block of the middle Gram in this basis. If the \(M_i\) are linearly independent as flattened matrices, the conditional probability of those equations for fixed \(M_i\) is \(q^{-a(n-a)}\). Under the equations the \(N_j\) are independent uniform in a codimension-\(a\) matrix subspace. Thus for one outer mode the joint probability that the \(M_i\) are independent, \(K(W)\subseteq W\), and the partial and total outer Grams fail to generate is bounded by
\[
 q^{-a(n-a)}
 \left(O(n^2q^{-n/8})+2q^{-(a-1)n/2}+q^{-n^2/8}\right).
\]
In fact the algebra generated by the partial and total Gram is the same as the algebra generated by the partial and complementary Grams. First replace the conditional complementary Gram by an independent uniform matrix, then replace the unconditioned partial Gram by uniform. The latter replacement is legitimate in the inequality because the rank restriction can be dropped in the average of the nonnegative conditional failure probability. Apply the preceding lemma after the replacements.

The probability that the \(M\)-rows have a rank deficit \(t\ge1\) is at most \(4q^{-t(n^2-a+t)}\), by choosing a \(t\)-space of their relations. Given this rank, the cross-pairing equations have probability \(q^{-(a-t)(n-a)}\). The number of nondegenerate \(a\)-spaces is at most \(3q^{a(n-a)}\), as in Section 2. After summing over all such \(W\), the rank-deficient contribution for each \(a\) is at most \(12\sum_{t\ge1}q^{-t(n^2-n+t)}\). The factors \(q^{a(n-a)}\) and \(q^{-a(n-a)}\) cancel in the independent case. A union bound over the two outer modes and all \(a\le n/16\) shows that, outside probability \(O(n^3q^{-n/8})\), every \(K\)-invariant nondegenerate \(W\) of even dimension in this range gives full generation in both outer modes from its partial Gram and the total Gram. This bound is unconditional. In particular the choice of a suitable primary sector can be made after seeing \(K\).

## 4. Existence of a distinguished primary sector

For uniform \(X\in\mathcal L_n\), we find a nondegenerate invariant summand \(W\) of even dimension at most \(2\lfloor n/(100\log n)\rfloor\), for which the projection onto \(W\) along \(W^\perp\) is a polynomial in \(X\). Count the following types of summands of dimension \(2d\), with \(f\) a monic irreducible polynomial of degree \(d>1\).

- In odd characteristic use one simple \(f\)-block and the corresponding simple \(f^-\)-block, where \(f^-(x)=(-1)^df(-x)\) and \(f\ne f^-\). Index this type by the unordered pair \(\{f,f^-\}\). Skew adjointness pairs the two primary spaces, and spaces whose paired eigenvalues do not occur in one another are orthogonal. This follows from moving a power of \(X-\lambda I\) across the pairing over an algebraic closure. On the \(f\)-space the operator is root multiplication in \(\mathbb F_{q^d}\). The other block is its negative dual. There is a single symplectic conjugacy class of this pair, because the pairing identifies the second space with the dual of the first. The centralizer in \(\mathrm{Sp}_{2d}(k)\) has order \(q^d-1\), from the nonzero field scalars on the first space.
- In characteristic two use a semisimple \(f\)-primary block modeled on a two-dimensional symplectic space over \(E=\mathbb F_{q^d}\). Use root multiplication and trace of the \(E\)-alternating form. The trace pairing gives a nonsingular alternating form over \(k\) and \(X\in\mathcal L_{2d}\). Conversely a semisimple \(f\)-primary operator of dimension \(2d\) with the required properties induces this model by \(E\)-linearity and trace duality as in Section 2. Thus the class is unique and its centralizer is \(\mathrm{Sp}_2(\mathbb F_{q^d})\), of order \(q^{3d}(1-q^{-2d})\).

In both cases require that the complement have none of the defining irreducible factors. Distinct types are automatically orthogonal upon occurrence, by the adjoint identity and coprimality of the primary factors. The projection of an occurring block is a polynomial in \(X\) by the Chinese remainder identity on the minimal polynomial.

We need an upper bound on unwanted occurrences of a given defining factor in a uniform operator in dimension \(m\). If \(f\) occurs, some \(d\)-dimensional irreducible submodule \(U\) exists, and it is totally isotropic. In odd characteristic this follows from \(f\ne f^-\). In characteristic two the \(E\)-action on \(U\) is self-adjoint, and the trace argument makes its restricted form \(E\)-alternating, zero in dimension one even if degenerate. The number of isotropic \(d\)-spaces, times probability of preservation, is bounded by \(16\) in odd characteristic and \(16q^d\) in characteristic two. This uses \(a=r=d\) in Section 2. Given preservation, the restriction is uniform on all \(d\)-square matrices. In a Witt decomposition the entries \(\omega(U',XU)\) paired against the dual isotropic space \(U'\) are unconstrained independent variables. The probability that the restriction has characteristic polynomial \(f\) is \(g_d/(q^d-1)\), since all such operators form one \(\mathrm{GL}_d(k)\)-class with centralizer \(E^\times\).

In characteristic two each occurrence supplies at least \(q^d+1\) such submodules. On the full \(f\)-primary space the form is nondegenerate, because it is orthogonal to every other primary space for a self-adjoint operator. Lift a root of \(f\) in the local algebra \(k[X]\) restricted to this primary space by nilpotent simple-root lifting. It gives the semisimple field \(E\) as polynomials in \(X\), and \(X=S+N\) with \(S\) its root multiplication and \(N\) nilpotent and \(E\)-linear. The \(E\)-form \(h\) obtained by trace duality is alternating. The form \(h(u,Nv)\) is also alternating: \(\omega(u,Xu)=0\) by definition of \(\mathcal L\), and \(\omega(u,Su)=0\) by the square-root argument for self-adjoint field scalars. Thus \(\omega(u,Nu)=0\), and the same square-root argument with \(N\) commuting with \(E\) makes this an \(E\)-identity. If the nilpotent \(N\) were cyclic, then for a cyclic vector \(v\) every pairing \(h(N^i v,N^j v)=h(v,N^{i+j}v)\) would vanish. Move half of the powers to either side, then use alternation of \(h\) or of \(h(-,N-)\) according to parity. This contradicts nondegeneracy, so \(\dim_E\ker N\ge2\). Its \(E\)-lines are irreducible \(f\)-submodules, giving the count. Dividing the expected number of such submodules by \(q^d+1\) in characteristic two, and using the expectation itself in odd characteristic, shows in each case that
\[
 \Pr[f\text{ occurs in uniform }\mathcal L_m]\le 32q^{-d}.
\]

Let \(Z_h\) be the occurrence indicator of a specified allowed type \(h\), with degree parameter \(d_h\). For any \(j\) distinct types and \(m=n-\sum_h 2d_h\ge0\), exact counting of their ordered orthogonal decomposition gives
\[
 \Pr[Z_h=1\text{ for all the specified types}]
   =\frac{c_n}{c_m}\prod_h w_h\,\Pr[\text{none of their factors occurs in uniform }\mathcal L_m],
 \qquad
 w_h=\begin{cases}
 (q^{d_h}-1)^{-1}&q\text{ odd},\\
 q^{-d_h}(1-q^{-2d_h})^{-1}&q\text{ even}.
 \end{cases}
\]
The ordered decomposition has count
\(\lvert\mathrm{Sp}_n\rvert/(\lvert\mathrm{Sp}_m\rvert\prod_h\lvert\mathrm{Sp}_{2d_h}\rvert)\).
Multiply by the local conjugacy class sizes and by \(|\mathcal L_m|/|\mathcal L_n|\). The block decomposition is unique when the indicated factors are absent from the complement, so there is no overcount. The dimension difference \(\dim\mathrm{Sp}_u-\dim\mathcal L_u\) is zero in odd characteristic and \(u\) in characteristic two. This supplies exactly the extra factor \(q^{2d_h}\) per characteristic-two block before division by its centralizer order.

For all sufficiently large \(n\), take \(D=\lceil 8\log_2 n\rceil\), \(L=\lfloor n/(100\log n)\rfloor\), and an even \(K_0=2\lceil10\log n\rceil\), using natural logarithm in \(K_0\). Include all types with \(D\le d_h\le L\), and put \(Z=\sum_h Z_h\), \(\mu=\sum_h w_h\). For \(d\ge5\) the number of monic irreducibles of degree \(d\) lies between \((q^d-2q^{d/2})/d\) and \(q^d/d\), by excluding the proper subfields of \(\mathbb F_{q^d}\). In odd characteristic a self-paired irreducible requires \(d\) even and a root \(\alpha\) with \(\alpha^{q^{d/2}}=-\alpha\): the unique involution in the cyclic Frobenius orbit must exchange \(\alpha\) and \(-\alpha\). There are at most \(q^{d/2}/d\) such irreducibles. The number of odd-characteristic types at degree \(d\) is therefore at least \((q^d-3q^{d/2})/(2d)\). In characteristic two there is no exclusion or pairing of irreducibles. All weights lie between \(q^{-d}\) and \(2q^{-d}\). Summing the geometric error terms \(q^{-d/2}/d\) gives
\[
 \gamma\log((L+1)/D)-O(1)\le\mu\le2\log n,\qquad
 \gamma=\begin{cases}1/2&q\text{ odd},\\1&q\text{ even}.\end{cases}
\]
For at most \(K_0\) specified types their total dimension is at most \(2L K_0\le n/2\) once \(n\) is sufficiently large. The moment formula differs from \(\prod_h w_h\) by relative error at most \(\epsilon=q^{-n/2}+64K_0 q^{-D}\), since \(1-c_n/c_m\le q^{-m}\) and the complement omission bound is uniform. Thus \(\mathbb E\binom{Z}{j}\) differs from the elementary symmetric sum \(e_j(w)\) by at most \(\epsilon e_j(w)\) for \(j\le K_0\).

Apply the even-order Bonferroni upper bound for \(\Pr[Z=0]\). Compare the partial alternating sum of these factorial moments with the corresponding sum for independent Bernoulli variables with probabilities \(w_h\). Their exact zero probability is \(\prod_h(1-w_h)\le e^{-\mu}\), and the Bonferroni excess of the truncated sum is at most \(e_{K_0+1}(w)\le(e\mu/(K_0+1))^{K_0+1}\). The moment approximation error in the sum is at most \(\epsilon\prod_h(1+w_h)\le\epsilon e^\mu\). It follows that
\[
 \Pr[Z=0]\le e^{-\mu}
       +(e\mu/(K_0+1))^{K_0+1}+\epsilon e^\mu
       = O\bigl(((\log n)^2/n)^{\gamma}\bigr),
\]
uniformly in \(q\). Indeed \(q^{-D}\le n^{-8}\), \(e^\mu\le n^2\), and \(e\mu/(K_0+1)\le e/10\). The first term is \(O((D/(L+1))^\gamma)\) by the lower bound on \(\mu\), and the remaining terms are \(O(n^{-4})\).

## 5. Assembling the theorem

Apply the sector estimate to \(K\), using its total variation distance from uniform. For any sector supplied by the estimate, the projection \(\Pi\) is a polynomial in \(K\) of degree less than \(n\). In a basis adapted to its orthogonal decomposition, \(J\Pi\) is exactly the restriction of the form to \(W\) extended by zero. Its partial Gram in each outer mode is consequently the corresponding linear combination of the \(L_{i,t}\). The total Gram is \(L_{i,0}\). For sufficiently large \(n\) we have \(2L\le n/16\), so the unconditional bound in Section 3 applies to this choice of \(W\). It forces full generation of both outer algebras except on the stated error set. Finally the middle flattening is an \(n\)-by-\(n^2\) uniform matrix. Its probability of deficient row rank is at most \(q^{n-n^2}\), by a union bound over its nonzero row relations. Adding these errors to the sector bound proves recognition density.

## Scope and prior work

The isometry-covariant recovery step extends the existing orthogonal and unitary mechanisms. The new argument is the uniform symplectic probability bound in both characteristics, including the admissible alternating operator space in characteristic two. Fulman and Guralnick give the odd-characteristic \(\pm\lambda\) symplectic Lie algebra block structure. The alternating pencil literature gives related elementary-divisor constraints. The argument above includes the specific trace, cyclicity and counting steps used in the probability proof. The arbitrary mixed and nonsymmetric form triples require different density estimates. The theorem has a written proof. Separate exact controls enumerated all 64 alternating coefficient forms over \(\mathbb F_2\) and 59,049 symmetric coefficient forms over \(\mathbb F_3\) in dimension four. The \(d=1\) simple-sector probabilities agreed with the moment formula, at \(5/16\) and \(200/729\). Twelve further exact covariance checks passed for eight-dimensional tensors over those fields. [Fulman and Guralnick, §4](https://dornsife.usc.edu/jason-fulman/wp-content/uploads/sites/224/2023/06/LieCommute.pdf#page=16) · [Mackey et al., alternating matrix-polynomial Jordan structure](https://eprints.maths.manchester.ac.uk/1849/1/MacMMM12_MIMS-July2012.pdf)

