# Nearly full communication for detecting a hidden low-rank direction

**Research draft.** Fix a finite field $k=\mathbb F_q$. Let $\mathcal P$ be the space of pencils $P:k^m\to M_n(k)$, of dimension $N=mn^2$. Under the null law $P$ is uniform. Under the alternative choose a uniform hidden projective label $[x]$ in $k^m$. At this label plant one of three matrix laws, using a parameter $2\le d<n$.

1. Condition on $\dim\ker P(x)\ge d$.
2. Condition on $\dim\ker P(x)=d$.
3. Choose a uniform $d$-space and condition on $P(x)$ killing it.

In each case the pencil conditional on its evaluation at $x$ is uniform on the corresponding fiber. The label and any chosen kernel space remain hidden. Advantage is the absolute difference between acceptance probabilities.

## 1. Communication, streaming and adaptive measurements

Give Alice a uniform pencil $U$ independent of $P$ and Bob the pencil $V=P-U$. Both shares separately are uniform in either experiment. The protocol may use unrestricted interaction, randomness and local computation.

**Theorem 1.** Suppose $m\sim n$, $d\sim\sqrt n$. For each of the three planting laws, distinguishing the two experiments with advantage $q^{-o(n)}$ requires worst-case communication of at least
$$
                          (1-o(1))N\log_2 q
$$
bits. More precisely, for any fixed $0<\alpha<1$, at most $\alpha N\log_2 q$ bits give advantage at most
$$
                     q^{-(1-\alpha^{1/3}-o(1))n}.
                     \tag{1}
$$
This holds even if the space of input pairs can be partitioned directly into at most $q^{\alpha N}$ monochromatic rectangles for each fixing of the random coins.

The leading constant is optimal at the critical parameters $m=d^2+1$. Alice can send her entire pencil in $\lceil N\log_2 q\rceil$ bits and Bob can test for a label of nullity at least $d$. The [critical Poisson law, §2](../TensorOrbitsAndMinRank/SmallField.md) shows that the null probability of having no such label stays bounded away from zero. Under each alternative such a label exists. This argument places no limit on the time needed for the test.

**Corollary 2.** In the same parameter regime $m\sim n$, $d\sim\sqrt n$, consider an adaptive algorithm making at most $B$ arbitrary scalar linear measurements of a pencil. Let $R$ bound the number of distinct linear spans of the queried functionals at completed transcripts for each fixing of the coins. Advantage $q^{-o(n)}$ requires
$$
                              B+\log_q R\ \ge\ (1-o(1))N .
                              \tag{2}
$$
The queries can mix the entire pencil. Thus if the number of available final spans is $q^{o(N)}$, the algorithm needs $(1-o(1))N$ measurements. This includes taking $o(N)$ unrestricted adaptive measurements followed by an arbitrary linear sketch selected from their answers. It also covers many possible orderings and adaptive changes of basis within the same final span. The [row-block bound](../TensorThresholdsAndSearch/AdaptiveFrontier.md) requires no limit on the number of spans in its model.

With no restriction on $R$, (2) gives the [half-input bound](../FixedFormsWidthsAndMeasurements/HiddenDirection.md) because $R\le q^B$. Whether unrestricted adaptive linear queries can attain that lower bound is open here.

**Corollary 3.** Consider a stream of additive updates to pencil entries, starting from zero. Use a first block adding Alice's entries and a second block adding Bob's, in fixed order. A randomized algorithm distinguishing the stream distributions with advantage $q^{-o(n)}$ using $p$ passes and $S$ bits of state must satisfy
$$
                           (2p-1)S\ge(1-o(1))N\log_2 q .
$$
In particular even nonlinear one-pass state updates need asymptotically the full bit length of a pencil in this model. The two-block input convention matters. This is a lower bound for processing additive shares and does not assert the same space bound for a single sequential reading of the already summed entries.

The proof of Theorem 1 combines matrix-rank interpolation with a counting argument about how a large subset of pencils projects onto many labels at once. For context, [Sherstov and Storozhenko](https://arxiv.org/abs/2410.20094) study communication complexity of approximating the rank of one additively shared matrix. We use a decomposition from [the single-matrix query estimate, §§2–4](../FixedFormsWidthsAndMeasurements/HiddenDirection.md). The hidden label here is common to the whole pencil and is unknown to both parties.

## 2. A signed decomposition on one matrix

All density functions and Fourier coefficients use normalized uniform measure. Use the character basis given by a fixed nontrivial additive character of $k$ and the coordinate pairing. For a single matrix write $L_i$ for the density resulting from planting a uniform kernel $i$-space, with $L_0=1$, and $A_e$ for the density of a uniform matrix conditioned on nullity exactly $e$.

**Lemma 4.** Let $t\ge0$, $r=n-d-t\ge1$ be integers, and put $K_r=r(r+1)/2$. For the density $D$ at a fixed planted label under any of the three laws there is a decomposition
$$
                     D=1+F+E,\qquad
      \|\widehat F\|_\infty\le C_q q^{-K_r-t},\qquad
      \mathbb E|E|\le C_q q^{-t}.
      \tag{3}
$$
The two error functions can be signed.

**Proof.** We include the interpolation steps because the separate bounds on $F$ and $E$ will be needed, beyond a single-matrix query bound. At a frequency of matrix rank $j$ the Fourier coefficient of $L_i$ is
$$
                      \prod_{b=0}^{j-1}\frac{q^i-q^b}{q^n-q^b}.
$$
Indeed it is the probability the row span of the frequency lies in the planted space, by summing the character on the linear subspace of matrices killing that space. The expression is polynomial of degree $j$ in $q^i$, vanishes for $j>i$ and is at most $q^{-j(n-i)}$ otherwise.

Put $h=n-r$. For $1\le e\le h$ take the Lagrange weights $\omega_0,\ldots,\omega_r$ for evaluation at $q^e$ from nodes $1,q^{h+1},\ldots,q^n$. For $s\ge1$ they satisfy
$$
                     |\omega_s|\le C_q q^{-(h-e)-s(s+1)/2}.
$$
In the product formula the factor from node one is at most $q^{e-h-s}$. Each earlier positive index $b<s$ gives at most $q^{b-s}/(1-q^{b-s})$, and each later one at most $1/(1-q^{s-b})$. The products of correction factors are bounded.

Take
$$
            F_e=L_e-\omega_0-\sum_{s=1}^r\omega_s L_{h+s},
            \qquad E_e=\sum_{s=1}^r\omega_s(L_{h+s}-1).
$$
Then $L_e=1+F_e+E_e$ since the weights sum to one. We have $\mathbb E|E_e|=O_q(q^{-(h-e)})$. At Fourier ranks $j\le r$ the coefficient of $F_e$ vanishes. At higher ranks the term from $L_e$ is bounded by $q^{-j(n-e)}$, and the sum by
$$
         C_q q^{-(h-e)}
             \sum_{s=1}^r q^{-s(s+1)/2-j(r-s)}
               \le C'_q q^{-K_r-(h-e)} .
$$
For the last inequality set $v=r-s$. The exponent cost in the sum is at least $K_r+v(v+1)/2$. This proves (3) for $L_d$, and proves the analogous estimate with $t$ replaced by $h-e$ for all $L_e$ in range. For $e>h$ use $F_e=0$, $E_e=L_e-1$, which still satisfies the same bounds with the possibly negative exponent parameter.

For exact nullity, [subspace inversion, §4](../FixedFormsWidthsAndMeasurements/HiddenDirection.md) gives
$$
                  A_e=\sum_{i=0}^{n-e} c_{e,i} L_{e+i},
       \qquad \sum_i c_{e,i}=1,\qquad
               |c_{e,i}|\le C_q q^{-ei-i(i+1)/2} .
$$
These coefficients count extensions by $i$ dimensions of an $e$-space inside the kernel with the Möbius weights of the subspace lattice. Since $\sum_i|c_{e,i}|q^i$ is bounded for $e\ge1$, the same two norm bounds hold for $A_e$ with parameter $h-e$. Finally the weights of $A_{d+i}$ under conditioning on nullity at least $d$ are at most $C_q q^{-2di-i^2}$ by counting kernels and injective maps on their quotients. Summing again proves (3) for the remaining law. $\square$

## 3. How much information can a subset reveal about random labels?

Fix one nonzero representative $x$ for each projective line. For nonempty $\mathcal A\subseteq\mathcal P$ write $a=-\log_q\Pr_{\rm unif}[\mathcal A]$. Let $f_x$ be the matrix density of $U(x)$ when $U$ is uniform in $\mathcal A$. The density can be arbitrary and is normalized by $\mathbb E f_x=1$.

**Lemma 5.** For integers $1\le s\le m$, $t\ge0$, put
$$
                   k_a=m+(a+t)/s,\qquad
                   f'_x=f_x\mathbf1_{f_x\le q^{k_a}}.
$$
For a uniform label,
$$
           \mathbb E_{[x]}\mathbb E_M\big(f_x(M)-f'_x(M)\big)
                  \le q^{-t}+\frac{q^{s-1}-1}{q^m-1}.
                  \tag{4}
$$
The inner expectation is over a uniform matrix $M$.

**Proof.** At each label the set of matrices with $f_x>q^{k_a}$ has uniform measure at most $q^{-k_a}$. For a pencil $U$ call a label exceptional if its value lies in this set. Under the uniform law on all pencils the evaluations at any $s$ independent labels are independent uniform matrices. A union bound over at most $q^{ms}$ ordered tuples of such labels shows that the chance of $s$ independent exceptional labels is at most $q^{ms-sk_a}$. Conditioning on $\mathcal A$ raises this by at most $q^a$, leaving $q^{-t}$. In every other case the exceptional labels lie in a subspace of dimension at most $s-1$. Count the projective lines in that space and average over the conditional pencil to obtain (4). $\square$

The lemma places no algebraic restriction on $\mathcal A$. The loss $a$ in its log-size is spread across nearly $m$ directions by taking $s$ just below $m$. The extra $m$ in $k_a$ pays for the choice of those directions after seeing the pencil.

## 4. From rectangles to communication

Fix a partition of $\mathcal P\times\mathcal P$ into at most $q^C$ rectangles, with $C$ a nonnegative real number. We bound the total variation distance of the rectangle index under the null and alternative laws. Take an integer $1\le t<\min(m,n-d)$ and set
$$
                  r=n-d-t,\qquad s=m-t .
$$
We show that the distance is $O_q(q^{-t})$ provided
$$
                   C\le s\big(r(r+1)-2m\big)-3t .
                   \tag{5}
$$

Under the null law the two shares are independent uniform. Discard empty rectangles and set aside rectangles of null probability below $q^{-C-t}$, whose total null mass is at most $q^{-t}$. On a remaining rectangle $\mathcal A\times\mathcal B$ the null law is uniform and independent on its two factors. Let $a,b$ be their negative log-probabilities to base $q$, so $a+b\le C+t$. Write $f_x,g_x$ for the two conditional evaluation densities and truncate both as in Lemma 5 at the respective cutoffs $k_a,k_b$. By (5),
$$
              \tfrac12(k_a+k_b)
                   =m+\frac{a+b+2t}{2s}\le K_r .
$$

At the fixed label the density ratio of the alternative to null on input pairs is $D(U(x)+V(x))$, with $D$ from Lemma 4. This follows directly from the independent uniform first share. Hence the ratio of rectangle probabilities after mixing over labels is
$$
              \mathbb E_{[x]}\mathbb E_{M,M'}
                        f_x(M)g_x(M')D(M+M'),
$$
where $M,M'$ are independent uniform matrices. Since $D$ is nonnegative this ratio can only decrease when we replace both conditional densities by their truncations. Make this replacement **before** using (3).

* The constant term of (3) gives at least $1-O(q^{-t})$ after averaging over labels, by (4) and the inequality $(1-u)(1-v)\ge1-u-v$ for the two discarded masses.
* The $F$ term has absolute value at most $C_q q^{-t}$ for each label. Indeed expanding in characters and applying Cauchy–Schwarz and Parseval gives
$$
      \left|\mathbb E_{M,M'}f'_x(M)g'_x(M')F(M+M')\right|
         \le \|\widehat F\|_\infty \|f'_x\|_2\|g'_x\|_2
         \le C_q q^{-K_r-t+(k_a+k_b)/2}.
$$
The squared norms of the truncated densities are at most their respective cutoffs since each has mean at most one.
* The $E$ term need not be small on any particular rectangle. Bound its possible negative contribution by replacing $E$ by $|E|$ and restoring the untruncated densities. After multiplying by the null mass of each rectangle and summing, the result is at most $\mathbb E|E|=O_q(q^{-t})$. Indeed the rectangles are disjoint and the full null law has $U(x)+V(x)$ uniform for every label.

Total variation is the sum over rectangles of deficits below their null probabilities. The rectangles set aside initially cost at most their null mass. On the rest all three estimates just proved bound the deficits, with the last bound taken after summation. This proves the assertion under (5).

A deterministic binary communication tree of cost $b_0$ bits partitions its inputs into at most $2^{b_0}$ rectangles, after including an output bit if necessary. This follows inductively since the next bit splits only the sending party's side of a rectangle. A randomized protocol can be analyzed by fixing all its coins, applying the bound and averaging. The same argument works for any partition into monochromatic rectangles. Take $C=b_0/\log_2 q$, up to the extra output bit. For $m\sim n$, $d\sim\sqrt n$ and $t/n\to\theta\in(0,1)$, the right side of (5) divided by $N$ tends to $(1-\theta)^3$. Every $\theta<1-\alpha^{1/3}$ is therefore available under the budget in (1). This proves Theorem 1. $\square$

## 5. Deductions

**Adaptive spans.** Fix the algorithm's coins. At each possible final span $W$ choose a basis of its linear functionals. For each possible vector of Alice's evaluations on this basis, take the set of all Alice inputs giving that vector. Bob can now simulate the algorithm on the sum using these evaluations and his own input, as long as each requested functional belongs to $W$. If a request leaves $W$, discard this simulation. Also discard it if the resulting final span is strictly smaller than $W$. For each of the two outputs, take the set of Bob inputs for which the simulation survives with that output.

These sets give rectangles. Every input pair belongs to one of them, by using its actual final span. Conversely any surviving simulation is the true run for every Alice input with the indicated evaluations. Hence its final span and Alice's evaluations are unique for that pair. The rectangles form a partition even if no party could cheaply find the right span in advance. Their number is at most $2R q^B$. The partition bound proves Corollary 2.

More generally, if the spans can each be enlarged to a member of a prescribed family of $R$ spaces of dimension at most $B'$, the same argument gives $B'+\log_q R\ge(1-o(1))N$. Compute the first family member containing the actual final span at the end of the simulation and require that it be the one used in that simulation. This tie-breaking preserves the partition.

**Streams.** In each pass Alice runs the streaming algorithm on her block and transmits its state to Bob. Bob continues on his block and sends the state back if another pass is required. They may use shared coins, or coins indexed by pass and update position, and the order and length of the blocks are public. This is a protocol of cost at most $(2p-1)S$ bits with Bob producing the final answer. Theorem 1 proves Corollary 3. $\square$

These are information bounds for defined observation models. They do not impose a time lower bound on an algorithm that already has the entire pencil, nor do they resolve the fixed-field subexponential tensor search problem.
