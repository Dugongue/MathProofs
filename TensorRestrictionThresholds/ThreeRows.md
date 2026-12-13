# Two matrices and three rows as a test for ordinary tensor comparison

**Research draft for review.** Work over a fixed field $k=\mathbb F_q$. Let $A$ be a uniform ordinary trilinear form on three distinguished $n$-spaces. Give a test the full cube together with two square matrices and $t$ further rows of length $n$. The observations are made in hidden bases as follows.

* In the planted law choose a uniform ordered independent frame $x_1,x_2,x_3$ in the first mode, and independent uniform ordered bases $y_i,z_j$ of the other modes. Reveal $A(x_\ell,y_i,z_j)$ for $\ell=1,2$ and all $i,j$, and $A(x_3,y_i,z_j)$ for $1\le i\le t$, all $j$.
* In the independent law give $2n^2+tn$ independent uniform entries alongside $A$.

The test sees no frames. The smaller observation alone is exactly uniform in either law.

**Information threshold.** For $0\le t\le 2$ the total variation distance is at most $q^{-n/2+o(n)}$. At $t=3$ it is bounded below by a positive constant depending only on $q$. At $t\ge4$ it tends to one. Thus three extra rows are necessary and sufficient for constant distinguishing advantage in this observation pattern.

**Same-dimension reduction.** A bit test of cost $T$ with absolute difference in mean acceptance at least a known $\epsilon=q^{-o(n)}$ at $t=3$ implies a randomized comparison algorithm for unrestricted ordinary cubes of the **same** side with time
$$
          q^{O_q(\sqrt n)}\operatorname{poly}_q(n,1/\epsilon)(1+T).
          \tag{1}
$$
Except on an invariant set of uniform sources of probability $q^{-n+o(n)}$, in every presentation against each arbitrary target, it lists every transporter exactly once with probability at least $1-q^{-10n^3}$. All outputs on all inputs are checked. With advice of length bounded by (1) after changing constants, deterministic exact listing on every pair has both mean and root mean square time bounded by (1), maximizing over source presentations and targets before expectation.

The same reduction works when the third slice is shown in full or with any fixed selection of its entries. It also applies to a test receiving **any prescribed function** of the three entire matrices, accounting for its evaluation time. We do not construct a fast test. Exhaustive membership has a large statistical gap but is expensive.

The comparison uses the [one-row perturbation reduction](../TensorCubeRestrictions/Restriction.md) and its [Fourier decoder](../TensorCubeRestrictions/Prediction.md). A polynomial in a noise operator cancels low ranks without increasing the ambient dimension. This matters when the two long sides of the observation already use the entire ambient dimension. A separate [random extension argument](BoxRecovery.md) gives different bounds with room to enlarge the ambient space.

## 1. Positive statistical gap

There are at most
$$
          q^{3n}|\mathrm{GL}_n(k)|^2/(q-1)^2
$$
distinct observation maps, since scalar triples of product one have the same effect and act freely on the frames. Accepting if any frames fit has probability one under planting. Under independence its probability is at most
$$
           q^{(3-t)n}\frac{\prod_{j=1}^n(1-q^{-j})^2}{(q-1)^2}.
$$
At three rows this is at most $1/q^2$. Four rows give an exponentially small upper bound.

## 2. Counting matrix orbits

Use the action $M\mapsto P M Q^{-1}$ of two general linear groups, on all matrices simultaneously. Let $N_j$ count the orbits of triples of square matrices with third matrix of rank $j$. For fixed $j\ge1$ we need
$$
                        N_0\le q^{n+o(n)},\qquad N_j\le q^{2jn+o(n)}.
                        \tag{2}
$$
Here is a proof that includes singular pencils.

Write $m_P(\theta,i)$ for the number of Jordan blocks of $P$ of size at least $i$ at eigenvalue $\theta$ over the algebraic closure. The array has total mass $n$, and its maximum $s_P$ is the largest geometric eigenspace dimension. The dimension of $PM=MQ$ is the dot product $\langle m_P,m_Q\rangle$. Indeed the contribution of a pair of blocks with equal eigenvalue is their smaller length, by evaluating a module homomorphism on a cyclic generator. Distinct eigenvalues contribute zero and the rank of the linear system is unchanged under extension.

We give the subexponential estimates on rational types explicitly.

* For each monic irreducible $f$ in the characteristic polynomial the multiplicity $b_f$ is partitioned into block lengths, repeated on the conjugate roots. The number of distinct factors is $o(n)$ uniformly, since the number of factors of any fixed bounded degree is bounded and high degrees cost their degree. In particular the total number of partitions for a fixed characteristic polynomial, meaning the product of the partition counts, is $q^{o(n)}$. Indeed the number of partitions of $b$ is at most $\exp(O(\sqrt b))$, by evaluating the generating product at $e^{-1/\sqrt b}$ and bounding its logarithm by $\sum_{j\ge1}\sqrt b/j^2$. Apply Cauchy–Schwarz to $\sum_f\sqrt{b_f}$.
* The number of types with $s_P=s$ is at most $q^{n-s+o(n)}$. For $s=1$ use the total count. For $s\ge2$ some irreducible $f$ of degree $d$ occurs to at least the $s$th power. Count at most $q^d q^{n-ds}$ characteristic polynomials for that degree and sum over $d$.
* The group centralizer has size $q^{\|m_P\|^2-o(n)}$. In the endomorphism algebra of the primary module for $f$, reduce modulo $f$. Ordering the cyclic summands by length gives a triangular block matrix, since maps from shorter to longer summands vanish on reduction. Each diagonal block on equal lengths is a free matrix over the residue field of size $q^{\deg f}$, independently across blocks. Invertibility is equivalent to invertibility after reduction, since surjectivity modulo $f$ iterates to surjectivity modulo each power. The fraction of units is at least $1/4$ per distinct pair of factor and length. There are $o(n)$ such pairs by the same square-root sum bound.

Average fixed point counts over $P,Q$ to count orbits, by orbit-stabilizer. The contribution of a pair of types for the first two matrices, including the class weights, is at most
$$
             q^{-\|m_P-m_Q\|^2+o(n)} .
$$
When the gcd of the two characteristic polynomials has degree $n-b$, the squared distance is at least $2b$. Indeed it dominates the sum of absolute entry differences by integrality. Summing first over lengths shows this is at least the sum of absolute differences in eigenvalue multiplicities. There are at most $q^{n+b}$ pairs of such polynomials by choosing their gcd and the remaining factors. Summation proves (2) for $j=0$.

For $j>0$ factor the third matrix as $XY$ through a $j$-space, with $X$ injective and $Y$ surjective. If it is fixed, $PX=XS$ and $SY=YQ$ for some $S\in\mathrm{GL}_j(k)$, by restriction to its image. For each $S$ the combined dimension is at most $j(s_P+s_Q)$ by the block formula. Bound the number of matrices from above by counting all such choices of $S,X,Y$. Discarding the negative squared distance and summing by the two maximal eigenspace dimensions costs at most
$$
 q^{j^2+o(n)}
 \sum_{s,t'=1}^n q^{2n+(j-1)(s+t')}
          \le q^{2jn+o(n)}.
$$
This proves (2).

## 3. Why two extra rows are insufficient

Use normalized additive characters in the small observation. The squared $L^2$ norm of the density minus one under independence is
$$
        \sum_{0\ne T\in W} |\mathcal O(T)|^{-1},                \tag{3}
$$
where $W$ is the space of allowed frequencies extended by zero and $\mathcal O(T)$ is the ambient orbit under the three changes of basis. In fact each conditional Fourier coefficient is a character averaged over the orbit of the frequency. Its squared norm on a uniform large tensor is exactly the probability that two independent draws from this orbit coincide. Parseval proves (3).

For tensors with first flattening rank $h$, the first support can move to at least $q^{h(n-h)}$ distinct subspaces. For each such support one may also vary the two other bases, so a lower bound for the orbit size is this factor times the matrix-tuple orbit size.

At $h=1,2$, there are only $O_q(1)$ choices of the support within the three displayed positions. In a chosen basis of that support ignore any restrictions on the matrix entries. The sum of reciprocals of tuple orbit sizes is then at most $n+1$ for $h=1$ by rank, or $N_0$ for $h=2$. Including support movement gives $q^{-n+o(n)}$ in total.

For $h=3$ the third matrix has some rank $1\le j\le t$. Within any orbit under the two matrix groups, its column space is a uniform $j$-space. The fraction in the allowed $t$ rows is at most $4q^{-j(n-t)}$, by taking the ratio of Gaussian coefficients. The corresponding contribution to (3) is at most
$$
     q^{-3(n-3)}\sum_{1\le j\le t}4q^{-j(n-t)} N_j .
$$
For $t\le2$ this is $q^{-n+o(n)}$. Cauchy–Schwarz gives the claimed variation bound.

**A sharper bound inside the third row.** Suppose only $m$ independent fixed linear measurements of the three rows are given, with $0\le m\le3n$. Then the distance is
$$
                  O_q( q^{(m-3n)/2}+q^{-n/2+o(n)} ).
$$
In particular the advantage vanishes if the number of omitted entries tends to infinity. In (3) the allowed third-matrix frequencies now occupy an $m$-space inside the three rows. Only rank three requires attention. On each orbit the third matrix is uniform among rank-three matrices. There are at least $q^{6n-9}/16$ of these by rank factorization, and at most $q^m$ are allowed.

To finish this estimate we can sharpen $N_3$ to $O_q(q^{6n})$. In the proof of (2), the terms with either $s_P$ or $s_Q$ at most $n/2$ have exponential slack. For $s_P=n-d>n/2$ the large eigenvalue is rational. After removing its first column of block counts, the remaining array is a rational type of size $d$. This gives at most $q^{1+d+o(d)}$ choices as $d$ grows. The inverse unit fraction also costs at most $4^{1+o(d)}$ uniformly in $n$, since removing the first column discards at most one distinct block length. For bounded $d$ both costs are bounded in terms of $q,d$. The factor $q^{3s_P}$ thus leaves a convergent sum after dividing by $q^{3n}$, and the same holds for $Q$. Substitute this sharper bound into the rank-three term with fraction at most $16q^{m-6n+9}$. This proves the refinement.

## 4. Suppressing the source exception without changing dimension

We prove a general estimate. Let $R$ denote random frames defining any fixed observation of the restriction in $a$ first-mode directions. The other two modes may use full bases. Let $U$ be the first frame image, uniform of dimension $a$. For a large tensor $B$ let $C_R(B)$ be the observation and write $P_C(B)$ for the test acceptance probability with its smaller input frozen at $C$.

Write $K$ for the operator averaging over translation by $u\otimes D$, with $u$ a uniform first-mode covector and $D$ an independent uniform square matrix. Write $L=L_U$ for the variant with $u$ uniform in $H=U^\perp$. The two operators commute. On each fiber of $C_R$, $L$ preserves the uniform law, as it translates within
$$
                   W=H\otimes k^{n\times n}.
$$
The operator $K$ need not preserve a fiber. All operator formulas below act before evaluating at $C=C_R(B)$.

For an integer $m\ge1$ put
$$
             p_m(z)=\prod_{j=1}^m\frac{z-q^{-j}}{1-q^{-j}}
                     =\sum_{l=0}^m c_l z^l .
$$
It fixes 1 and $\sum_l|c_l|$ is bounded by $C_q=\prod_{j\ge1}\frac{1+q^{-j}}{1-q^{-j}}<\infty$. For $r>m$,
$$
                |p_m(q^{-r})|\le4q^{-m(m+1)/2}=:\zeta_m .
$$
On each coset of $W$, the eigenvalues of $L$ are $q^{-r}$, where $r$ is the rank of the bilinear form on $H$ and the matrix space representing a character of $W$. Indeed average the character first in $u$, obtaining the indicator that $D$ lies in the kernel of this pairing. Rank zero corresponds to the constant character. If $\Pi_U$ is uniform averaging over $W$, it follows that on every coset
$$
                 \|p_m(L)-\Pi_U\|_{2\to2}\le\zeta_m .
$$

Set $k_0=3n$. Use the score
$$
 S_R(B)=
 \left. p_m(L)(L-K)\sum_{i=0}^{k_0-1} K^i P_C(B)\right|_{C=C_R(B)}.
$$
For uniform $B$, this is within $2k_0\zeta_m$ in root mean square of
$$
          \Pi_U P_{C_R(B)}(B)-\Pi_U K^{k_0}P_{C_R(B)}(B).
$$
In this display the small argument is still frozen. Apply the norm estimate on each coset to a function bounded by $2k_0$, then telescope using $\Pi_U L=\Pi_U$. The $k_0$ unrestricted random rows span the entire first dual except with probability at most $q^{n-k_0}$. When they span, the uniform independent $D_i$ give uniform noise on the entire cube. Thus the second term can be replaced pointwise within $q^{-2n}$ by $\mathbb E_{B'}P_{C_R(B)}(B')$ for independent uniform $B'$.

Both terms after replacement depend on $B$ only through its restriction to $U$ in the first mode. Their difference $F_R$ lies in $[-1,1]$, and $\mathbb E_{R,B} F_R(B)$ is precisely the signed planted gap $\gamma$. Moreover
$$
             \operatorname{Var}_B \mathbb E_R F_R(B)\le q^{a-n}.
$$
Indeed for fixed $R$ all nonconstant Fourier coefficients have first support contained in $U$. Any particular nonzero frequency is eligible with probability at most $(q^a-1)/(q^n-1)$ by requiring inclusion of a fixed vector of that support. Apply Cauchy–Schwarz at each frequency and sum by Parseval. The other frame data can affect the coefficients arbitrarily.

Average $S_R$ also over independent uniform presentations of the cube to obtain an invariant score $\rho(B)$. By Jensen and the preceding bounds,
$$
        \|\rho-\gamma\|_2\le q^{(a-n)/2}+2k_0\zeta_m+q^{-2n}.      \tag{4}
$$
With $m=\lceil\sqrt n\rceil$ and $a=3$, Markov gives an invariant exception $q^{-n+o(n)}$ for $|\rho|<\epsilon/2$. The polynomial cancellation in (4) is useful because ordinary powers alone would require order $n$ steps to damp an eigenvalue $1/q$ by a comparable amount.

## 5. Decoding with hidden constraints

For a positive comparison fix any transporter $g$ from the source to the target. Draw frames on the source to make $C$, and apply a random presentation change to the target, calling the resulting form $B$. The transported frames on $B$ have exactly the law used in (4), independent of the presentation for each fixed transporter. Their first image $U$ is unknown. The algorithm never receives $U$.

Choose $l$ with probability proportional to $|c_l|$ and $i$ uniformly in $0,\ldots,k_0-1$. These are rational probabilities of polynomial bit length. The character samples will use $l+1$ variable covector rows, written $J=(u_1,\dots,u_{l+1})$. Define $f(J)$ as the expected test value after adding to $B$ the sum of $i$ independent unrestricted noise terms and $\sum_j u_j\otimes D_j$, all matrices fresh and uniform. This bounded score can be sampled at any $J$ using one call. Its contrast
$$
      d=\mathbb E_{J\in H^{l+1}} f(J)
          -\mathbb E_{J\in H^l\times k^n} f(J)
$$
satisfies $\mathbb E[\operatorname{sign}(c_l)d]=\rho/(k_0\sum_l|c_l|)$ by expansion. Here the expectation is also over frames and presentations. Consequently when $|\rho|\ge\epsilon/4$, the event $|d|\ge\theta=\epsilon/(8k_0 C_q)$ has probability at least $\theta$. One can replace $C_q$ throughout the algorithm by any fixed integer upper bound, for instance 32 by the product formula.

By orthogonality $d$ is the sum of the Fourier coefficients of $f$ with every frequency row in $U$ and the last row nonzero. Thus on this event some coefficient has magnitude at least $\theta q^{-a(m+1)}$. Use the bounded prefix-energy algorithm of [Prediction, §2](../TensorCubeRestrictions/Prediction.md) to list the heavy coefficients with probability at least $9/10$. It takes time polynomial in $n$ and the reciprocal threshold times the sample cost. The estimate remains valid for adaptive nodes by using fresh samples and the stated list cap.

For every returned nonzero last row undo the presentation change and compare the corresponding target line with all lines of the source frame. Use [Cubes, §§1–3](../TensorMeanTime/Cubes.md) at its first round and the original unperturbed tensors. The desired row gives the correct image of one of these lines. By [Prediction, §3](../TensorCubeRestrictions/Prediction.md), outside a further invariant exception of probability $O_q(q^{-3n})$, the fraction of unusable source points is $q^{-\Omega(n)}$. A union bound on the frame gives failure $q^{a-\Omega(n)}$, negligible compared with $\theta$ for $a=o(n)$. All limits on record lists are enforced on both sides before any long scans. Verify every map. One trial then finds the fixed transporter with probability at least $\theta/2$. Repeat $O_q(n^3/\theta)$ times to cover every transporter simultaneously with probability at least $1-q^{-10n^3}$, using the bounded random sampling conventions of Prediction and sorting to eliminate duplicate maps. The cost is (1) for $a=3$.

For the exact version estimate $\rho$ by the signed trial on a self-pair, where $U$ is known. Take independent samples of the two constrained tests, multiply their difference by $\operatorname{sign}(c_l) k_0\sum |c_l|$, and estimate to error $\epsilon/16$. Estimate the unusable point fraction $\beta$ to error $\theta q^{-a}/64$. Take the fast branch for estimated $|\rho|$ at least $3\epsilon/8$ and estimated $\beta$ at most $\theta q^{-a}/16$. These thresholds ensure the necessary true correlation and frame coverage, and accept the good sources in every presentation. Bounded-variable concentration uses $\operatorname{poly}_q(n,1/\epsilon,q^a)$ trials to make both estimation errors sufficiently unlikely, say below $q^{-10n^3}$. A union bound over at most $q^{2n^3}$ pairs provides tapes making these estimates and every eligible decoding correct at once. Use the tapes as advice. This step is existential.

On a decline invoke the total comparison of Cubes with its square-root time exponent. For $p=\lfloor c_0\sqrt n\rfloor$ its $p$-norm is at most $q^{n/2+O_q(\sqrt n)}$ for a sufficiently small positive $c_0$. The decline probability from (4) and the record bound is at most $\epsilon^{-2}q^{-n+a+O_q(\log n)}$ simultaneously over source presentations. Hölder bounds the root mean square contribution by the $p$-norm times this probability to the power $1/2-1/p$. This fits (1) and gives the claimed mean as well. All algorithms can use exhaustive comparison at bounded dimensions.

More generally the time factor $q^{O_q(\sqrt n)}$ in (1) becomes $q^{O_q(a\sqrt n)}$ with $a$ first-mode directions, yielding subexponential overhead whenever $a=o(\sqrt n)$. The reductions address average complexity for ordinary tensors over fixed fields. No efficient test of the required gap has been established here. $\square$
