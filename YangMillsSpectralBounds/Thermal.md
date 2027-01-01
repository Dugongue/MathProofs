# A finite-rank thermal criterion for a relativistic mass gap

A finite set of exceptional low-energy states can obstruct convergence to a rank-one Gibbs state. In a relativistic infinite-volume limit, however, a finite set of nonzero transition frequencies cannot support a positive-energy spectral interval. This distinction leads to a test using finitely many partition functions per volume.

The target is the spectral part of the [Jaffe–Witten problem](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf). For related finite-torus purity methods see [Grover, arXiv:2611.07400](https://arxiv.org/abs/2611.07400). The argument below is conditional. We do not establish the requisite partition-function bounds for four-dimensional Yang–Mills.

## 1. Statement

Consider a sequence of Hamiltonians with discrete energies $E_1\le E_2\le\cdots$ counted with multiplicity and finite heat traces $Z(t)=\sum_i e^{-t E_i}$ at all positive times used below. The time circumference $\beta$ tends to infinity in physical units. All comparisons at different times within one member of the sequence use the same Hamiltonian. Write $p_i(t)=e^{-tE_i}/Z(t)$, and abbreviate $p_i=p_i(\beta)$.

Assume the following local convergence for a family of observables or time-ordered words represented by matrices $A$ which can depend on the regulator. For each word take fixed $a>0$ and $0<\epsilon<a$ such that

$$
C_A(a+t)=\sum_{ij}p_i e^{-(a+t)(E_j-E_i)}|A_{ij}|^2
\longrightarrow\int_{[0,\infty)}e^{-tE}\,d\nu_A(E)
\quad (0\le t<\epsilon)
$$

and $C_A(a-\epsilon)$ stays bounded. The measures $\nu_A$ are energy spectral measures of a total family of vectors in a limiting positive-energy Poincaré covariant theory in at least one spatial dimension. Here the damping over $a$ is included in the limiting vectors. For every fixed integer $k\ge2$ suppose

$$
\sum_i p_i r_i^k+\sum_j p_j s_j^k=O_{A,k}(1),\qquad
r_i=\sum_j e^{-a(E_j-E_i)}|A_{ij}|^2,\qquad
s_j=\sum_i e^{-a(E_i-E_j)}|A_{ij}|^2 .
$$

These are local moment assumptions. For example let $\rho=\operatorname{diag}(p_i)$, $b>0$ fixed and $X=\rho^{b/(2\beta)} A\rho^{a/\beta} A^*\rho^{b/(2\beta)}$. Then $X_{ii}=p_i^{(a+b)/\beta}r_i$. By convexity on each diagonal spectral measure,

$$
\sum_i p_i r_i^k\le
\operatorname{Tr}\big(\rho^{1-k(a+b)/\beta} X^k\big).
$$

The other bound uses $A^*$ instead. Thus uniform bounds on these separated repeated-word traces suffice when the products are defined. The exponents are positive for large $\beta$ at fixed $k$. For uniformly bounded operators one may also bound the traces directly by Schatten Hölder since the powers of $\rho$ add to one.

**Theorem.** If for a fixed positive integer $K$ and $m>0$,

$$
t_K(\beta)=\sum_{i>K}p_i\ \le\ \exp(-m\beta+o(\beta)),
$$

then the limiting Hamiltonian has no spectrum in $(0,m)$. Neither splittings nor multiplicities inside the first $K$ are prescribed.

### Proof

Give the frequency $\lambda=E_j-E_i$ mass $p_i e^{-a\lambda}|A_{ij}|^2$. These finite positive measures converge weakly to $\nu_A$. Indeed the bounds at $a\pm\epsilon/2$ give tightness and exponential integrability on a smaller strip, using interpolation on the negative side. Every subsequential limit has the specified Laplace transform on an open interval, which determines a finite measure with such exponential moments by analytic continuation and Fourier uniqueness.

Fix $0<d<b'<m$. In $[d,b']$, the total contribution from $i>K$ is at most $O_{A,k}(t_K^{1-1/k})$ by Hölder. For $j>K$ compare the summand with $p_j e^{a\lambda}|A_{ij}|^2$. The ratio is $e^{(\beta-2a)\lambda}$, giving an upper bound

$$
O_{A,k}\big(e^{(\beta-2a)b'}t_K^{1-1/k}\big).
$$

Choose $k$ so that $m(1-1/k)>b'$. Both contributions vanish.

Pass to a subsequence on which all $K^2$ frequency differences of the retained levels converge in the extended real line. This choice is common to all words. Testing on compact subintervals of $(0,m)$ avoiding the finite set of limiting differences shows that all the limiting measures there are supported on that set. Totality gives the same spectral exclusion for the Hamiltonian.

If any positive energy below $m$ remains, the joint translation spectrum has a point at such an energy, by the joint spectral theorem and the forward cone. Its Lorentz orbit contains infinitely many energies arbitrarily close to it, even for a point initially at rest. This contradicts finite support. The theorem follows.

The same conclusion holds phase by phase if $\nu_A$ is a probability mixture of the phase measures, the test vectors are total in each phase and every nonnegative continuous compactly supported energy test has continuous phase expectation on the support of the mixing law. Indeed a vanishing average of such a nonnegative continuous function forces vanishing throughout that support. One can also obtain the needed continuity for energy tests from continuity of all fixed positive-time Laplace transforms and the total masses by polynomial approximation in $e^{-E}$.

## 2. A scalar sufficient condition

Let $e_j$ be the elementary symmetric functions with $e_0=1$, and put

$$
Q(t)=\frac{e_{K+1}(p(t))}{e_K(p(t))}.
$$

Assume at least $K+1$ levels, the smaller-rank case being immediate. Newton's identities express this ratio using just $Z(jt)/Z(t)^j$, $1\le j\le K+1$. For $K=1$ the ratio is half the impurity $1-Z(2t)/Z(t)^2$.

**Corollary.** In addition to the local hypotheses, suppose there are fixed $h>0$, $0<q<1$ and positive $s=o(\beta)$ with

$$
\log \frac{Z(s)^2}{Z(2s)}=o(\beta),\qquad Q(\beta+h)\le qQ(\beta).
$$

Then the gap is at least $-\log(q)/h$. The first hypothesis can be replaced by $Q(s+h)\le rQ(s)$ for any fixed $0<r<1$. In this alternative only two contraction comparisons are needed, with no limit of the short-time purity prescribed.

### Proof

Write $x_i(t)=e^{-t(E_i-E_1)}$, $z(t)=\sum_i x_i(t)$ and $F(x)=e_{K+1}(x)/e_K(x)$. Homogeneity gives $F(x(t))=z(t)Q(t)$. For any probability vector $p$ in decreasing order,

$$
(K+1)e_{K+1}(p)=\sum_{|S|=K}\Big(\prod_{i\in S}p_i\Big)\sum_{i\notin S}p_i .
$$

Thus $t_K\le(K+1)Q$ and $1-K\max_i p_i\le(K+1)Q\le1$. The short-time contraction therefore implies $z(s+h)\le K/(1-r)$. Alternatively $z(s)\le z(s)^2/z(2s)=Z(s)^2/Z(2s)$. In either case, with a possible change $s\mapsto s+h$, we have $\log z(s)=o(\beta)$.

The function $F$ is increasing in each coordinate with derivative at most one. With $a_j$ the elementary symmetric functions of the other coordinates, the derivative is

$$
\frac{a_K^2-a_{K-1}a_{K+1}}{(a_K+x_i a_{K-1})^2}.
$$

Use Newton log-concavity for the lower bound and the displayed denominator for the upper bound. Finite truncation and continuity give the assertion on summable sequences, defining $F=0$ when fewer than $K$ entries remain. Continuity there follows, for instance, from $e_{K+1}\le e_K\sum_{i>K}x_i$ for decreasing entries, by marking a tail entry of each monomial.

For $0<c<-\log(q)/h$ delete all entries with $E_i-E_1>c$. The loss in $F(x(\beta))$ is at most $z(s)e^{-c(\beta-s)}$. Each retained entry at $\beta+h$ is at least $e^{-hc}$ times its old value. Monotonicity, homogeneity and $z(\beta+h)\le z(\beta)$ give

$$
(1-qe^{hc})F(x(\beta))\le z(s)e^{-c(\beta-s)} .
$$

Since $z(\beta)\ge1$, this bounds $t_K(\beta)$ by $(K+1)$ times the right side divided by $1-qe^{hc}$. Letting $c$ approach $-\log(q)/h$ proves the stated exponential rate and hence the gap.

The fixed-rank allowance matters. A tensor factor of $K$ exact vacua leaves the normalized purity at most $1/K$ at all times but does not lower any positive excitation energy. The test above discards such degeneracy without selecting a vacuum.
