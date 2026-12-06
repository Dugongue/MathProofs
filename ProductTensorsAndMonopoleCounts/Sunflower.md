# Partition rank of polynomial-product tensors

The sunflower paper constructs a voting gate by taking one coefficient of a product of univariate polynomials. Allowing an arbitrary coefficient functional and unequal degree bounds leads to an exact rank calculation. All bipartitions, even in a limiting decomposition, give the same optimum as the cheapest one-leg decomposition. Two consequences distinguish the multiplicities of roots over a finite field and locate the common noise variance of a real Gaussian mixture.

## A rectangular Hankel formula

Let \(K\) be a field, \(r\ge2\), and \(a_1,\ldots,a_r\ge0\). Write \(D=\sum_i a_i\), \(a=\min_i a_i\), and \(V_j=K[x]_{\le j}\). Given a linear functional \(\lambda:V_D\to K\), set \(c_j=\lambda(x^j)\). Consider the multilinear tensor
\[
 T_\lambda(f_1,\ldots,f_r)=\lambda(f_1\cdots f_r),\qquad f_i\in V_{a_i}.
\]
One partition-rank summand is a product of multilinear forms in complementary, nonempty groups of input legs. Different summands may use different bipartitions. Geometric border partition rank takes the Zariski closure of the rank-at-most-\(b\) tensors over \(\overline K\).

**Theorem 1.** The ordinary partition rank over \(K\), geometric border partition rank, and slice rank over \(K\) of \(T_\lambda\) all equal
\[
  h=\operatorname{rank}_K (c_{i+j})_{0\le i\le a,\;0\le j\le D-a}.
\]

**Proof.** Designate a leg of size \(a+1\) as the last input. Products in the remaining legs span \(V_{D-a}\): each monomial degree from \(0\) through \(D-a\) splits among the allowed bounds. The last-leg flattening therefore has rank \(h\). This gives an \(h\)-slice decomposition over \(K\).

For the lower bound extend scalars to \(\overline K\), and let \(Z_T\) be the locus of tuples in the first \(r-1\) vector spaces on which contraction of \(T\) gives the zero functional on the last leg. For any tensor of partition rank at most \(b\), take in each summand its factor on the side away from the last leg. The common vanishing locus of these \(b\) homogeneous forms contains the origin and lies in \(Z_T\), so \(\operatorname{codim}Z_T\le b\) by the height theorem. This inequality persists under degeneration. Indeed \(Z_T\) is a cone in the direct sum of the first \(r-1\) spaces, and its projectivization is a fiber of a closed incidence variety with projective projection onto tensor space. Upper semicontinuity of projective fiber dimension gives the assertion, with the empty projective fiber corresponding to the cone consisting of its origin. This is the geometric-rank lower-bound argument. [Kopparty, Moshkovitz and Zuiddam, geometric rank](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.CCC.2020.35)

For the tensor at hand, a tuple with a zero input lies in a coordinate subspace of codimension at least \(a+1\ge h\). On the locus with every input nonzero, pass to projective classes. Homogenizing to binary forms of the indicated degrees identifies their multiplication with the morphism
\[
  \prod_{i<r}\mathbb P^{a_i}\longrightarrow\mathbb P^{D-a}.
\]
It is finite and surjective. Every nonzero binary form over the algebraic closure splits into linear factors, and there are only finitely many distributions of its root multiplicities among factors of prescribed degrees. The map is projective and quasi-finite, hence finite. The zero contraction condition says that the product lies in the projective kernel of the displayed Hankel matrix. When this kernel is nonempty, it has codimension \(h\), and a finite surjection preserves this codimension in its inverse image, by equality of dimensions of source and target and of a closed set and its inverse image. If the kernel is empty, there are no such tuples. Passing back to nonzero affine inputs adds one scalar dimension per leg on both sides of the codimension calculation. Thus every stratum of \(Z_T\) has codimension at least \(h\). The lower bound and the slice upper bound prove all three equalities. \(\square\)

Taking \(\lambda=[x^s]\), \(0\le s\le D\), the Hankel matrix has ones on a single anti-diagonal and zeros elsewhere. Its rank is
\[
 \min\{a+1,s+1,D-s+1\}.
\]
In particular, the voting tensor \(W_m\), whose indices range from \(0\) to \(m-1\) and sum to \(m-1\), has geometric border partition rank exactly \(m\) in every characteristic. The sunflower paper uses Euclidean spectral prices for these tensors and obtains a sharp such price at powers of the characteristic. The formula above measures the possible savings from sums of tensors on arbitrary bipartitions. [OpenAI, “Price of a fixed total degree” and “A vote with one wire”](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/An-exponential-bound-for-sunflowers-November-24-2026/build/vote.tex)

## The deformation changes analytic rank

For a monic polynomial \(f\in\mathbb F_q[x]\) of degree \(m\ge1\), put \(A=\mathbb F_q[x]/f\). In the multilinear tensor \(T_f\) use \(r\) copies of \(A\), multiply in \(A\), and read the coefficient of \(x^{m-1}\) in the representative of degree below \(m\). For any nontrivial additive character of \(\mathbb F_q\), let \(\beta(T_f)\) be the average of that character applied to \(T_f\) on independent uniform inputs. The analytic rank is \(-\log_q\beta(T_f)\).

**Theorem 2.** Write \(f=\prod_j\pi_j^{e_j}\) with distinct monic irreducibles of degrees \(\delta_j\). Then
\[
 \operatorname{bpr}(T_f)=\operatorname{pr}(T_f)=m,\qquad
 \beta(T_f)=q^{-m}\prod_j
     \left[\sum_{i=0}^{r-2}\binom{e_j+i-1}{i}(1-q^{-\delta_j})^i\right].
\]
For \(r\ge3\), merging two distinct same-degree factors of positive multiplicities \(u,v\) into one of multiplicity \(u+v\) strictly increases analytic rank. The dimension and border partition rank stay \(m\).

**Proof.** Use Theorem 1 on the degree-\((m-1)\) input spaces with functional given by reduction followed by the top-coefficient reading. Its Hankel matrix contains an \(m\)-by-\(m\) submatrix with ones on the anti-diagonal and zeros before that anti-diagonal. This gives rank \(m\), and also proves that the two-input pairing on \(A\) is nondegenerate. Character orthogonality in the last input now identifies the bias with the probability that the product of the first \(r-1\) inputs is zero in \(A\).

By the Chinese remainder theorem, this event factors across the prime powers. In a local factor with residue size \(Q=q^{\delta_j}\) and length \(e=e_j\), the valuation of a uniform input is distributed as \(\min(e,G)\) where \(\Pr(G\ge b)=Q^{-b}\). The product is zero precisely when \(r-1\) independent such valuations sum to at least \(e\). Capping each at \(e\) has no effect on this event. In repeated independent Bernoulli trials with success probability \(Q^{-1}\), the variables \(G\) count successes before consecutive failures. At least \(e\) successes must precede failure number \(r-1\). Sort the outcomes by the number \(0\le i\le r-2\) of failures strictly before success number \(e\). Their probabilities sum to
\[
 Q^{-e}\sum_{i=0}^{r-2}\binom{e+i-1}{i}(1-Q^{-1})^i .
\]
Multiplying over the factors proves the formula.

For the last assertion, the polynomial \(P_e(z)=\sum_{i=0}^{r-2}\binom{e+i-1}{i}z^i\) is the truncation of \((1-z)^{-e}\). The product \(P_uP_v\) agrees with \(P_{u+v}\) through degree \(r-2\), and has strictly positive coefficients in higher degrees through \(2(r-2)\). Evaluate at \(z=1-q^{-\delta}>0\). The two separate factors give strictly larger bias, proving the direction claimed. \(\square\)

For example the sunflower vote differentiates a tensor obtained by reducing modulo \(x^m-zx\) in characteristic \(p\), with \(m\) a power of \(p\). At \(m=q=2\) and \(r=3\), the fibers \(z=1\) and \(z=0\) give \(x(x-1)\) and \(x^2\). Both have border partition rank two. Their biases are respectively \(9/16\) and \(1/2\). The calculation concerns the fibers themselves. [OpenAI, degree doubling in the proof of the voting lemma](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/An-exponential-bound-for-sunflowers-November-24-2026/build/vote.tex)

Zero-product probabilities for arbitrary tuples of elements are studied by Sarma and Subedi. Chakraborty and Patra compare element and ideal probabilities on finite chain rings. The inverse theorem below uses the element probability after a single controlled extension of the ground field. [Sarma and Subedi](https://arxiv.org/abs/2506.10392) · [Chakraborty and Patra](https://arxiv.org/abs/2608.14618)

## One three-input bias recovers the factorization type

**Corollary.** Let \(m\) and \(q\) be known. Choose any prime \(2m<n<4m\), which exists by Bertrand’s postulate, and put \(Q=q^n\). A single exact value of the three-input bias of \(T_f\) after extending scalars to \(\mathbb F_Q\) determines the multiset of pairs \((\delta_j,e_j)\). Thus it determines the isomorphism type of the original \(\mathbb F_q\)-algebra \(\mathbb F_q[x]/f\).

**Proof.** An irreducible of degree \(\delta\le m\) over \(\mathbb F_q\) splits over \(\mathbb F_{q^n}\) into \(\gcd(\delta,n)\) pieces of the same degree. Since \(n\) is prime and larger than \(m\), this number is one. Moreover \(Q\ge 2^{2m+1}>2\cdot3^m\). The three-input formula over the extension therefore reads
\[
 Q^m\beta(T_f\otimes\mathbb F_Q)=P(Q^{-1}),\qquad
 P(X)=\prod_j\bigl(e_j+1-e_j X^{\delta_j}\bigr).
\]
Its degree is at most \(m\); the sum of absolute values of its integer coefficients is at most \(\prod_j(2e_j+1)\le3^{\sum_j e_j}\le3^m\). The single rational evaluation determines \(P\). Indeed, multiplying it by \(Q^m\) produces an integer. Its residue modulo \(Q\) gives the coefficient of \(X^m\) as the unique representative of magnitude at most \(3^m\), with missing coefficients taken to be zero. Subtract this digit, divide by \(Q\), and repeat.

The unique positive real root of the factor belonging to \((\delta,e)\) is \(((e+1)/e)^{1/\delta}\), and it is simple. These roots distinguish all possible types. The vector of prime valuations of \((e+1)/e\) has relatively prime entries: a common divisor \(k>1\) would make the relatively prime consecutive positive integers \(e,e+1\) both perfect \(k\)-th powers. Equality of two roots implies equality of these valuation vectors divided by their respective \(\delta\)'s, after raising the roots to a common integer power. Primitivity gives equal denominators, then equal rational numbers and equal \(e\)'s. The multiplicity of each positive root in \(P\) therefore gives the exact number of factors of that type. Equivalently one can test the finitely many candidates with \(\delta e\le m\) by exact polynomial arithmetic.

For completeness the local algebra at a factor of type \((\delta,e)\) is \(\mathbb F_{q^\delta}[y]/(y^e)\) as an \(\mathbb F_q\)-algebra. In \(\mathbb F_q[x]/\pi^e\) each residue class in \(\mathbb F_{q^\delta}\) has a unique lift satisfying \(b^{q^\delta}=b\): the derivative of \(b^{q^\delta}-b\) is \(-1\), so successive lifting through the powers of the maximal ideal is unique. These lifts form a coefficient field. The class of \(\pi\) generates the maximal ideal, and successive reduction modulo its powers gives a unique expansion in powers below \(e\) with these lifted coefficients. The Chinese remainder theorem finishes the classification. The measurement determines the factor types and permits different monic polynomials with the same types. It requires exact bias and makes no efficiency or numerical-stability assertion. \(\square\)

## An exact variance test for Gaussian mixtures

Let \(X=M+\sqrt v\,Z\), with \(Z\) a standard real Gaussian independent of \(M\), where \(v\ge0\) and \(M\) has \(k\) distinct real atoms with strictly positive masses. Choose \(r\ge2\) and degree bounds with \(a=\min_i a_i\ge k\). From raw moments through \(D=\sum a_i\) compute
\[
 c_j(t)=j!\,[z^j]\exp(-tz^2/2)\sum_{\ell=0}^D
                      \frac{\mathbb E X^\ell}{\ell!}z^\ell
 \quad (0\le j\le D).
\]
Use this sequence in Theorem 1, obtaining the tensor \(T_t\).

**Corollary.** The variance \(v\) is the least \(t\ge0\) for which the geometric border partition rank of \(T_t\) is less than \(a+1\). The rank at this first drop equals \(k\). The moments determine all atom locations and their masses.

**Proof.** For \(0\le t<v\), the sequence consists of moments of \(M+\sqrt{v-t}\,Z\), which has positive density on the entire line. Since \(D-a\ge a\), the Hankel matrix contains its leading \((a+1)\)-square moment matrix. Every nonzero real polynomial of degree at most \(a\) has positive squared integral against that density. The square matrix is positive definite, and Theorem 1 gives full rank \(a+1\). At \(t=v\) the density is replaced by the \(k\) points. The Hankel matrix factors as two rectangular Vandermonde matrices with the diagonal masses between them. Both Vandermonde matrices have rank \(k\); the leading square already has rank \(k\) by positivity. The first rank drop follows, also when \(v=0\). In the leading \((k+1)\)-square moment matrix the kernel is one-dimensional and consists of multiples of the monic polynomial \(\prod_{j=1}^k(x-\mu_j)\) of the locations. Its roots give the \(\mu_j\), and the first \(k\) moments then give the masses by an invertible Vandermonde system. \(\square\)

For equal masses at \(-1,1\) and variance \(v=3\), take \(a_1=a_2=a_3=2\). The observed second, fourth and sixth moments are \(4,46,856\). The leading three-square determinant after deconvolution is \(2(4-t)(t-3)(t-5)\). On \([0,3)\) the tensor has border partition rank three, and at \(3\) it has rank two with null polynomial \(x^2-1\). This is an exact-moment statement for a univariate mixture with common variance. It gives no stability estimate from noisy moments. Moment-matrix methods for finite mixtures and common Gaussian variance predate this application. The conclusion here identifies the first variance drop even when the moment tensor is allowed arbitrary varying bipartitions and degenerations. [Lindsay, “Moment matrices: applications in mixtures”](https://doi.org/10.1214/aos/1176347138)
