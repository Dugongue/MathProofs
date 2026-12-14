# Perfect sampling of distinct integer-program outcomes

A single output can have exponentially more witnesses than another. Sampling a feasible point uniformly and projecting it can therefore give a very different law from the uniform distribution on the image. We give a reduction from **perfect sampling on the image** to randomized search in one extra integer dimension. The search routine may systematically favor particular witnesses and may miss a nonempty set with constant probability.

## Statement

Let $K\subseteq[-R,R]^d$ be compact and convex, with a deterministic strong separation oracle as in [Letwin, Reis and Rothvoss, Theorem 1.1](https://hexagonmath.org/2612.01564v1). Take a known integer $R\ge1$ and an integral affine map $F$ into any number of coordinates. Write

$$
Y=\{F(x):x\in K\cap\mathbb Z^d\},\qquad N=|Y|.
$$

Let $L$ include the encoding of $F$, the dimension and the bit length of $R$. In the oracle model we charge bit operations and oracle calls, with polynomial reply lengths. For explicit rational inequalities all costs below can be taken in bit operations.

**Theorem.** Using the randomized integer-search bound of Letwin, Reis and Rothvoss, the following hold.

* For $N>0$, there is an **exactly uniform** sampler on $Y$ of expected cost $2^{O(d)}\operatorname{poly}(L)$. Each distinct outcome has probability $1/N$.
* Without a nonemptiness promise, the sampler may instead return a failure symbol. It always does so on empty inputs and does so with probability at most $\delta$ on nonempty ones. Conditional on returning an outcome it is exactly uniform. The additional cost is $2^{O(d)}\operatorname{poly}(L,\log(1/\delta))$.
* For $0<\varepsilon,\delta<1/2$, a relative $\varepsilon$ estimate of $N$ with failure probability at most $\delta$ takes worst-case cost

$$
2^{O(d)}\operatorname{poly}(L)\,\varepsilon^{-2}\log(1/\delta).
$$

The estimate is always zero for $N=0$. The exact sampler has an exceptionally expensive, exceptionally rare branch. Its guarantee concerns expectation and gives no comparable worst-case running time.

For example, consider all attainable totals $\sum_i a_i x_i$ with binary-encoded supplies $0\le x_i\le U_i$ of $d$ types and arbitrary linear side constraints. The $a_i$ may themselves be vectors. We can draw one distinct attainable total perfectly uniformly, even when the number of representations of a total ranges from one to exponentially many. Setting $F$ to the identity gives perfect generation of lattice points, including in thin or lower-dimensional convex sets. Taking $F(x)=x$ on the integer coordinates of a bounded mixed-integer linear system also works. Separate its real projection onto those coordinates by linear programming, using a Farkas certificate on infeasible fibers.

## One extra variable

Pack each label into an integer $z\in[0,2^b)$ by shifting each coordinate by an explicit lower bound and concatenating fixed-width binary fields. Obtain bounds by interval arithmetic on the box. This gives an injective affine encoding $z=z(x)$ of the labels, with $b\ge1$ polynomial in $L$. We identify labels with their codes.

For each level $\ell=0,\ldots,b+3$, put $p=2^{-\ell}$, $M=2^{b+\ell}$ and $H=2^b$. Draw independent uniform $a,c$ modulo $M$. A label survives if

$$
 (az+c)\bmod M < H.
$$

This is an instance of [multiply-add-shift hashing](https://arxiv.org/abs/1504.06804). Each survival indicator has mean $p$ and distinct indicators are pairwise independent. Indeed $az+c$ modulo $M$ is uniform independently of $a$. For two codes $z\ne z'$ let $v$ be the exponent of $2$ dividing $z'-z$. The difference $a(z'-z)$ is uniform on the multiples of $2^v$ modulo $M$. Since $v<b$, any shifted interval of length $H$ contains exactly $H/2^v$ such multiples. We can draw the hash conditional on survival of a specified $z$ by choosing $a$ uniformly and setting $c=r-az\bmod M$ for independent uniform $0\le r<H$.

Search for a survivor by adjoining the single integer variable $t$ and the two inequalities

$$
0\le a z(x)+c-Mt\le H-1.
$$

The bound $0\le t\le 2^b$ suffices on integer inputs. The new box has outer radius of polynomial bit length. Separation uses the old oracle and linear inequalities. Run a fixed, time-bounded search with error at most $1/8$. Check its answer directly, returning a label only from a verified witness and otherwise returning failure. The primitive consists of one hash and one such search, with independent fair bits on each invocation. There is no change in the search precision anywhere below.

## Calibration

Fix a level and write $\lambda=Np$. If $X$ counts surviving labels, then $\mathbb E X=\lambda$ and $\mathbb E X^2\le\lambda+\lambda^2$. By Cauchy–Schwarz the primitive's probability $s$ of returning any label satisfies, for $N>0$,

$$
\frac78\,\frac{\lambda}{1+\lambda}\le s\le \lambda.
$$

At every level independently estimate $s$ by its empirical mean from $k$ trials. Select the first level whose estimate is at most $1/4$, defaulting to the last level if needed. With probability at least $1-2(b+4)e^{-k/512}$ all estimates are within $1/32$ by Hoeffding's inequality. On this event a level passes since the last has $\lambda\le1/8$. No level with $\lambda\ge1/2$ passes, because $7/24>1/4+1/32$. The preceding level failed the test, giving

$$
7/64 < \lambda < 1/2.
$$

Call such a level good. Write $u_z$ for the probability of returning $z$ in the primitive conditional on its survival, including all randomness of the search. The unconditional probability of returning $z$ is $p u_z$. At a good level, conditional on survival, the probability of any other surviving label is at most $(N-1)p$ by pairwise independence and a union bound. Thus $u_z\ge7/16$ for every label. The same bound holds at the last level irrespective of calibration.

## Counting by return times

After calibration use fresh coins. Score zero on a failed primitive. On a return of $z$, repeatedly run the primitive with a new hash conditioned on survival of $z$ until $z$ is returned again. Score the number of these additional calls, including the successful one. At a good level the conditional score is geometric of parameter $u_z$. The unconditional score $W$ satisfies

$$
\mathbb E W=\sum_{z\in Y} p u_z/u_z=\lambda,\qquad
\mathbb E W^2=\sum_{z\in Y}p(2-u_z)/u_z\le(32/7)\lambda.
$$

Use $k=\lceil512\log(4(b+4)/\delta)\rceil$ with natural logarithms. For a group of $n=\lceil512/\varepsilon^2\rceil$ scores, divide the mean by $p$. Chebyshev's inequality bounds the probability of relative error above $\varepsilon$ by $(32/7)/(n\varepsilon^2\lambda)<1/8$ on a good level. Abort the group and output zero if more than $16n$ calls would be required. The uncapped expected number is $n(1+\lambda)$, so the cap adds less than $1/8$ to the error probability by Markov's inequality. Take the median of an odd number at least $8\log(2/\delta)$ of independent groups, rounded up to the nearest such odd integer. Conditional on a good selected level the error probability is at most $\delta/2$ by Hoeffding's inequality. Calibration costs the other $\delta/2$. The caps also apply on bad levels. On empty instances all scores vanish.

## Suppressing the selection bias

For the exact sampler first obtain any verified label $z_0$ by repeating the level-zero primitive. This has constant expected repetition count if $N>0$. To allow empty inputs, instead cap these attempts at $\lceil\log_8(1/\delta)\rceil$ and return failure if none succeeds. All subsequent analysis holds for each fixed fallback label $z_0$.

Let $T\ge b+4$ be a known integer bound on the cost and number of random bits for one primitive at any level, padding random tapes as needed. We may take $T=2^{O(d)}\operatorname{poly}(L)$. Set $m$ to the smallest power of two at least $4(T^2+b+8)$. Recalibrate with $k=512m$ trials per level. For a single attempt at the selected level use the following rule.

1. Run the primitive once. If it fails, reject this attempt.
2. Given its label $z$, draw $j$ uniformly in $\{0,\ldots,m-1\}$. Independently run $j$ fresh primitives conditioned on survival of $z$.
3. Accept $z$ exactly when none of these returns $z$.

At every level the probability of accepting a specific $z$ is

$$
A_z=p u_z\,\frac1m\sum_{j=0}^{m-1}(1-u_z)^j
=\frac p m \bigl(1-(1-u_z)^m\bigr).
$$

This identity also holds when $u_z=0$. On good levels the factor in parentheses lies in $[1-(9/16)^m,1]$. Thus, conditional on success, each label has probability at most $1/(N(1-(9/16)^m))$. Each attempt succeeds with probability at least $7/(128m)$. Try $64m^2$ independent attempts, returning the first accepted label or $z_0$ if all fail. At a good level the fallback probability is at most $e^{-7m/2}$.

Write $Q_z$ for the output law of this bounded procedure given $z_0$. Put $\rho=2^{-T^2}$. Including calibration errors,

$$
N Q_z\le\frac1{1-(9/16)^m}
+2^b\bigl(2(b+4)e^{-m}+e^{-7m/2}\bigr)\le 1+\rho .
$$

For the last inequality use $(9/16)^m\le 2^{-m/2}$, $e^{-m}\le 2^{-m}$ and $m\ge4(T^2+b+8)$. This procedure costs a polynomial in $T$.

## Making the law exact

Use the residual-mixture method of [Göbel, Liu, Manurangsi and Pappik](https://arxiv.org/abs/2410.00882), also used in OpenAI's *Exact Uniform Sampling of Contingency Tables with Arbitrary Margins* (September 2026). With probability $1-\rho$ run the bounded procedure. With probability $\rho$ draw instead from

$$
D_z=\frac{1/N-(1-\rho)Q_z}{\rho}.
$$

These are nonnegative by the pointwise bound and sum to one. The resulting law is exactly uniform, even conditional on $z_0$.

The cost issue is essential. Enumerating random tapes of the whole bounded procedure could be too expensive. Instead enumerate only the $2^T$ tapes of a **single primitive** at each level. At the last level every label has positive probability of return, so this lists $Y$ and determines $N$. At each level the frequencies give $s$ and every $p u_z$, including the effects of all search errors. Hence they determine all the $A_z$ exactly. Compute the distribution of the first passing level by binomial sums and products, including the default. With $A=\sum_z A_z$, the law at that level is

$$
A_z\sum_{i=0}^{64m^2-1}(1-A)^i+
\mathbf 1_{\{z=z_0\}}(1-A)^{64m^2}.
$$

Average over the level probabilities to obtain $Q_z$. All computations through this step involve dyadic rationals with polynomially many bits in $T$, by the displayed formulas and common power-of-two denominators. For $D$ an additional common factor $N$ in the denominator suffices. Draw a uniform integer below the common denominator by fair-bit rejection and use cumulative masses. Sorting the primitive outputs, arithmetic and the final draw together cost $2^{O(T)}$ in expectation on this branch. Multiplying by $2^{-T^2}$ keeps the overall expected cost polynomial in $T$.

## Scope and antecedents

The argument uses the hashing principle behind [Stockmeyer's approximate counting](https://doi.org/10.1145/800061.808740) and is related to [Stephens-Davidowitz's lattice sparsification reductions](https://arxiv.org/abs/1506.07490) for counting and near-uniform generation in balls. Here the hash acts on the outcome before searching for any witness. Conditional rehashing lets the actual, possibly biased search routine measure its own probability of returning an outcome. This permits exact generation without exact counts on ordinary runs.

The reduction works for any finite set of $b$-bit labels with the specified verified bucket search, in expected time polynomial in $T$. The geometric input is used only to implement that search. The single-exponential specialization relies on the stated search theorem in the [December 2026 preprint](https://hexagonmath.org/2612.01564v1).
