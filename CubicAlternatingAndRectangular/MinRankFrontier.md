# How much of a random pencil must a linear sketch retain to detect a hidden low-rank slice?

**Research draft.** Fix a finite field $k=\mathbb F_q$ and let $d\sim\sqrt n$ be a positive integer with $m=d^2+1\le n$. Write $V=M_n(k)$ and $N=mn^2$. An input pencil $P:k^m\to V$ is a list of $N$ field entries. Under the null law they are independent uniform. Under the alternative pick a uniform projective label $[x]\in\mathbb P(k^m)$ and plant at that label, revealing only the pencil. We consider any one of the following planting laws.

1. Condition on $P(x)$ having nullity at least $d$.
2. Condition on its nullity being exactly $d$.
3. Choose a uniform $d$-space and condition on $P(x)$ killing that space.

These are the distributions in [the reduction from average tensor search to planted MinRank](../TensorOrbitsAndMinRank/SmallField.md). The reduction motivates distinguishing even with a gap $q^{-o(n)}$ in regimes where this tiny gap can matter. The results below bound what can be achieved with arbitrary linear measurements fixed before seeing the input.

## 1. The tradeoff

For an integer $0\le a\le m$, let $\Delta(a)$ be the maximum absolute acceptance gap between the two laws after any $k$-linear sketch of rank at most $(m-a)n^2$. The decoder is unrestricted. One unit of $a$ is the size of one matrix slice. The sketch may mix every entry of every slice. Independent random choices of the sketch cannot raise this optimum.

Set
$$
         \gamma_q=\prod_{i\ge1}(1-q^{-i}),\qquad
         \lambda=\frac{1}{(1-q^{-1})\gamma_q},
         \qquad g(t)=\frac{1}{2\lambda}\mathbb E|Z_t-\lambda t|,
         \quad Z_t\sim\operatorname{Poisson}(\lambda t).
$$

**Theorem.** For each of the three laws the following bounds hold.

* If $a=o(d)$ then $\Delta(a)=(1+o(1))g(q^{-a})$. Simply keeping $m-a$ entire slices is asymptotically optimal. For $a\to\infty$ in this range the answer is $(1+o(1))q^{-a}$.
* If $a\to\infty$ and $a=o(n)$ then $\log_q\Delta(a)=-(1+o(1))a$.
* If $d=o(a)$ and $a=o(n)$ the sharper answer is
$$
                       \log_q\Delta(a)=-a+(1+o(1))a/d .
$$
Here one can gain an unbounded exponential factor over keeping the same number of entries as whole slices. The better sketch deletes both slices and rows.

In particular every nonadaptive linear sketch with inverse polynomial distinguishing gap must retain rank at least $N-O_q(n^2\log n)$, with the constant also depending on that polynomial. Omitting only $O(n^2\log n)$ dimensions permits an inverse polynomial gap. The decoder witnessing the lower bounds may be costly. The theorem does not give a running-time lower bound for algorithms reading the full pencil.

## 2. The spectrum for each planting law

Use a nontrivial additive character of $k$, the coordinate pairing and normalized Fourier coefficients under the uniform law. The frequency of a character on pencils is an $m$-tuple of matrices. For a fixed label, all nonconstant frequencies of its planted density have the form $x\otimes H$ with $0\ne H\in V$, since the density depends only on $P(x)$. The label is determined by any such nonzero frequency. At matrix rank $j$ the coefficients are constant by invariance under left and right basis changes.

Let $L=(q^m-1)/(q-1)$, and let $B_j$ be the sum of squared magnitudes at rank $j$ in the density after mixing over all labels. We will use
$$
                \sum_{j\ge1}B_j=O_q(1),\qquad
                B_j\le O_q(1)q^{-(d-j)^2}\quad(1\le j\le d).
                \tag{1}
$$
For law 3 these follow directly from [the hidden-kernel spectrum, §6](../TensorOrbitsAndMinRank/SmallField.md). At one fixed label the coefficient is the probability that the row span of $H$ lies in the chosen $d$-space. This is zero for $j>d$ and at most $4q^{-(n-d)j}$ otherwise. There are at most $4q^{2nj-j^2}$ matrices of rank $j$. Mixing divides the squared mass by $L$ since the nonconstant supports are disjoint.

For laws 1 and 2 the total bound follows by the same disjointness and Parseval. At a fixed label the density is an indicator divided by its probability, which is $\Theta_q(q^{-d^2})$ by counting kernels and injections of the quotient. We give details for the second bound because a total variation comparison of the planting laws alone would lose precision for very small gaps.

For a uniform matrix conditioned to have nullity exactly $r\ge d$, the magnitude of the coefficient at rank $j\le d$ is at most
$$
                          O_q(1)q^{-(n-r)j}.
                          \tag{2}
$$
To see this, denote Gaussian coefficients by $G(s,r)$. For any matrix $M$,
$$
  1_{\dim\ker M=r}
   =\sum_{s=r}^n(-1)^{s-r}q^{\binom{s-r}{2}}
            G(s,r)\sum_{\dim U=s}1_{MU=0}.
$$
Indeed count first an $r$-space in the kernel and sum over its extensions inside the kernel. In quotient dimension $h>0$ the sum is zero by setting $z=1$ in
$$
      \sum_i(-1)^i q^{\binom i2}G(h,i)z^i
                     =\prod_{i=0}^{h-1}(1-q^i z),
$$
which follows by induction from the Gaussian recursion.

The Fourier coefficient of $1_{MU=0}$ is $q^{-ns}$ if $U$ contains the row span of $H$, and zero otherwise. There are $G(n-j,s-j)$ containing spaces. Using $G(v,w)\le4q^{w(v-w)}$ and dividing by $\Pr[\dim\ker M=r]\ge c_q q^{-r^2}$, the contribution in absolute value for $s=r+i$ is at most
$$
                O_q(1)q^{-(n-r)j-i(r-j)-i(i+1)/2}.
$$
Summing proves (2). For law 1 mix (2) with weights at most $O_q(1)q^{d^2-r^2}$, obtaining the same bound with $r=d$. Counting matrices and labels proves (1) for both laws.

## 3. A projection estimate for rank-$j$ matrices

**Lemma.** Let $J\subset V$ be any subspace of codimension $c$, and let $H$ be uniform among rank-$j$ matrices. Put $h=\min(j,d)$. Then
$$
         \Pr[H\in J]\ \le\ O_q(1)
                     q^{-hc/n+h^2 c/(4n(n-h))}.
         \tag{3}
$$

Write $H=UV^{\mathsf T}_0$ with two independent uniform $n$ by $j$ matrices, conditioning both to have full column rank. This gives uniform rank $j$ by symmetry. Dropping the conditioning costs a bounded factor. Let $C=J^\perp$ in the coordinate pairing. Given $V_0$, membership imposes $\dim(CV_0)$ independent equations on $U$. This dimension is at least that using the first $h$ columns $R$ of $V_0$. We need to bound $\mathbb E_R q^{-\dim(CR)}$.

Filter $C$ by vanishing of successive initial rows. Let $C_i$ be the space of possible $i$-th rows of elements whose preceding rows vanish, and put $r_i=\dim C_i$. Then $\sum_i r_i=c$. The same filtration on $CR$ shows
$$
             \dim(CR)\ \ge\ \sum_{i=1}^n\dim(C_iR).
$$
By Hölder with $n$ equal exponents, without any independence between rows,
$$
       \mathbb E_R q^{-\dim(CR)}
         \le \prod_{i=1}^n
                  \left(\mathbb E_R q^{-n\dim(C_iR)}\right)^{1/n}.
$$
The dimension in factor $i$ has the law of the rank of a uniform $r_i$ by $h$ matrix. By counting rank-$v$ matrices the expectation for $r=r_i$ is at most
$$
           4q^{-rh}\sum_{v\ge0}q^{v(r+h-n)-v^2}
             \le O_q(1)q^{-rh+(r+h-n)_+^2/4}.
$$
The last estimate follows by completing a square when $r+h\ge n$, and by a Gaussian sum otherwise. At most $c/(n-h)$ rows have $r_i>n-h$. As $r_i\le n$, inserting the bounds proves (3). $\square$

## 4. Which labels can carry the distinguishing gap?

Let $W$ be the row space of the sketch in the dual space of pencils, so $\dim W\le(m-a)n^2$. The density observable from the sketch is the conditional expectation of the density given the measurements. This projects the Fourier expansion onto $W$, by averaging over translations in the kernel of the sketch.

For each label put
$$
        J_x=\{H:x\otimes H\in W\},\qquad
        c_x=\operatorname{codim} J_x,\qquad r_x=c_x/n .
$$
We use a dimension count twice. For $0\le r<n$ let $B(r)$ be the span of all labels with $r_x\le r$. For an independent sublist of these labels the spaces $x\otimes J_x$ form a direct sum inside $W$. Consequently
$$
         \dim B(r)\le\frac{(m-a)n^2}{n^2-nr}
                \le m-a+\frac{r}{1-r/n}.
                \tag{4}
$$
We also have the simpler $\dim B(r)\le m-a+r$, since the lost dimension in summing the spaces is at most $mnr\le n^2 r$. In particular the fraction of labels with $r_x\le r$ is at most $O_q(1)q^{-a+r}$.

By (1) and (3) the squared mass at a single label that survives the sketch, **including the mixture weights**, is at most
$$
                   \frac{O_q(1)}{L}q^{-dr+r^2/4+r}
                  \quad (0\le r\le\min(d,r_x)).
                  \tag{5}
$$
Indeed for rank $j\ge d$ the survival fraction is at most $O_q(1)q^{-dr+r}$, using $d^2/(4(n-d))\le1$ for large $n$ and monotonicity of the bound (3) in the codimension. For $j\le d$ sum the bounds with $t=d-j$. After removing that common factor the remaining sum is at most a constant times $\sum_{t\ge0}q^{-t^2+tr}=O_q(q^{r^2/4})$. Before projection each label accounts for $B_j/L$ of the squared mass at rank $j$.

Suppose $a=o(n)$. Choose the smaller positive solution $r_0$ of
$$
                   (d-2)r_0-r_0^2/4=a+10\log_q n.
$$
For large $n$ it exists and $r_0=(1+o(1))(a+10\log_q n)/d=o(d)$. We claim that **all labels outside $B(r_0)$ together can contribute at most $o(q^{-a})$ to the gap**.

In fact group labels outside the span by the value $r_x=r$, in multiples of $1/n$. For $r_0<r\le d$ the total projected squared mass in one such group is at most
$$
               O_q(1)q^{-a+r-dr+r^2/4+r}
                         \le O_q(1)q^{-2a}n^{-10},
$$
using (4), (5) and monotonicity of $(d-2)r-r^2/4$ in this interval. Sum over at most $n^2$ values. For all $r_x>d$ together apply (5) with $r=d$, giving at most $O_q(1)q^{-3d^2/4+d}$. The nonconstant supports for different labels are disjoint. Cauchy–Schwarz now proves the claim for every bounded test.

Let $u=m-\dim B(r_0)$, so $u\ge a-r_0$. The remaining contribution cannot exceed the statistical distance obtainable by observing all matrix slices along this subspace, since before Fourier projection the centered mixture over those labels is already a function of those slices. More explicitly, if $D_x$ is the planted density at label $[x]$, the contribution to the expectation difference of a test $f$ with $0\le f\le1$ is
$$
        \mathbb E_{\rm unif}\left[
                    f\cdot L^{-1}
                       \sum_{[x]\subset B(r_0)}(D_x-1)\right].
$$
Its absolute value is bounded by half the mean absolute value of the centered mixture in brackets without $f$. This is precisely the optimal gap from those whole slices. Labels outside the subspace induce uniform observations on it. In particular the bound is at most the hidden label's probability of lying inside, which is at most $q^{-u}$. Thus
$$
          \Delta(a)\le q^{-a+r_0}+o(q^{-a}).
          \tag{6}
$$
When $a=o(d)$ we have $r_0=o(1)$ and integrality forces $u\ge a$. Observing any subspace of dimension at most $m-a$ cannot improve over observing $m-a$ whole slices, by basis invariance and projection. This proves optimality up to additive $o(q^{-a})$ in this regime.

## 5. Achieving the bounds

**Whole slices.** For a sketch retaining $m-a$ whole slices, the hidden label lies in their span with probability
$$
                 t_n=\frac{q^{m-a}-1}{q^m-1}=(1+o(1))q^{-a}
$$
when $a=o(n)$. Otherwise the observed pencil is uniform. If $a\to\infty$, the null probability of even one label with nullity at least $d$ on this span is $O_q(q^{-a})$ by expectation. Under planting inside the span such a label always exists, yielding gap $(1+o(1))q^{-a}$.

For fixed $a$ under law 1 let $Z$ count the rare labels on this span under the null law, and let $\lambda_n$ be the expected count on the full pencil. The observed density is
$$
                        1-t_n+Z/\lambda_n .
$$
By [the critical Poisson law, §2](../TensorOrbitsAndMinRank/SmallField.md), $\lambda_n\to\lambda$ and $Z$ converges to a Poisson variable with mean $\lambda q^{-a}$. Its second moment is bounded by pairwise independence of distinct labels, so the optimal gap tends to $g(q^{-a})$. The other two laws differ in total variation by $O_q(q^{-d})$ from law 1 by counting injections of the quotient by the kernel. The same constant follows. For small $t$ we have $g(t)=t e^{-\lambda t}$ by separating the event $Z_t=0$ when $\lambda t<1$. The fixed and divergent cases together give the first assertion for any sequence $a=o(d)$. Whole slices and (6) prove the second assertion.

**Slices and rows.** Now let $d=o(a)$ and $a=o(n)$. Put
$$
          s=\left\lfloor\frac{a}{d+1}\right\rfloor-1,\qquad
          u=\left\lceil a-\frac{(m-a)s}{n}\right\rceil .
$$
Observe $m-u$ whole labels but keep just the first $n-s$ rows in each matrix. This saves $u+(m-u)s/n\ge a$ slice equivalents, since $u\le a$. We have $s\sim a/d$ and $u=a-(1+o(1))a/d$ as $m\sim n$. The subtraction of one in $s$ gives $u-sd\ge a-(d+1)s\ge d+1$.

Test whether any nonzero linear combination of the retained matrices has rank at most $n-d$. Under the null law a fixed nonzero combination is uniform of size $(n-s)$ by $n$. Its chance of killing a $d$-space is at most $4q^{d(n-d)-(n-s)d}=4q^{-d(d-s)}$. A union bound over retained projective labels gives null acceptance probability $O_q(q^{sd-u})=o(1)$. Under any of the planting laws, if the label lies in the retained span the rank condition survives deletion of the rows. Otherwise the observed data are uniform. The resulting gap is $(1+o(1))q^{-u}$. Combining this with (6), where $r_0\sim a/d$ in this regime, gives the claimed second-order term. $\square$

## 6. Stability and an adaptive special case

**Stability.** Suppose $a=o(d)$ and a family of deterministic sketches achieves a $(1-o(1))$ fraction of the optimum. Then for all sufficiently large $n$ there is a subspace $B$ of dimension $m-a$ such that
$$
                 \dim\big(W\cap(B\otimes V)\big)
                         \ge (m-a)n^2-o(n^2).
$$
Thus any such sketch agrees, up to less than a vanishing fraction of **one** matrix slice in dimension, with a whole-slice sketch after changing the label basis.

Indeed the span $B(r_0)$ from §4 must have codimension exactly $a$. If its codimension were at least $a+1$ along a subsequence, the gap there could not exceed the whole-slice optimum for $a+1$ plus $o(q^{-a})$. For $a\to\infty$ this loses an asymptotic factor $1/q$. For fixed $a$, $g(t)$ is strictly increasing on $t>0$. To see this, a centered Poisson variable at larger parameter is the sum of the earlier centered variable and an independent centered increment. Conditional Jensen for absolute value is strict on the positive-probability event that the earlier count is zero, since the increment then yields sums of both signs. This proves the required strict loss. Now take a basis of $B(r_0)$ among labels with $c_x\le nr_0$. Their observed frequency spaces form a direct sum inside $W\cap(B(r_0)\otimes V)$ of dimension at least $(m-a)(n^2-nr_0)$. Use $r_0=o(1)$.

**Adaptive queries of complete slices.** For any fixed budget of $r\le m$ calls, where each call asks for the whole matrix $P(y)$ at an arbitrary label chosen using earlier answers, the optimum equals that of observing $r$ prescribed independent slices. This equality holds for each finite $n$. To prove it, simulate any strategy using the prescribed matrices as a stream. Dependent queries are answered by linearity, and each fresh independent query is answered with the next matrix. For a deterministic strategy the probability of any particular transcript is the probability of the specified values on the sequence of independent labels that transcript determines, assuming all dependent answers are consistent. By invariance of both laws under the full label group this equals the same probability on the prescribed labels. Fixing the random coins extends the result to randomized strategies.

The last argument uses adaptivity only in choosing **labels**. The general linear-sketch bounds of §§1–5 require that the measurements be selected before seeing their values. Arbitrary adaptive scalar linear queries are outside those bounds.
