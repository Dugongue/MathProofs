# The sharp cost of combining WAPP tests for different labels

For two labels, suppose a partial function and its complement both have efficient WAPP protocols at error $\varepsilon$. What error can a single protocol guarantee if it must be able to output either label, with one common upper bound on the probability of producing an answer?

The optimal guaranteed error is

$$
\min\left\{\frac{2\varepsilon}{1+\varepsilon},\,\frac12\right\}.
$$

In particular, for every fixed $0<\varepsilon<1/2$ there is a strict inclusion for two-party communication on partial functions,

$$
\mathsf{2WAPP}^{cc}_{\varepsilon}
\subsetneq
\mathsf{WAPP}^{cc}_{\varepsilon}
\cap \mathsf{coWAPP}^{cc}_{\varepsilon}.
$$

The distinction comes from having to fit the probabilities of both answers under the same bound. We prove the optimal tradeoff for any fixed number of labels.

## Models and conventions

Each player receives $N$ bits. We allow public randomness with arbitrary distributions over finitely many deterministic protocols. We charge worst-case communication and use base-two logarithms. The cost of a protocol with scale $0<\alpha\le 1$ is its communication plus $\log(1/\alpha)$. A class consists of families of polylogarithmic cost. All constraints apply only on promised inputs.

A $\mathsf{WAPP}^{cc}_{\varepsilon}$ test for a Boolean predicate has acceptance probability in $[(1-\varepsilon)\alpha,\alpha]$ on true inputs and in $[0,\varepsilon\alpha]$ on false inputs. The prefix $\mathsf{co}$ means applying this definition to the complement on the same promise.

For a partial function $F$ with labels $[m]=\{1,\ldots,m\}$, a joint protocol may output a label or abort. At scale $\beta$ its guarantee $\rho$ means

$$
\Pr[\text{output }F(x,y)]\ge \rho\beta,
\qquad
\Pr[\text{output any label}]\le\beta.
$$

We call $1-\rho$ the error. For $m=2$ this is the $\mathsf{2WAPP}^{cc}_{1-\rho}$ convention of Göös, Lovett, Meka, Watson and Zuckerman (GLMWZ), [*Rectangles Are Nonnegative Juntas*, Definition 23](https://www.cs.utexas.edu/~diz/Sub%20Websites/Research/rectangles_are_nonnegative_juntas.pdf#page=16). Their discussion following that definition compares separate tests and a joint protocol with a change in error. Watson discusses the alternative terminology in [*Communication Complexity of Statistical Distance*, Section 3, footnote 1](https://drops.dagstuhl.de/storage/00lipics/lipics-vol081-approx-random2017/LIPIcs.APPROX-RANDOM.2017.49/LIPIcs.APPROX-RANDOM.2017.49.pdf#page=5). The distinction between the conventions matters at fixed error.

## Optimal guarantee

**Theorem.** Fix an integer $m\ge 2$ and $0<\varepsilon<1/2$. Define

$$
R_m(\varepsilon)=\max_{j\in\mathbb Z_{\ge 0}}
\frac{(1-\varepsilon)^j}{1+(m-1)\varepsilon^j}.
$$

If each predicate $[F=i]$ has a WAPP test at error $\varepsilon$ and cost at most $C$, there is a joint protocol with guarantee $R_m(\varepsilon)$ and cost $O_{m,\varepsilon}(C+1)$.

Conversely, for every fixed $\rho$ with $R_m(\varepsilon)<\rho\le 1$, there are partial functions whose label tests cost $O(\log N)$ at error $\varepsilon$ and whose joint protocols with guarantee $\rho$ cost $\Omega(N)$. The constants in the lower bound may depend on $m,\varepsilon,\rho$.

### Upper bound

The term $j=0$ gives $1/m$, attainable by a uniform guess. The terms tend to zero, so the maximum is attained at some fixed integer. For $j\ge 1$, first thin the acceptance events of the individual tests to a common scale $\alpha$, the minimum of their scales. A test of scale $\alpha_i$ retains an acceptance with probability $\alpha/\alpha_i$. This preserves its normalized probabilities and $\log(1/\alpha)\le C$.

Choose a label uniformly. Run its test $j$ times independently, output that label if all runs accept, and otherwise abort. The correct label has probability at least $\alpha^j(1-\varepsilon)^j/m$. The sum of the label probabilities is at most

$$
\beta=\frac{\alpha^j}{m}\bigl(1+(m-1)\varepsilon^j\bigr).
$$

This gives the asserted ratio for $j$, with at most $jC$ communication and $\log(1/\beta)\le jC+\log m$.

### A family of promises

For an integer $b$ let $c=\lfloor\varepsilon b\rfloor$ and $a=b-c$. Take $b$ large enough that $1\le c<a<b$. Consider $m$ blocks of $n\ge b$ bits each. The allowed vectors of block Hamming weights are

* $L_i$, with weight $a$ in block $i$ and zero elsewhere,
* $H_i$, with weight $b$ in block $i$ and $c$ in every other block.

Both vectors have label $i$. We will choose $b$ as a constant depending on the desired gap. Put

$$
R_b^*=\max_{0\le j\le b}
\frac{\binom{a}{j}}{\binom{b}{j}+(m-1)\binom{c}{j}},
$$

using $\binom{u}{j}=0$ for $j>u$. As $b$ tends to infinity, $R_b^*$ tends to $R_m(\varepsilon)$. Indeed, for fixed $j$ the ratio converges to the corresponding term defining $R_m$. For $1\le j\le b$ it is bounded by $(a/b)^j$ by the product formula for binomial coefficients. Eventually $a/b\le 1-\varepsilon/2$, giving a uniformly vanishing tail. Fix $b$ with $R_b^*<\rho$.

To obtain the communication problem, put $M=mn$ and $\ell=\lceil 100\log M\rceil$. Each of the $M$ bits is the inner product modulo two of two $\ell$-bit strings, one from each player. The input length per player is $N=M\ell$. The promise and output are determined by the resulting $M$ bits. A label test chooses a uniformly random coordinate in its block and evaluates that inner product. At scale $b/n$ its normalized probability is the block weight divided by $b$. This is at least $1-\varepsilon$ for the correct label and at most $\varepsilon$ for every other label. Its cost is at most $\ell+1+\log(n/b)$.

### An inequality for conjunctions

Write $A_w(h)$ for the average of $h$ over strings with block weights $w$, independently uniform within each block. For any nonnegative linear combination $h$ of conjunctions of at most $d=o(n)$ literals, we claim

$$
A_{L_i}(h)\le \frac{R_b^*}{1-\eta}
\sum_{r=1}^{m} A_{H_r}(h),
\qquad
\eta=\frac{db}{n-d}.
\tag{1}
$$

We take $n$ large enough that $\eta<1$. It suffices to prove (1) for one conjunction. Discard contradictory conjunctions and remove repeated literals. If a positive literal lies outside block $i$, the left side vanishes. Otherwise write $j$ for the number of positive literals, all in block $i$. The left side is at most $\binom{a}{j}/\binom{n}{j}$. If $j>b$ it is zero.

At a high weight vector $H_r$, the probability of satisfying all positive literals is $\binom{b}{j}/\binom{n}{j}$ if $r=i$, and $\binom{c}{j}/\binom{n}{j}$ otherwise. Whenever this probability is positive, condition on satisfying these literals. Each remaining negative literal fails with probability at most $b/(n-d)$ because at most $b$ ones remain among at least $n-d$ unrestricted positions of its block. A union bound shows that all negative literals hold with probability at least $1-\eta$. Thus the sum of the high averages is at least

$$
(1-\eta)\frac{\binom{b}{j}+(m-1)\binom{c}{j}}{\binom{n}{j}},
$$

which proves (1), including $j=0$.

### From a communication protocol to conjunctions

We use [GLMWZ, Theorem 1 and condition (†)](https://www.cs.utexas.edu/~diz/Sub%20Websites/Research/rectangles_are_nonnegative_juntas.pdf#page=3). For a rectangle $S$ of player inputs and an output string $z$ of the $M$ inner products, write $u_S(z)$ for the probability of $S$ under the uniform distribution on encodings of $z$. For each integer $d\ge 1$ the theorem gives a nonnegative combination $h_S$ of conjunctions of width at most $d$ satisfying, uniformly in $z$,

$$
|u_S(z)-h_S(z)|\le 2^{-\kappa\ell} h_S(z)+2^{-\kappa d\ell}
$$

for a sufficiently small absolute constant $\kappa>0$ and all sufficiently large $n$. This rectangle estimate lets us handle each label separately while keeping their common normalization.

Suppose along a subsequence that a joint protocol has communication $s$, scale $\beta$, and cost $D=s+\log(1/\beta)=o(N)$. Include in $s$ the constant cost of announcing the output, so that every leaf has a fixed label or aborts. For each label $i$ let $p_i(z)$ be its output probability averaged over uniform encodings of $z$, divided by $\beta$.

Fixing the random coins gives at most $2^s$ leaf rectangles. Averaging over the coins and dividing by $\beta$ expresses $p_i$ as a nonnegative sum of $u_S$ with total coefficient at most $2^D$. There are only finitely many distinct rectangles. Apply the estimate to each and use the same coefficients to form $h_i$. We obtain

$$
|p_i(z)-h_i(z)|\le 2^{-\kappa\ell}h_i(z)+2^{D-\kappa d\ell}.
$$

Choose $d=\lceil 2(D+\log n)/(\kappa\ell)\rceil$. Since $m$ is fixed, $d=o(n)$. The additive error is at most $n^{-2}$. On the promise, $0\le p_i\le 1$, so the displayed inequality first gives $h_i=O(1)$ there and then $|p_i-h_i|=o(1)$ uniformly there.

At each low vector $L_i$ the correct label has normalized probability at least $\rho$. At each high vector $H_r$ all normalized label probabilities sum to at most one. Consequently (1) yields

$$
\begin{aligned}
m\rho
&\le \sum_{i=1}^m A_{L_i}(h_i)+o(1) \\
&\le \frac{R_b^*}{1-\eta}
       \sum_{r=1}^m A_{H_r}\left(\sum_{i=1}^m h_i\right)+o(1) \\
&\le m R_b^*+o(1).
\end{aligned}
$$

This contradicts $R_b^*<\rho$. Hence the cost is $\Omega(N)$. The family can be defined at intermediate input lengths by ignoring extra bits up to the next length, since consecutive lengths $mn\lceil 100\log(mn)\rceil$ have ratio tending to one.

## Two labels

When $m=2$, the terms $j=0,1$ give $1/2$ and $(1-\varepsilon)/(1+\varepsilon)$. Every $j\ge 2$ gives at most $(1-\varepsilon)^2\le (1-\varepsilon)/(1+\varepsilon)$. Thus the optimal error is the one stated at the beginning.

A joint protocol at error $\varepsilon$ gives a test for either label by accepting exactly when it outputs that label. The incorrect label has probability at most $\varepsilon\beta$. This proves the inclusion. Both $1/2$ and $(1-\varepsilon)/(1+\varepsilon)$ are strictly less than $1-\varepsilon$. The lower bound with $\rho=1-\varepsilon$ therefore proves strictness.

The threshold $\varepsilon=1/3$ also has a single witness against every fixed joint error below $1/2$. Take $b=3$, $a=2$, $c=1$. For $j=0,1$ the defining ratio for $R_b^*$ is $1/2$, and for $j\ge 2$ it is at most $(2/3)^2$. The same family therefore has separate tests at error $1/3$ and requires linear joint cost for every fixed $\rho>1/2$.

By the two fixed-error equivalences in [FixedError.md](FixedError.md), the strict inclusion for two labels also holds for the corresponding unrestricted private-coin classes. The argument concerns partial functions throughout.
