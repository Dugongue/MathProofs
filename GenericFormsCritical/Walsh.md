# Arbitrary mixed lists above half the dimension after quadrics

**Theorem.** Fix $0<\varepsilon<1/2$. For all sufficiently large $m$ over any field of characteristic zero, let $A$ be the quotient of a polynomial ring in $m+1$ variables by $m$ general quadrics. For every finite list of degrees $e_j\ge(1/2+\varepsilon)m$, general forms $f_j$ of these degrees give maximal rank simultaneously in every map
$$
\bigoplus_j A_{T-e_j}\longrightarrow A_T,\qquad (g_j)\longmapsto\sum_j f_jg_j .
$$
Consequently
$$
\operatorname{Hilb}_{A/(f_j)}(s)
=\left[\frac{(1-s^2)^m\prod_j(1-s^{e_j})}{(1-s)^{m+1}}\right]_+ ,
$$
where truncation starts at the first nonpositive coefficient. The threshold on $m$ depends only on $\varepsilon$. Generality is understood separately for each finite list.

The proof uses the complete intersection of the vertices of the sign cube as a specialization for **products of subspaces**. A Gaussian on the annihilator of a product is chosen using the matrix norm of the corresponding multiplication pairing. This normalization compensates for different numbers of representations of the Walsh frequencies. We use complex inner products in this argument and make no inference in positive characteristic.

## 1. Reduction to products

Write $N=2^m$ and $H(j)=\sum_{\ell=0}^j\binom m\ell$ with $H(j)=0$ for negative $j$. Thus $\dim A_j=H(j)$. We use the uniform position of the general complete intersection of points and the maximal rank statement for $T\ge m-1$ from [Generic forms after a complete intersection of points](Points.md). It suffices to work over $\mathbb C$ for now.

Let $e$ be one active degree and fix
$$
(1/2+\varepsilon)m\le e\le T\le m-2,\qquad t=T-e,\qquad B=1/2-\varepsilon.
$$
A nonzero $\lambda\in A_T^*$ gives a pairing $A_t\times A_e\to\mathbb C$ by multiplication. Write $r$ for its rank. We will prove that the affine stratum of rank $r$ has dimension at most
$$
r H(T)/H(t). \tag{1}
$$
This is immediate at full rank $r=H(t)$, in particular if $t=0$. Rank zero is impossible because products span.

For a deficient rank take a nonzero $g$ in the kernel in $A_t$. It vanishes at at most $H(t)-1$ points by uniform position. Since $H(e)\le N-H(t)$, uniform position gives injectivity of multiplication by $g$ on $A_e$. Choosing $g$ projectively and $\lambda$ in the annihilator of $gA_e$ bounds the dimension of the stratum by
$$
H(t)-1+H(T)-H(e)\le 2H(\lfloor Bm\rfloor).
$$
Here we used $N-H(e)=H(m-1-e)$.

Suppose (1) fails, and put
$$
D=\lfloor r H(T)/H(t)\rfloor+1 .
$$
Then
$$
\frac{rN}{2H(t)}<D\le 2H(\lfloor Bm\rfloor). \tag{2}
$$
At a point on a component of largest dimension, let $U\subset A_t$ and $V\subset A_e$ be the two kernels. They both have codimension $r$. Tangent vectors to the stratum annihilate $UV$. Indeed, put the pairing in bases displaying an identity block of size $r$ with all remaining entries zero. The derivatives of the minors bordering that block are the entries of the variation between the two kernels. Since tangent dimension is at least local dimension, the product span $UV$ has codimension at least $D$.

Existence of arbitrary such subspaces with product of codimension at least $D$ is closed over the regular sequence locus. The graded pieces form vector bundles by constant rank, the product condition is closed by minors on the product of two relative Grassmannians, and projection is proper. There are finitely many choices of degrees and dimensions in this range for each $m$. Thus to exclude failure for general quadrics it suffices to exclude **all** such subspaces in the specialization
$$
A^0=\mathbb C[x_1,\ldots,x_m,z]/(x_i^2-z^2:1\le i\le m).
$$
We do not require uniform position for this specialization.

## 2. Matrices on the cube

Write $\Omega=\{-1,1\}^m$. For each subset $X\subseteq[m]$ put $\chi_X(v)=\prod_{i\in X}v_i$. These characters form an orthogonal basis with squared norm $N$ for counting measure. In degree $j$ use the monomials $x_X z^{j-|X|}$ for $X$ in the ball $\mathcal B_j=\{X:|X|\le j\}$. They are a basis by monic division, and evaluation at $z=1$ gives $\chi_X$. Give the coefficient spaces Euclidean inner products in these bases. Thus multiplication uses symmetric difference $\triangle$.

Let $W$ be a $D$-dimensional subspace of the annihilator of $UV$ in the specialized degree-$T$ dual. For $\lambda\in W$ denote its values on the basis by $\lambda_X$. Its matrix has entries
$$
(M_\lambda)_{C,A}=\lambda_{A\triangle C},
\qquad A\in\mathcal B_t,\quad C\in\mathcal B_e .
$$
Let $Q$ project orthogonally onto $U^\perp$ and $P$ onto $(\overline V)^\perp$. The conjugation accounts for the bilinear pairing. Both projections have rank $r$, and
$$
(I-P)M_\lambda(I-Q)=0.
$$
For matrices $Z$ of the same shape, the Frobenius inner product with $M_\lambda$ is therefore unchanged on replacing $Z$ by $PZ+(I-P)ZQ$. These two summands are orthogonal.

Let $d_k$ count the representations $A\triangle C=X$ with the given bounds for a fixed $|X|=k$. The number depends only on $k$ and is positive for $0\le k\le T$, by splitting $X$ into disjoint parts. In particular
$$
\|M_\lambda\|_F^2=\sum_{X\in\mathcal B_T}d_{|X|}|\lambda_X|^2.
$$
Choose $\lambda$ as a standard complex Gaussian on $W$ in **this** inner product. That is, take independent standard complex Gaussian coefficients in an orthonormal basis, each with mean zero and expected squared modulus one, with independent real and imaginary parts of variance $1/2$. Then
$$
\mathbb E\|M_\lambda\|_F^2=D,\qquad
\mathbb E[\lambda\lambda^*]\preceq\operatorname{diag}(1/d_{|X|}).
\tag{3}
$$
The second assertion follows since scaling the coordinates by $\sqrt{d_{|X|}}$ gives covariance an orthogonal projection. For any random test matrix $Z$, Cauchy–Schwarz gives
$$
|\mathbb E\langle M_\lambda,Z\rangle_F|^2
\le D\left(\mathbb E\|PZ\|_F^2+\mathbb E\|ZQ\|_F^2\right). \tag{4}
$$

Set $\delta=\varepsilon/2$ and $K=(1/2+\delta)m$. Write
$$
D_k=d_k\sum_{|X|=k}\mathbb E|\lambda_X|^2,\qquad
\sum_{k=0}^T D_k=D.
$$
First we bound the part with $k>K$ by testing selected entries of $M_\lambda$. Then we control the remaining part by a fourth moment.

## 3. The high frequencies

Fix $K<k\le T$ and $X$ of size $k$. There exists $j$ with $t\le j\le e\le m-t$ such that the number $d'$ of representations with $|A|=t$ and $|C|=j$ satisfies
$$
d'\ge d_k/(m+1)^3. \tag{5}
$$
To see this, write $s=|A|$, $p=|X\cap A|$ and $j'=k+s-2p\le e$. The count for each pair $(s,p)$ is $\binom kp\binom{m-k}{s-p}$. Choose a pair with maximal count, at least $d_k/(m+1)^2$. When $s+2\le t$, the move $(s,p)\mapsto(s+2,p+1)$ preserves $j'$ and does not decrease the count. Its ratio has numerator $(k-p)(m-k-s+p)$ and denominator $(p+1)(s-p+1)$. The difference is
$$
k(m-k)-ks+(2k-m)p-s-1
\ge\frac{k(m-2e)+m(e-s)}2-s-1
\ge\frac{m(m-e-s)}2-s-1>0.
$$
We used $k>m/2$, $p\ge(k+s-e)/2$, $e>m/2$, and $e+t\le m-2$. This also proves feasibility of the move. If $s=t-1$ at the end, increase both $s,p$ by one, decreasing $j'$ by one. This is feasible since $k>t$ and costs a factor at most $m+1$ by the binomial ratio. Now $s=t$. If $j'<t$, decrease $p$ by one, increasing $j'$ by two. This does not decrease the count since $2p>k$ gives
$$
p\ge k-p+1,\qquad m-k-t+p\ge t-p+1.
$$
Repeat until $j'\ge t$, never exceeding $e$ since $t+1\le e$. This proves (5).

Let $Z$ retain only the entries of $M_\lambda$ with $|A|=t$, $|C|=j$, $|A\triangle C|=k$, setting others to zero. Then
$$
\mathbb E\langle M_\lambda,Z\rangle_F=(d'/d_k)D_k.
$$
For any fixed row the retained entries use distinct frequencies, as do those in any fixed column. Thus by (3) their covariance is bounded by $1/d_k$ times the identity on their support. Each active row has $\binom mk d'/\binom mj$ entries and each active column has $\binom mk d'/\binom mt$ by permutation symmetry. Summing column covariances and row covariances respectively gives
$$
\mathbb E[ZZ^*],\quad\mathbb E[Z^*Z]
\ \preceq\ \frac{\binom mk d'}{\binom mt d_k}\,I
$$
in the respective spaces, since $\binom mj\ge\binom mt$. Hence by (4), (5) and (2),
$$
\left(\frac{D_k}{D}\right)^2
\le\frac{2r}{D}\frac{\binom mk}{\binom mt}\frac{d_k}{d'}
\le4(m+1)^4\frac{\binom mk}{N}. \tag{6}
$$
Here $H(t)\le(m+1)\binom mt$. With $h$ the binary entropy in bits, put $c=1-h(1/2+\delta)>0$. The binomial theorem gives $\binom mk/N\le2^{-cm}$ for $k>K$. Thus the total high frequency share is at most $2(m+1)^3 2^{-cm/2}$.

## 4. The remaining frequencies

For $k\le K$ we have $d_k\ge H(t)/2$ once $m\ge8/\delta^2$. Indeed take a uniform $s$-subset $A$ for any $s\le t$. The mean of $|X\triangle A|$ is $s+(1-2s/m)k\le K$. Its variance is at most $4m$ since the membership indicators in sampling without replacement have nonpositive pairwise covariance. The gap from $K$ to $e$ is at least $\delta m$, so Chebyshev gives the claim by summing over $s$.

Write $\mu_X=\lambda_X$ for $|X|\le K$ and zero otherwise. Put $Z=M_\mu$ and $D_{\rm low}=\sum_{k\le K} D_k$, taking absent frequencies as zero. We have $\mathbb E\langle M_\lambda,Z\rangle_F=D_{\rm low}$. Set
$$
\phi(v)=\sum_X\mu_X\chi_X(v),\qquad
\ell_v=\mathbb E|\phi(v)|^2,\qquad H=H(t).
$$
By (3) and the bound on $d_k$, the covariance of $\mu$ is bounded by $(2/H)I$ and its trace is at most $2D/H$. Orthogonality therefore gives
$$
0\le\ell_v\le 2N/H,\qquad \sum_v\ell_v\le 2ND/H. \tag{7}
$$

Let $F_j$ be the isometry into $\mathbb C^\Omega$ whose columns are $N^{-1/2}\chi_A$ for $A\in\mathcal B_j$, and let $\Pi=F_tF_t^*$. Then $Z=F_e^*\operatorname{diag}(\phi)F_t$. Dropping the output projection increases $Z^*Z$ in the positive semidefinite order, hence cannot decrease the trace of its square by eigenvalue monotonicity. Consequently
$$
\begin{aligned}
\mathbb E\operatorname{tr}((Z^*Z)^2)
&\le\sum_{v,w}|\Pi_{vw}|^2\,\mathbb E(|\phi(v)|^2|\phi(w)|^2)\\
&\le 2\sum_{v,w}|\Pi_{vw}|^2\ell_v\ell_w .
\end{aligned} \tag{8}
$$
The last inequality follows by Cauchy–Schwarz and $\mathbb E|\phi(v)|^4=2\ell_v^2$ for a centered circular complex Gaussian, also valid at variance zero.

The matrix with entries $(N/H)|\Pi_{vw}|^2$ has Walsh eigenvectors $\chi_J$ and eigenvalues
$$
\theta_J=\frac{|\mathcal B_t\cap(\mathcal B_t\triangle J)|}{H},
\qquad
\mathcal B_t\triangle J=\{A\triangle J:A\in\mathcal B_t\}.
$$
Indeed expand $\Pi_{vw}=N^{-1}\sum_{A\in\mathcal B_t}\chi_A(v)\chi_A(w)$ and square. In particular $0\le\theta_J\le1$. There is also the uniform estimate
$$
\theta_J\le(m+1)\rho^{|J|},\qquad \rho=2\sqrt{B(1-B)}<1. \tag{9}
$$
For $q=\sqrt{t/(m-t)}\in(0,1)$ every set in the intersection contributes at least one to
$$
\sum_{A\subseteq[m]}q^{|A|+|A\triangle J|-2t}
=q^{-2t}(1+q^2)^{m-|J|}(2q)^{|J|}.
$$
Now $q^{-2t}(1+q^2)^m\le(m+1)\binom mt$ because the term of index $t$ is maximal in the binomial expansion. Also $2q/(1+q^2)\le\rho$, proving (9).

Write $\beta=1-h(B)>0$. Choose $0<\eta<1/2$ with $h(\eta)=\beta/2$. Each normalized Walsh coefficient of $\ell$ has absolute value at most $\sum_v\ell_v/\sqrt N$. Split its squared Fourier mass at degree $\eta m$, using this estimate below the split and Parseval with (9) above it. By (7) and (8) this gives
$$
\begin{aligned}
\mathbb E\operatorname{tr}((Z^*Z)^2)
&\le\frac{2H}{N}\left(
H(\lfloor\eta m\rfloor)\frac{(\sum_v\ell_v)^2}{N}
+(m+1)\rho^{\eta m}\sum_v\ell_v^2\right)\\
&\le\frac{8ND}{H}\left(
H(\lfloor\eta m\rfloor)\frac DN+(m+1)\rho^{\eta m}\right)\\
&\le\frac{8ND}{H}\left(
2\cdot2^{-\beta m/2}+(m+1)\rho^{\eta m}\right).
\end{aligned}
\tag{10}
$$
In the last step use (2) and $\sum_{i\le pm}\binom mi\le 2^{m h(p)}$ for $0<p<1/2$, obtained by weighting the binomial expansion by $(p/(1-p))^i$.

Finally $\|PZ\|_F^2=\operatorname{tr}(PZZ^*)\le\sqrt r\,\sqrt{\operatorname{tr}((Z^*Z)^2)}$ by the Frobenius inner product, and the same bound holds for $\|ZQ\|_F^2$. Combining (4), (10) and (2) yields
$$
\left(\frac{D_{\rm low}}{D}\right)^2
\le 8\sqrt{2\cdot2^{-\beta m/2}+(m+1)\rho^{\eta m}} . \tag{11}
$$
This contradicts (6) for sufficiently large $m$. Explicitly it suffices that $m\ge8/\delta^2$,
$$
2(m+1)^3 2^{-cm/2}<1/2,\qquad
8\sqrt{2\cdot2^{-\beta m/2}+(m+1)\rho^{\eta m}}<1/4.
$$
All constants depend solely on $\varepsilon$. This proves (1).

## 5. Arbitrary lists and descent

For $T\le m-2$, stratify the nonzero functionals by all the active ranks simultaneously. If a stratum has dimension $\gamma H(T)$, (1) gives rank at least $\gamma H(T-e_j)$ for each active degree. For a fixed projective functional, the requirement that it annihilate $f_j A_{T-e_j}$ imposes exactly its pairing rank in independent linear conditions on $f_j$. The coefficient spaces for different indices are separate and restriction from polynomial forms to $A_{e_j}$ is onto. If their total parameter dimension is $a$, the incidence over the projectivized stratum thus has dimension at most
$$
a-1+\gamma\left(H(T)-\sum_j H(T-e_j)\right).
$$
For a sum of source dimensions at least $H(T)$ this is less than $a$, so the generic cokernel vanishes. For a smaller sum, $0<\gamma\le1$ bounds the generic projective annihilator dimension by $H(T)-\sum_j H(T-e_j)-1$ by the fiber dimension theorem. This gives injectivity. Only finitely many strata occur.

For $T\ge m-1$, [the uniform position argument](Points.md) gives maximal rank. Only finitely many open tests are required since one form nonzero on all points fills every degree from $m+\min_j e_j$ onward for a nonempty list. With two or more forms, sort the degrees. We have $e_1+e_2\ge m+1$, so $H(e_1-1)+H(e_2-1)\ge N$ by symmetry. The first zero comes before any pair term from the extras. The truncation follows from maximal rank and standard grading, and is direct for an empty or singleton list.

Finally the finite open rank conditions on the regular sequence locus can be written using ordinary polynomial ideal matrices with integral entries by appending the multiples of the additional forms. The complex witness makes the resulting open locus over $\mathbb Q$ nonempty. Every characteristic-zero field is infinite and its affine points are Zariski dense, giving the asserted generality there.

## Context

The [all-characteristic density argument](Half.md) uses monomial pivots and a subset estimate. The present argument uses orthogonality of cube characters and a Gaussian fourth moment on the annihilator of a product. It retains the initial complete intersection of quadrics and does not settle the unrestricted Fröberg conjecture.