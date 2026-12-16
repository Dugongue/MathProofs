# Three clock marks, arbitrarily high information costs, and quadratic control

## 1. What the clock can hide

A sampling device retains a sequence of signs and reports noisy information about the time between them. A statistician wants to learn a quadratic team policy from the sampled trace. We give a hierarchy in which reducing the mark alphabet from three to two can make the task impossible, yet the marks can carry arbitrarily little information. The number of samples required to use this information has no fixed polynomial exponent across clocks.

The proof combines a divided-difference test for marked renewal sampling, weighted ambiguity of hidden spacings and a small-amplitude form of [Witsenhausen's two-controller problem](https://doi.org/10.1137/0306011). The underlying control problem has a ternary prior and Gaussian observation noise. It has a unique optimal pair up to null sets. The difficult issue is learning the prior from separate training data. No optimizer claim for the original Gaussian prior is needed.

### Experiment

Let $S=(S_i)_{i\in\mathbb Z}$ be stationary fair signs, so $\Pr(S_0=1)=1/2$. Draw independent identically distributed pairs $(D_i,B_i)$, independent of $S$, where $D_i$ is a positive integer gap and $B_i$ a raw mark. Both have finite support. A stochastic matrix draws a finite label $C_i$ from $B_i$, independently at every gap. The learner knows the clock and matrix and sees
$$
 S_0,C_1,S_{D_1},\ldots,C_n,S_{D_1+\cdots+D_n}.
$$
All logarithms are natural. The mark budget is $I(B;C)\le \iota$ nats per gap. There is no timing information beyond the labels. The same memoryless matrix is used throughout. No shared random seed, feedback or interactive encoding is included.

Put $p=\Pr(S_0=S_1)\in[1/4,3/4]$. In a fresh independent trial the state has the prior
$$
 X=a(S_0+S_1)/2,\qquad \Pr(X=\pm a)=p/2,\quad \Pr(X=0)=1-p ,
$$
where the mass $p/2$ applies to each sign. The learner chooses a policy pair from the training trace. The first controller sees $X$ and chooses $F=f(X)$. The second sees $F+Z$ for independent standard Gaussian $Z$ and chooses $g(F+Z)$. Write
$$
 J_p(f,g)=\mathbb E[(F-X)^2+(F-g(F+Z))^2],\qquad V(p)=\inf_{f,g}J_p(f,g).
$$
This fixes the effort coefficient to one. Risk means either mean squared error in estimating $V(p)$ or expected excess cost over $V(p)$. The learner can randomize. We study statistical risk with unrestricted computation.

### Theorem 1

Fix any integer $r\ge2$. There exists a single finite renewal clock with **three raw marks**, and constants $K<\infty$, $0<\rho<1$, for which the following hold. Take any sufficiently small fixed $a>0$. The source class consists of the stationary fair sign laws just described with strong mixing coefficient $\alpha(j)\le K\rho^j$, the supremum discrepancy from independence between past and future events separated by at least $j$ sites.

1. Every binary stochastic compression leaves two members of the class with **identical training laws at every length**, but their optimal costs differ by a positive constant uniform over the compression. For both risks there is a uniform positive minimax lower bound even with unlimited data. The witnesses can be taken to be finite hidden Markov chains with positive transitions.
2. For every sufficiently small $\iota>0$, a strictly positive ternary compression arbitrarily close to independent uniform marks identifies **all stationary source laws** from the exact trace law. The minimax risk for either task, optimized jointly over learners and memoryless mark matrices under the budget, satisfies
$$
 \mathcal R(n,\iota)\asymp\min\{1,(n\iota^r)^{-1}\},\qquad n\ge1 .
$$
The upper bound uses three outputs. The lower bound allows **any finite output alphabet**, including very informative labels used extremely rarely. Constants can depend on the clock, the mixing bounds and $a$.
3. In the synchronization channel on the same clock, marks go only to the receiver. For any finite input alphabet of size $q\ge2$ and any such matrix the increase in operational capacity over unmarked sampling is between zero and $\lambda\iota$ nats per input site, where $\lambda=1/\mathbb E D$. If all true gaps are instead reported through a common independent error channel with error probability $t$, the loss from perfect timestamps is at most $\lambda(h(t)+t\log(|\operatorname{supp}D|-1))$ when erroneous reports are other gap symbols. Here $h$ denotes binary entropy in nats.

Thus the number of marks required for identification, the statistical cost of exploiting weak marks and the effect on communication capacity are three different quantities. The exponent varies with the clock even though the number of mark symbols, source alphabet and control problem stay fixed.

## 2. A strictly curved team value

**Lemma.** Uniformly on the indicated interval of $p$,
$$
 V(p)=a^2 p/2-a^4p^2/16+O(a^6)
$$
with the same remainder bound after up to two $p$ derivatives. For small fixed $a$, $V'$ is bounded above and below by positive constants, and so is $-V''$.

**Proof.** Write $X=aL$ and $f(aL)=a h_L$ for a triple of real numbers $h$. The optimum has cost at most $a^2$ by setting both actions to zero. Since each mass is at least $1/8$, it suffices to minimize over $|h_i|\le4$, and every optimum is in the interior. The optimal decoder is the conditional mean. After dividing by $a^2$ the objective becomes
$$
 Q(a,p,h)=\mathbb E[(h_L-L)^2+h_L^2]-
 \int \frac{(\mathbb E h_L e_L(y))^2}{\mathbb E e_L(y)}\,d\gamma(y),
 \qquad e_i(y)=\exp(ah_i y-a^2h_i^2/2)
$$
with $\gamma$ standard normal. This formula extends smoothly through zero. On compact parameter neighborhoods with masses bounded below, any fixed finite number of derivatives of the integrand is dominated by a polynomial in $|y|$ times $\exp(C(1+|y|))$, by bounding the denominator from below with any one summand. The expression is even in $a$ by reflection.

At zero the objective is $\mathbb E(h_L-L)^2+\operatorname{Var}(h_L)$, uniformly strongly convex with unique minimizer $h_i=i/2$ for $i=-1,0,1$. At small $a$ the Hessian stays positive on the box. The implicit function theorem gives a smooth even minimizer equal to this triple plus $O(a^2)$, uniformly with derivatives in $p$. Its change contributes only $O(a^4)$ to the minimized $Q$, also in two $p$ derivatives, by stationarity and Taylor expansion. At the original triple the numerator before squaring starts with $a y\,p/4$ and the denominator starts at one. Integration gives the asserted expansion after rescaling. The decoder is unique up to equivalence under the positive observation density. $\square$

The policy optimal at $q_0\in[1/4,3/4]$ has cost at $p$ exactly $V(q_0)+V'(q_0)(p-q_0)$, since its cost is affine in $p$ and touches the value from above. At endpoints use the same smooth minimization on a slightly larger interval. This gives a regret bound $C(p-q_0)^2$. Conversely if $p_\pm=p_0\pm e$ then for every single policy pair its average regret at these two points is at least
$$
 V(p_0)-\tfrac12(V(p_+)+V(p_-))\ge c e^2.
$$
This bound applies also to randomized policies that use a common randomization law in both experiments. An infinite cost causes no problem since the three prior masses are all positive.


## 3. A clock with an order-$r$ inversion

Let $d=r(r+1)-1$, and choose a large integer $M$ depending on $r$. Write $H=M+3$. The joint generating polynomials $G_b(z)=\mathbb E[\mathbf 1_{B=b}z^D]$ are
$$
 HG_1=z+Mz^d,\qquad HG_2=z^r,\qquad HG_3=z^{r+1},\qquad G=\sum_b G_b.
$$
They specify the full iid clock law. The first raw mark merges the two extreme spacings. Since $d=r+(r-1)(r+1)$,
$$
 z=HG_1-MH^r G_2 G_3^{r-1}. \tag{1}
$$

Use the ternary matrix $W_\eta(c\mid b)=(1-\eta)/3+\eta\mathbf1_{c=b}$ for $0<\eta<1$. It costs at most $2\eta^2$ nats by bounding average relative entropy to the uniform law by chi-square divergence. The weights
$$
 w_b(c)=\frac{\mathbf1_{c=b}-(1-\eta)/3}{\eta}
$$
have conditional mean $\mathbf1_{B=b}$ given the raw mark, and magnitude at most $1/\eta$. Hence a product of $G_b$'s represents an observable weighted average over a run of gaps, summing over intervening signs. Expanding powers of (1) recovers any fixed spacing. Taking a product of these expansions on consecutive disjoint runs recovers every finite-dimensional distribution, including for nonmixing sources. Only finitely many observed letters are needed per target block.

Write $Y_j=S_{D_1+\cdots+D_j}$ with $Y_0=S_0$. In particular
$$
 U_j=H Y_jY_{j+1}w_1(C_{j+1})
 - MH^r Y_jY_{j+r}w_2(C_{j+1})\prod_{k=2}^r w_3(C_{j+k})
$$
has mean $\mathbb E S_0 S_1=2p-1$. Its magnitude is bounded by a constant times $\eta^{-r}$. Covariances at separation $l>r$ are bounded by $C\eta^{-2r}\rho^{l-r}$. Indeed condition on the entire clock and marks. The sign windows are separated by at least $l-r$ input sites. Apply the bounded-function mixing inequality, obtained by integrating indicator covariances over levels. The two conditional means are independent by stationarity of signs and disjoint clock windows. Averaging over $j=0,\ldots,n-r$ for $n\ge2r$ gives variance $O(1/(n\eta^{2r}))$. Project the induced $p$ estimate to the allowed interval and take $\eta=\sqrt{\iota/2}$. A constant estimate also has bounded risk. Section 2 proves both upper bounds.

## 4. Building positive hidden chains

We give a realization that will be used twice. Let $T$ be a real matrix of induced $\ell^1$ norm at most $1/2$ on $\mathbb R^m$. Choose $v,u$ with $\|v\|_1,\|u\|_\infty\le1/8$, the latter a row vector. There exists a stationary fair sign process satisfying
$$
 \mathbb E S_iS_{i+k}=uT^{k-1}v,\qquad k\ge1. \tag{2}
$$
More precisely, odd moments at distinct sites vanish. Even moments at ordered distinct sites are products of (2) on consecutive pairs $1,2$ then $3,4$ and so on. The process is realized by $4m$ hidden states with each transition at least $1/(16m)$.

Indeed set $A(t,w)=(t,Tw)$, $B(t,w)=(uw,tv)$ and $M_\pm=(A\pm B)/2$. For each signed coordinate vector $w_i$ of $\mathbb R^m$, the image $M_\pm(1,w_i)=(t',w')$ has $t'\ge7/16$, $\|w'\|_1\le5/16$. Write it as a nonnegative combination of $(1,w_j)$ by placing each absolute coordinate of $w'$ on the appropriate signed vector, then spreading the remaining mass uniformly. Each coefficient $H_\pm(i,j)$ is at least $1/(16m)$. From $(s,i)$ go to $(s',j)$ with probability $H_{s'}(i,j)$ and emit the new sign $s'$. The rows sum to one. The stationary lifted barycenter is $(1,0)$ by the contraction. Summing a sign inserts $A$, weighting by its sign inserts $B$, and reading the first coordinate gives the probability or moment. This gives (2) and the product assertion. Each transition has a common uniform part of mass $1/4$, yielding geometric mixing by coupling at that refresh. We may use common mixing constants for every such witness.

For a compressed label $c$ of positive probability let $L_c(z)=\mathbb E[z^D\mid C=c]$. Conditional on any entire sequence of labels the intervening gaps are independent with these generating functions. If (2) is $\theta\ell(z^k)$ for a real linear functional $\ell$, each observed consecutive-pair factor over sites $i<j$ of the trace is
$$
 c_{ij}=\theta\ell\left(\prod_{k=i+1}^j L_{C_k}\right). \tag{3}
$$
The conditional odd moments still vanish and the even moments still factor, since paired segments use disjoint increments.

## 5. Why every binary mark fails

For $k\ge1$ put $F_k(z,w)=\sum_{j=0}^{k-1}z^j w^{k-1-j}$. It is the divided difference of $z^k$, with the derivative value when $z=w$. For every binary compression the joint generating polynomials lie in the span of $G$ and $\alpha z^r+\beta z^{r+1}$ for some real $\alpha,\beta$, by subtracting a multiple of $G$. We claim they have a common divided-difference zero at points $z,w$ both of modulus less than $1/8$, for all sufficiently large $M$ uniformly over the compression.

Normalize $(\alpha,\beta)$ to Euclidean norm one, using any direction if the second polynomial is zero. The equations are
$$
 F_d+M^{-1}(1+F_r+F_{r+1})=0,\qquad
 \alpha F_r+\beta F_{r+1}=0.
$$
Otherwise take a sequence $M\to\infty$ of failures and a convergent subsequence of directions. For each $w$ multiply the second polynomial over the $d-1$ roots $z$ of the first, with multiplicities. The product is polynomial in $w$ with coefficients continuous in the parameters by symmetry and monicity. At the limit this polynomial is
$$
 \prod_{\zeta^d=1,\ \zeta\ne1}
   w^{r-1}\big(\alpha F_r(\zeta,1)+\beta w F_{r+1}(\zeta,1)\big).
$$
Each factor is a nonzero polynomial, since $d$ is coprime to $r$ and $r+1$. The limit has an isolated zero at zero. On a small circle of radius below $1/16$ avoiding the other zeros, uniform convergence and Rouché's theorem give a zero inside for all sufficiently late polynomials. At such a $w$ every root of the first equation has modulus below $1/8$ for large $M$. Otherwise boundedness of the roots of these monic polynomials and passage to a limit would contradict $z=\zeta w$. This proves the claim. The choice of $M$ could also be made by testing successive integers by real quantifier elimination.

At a common zero let $\ell(f)$ be the real part of the divided difference of $f$ there. It kills every nonempty product in (3), by equality of evaluations or the derivative product rule, and $\ell(z)=1$. To realize it take the complex matrix
$$
 T=\begin{pmatrix}z&1/4\\0&w\end{pmatrix}
$$
on real and imaginary coordinates, so $\|T\|_1\le1/4+\sqrt2/8<1/2$. Take $v=T(0,1)/8$ and $u=\pm\operatorname{Re}(\text{first coordinate})/8$. The upper-right entry of $T^k$ is $F_k(z,w)/4$. Thus (2) equals $\pm\ell(z^k)/256$. In both cases all conditional nonempty sign moments vanish, so the entire observed process consists of independent fair signs independent of the labels. Yet $p=1/2\pm1/512$. The bounds of Section 2 prove the binary impossibility for both tasks, uniformly over the matrix.


**Exact criterion for any finite mark alphabet.** The clock identifies all stationary sources precisely when the three rows of the reporting matrix are linearly independent. Full row rank gives a right inverse, so the weights of Section 3 can be replaced by its entries. In the deficient case the span of all joint label polynomials has dimension at most two and contains $G$. Subtracting multiples of $G$ leaves a space of dimension at most one in the span of $z^r,z^{r+1}$. The same common zero therefore works, including for randomized sensors with many redundant labels.

## 6. The information lower bound

We use one family of sources simultaneously against every compression. Enlarge $M$ if necessary to ensure $M\ge4^d$. On the real polynomial quotient by $G$, let $T$ be multiplication by $z$ in the basis $e_i=4^i z^i$, $0\le i<d$. Then $Te_i=e_{i+1}/4$ until the last column, where
$$
 T e_{d-1}=-\frac{4^{d-1}}M\left(\frac{e_1}4+\frac{e_r}{4^r}+\frac{e_{r+1}}{4^{r+1}}\right).
$$
Thus $\|T\|_1\le1/2$. Let $\ell(f)$ be the coefficient of $z$ in the remainder of $f$ modulo $G$. Since $\ell(z^k)=e_1^* T^{k-1}e_1$ for $k\ge1$, take $v=e_1/8$ and $u=8\theta e_1^*$ in Section 4 for $|\theta|\le1/64$. We have $2p-1=\theta$.

Each $L_c$ modulo $G$ is in the span of $z^r,z^{r+1}$. Every nonempty product of fewer than $r$ such representatives has degree at most $(r-1)(r+1)<d$ and minimum exponent at least two. Therefore $c_{ij}=0$ whenever $j-i<r$. The order $r$ in (1) cannot be shortened even with the raw marks.

Put $A_c=L_c(T)$. These matrices have norm at most $1/2$ and mean $G(T)=0$. Writing each as a mixture of $\mathbb E[T^D\mid B=b]$ and subtracting the unconditional mixture gives
$$
 \mathbb E\|A_C\|_1^2
 \le\mathbb E\|P_{B\mid C}-P_B\|_1^2\le 2I(B;C)\le2\iota
$$
by Pinsker's inequality. In particular rare labels cause no exception. Since $\ell(f)=4e_1^* f(T)e_0$, independence across increments implies, for $l=j-i\ge r$,
$$
 |c_{ij}|\le4|\theta|2^{-l},\qquad
 \|c_{ij}\|_{L^2(C)}\le4|\theta|(2\iota)^{r/2}2^{-(l-r)} . \tag{4}
$$
The second bound uses the second moment on the first $r$ factors and the uniform bound thereafter.

We need an estimate for the **whole trace**. Fix labels and signs $s_0,\ldots,s_j$. Let $P_j$ denote the density of this sign prefix relative to iid fair signs, conditional on the labels. Put $P_{-1}=P_0=1$. Expand the expectation of $\prod_{k=0}^j(1+s_kY_k)$ and group terms containing the last site according to its partner. Section 4 gives
$$
 P_j=P_{j-1}+\sum_{i<j}s_is_j c_{ij} P_{i-1}.
$$
By induction $P_j/P_{j-1}\in[3/4,5/4]$. Indeed the previous ratio bounds give
$$
 |P_j/P_{j-1}-1|\le b_j(C):=\sum_{i<j}(4/3)^{j-i}|c_{ij}|
 \le 4|\theta|\sum_{l\ge1}(2/3)^l\le1/8 .
$$
By (4) and the triangle inequality in $L^2$, $\|b_j\|_2\le C_r|\theta|\iota^{r/2}$. This bound on the conditional sign bias is uniform in the sign history. The relative entropy of a biased sign to a fair sign is at most the squared bias by chi-square divergence. Thus the chain rule, conditioning first on all labels, yields
$$
 D_{\rm KL}(\mathcal L_\theta(\mathrm{trace})\Vert \mathcal L_0(\mathrm{trace}))
 \le C'_r n\theta^2\iota^r . \tag{5}
$$
Here the reference consists of iid fair signs and the same independent labels.

Take $\theta=\pm c_r\min\{1,(n\iota^r)^{-1/2}\}$ for small enough $c_r>0$. By Pinsker and the triangle inequality the trace laws have total variation distance at most $1/2$. On their common mass, at least $1/2$, any learner uses the same conditional law of the decision. For value estimation, the average squared error there is at least a quarter of the squared difference in values. For policies apply the simultaneous regret inequality of Section 2. Both give a constant times $\theta^2$ and prove the matching lower bound.

**An exact local formula.** The Fisher information at $\theta=0$ for a trace of $n$ gaps is
$$
 \mathcal I_n(0)=\sum_{l=r}^n (n+1-l)
   \mathbb E\!\left[\ell(L_{C_1}\cdots L_{C_l})^2\right].
$$
Indeed, differentiating the sign density expansion at zero leaves only terms with a single pair. Their sign products are mutually orthogonal under the reference. For $n<r$ the entire law is independent of $\theta$. When $n\ge r$ only the coefficient of $z^d$ in the product of $r$ reduced representatives contributes at lag $r$, since their highest possible exponent is $d+1$ and $\ell(z^{d+1})=0$. To evaluate this coefficient write
$$
 L_c\bmod G = a_c z^r+b_c z^{r+1},\qquad
 (a_c,b_c)=\frac{(W(c\mid2)-W(c\mid1),W(c\mid3)-W(c\mid1))}{H P_C(c)}.
$$
Thus the first nonzero candidate in the sum, divided by $n+1-r$, is exactly
$$
 \frac{r}{M^2}\left(
   \mathbb E[a_C^2]\,(\mathbb E[b_C^2])^{r-1}
   +(r-1)(\mathbb E[a_C b_C])^2(\mathbb E[b_C^2])^{r-2}
 \right).
$$
This follows by squaring $-M^{-1}\sum_i a_{C_i}\prod_{j\ne i} b_{C_j}$ and separating equal and unequal indices. For $W_\eta$ the expression has order $\eta^{2r}$. The full finite-distance estimate (5) controls the remaining terms even away from zero.

**Corollary (entropy rate).** For this family the largest conditional entropy deficit per sign under the budget is of order $\theta^2\iota^r$ for small positive $\iota$. More precisely the deficit is $\log 2$ minus the entropy rate of the observed signs given the marks. The upper bound follows by dividing (5) by length. For the lower bound use Section 3 with $\eta=\sqrt{\iota/2}$. The statistic $U_0$ has expectation difference $\theta$ from the reference and magnitude at most $C_r\eta^{-r}$. The total variation distance on a block of $r+1$ signs with its internal labels is therefore at least $c'_r|\theta|\eta^r$. Pinsker gives the lower bound on block divergence. Partition into disjoint blocks, discarding boundary labels. Divergence to the reference product is at least the sum of block divergences, by the chain rule and convexity. Stationarity gives the rate bound. The rate limit exists by subadditivity of joint entropy for the stationary finite process of signs and incoming marks, with a single endpoint mark affecting the entropy by at most a constant. This deficit concerns one specific input family.


## 7. What the marks can buy for transmission

In this section use a stationary renewal process on the input sites. Its successive intervals have law $(D,B,C)$ at renewal epochs, independent of the input. From $L$ sites the receiver gets the ordered word $Y$ of retained symbols and a list $R$ of their incoming labels, including the first site's incoming label even if the preceding renewal was outside the block. The number $N$ retained is part of the word. Fixed-length codes use average error tending to zero, without feedback. The average renewal density is $\lambda=1/\mathbb E D$.

For clarity, the operational capacity here equals
$$
 \limsup_{L\to\infty} L^{-1}\max_{P_{X^L}} I(X^L;Y,R). \tag{6}
$$
We supply the argument because a finite-block comparison alone need not justify a statement about codes. The converse is Fano's inequality. For achievability the clock is a finite Markov chain on an interval type $(D,B,C)$ and a countdown to the next renewal, renewing by independent draws. It is irreducible on its support and aperiodic by the gap of length one. Consequently after $g=O(\log L)$ sites it is within $L^{-4}$ of stationarity in total variation uniformly in the initial state. This follows by minorizing a common positive power of its transition matrix. For a data block of length $L$ with maximizing law and information $I_L$, concatenate $m$ independent data blocks separated by fixed guards of length $g$. Their segmented data outputs can be coupled to independent copies with error at most $mL^{-4}$ by sequential conditioning.

The receiver enumerates all segmentations of the received word into data and guard portions, at most $((L+1)(g+1))^m$. For each candidate codeword and segmentation sum the single-block information densities $\log(P_{Y,R\mid X^L}/P_{Y,R})$ on data portions, rejecting impossible portions. Accept a unique message for which some sum exceeds $m(I_L-\delta L)$. Under independent blocks the true sum passes with probability tending to one for $m=L^2$ by Chebyshev. Indeed each information density has second moment $O(L^2)$, since for an alphabet of at most $\exp(KL)$ elements each negative log probability, conditional or marginal, has tail at most $\min(1,\exp(KL-t))$ at $t$. The coupling error tends to zero as well. With independent random codewords, for a false message and any fixed segmented output the expected exponential of the sum is at most one. The union bound permits $\lfloor\exp(m(I_L-2\delta L))\rfloor$ messages when this rate is positive. The guard and enumeration costs per site vanish.

To obtain codes for all large lengths even along a sparse maximizing subsequence, fix one sufficiently large $L$ from it and let $m\to\infty$, padding any final incomplete block. In place of the coupling, apply the ergodic theorem to the true sum. With this fixed block size the sampled stationary clock is mixing and the independent code blocks preserve ergodicity. The same false-message bound holds with $\log((L+1)(g+1))<\delta L$. This proves (6), including for unmarked and gap-reporting versions.

Let $A$ describe the full clock with raw marks but without the reporting randomness. For each input law,
$$
 \begin{aligned}
 I(X^L;R\mid Y)
 &\le I(X^L,Y;R\mid N)\\
 &\le I(A;R\mid N)\\
 &\le \mathbb E\sum_{\text{retained } i}
 D_{\rm KL}(W(\cdot\mid B_i)\Vert P_C)
 = L\lambda I(B;C).
 \end{aligned}
$$
The second step uses conditional independence given the clock. The third compares to the product reference $P_C^{\otimes N}$, which adds a nonnegative divergence. The last expectation uses that every site is retained with probability $\lambda$ and has the original mark law conditional on retention. This follows directly from the stationary countdown chain in which each position within a type has mass $\lambda$ times the type probability. Taking maxima and using (6) proves the gain bound. Ignoring marks gives nonnegativity.

Revealing all sampled positions gives the upper bound $\lambda\log q$. For independent uniform input letters this rate is attained with exact gap reports, since at most the first position needs specification at cost $\log d$ when $N>0$. With noisy gap reports, the entropy of all positions given the reports and count is at most
$$
 \log d+L\lambda H(D\mid C).
$$
Indeed use a uniform reference for the first position among $d$ choices and a product of the single-renewal posterior laws for the gaps given the reports. Cross entropy bounds conditional entropy, even if these reference choices include impossible paths. The posterior log loss sums in expectation as above. Hence revealing positions increases mutual information for this input by at most the displayed amount. Fano's inequality for estimating a gap by its report gives $H(D\mid C)\le h(t)+t\log 3$, as there are four possible gaps. This proves part 3.

## 8. Scope and related work

The binary obstruction is for one homogeneous memoryless compressor. It does not cover cycling several binary sensors or revealing extra timing data. The lower bound uses an explicit finite hidden family. It requires neither an infinite-memory adversary nor any intractability of policy optimization. For a fixed positive ternary signal strength the statistical rate eventually becomes parametric. The hierarchy concerns how this rate deteriorates as the marks weaken. The capacity bounds give continuity estimates and do not assert a sharp expansion or a discontinuity in network performance.

* H. S. Witsenhausen, [A counterexample in stochastic optimum control](https://doi.org/10.1137/0306011), 1968, introduces the two-stage structure. For finite approximations of continuous teams including this example, see N. Saldi, S. Yüksel and T. Linder, [Finite model approximations and asymptotic optimality of quantized policies in decentralized stochastic control](https://arxiv.org/abs/1511.04657).
* J. C. Duchi, M. I. Jordan and M. J. Wainwright, [Local privacy, data processing inequalities, and statistical minimax rates](https://arxiv.org/abs/1302.3203), develop information bounds for estimation with privatized observations. Here the constraint is mutual information about a clock mark. The exponent in (5) comes from cancellation through $r-1$ consecutive intervals.
* For synchronization channels with Markov structure see R. Morozov and T. M. Duman, [Channels with Markov synchronization errors: information stability and capacity bounds](https://arxiv.org/abs/2401.16063). Y. Kanoria and A. Montanari, [Optimal coding for the deletion channel with small deletion probability](https://arxiv.org/abs/1104.5546), study rare deletions. Our error parameter describes corruption of timing reports at fixed renewal density.
