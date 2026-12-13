# From inverse-polynomial correlation with matching parity to exact mean-time comparison

**Research draft for review.** The crucial hypothesis in this paper concerns a **single unmarked uniform binary cube**. Let
$$
 D(A)=\sum_{\sigma,\pi\in S_n}\prod_{i=1}^n A_{i,\sigma(i),\pi(i)}
       \quad\text{in }\mathbb F_2 .
$$
Suppose a bit algorithm $P$ of worst time $T$ has
$$
 \left|\mathbb E_{A,\mathrm{coins}}(-1)^{P(A)+D(A)}\right|
                          \ge \delta=n^{-1/250}.                   \tag{1}
$$
For example, success $1/2+\delta/2$ suffices. There is no assumption on individual inputs, orbits or the signs of conditional correlations. A known mean cost can replace $T$ up to polynomial factors if the raw correlation magnitude is at least $2\delta$, by truncation at $4/\delta$ times the mean.

**Theorem.** Under (1), for ordinary binary three-tensor isomorphism on three distinguished modes, set
$$
                    L=(1+T)2^{O(\sqrt n\log n)} .
$$

* Uniform randomized listing takes time at most $L$. Outside an invariant set of uniform sources of probability $2^{-n+O(\sqrt n)}$, it lists every transporter exactly once with probability at least $1-2^{-10n^3}$ in each presentation against each target. Every output is verified on every input.
* With dimension-dependent advice of at most $L$ bits there is a deterministic algorithm exact on **all pairs**. The time, maximized over presentations of the source and all targets before averaging over uniform sources, has both mean and root mean square at most $L$, with adjusted constants.

We do not construct the predictor or efficiently generate the advice. The theorem strengthens the [earlier list reduction](../TensorFrameDecisions/WeakParity.md) in accuracy and source coverage. The main steps are a list decoder that can vary order $\sqrt n$ slices at once and a signed average that places a useful fraction of these restrictions on almost every input.

## 1. Extending small lists to large orders

Use the class $\mathcal C_j$ of forms on $j$ matrices of side $n$ from [Alternating lists](AlternatingLists.md). On rank-one arguments the values are alternating separately in the two families of vectors. The coefficient table has $\binom nj^2$ bits. These forms are symmetric in the matrix arguments, and contraction with a matrix gives a form of one lower order. Two facts control the number and separation of the candidates.

1. If $F\ne0$ the rank of $x\mapsto F(x,\cdot)$ is at least $j^2$. Restrict to a row and column set with nonzero coefficient and contract with the $j^2$ matrix units there. The complementary subset coordinates distinguish them.
2. The absolute sign bias of a nonzero form is at most $O(2^{-2j})$. As in [Alternating lists](AlternatingLists.md), restricting a multilinear form to a product of subspaces can only increase its bias. Average one argument first to get a vanishing probability, and restrict that argument, then repeat for the others. On the nonzero block the restriction is matching parity of side $j$, so use the [gradient estimate](../TensorGradientRanks/Gradient.md).

Write $a=\lfloor(\log_2 n)/100\rfloor$, $m=\lceil2\sqrt n\rceil$ and
$$
             \theta_j=2^{-a/2}+(j-a)n^{-2},\quad a\le j\le 2m .
$$
For sufficiently large $n$ all $\theta_j$ are below $\delta/1000$. For a randomized oracle on $j$ matrices let correlation with a form mean expected product of their signs under uniform independent arguments and fresh coins. There is a list algorithm with output length at most $n$ and time $(1+T)2^{O(\sqrt n\log n)}$ containing any particular form of correlation at least $\theta_j$ with probability at least $.99$.

The base $j=a$ follows from [Alternating lists](AlternatingLists.md) at threshold $2^{-a/2}$. Its list bound $O(2^a)$ is below $n$. At all orders we can cap lists at $n$ after estimating correlations as described below.

Suppose $j>a$ and $F$ is a desired form. At a uniform matrix $x$ run the preceding decoder with the first argument fixed. Call a trial good if its list contains $F_x=F(x,\cdot)$. By averaging the conditional correlations, the probability they reach $\theta_{j-1}$ is at least $n^{-2}$, so the good probability is at least $.99n^{-2}$. Use $n^6$ independent data trials and as many independent seed trials, storing all lists. Except with probability $o(1)$ there is a good seed and the good data inputs span a subspace of codimension at most $\lceil4\log_2 n\rceil$. For the latter assertion, until this codimension is reached the current span has uniform mass at most $n^{-4}$. Each trial increases dimension with conditional probability at least $n^{-2}/2$. For instance divide the trials into $n^2$ blocks and require progress in each unfinished block.

For every seed $y$ and guessed seed label $C$, retain only data labels $B$ at $x$ satisfying
$$
                          B(y,\cdot)=C(x,\cdot).
$$
With the first good seed and its correct label, genuine data labels pass. Conditional on seed success, the chance that a specified false label survives is at most
$$
               2^{-(j-1)^2}/(.99n^{-2})
$$
by the contraction rank of its nonzero difference. This conditioning is legitimate since the first successful seed has the conditional trial law and is independent of the data. Even summed over $n^7$ labels this is $o(1)$ uniformly for $j>a$.

On each branch solve the linear equations for a form having all retained contractions, accepting only a unique solution. On the branch just analyzed there is one, since a nonzero difference has contraction rank at least $j^2>\lceil4\log_2 n\rceil$. Test the at most $n^7$ distinct candidates on fresh samples, keeping estimated correlation at least $3\theta_j/4$. With polynomially many samples all errors are below $\theta_j/4$ except with probability $o(1)$ by bounded-variable concentration. Abort on exceeding the list cap.

Indeed for $l$ distinct retained forms, Cauchy–Schwarz against the mean oracle sign and the pairwise bias bound give
$$
             (l\theta_j/2)^2\le l+l(l-1)O(2^{-2j}).
$$
Thus $l=O(2^a)<n$ when estimates are accurate. All step failure bounds are below $.01$ in total for large $n$. No union over the correctness of all recursive calls is needed. Each step uses polynomially many calls to the previous algorithm and an additional $n^{O(j)}+\operatorname{poly}(n)(1+T)$ operations, since label tables are explicit and previous lists are reused. This proves the asserted time through $2m$.

## 2. A useful restriction at almost every source

For either of the first two modes let $K$ average translation by $x\otimes M$ in that mode, with independent uniform vector and matrix. A character with flattening rank $r$ there has eigenvalue $2^{-r}$, by averaging first over $M$. Adapt the polynomial from [Three rows, §4](../TensorRestrictionThresholds/ThreeRows.md) by shifting all powers into the range decoded above.
$$
  p(z)=z^m\prod_{i=1}^m\frac{z-2^{-i}}{1-2^{-i}}
        =\sum_{j=m}^{2m} c_j z^j .
$$
We have $p(1)=1$, $\sum|c_j|<32$ by multiplying the ratios $(1+2^{-i})/(1-2^{-i})$, and $|p(2^{-r})|\le4\cdot 2^{-m(m+1)/2}$ for $r>0$ by cancellation through $m$ and bounding the product thereafter.

Use $f(A)=\mathbb E_{\rm coins}(-1)^{P(A)+D(A)}$, $\mu=\mathbb E f$. Parseval and Chebyshev give
$$
          \Pr(|p(K)f(A)-\mu|>\delta/4)\le 256\delta^{-2}2^{-m(m+1)}
$$
in either mode. This is an analysis of the algorithm. It does not require computing $f$.

Call a source good if both estimates are within tolerance. In either mode some $m\le j\le2m$ has $|K^j f(A)|\ge3\delta/128$. Draw $j$ independent vectors. The chance that they are dependent is at most $2^{j-n}$. Given an independent frame the translation law simply replaces the $j$ matrices along it by fresh uniform matrices in any completed basis. In these variables $D$ is a member of $\mathcal C_j$ by binary invariance and separate alternation. The conditional average of $f$ is exactly its correlation with the corresponding restricted predictor. Consequently at this $j$ at least a $\delta/100$ fraction of uniform ordered frames give absolute correlation at least $\delta/1000$, for large $n$.

One trial chooses $j$ uniformly in the range and draws a uniform frame. Use §1 with both signs of the predictor. Except on bounded sampling failures of probability at most $2^{-n}$ per trial, the required draws can be made exactly by rejection with a polynomial cap. On a good source, in either mode the trial includes the true restricted form with probability at least $n^{-2}$ for large $n$.

## 3. Using the entire frame

The second derivative array $H$ of $D$ at $A$ is a trilinear functional on the three exterior squares. On three pairs of vectors it gives the coefficient of $st$ in
$$
     D(A+s x_1\otimes y_1\otimes z_1+t x_2\otimes y_2\otimes z_2).
$$
These are formal coefficients. Separate alternation follows from the matching expansion. A trial in the first mode with frame span $X$ gives a list of candidates for $H$ restricted to $\bigwedge^2 X$ in that mode, with the other two exterior squares unrestricted. For each pair of frame columns use the corresponding matrix arguments for the two perturbations, substituting the original slices in all other positions of the candidate form. This computes the whole restriction by multilinearity, including all pairs simultaneously. The analogous assertion holds in the second mode.

A nonzero alternating bilinear form vanishes on the entire exterior square of a uniform $j$-frame with probability at most $2(3/4)^{\lfloor j/2\rfloor}$. Test disjoint pairs of independent uniform vectors and then condition on frame independence. Each test is nonzero with probability at least $1/4$. Thus missing a fixed direction costs exponentially little even after conditioning on a successful trial of probability only $n^{-2}$.

Take $n^6$ independent trials in each mode. With probability $1-o(1)$ on a good source the successful first-mode trials span the full first exterior square with their frame wedges. For any nonzero functional the chance per trial of success and detection is at least $n^{-2}/2$, so use a union bound over at most $2^{n^2}$ functionals. With probability $1-o(1)$ there is also a successful second-mode trial.

Branch over one second-mode trial and one of its labels. For a second frame span $Y$ retain only first-mode labels agreeing with it on
$$
        \bigwedge^2 X\otimes\bigwedge^2 Y\otimes\bigwedge^2 V_3 ,
$$
where $V_3$ is the third mode. On the branch with the first successful second trial and its true label, all true first labels pass. Any false one differs from the truth on a fixed choice of first and third wedges by a nonzero functional on the second exterior square. The chance that the chosen second frame misses this functional is at most $2n^2(3/4)^{\lfloor m/2\rfloor}$ by the preceding conditional bound. This covers all polynomially many labels by a union bound.

Interpolate the linear equations for $H$ in each consistent branch giving a unique solution. The list contains the true array with probability at least $.95$ on good sources for sufficiently large $n$. This step only needs a polynomial number of trials because the derivative is recovered on **all** frame pairs together. Decoding only the first two columns of each frame would not justify the conditional probability estimate.

## 4. Exactness and exceptional cost

As in [Weak parity, §5](../TensorFrameDecisions/WeakParity.md) use
$$
                 v(A)=\sum_x x\,\det\left(\sum_i x_i A_i\right).
$$
Each derivative candidate gives at most two candidate marks. Guess $D(A)$ and add to its value at coordinate $c$ the sum over $j\ne c$ and $i<l$ of the second derivative at directions $e_j\otimes P_i A_j$ and $e_c\otimes P_l A_j$, where $P_i$ retains just row $i$. This counts each determinant term missing variable $c$ and doubling $j$ exactly once. The remaining squarefree terms give the guessed bit. Remove zero and duplicates.

Randomize the presentation uniformly before running the algorithm and undo the change on its list. On failure to sample the change within a polynomial cap give the empty list, with failure probability at most $2^{-n}$. The list law now transports exactly. By §2 and Markov, except on orbits of raw mass $O(\delta^{-2}2^{-m(m+1)})$, at least $.9$ of presentations are good. On these orbits the correct nonzero mark, when defined, has inclusion probability above $.8$.

We use the two previous research estimates summarized in [Cube algebra, §1](../TensorCubeRestrictions/CubeAlgebra.md). The vanishing probability of $v$ is $O(2^{-n})$, and except on invariant mass $2^{-n+O(\sqrt n)}$ every nonzero mark passes the complete pointed-record test of time $2^{O(\sqrt n)}$. Successful records recover all transporters to any specified target mark, even for an arbitrary target. These earlier estimates are dependencies of the comparison result.

Use $O(n^3)$ independent tapes to estimate all inclusion probabilities from the lists, taking unseen frequencies to be zero. With sufficiently large absolute constants all estimates on **all** presented cubes are within $1/32$ simultaneously except with probability $2^{-10n^3}$ by bounded-variable concentration and a union bound over at most $2^{n^3+n}$ choices. Take one passing source mark with frequency at least $2/3$ and compare against every target mark of frequency at least $1/2$. With accurate estimates this covers every transporter by equivariance, including on exceptional sources whenever a passing mark was found. Check candidates and eliminate repetitions. If no qualifying source mark is found, the randomized algorithm may signal failure. Freshly chosen tapes meet the stated probability guarantee. Polynomial repetition and the costs of explicit tables and sampling fit $L$.

For the advice result fix tapes simultaneously accurate everywhere. Use the [total cube algorithm](../TensorMeanTime/Cubes.md) at its square-root time setting on failure to find a qualifying source mark. This is exact on every pair. If $r=\lfloor c\sqrt n\rfloor$ with sufficiently small $c>0$, its worst-over-presentations-and-targets $L^r$ time norm before restricting to fallback is at most $2^{n/2+O(\sqrt n)}$. Thus by Hölder the root mean square contribution on the event of needing fallback in any presentation is at most
$$
        2^{n/2+O(\sqrt n)}
              \left(2^{-n+O(\sqrt n)}\right)^{1/2-1/r}
                           =2^{O(\sqrt n)} .
$$
All advice is bounded by the time for the sampled lists and depends on the predictor and dimension alone. This proves the theorem. $\square$
