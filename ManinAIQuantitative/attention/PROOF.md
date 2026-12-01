# Sharp head width and value memory for finite-field softmax attention

Fix a prime power \(q\) and an integer \(r\geq 1\). Let \(N=q^r\) and \(R=(N-1)/(q-1)\). Query and key types both run over \(\mathbb F_q^r\), with one key of every type. A scalar response function \(f\colon\mathbb F_q\to\mathbb R\) gives the logits and attention weights

\[
A_f(x,y)=f(x\cdot y),\qquad P_f(x,y)=\frac{\exp A_f(x,y)}{\sum_z\exp A_f(x,z)}.
\]

The **head width** \(d_f\) is the least dimension of unrestricted real query and key features for one unmasked dot-product softmax head representing \(P_f\) exactly. The **value memory** \(s_f\) is the least number of real scalars in a continuous encoding of the values that permits exact output for every query. The key types and the target weights are fixed and known to the encoder and decoder. A scalar value is assigned independently to each key. Width zero denotes the uniform head. Queries and keys have independent feature maps. The usual head scaling can be absorbed into either map.

**Theorem.** For \(q\geq 5\), among this entire class of response functions,

\[
\min_{f:s_f=N} d_f=2R,\qquad
\min_{f:d_f=N-1} s_f=1+2R.
\]

Thus maximally wide heads can admit small exact summaries, and a head of small width can still require the full value vector. The following are exact extrema in the stated model.

| Field size \(q\) | Bilinear dimension \(r\) | Minimum width at maximum memory | Minimum memory at maximum width |
| ---: | ---: | ---: | ---: |
| 5 | 2 | 12 at memory 25 | 13 at width 24 |
| 7 | 2 | 16 at memory 49 | 17 at width 48 |
| 17 | 2 | 36 at memory 289 | 37 at width 288 |
| 257 | 1 | 2 at memory 257 | 3 at width 256 |

The transfer from the Manin project is to preserve a bilinear operation through a finite quotient, then compute exactly which distinctions survive the output map. Finite image gives at most \(q\) possible scalar scores. The multiplicative character modes of those scores determine two different representation costs, before and after exponentiation. The proof uses finite-field arithmetic and the classical Borsuk–Ulam theorem. [Manin finite-image dichotomy](https://github.com/Dugongue/MathProofs/blob/445a836/PortfolioTop30/ManinExtensions.md)

## 1. Exact spectrum from the finite pairing

For any real \(h\colon\mathbb F_q\to\mathbb R\), write \(\bar h=q^{-1}\sum_u h(u)\) and let \(H=I-\mathbf1\mathbf1^{\mathsf T}/N\) be the column-centering matrix. Let \(G=\mathbb F_q^*\) and write

\[
F_\chi(h)=\sum_{u\in G} h(u)\overline{\chi(u)}
\]

for every multiplicative character \(\chi\) of \(G\). The singular-value list of \(A_hH\) consists of one zero and \(R\) copies of the list

\[
\sqrt N\,|h(0)-\bar h|,\qquad \sqrt{N/q}\,|F_\chi(h)|\quad(\chi\ne 1).
\tag{1}
\]

To prove this, the zero query gives a zero centered row. For a nonzero query \(x\), the map \(y\mapsto x\cdot y\) is surjective with fibers of size \(N/q\), so the centered entries are \(h(x\cdot y)-\bar h\). The inner product of two such rows vanishes if their query types are linearly independent. Indeed their joint pairing values are uniform on \(\mathbb F_q^2\), where the centered factors have mean zero. Thus the centered row Gram matrix is block diagonal with a block for each one-dimensional subspace. Within a block take query types \(c x_0\) for \(c\in G\) and form the \((q-1)\)-by-\(q\) matrix \(T_{c,t}=h(ct)-\bar h\). The block is \((N/q)TT^{\mathsf T}\).

On columns indexed by \(G\), the substitution \(t\mapsto t^{-1}\) gives the group convolution matrix on \(G\) with entries \(h(c/t)-\bar h\). Its singular values are the magnitudes of its character coefficients. The added column indexed by zero equals \((h(0)-\bar h)\mathbf1\), so its outer product adds only to the trivial character. The trivial character eigenvalue of \(TT^{\mathsf T}\) is

\[
\left|\sum_{u\in G}(h(u)-\bar h)\right|^2+(q-1)|h(0)-\bar h|^2=q|h(0)-\bar h|^2.
\]

Taking square roots after the factor \(N/q\) gives (1). The complex character computation gives the ordinary real singular values, since the Gram matrix is real. This argument also applies to any nondegenerate bilinear pairing between two \(r\)-dimensional \(\mathbb F_q\)-vector spaces by choosing dual bases.

For subsequent use let \(k(h)\) count the nontrivial characters with \(F_\chi(h)\ne0\), plus one if \(h(0)\ne\bar h\). The latter condition is equivalent to \(h(0)\ne (q-1)^{-1}\sum_{u\in G}h(u)\). Equation (1) gives \(\operatorname{rank}(A_hH)=Rk(h)\). Two real score matrices have the same row softmax exactly when their centered scores are equal. Every realized score matrix of width \(d\) has rank at most \(d\), and centering preserves that bound. Conversely, any real rank factorization of \(A_fH\) supplies features realizing \(P_f\). Therefore

\[
d_f=Rk(f).
\tag{2}
\]

The same spectrum gives the best squared Frobenius error in centered-logit approximation at width \(d\). The answer is the sum of the squared singular values in (1) after the first \(d\) in decreasing order. The Eckart–Young truncation can be chosen centered, since every right singular vector at a nonzero singular value is orthogonal to \(\mathbf1\).

## 2. Exact cache size and approximation error

Put \(w=e^f\) pointwise. The zero-query row of \(A_w\) is a nonzero constant. Its row space has one dimension along \(\mathbf1\), and the remaining dimensions are the row space projected by \(H\). Row normalization is an invertible diagonal scaling, giving

\[
\operatorname{rank}(P_f)=\operatorname{rank}(A_w)=1+Rk(w).
\tag{3}
\]

More generally, let \(P\) be any fixed real \(N\)-by-\(N\) attention matrix. On values \(\|v\|_2\leq1\), the optimal worst-case Euclidean error of a continuous encoder \(E\colon B_2^N\to\mathbb R^s\) and an arbitrary decoder \(D\colon\mathbb R^s\to\mathbb R^N\) is \(\sigma_{s+1}(P)\). Here \(\sigma_{s+1}=0\) for \(s\ge N\). A rank-\(s\) SVD truncation realizes the upper bound with a linear encoder and decoder. For \(0\le s<N\), restrict the encoder to the unit sphere in the span of the first \(s+1\) right singular vectors. Borsuk–Ulam gives a point \(v\) with \(E(v)=E(-v)\). At least one of the two errors is at least \(\|Pv\|_2\), which is at least \(\sigma_{s+1}(P)\). This is the classical continuous-width argument for a Euclidean ellipsoid. The outputs in \(\mathbb R^N\) collect all queries, so any decoder evaluated separately for each query has the same lower bound for the joint Euclidean error. The exact case also holds on all real values, by using the same linear factorization. In particular \(s_f=1+Rk(e^f)\). [DeVore, Howard and Micchelli, *Optimal nonlinear approximation*](https://doi.org/10.1007/BF01171759)

For completeness, the full singular-value list of \(P_f\) can be computed from (1). Set

\[
\tau = \frac{w(0)-\bar w}{\sqrt{N}\,\bar w}.
\]

For every \(\chi\ne1\), there are \(R\) values \(|F_\chi(w)|/(\sqrt{qN}\,\bar w)\). There are also \(R-1\) values \(|\tau|\) and the two singular values of

\[
\begin{pmatrix}1/\sqrt N&0\\ \sqrt{(N-1)/N}&\tau\end{pmatrix}.
\tag{4}
\]

On the mean-zero input space, \(P_f\) is \(A_wH/(N\bar w)\), including the zero output at query zero. Its row Gram blocks are those of (1), with the stated scaling. On the constant unit input, row stochasticity sends the input to the constant unit output. This output has component \(1/\sqrt N\) at query zero and component \(\sqrt{(N-1)/N}\) along the normalized indicator of the nonzero queries. That indicator lies in the trivial-character block. Thus the row Gram of \(P_f\) differs from that of its restriction to mean-zero inputs by the outer product of the constant unit output, which gives precisely the block (4). This also proves the formula when \(\tau=0\).

An exact rank factorization \(A_w(x,y)=\phi(x)^{\mathsf T}\psi(y)\) with \(s_f\) real features extends the construction to an arbitrary nonempty multiset of key types. Store \(\sum_j\psi(y_j)v_j\) for the numerator and \(\sum_j\psi(y_j)\) for the denominator. The output is the ratio of the two dot products with \(\phi(x)\), and the denominator is positive. This uses \(2s_f\) scalars for scalar values when both summaries are stored. The fixed-context optimum in (3) charges only value-dependent memory. This factorization allows signed, different query and key features, with positive kernel values. [Katharopoulos et al., *Transformers are RNNs*](https://proceedings.mlr.press/v119/katharopoulos20a.html)

## 3. The two extrema

First suppose \(k(h)\le 1\). Since \(h\) is real, a nontrivial character in its multiplicative spectrum either appears with its conjugate or is real. Thus \(h|_G\) is constant or is a constant plus a multiple of the real character of order two, when that character exists. In either case composing with a scalar function \(u\) defined on the range of \(h\) preserves this form on \(G\). Indeed, in the second case the two character classes are exactly the two classes on which \(h\) may take different values. Consequently \(k(u\circ h)\le 2\), allowing for the value at zero. Since \(q-1\ge4\), equations (2) and (3) imply

\[
s_f=N\ \,\Longrightarrow\,\ d_f\ge2R,\qquad
d_f=N-1\ \,\Longrightarrow\,\ s_f\ge1+2R.
\]

The first uses \(u=\exp\) and the second uses \(h=e^f\) and \(u=\log\).

To attain the bounds, fix a generator \(g\) of \(G\) and put

\[
C(0)=0,\qquad C(g^j)=\cos\left(\frac{2\pi j}{q-1}\right).
\]

On \(G\), the character expansion of \(C\) consists of two coefficients \(1/2\) at the two distinct generator characters \(\rho,\overline\rho\). Its mean is zero. Every coefficient of every power \(C^n\) is nonnegative in the multiplicative character expansion, since multiplication convolves the coefficient vectors. Every nontrivial character occurs with positive coefficient in some power, since \(\rho\) generates the character group.

* For \(f=\lambda C\) with \(\lambda>0\), \(k(f)=2\). The exponential series gives strictly positive nontrivial coefficients for \(e^f|_G\). Its mean on \(G\) exceeds \(1=e^{f(0)}\) by strict Jensen, so \(k(e^f)=q-1\). This realizes \((d_f,s_f)=(2R,N)\).
* For \(f=\log(1-aC)\) with \(0<a<1\), \(k(e^f)=2\). The uniformly convergent series \(-\sum_{n\ge1}a^nC^n/n\) gives strictly negative nontrivial coefficients for \(f|_G\). Its mean on \(G\) is below \(0=f(0)\) by strict Jensen, so \(k(f)=q-1\). This realizes \((d_f,s_f)=(N-1,1+2R)\).

For the second family, the mean of \(w\) is \(w(0)=1\), and in (4) one has \(\tau=0\). The singular values are \(1\) once, followed by \(a(q-1)/(2\sqrt{qN})\) with multiplicity \(2R\), and then zeros. Thus for \(q=257\), \(r=1\), \(a=1/2\), the optimal Euclidean errors at cache sizes \(0,1,2,3\) are \(1,64/257,64/257,0\). For \(q=17\), \(r=2\), \(a=1/2\), the error is \(4/(17\sqrt{17})\) at every size from \(1\) to \(36\), and zero at size \(37\).

## 4. Sharp uniform error on individually bounded values

For the family \(w=1-aC\), consider scalar values satisfying \(|v_y|\le1\) and measure the output error by \(\max_x |(P_fv)_x-D(E(v))_x|\). Let \(e_s\) be its optimal worst-case value over continuous encoders with \(s\) real coordinates and arbitrary decoders. For linear encoders and decoders, this is precisely rank-constrained approximation in maximum row \(\ell_1\) error.

Assume \(q\ge5\) is odd and set \(\theta=\pi/(q-1)\), \(h_0=(2a/q)\cot\theta\). For every \(r\ge1\) the one-coordinate optimum is

\[
e_1=h=\begin{cases}
h_0 & q\equiv1\pmod 4,\\
h_0\sec\theta & q\equiv3\pmod 4.
\end{cases}
\tag{5}
\]

For \(r=1\) the two-coordinate optimum is

\[
e_2=L=\begin{cases}
h_0 & q\equiv1\pmod4,\\
h_0\cos\theta & q\equiv3\pmod4.
\end{cases}
\tag{6}
\]

The equality \(e_2=h_0\) also holds for all \(r\) when \(q\equiv1\pmod 4\). With \(r=1\), these formulas give the full error curve because \(e_0=1\) and \(e_s=0\) for \(s\ge3\). All the stated optima are attained by linear encoders and decoders.

| \(q\) | \(e_1\) at \(a=1/2\) | \(e_2\) at \(r=1,\,a=1/2\) |
| ---: | ---: | ---: |
| 5 | \(1/5\) | \(1/5\) |
| 7 | \(2/7\) | \(3/14\) |
| 257 | \(\cot(\pi/256)/257\) | \(\cot(\pi/256)/257\) |

To prove (5), the encoder that stores the mean of \(v\) and outputs it at every query has error

\[
h=\frac{a}{q}\sum_{j=0}^{q-2}\left|\cos\frac{2\pi j}{q-1}\right|.
\]

Every nonzero row attains this maximum over the value cube by taking the signs of its centered weights. For a matching lower bound, take the two-dimensional subspace of values \(v_y=b+t\operatorname{sgn} C(x_0\cdot y)\) for a fixed nonzero \(x_0\), where \(\operatorname{sgn}(0)=0\). Antipodal field labels \(g^j\) and \(g^{j+(q-1)/2}\) give opposite cosine values and opposite signs, so the sign vector has mean zero and the input norm is \(|b|+|t|\). Queries \(x_0\) and \(g^{(q-1)/2}x_0\) give outputs \(b-ht\) and \(b+ht\). On the boundary \(|b|+|t|=1\), the output norm is at least \(h\). Borsuk–Ulam on this boundary gives equal encodings for antipodal inputs and therefore error at least \(h\).

For the two-coordinate bound, put \(M=q-1\) and \(d_j=(\cos(2\pi j/M),\sin(2\pi j/M))\). Use values depending only on \(x_0\cdot y\). For an antisymmetric modulation put \(t_{j+M/2}=-t_j\) at the opposite nonzero label, and use zero modulation at label zero. The available planar moments are

\[
z=-\frac{2a}{q}\sum_{j=0}^{M/2-1}t_jd_j,\qquad |t_j|\le1.
\]

Their set \(Z\) is a centrally symmetric polygon, namely the Minkowski sum of the segments \([-(2a/q)d_j,(2a/q)d_j]\). Its facet normals are the unit directions perpendicular to the generators. To see this, maximize a linear functional over the segments separately. The maximizing face has a segment precisely when the functional vanishes on a generator, and the generator directions are distinct up to sign. The support value at each such normal is \((a/q)\sum_{j=0}^{M-1}|\sin(2\pi j/M)|=h_0\) by the finite geometric series. The normals coincide with the directions \(d_j\) when \(4\mid M\) and are halfway between adjacent \(d_j\) otherwise. This shows \(h=h_0\) or \(h=h_0\sec\theta\) respectively, since \(h\) is the support of \(Z\) at \(d_0\) and each vertex is the intersection of consecutive supporting lines. This proves the evaluations in (5).

Write \(\|z\|_D=\max_j|z\cdot d_j|\). The polygon \(Z\) contains \(\{z:\|z\|_D\le L\}\) with \(L\) as in (6). When the normals coincide the inclusion is an equality. For shifted normals, the vertices of \(\{z:\|z\|_D\le1\}\) have Euclidean length \(\sec\theta\), so a scaling by \(h_0\cos\theta\) places that polygon in the Euclidean disk of radius \(h_0\) and hence inside \(Z\).

The surjective linear moment map from the modulation cube onto \(Z\) admits a continuous odd right inverse. Choose cube preimages of the polygon vertices in opposite pairs and use zero at the center. Extend affinely across the triangles formed by the center and each polygon edge. The image stays in the cube by convexity, and the moment map sends each interpolant back to its polygon point. For any \((b,z)\) with \(|b|+\|z\|_D=L\), lift \(z/(1-|b|)\) to a modulation. This argument is well-defined since \(L\le h<1\) and \(\|z\|_D=L-|b|\le L(1-|b|)\). Use the input obtained by multiplying this modulation by \(1-|b|\) and adding the constant \(b\). It lies in the value cube, varies continuously and oddly, and produces outputs \(b+z\cdot d_{-j}\) at queries \(g^j x_0\). Those queries attain maximum magnitude \(|b|+\|z\|_D=L\) because the directions are centrally symmetric. The parameter boundary is an odd radial image of the unit two-sphere. Borsuk–Ulam for any two-coordinate encoder now gives error at least \(L\).

When \(q\equiv1\pmod4\), the mean encoder gives the matching bound since \(L=h\). If \(r=1\), for any value vector the output is determined by its mean and its moment \(z\in Z\), since the moment only uses differences of opposite values, each of magnitude at most two. Choose any unit facet normal \(n\) to \(Z\). Store the mean and the component of \(z\) orthogonal to \(n\). Dropping the \(n\)-component has error at most \(h_0\max_j |n\cdot d_j|\), which is \(h_0\) or \(h_0\cos\theta\) according to the normal directions. This gives the required upper bound. Finally, the two constant inputs \(\pm\mathbf1\) show \(e_0=1\), and the three-dimensional exact factorization for \(r=1\) gives the remaining zero errors.

## Relation to prior work and verification

The head-width step uses the softmax row-shift invariance studied in the language-model softmax bottleneck and the attention representation theorem. The projective-line Gram argument generalizes bilinear incidence calculations for single-field-value graphs, such as the finite-field product graphs studied by Vinh. The adaptive encoding lower bound is the classical Euclidean continuous-width argument above. The combination gives the character formula, both sharp extremal values, and explicit approximation curves for this bilinear model. [Yang et al., *Breaking the Softmax Bottleneck*](https://arxiv.org/abs/1711.03953) · [Bhojanapalli et al., *Low-Rank Bottleneck in Multi-head Attention Models*](https://proceedings.mlr.press/v119/bhojanapalli20a.html) · [Vinh, *The solvability of norm, bilinear and quadratic equations over finite fields via spectra of graphs*, §8](https://arxiv.org/abs/0904.0441)

Recent approximation-rank work uses maximum row \(\ell_1\) discrepancy and the equivalent operator error for individually bounded values, the metric used in Section 4. Streaming attention bounds track memory in an online model. The exact errors above apply to all-type finite-field contexts and real scalar summaries. The primary-literature lookup found these neighboring results. Priority for the exact finite-field extrema remains to be established. [Sui et al., *The Approximation Rank of Softmax Attention*, §2.1](https://arxiv.org/abs/2608.28150) · [Kochetkova et al., *Streaming Attention Approximation via Discrepancy Theory*](https://arxiv.org/abs/2502.07861) · [*Towards Tight Bounds for Streaming Attention*](https://arxiv.org/abs/2606.07205)

The argument is a written proof. The accompanying checker constructs the matrices directly for \(q=5,7\) and \(r=1,2\). It checks the ranks for the first family, the probability rank and singular-value multiplicities for the second, and the nonvanishing logarithmic coefficients via exact rational products. It also evaluates the rank-one and rank-two maximum row errors directly for \(r=1\). [Exact rational checker](verify_attention.py)
