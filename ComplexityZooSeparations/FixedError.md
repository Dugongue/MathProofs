# Fixed error in public and private WAPP communication

For every fixed $0<\varepsilon<1/2$, the two communication classes
$\mathrm{WAPP}^{cc}_{\varepsilon}$ and $\mathrm{UWAPP}^{cc}_{\varepsilon}$ coincide, including on partial functions. The same holds for the two-sided versions. The simulation from private to public coins has no input-length overhead. In the other direction, a logarithmic overhead is necessary even for a total function.

The distinction at the boundary is sharp. For the one-sided model, the private class is strictly smaller at zero error. At the positive error schedule $\varepsilon_n=2^{-2n}$, the two classes are incomparable.

## 1. Models and results

Let $F$ be a partial Boolean function on pairs of $n$-bit strings, with $n\ge 1$. All correctness conditions apply only to promised pairs. Logarithms are binary. Protocols have worst-case communication cost and may use arbitrary probability distributions. Public coins are shared, and private coins of the two parties are independent. We use output-labelled protocol trees. Communicating a final output changes the bounds by at most a constant.

We use Definitions 23 and 26 of Göös, Lovett, Meka, Watson and Zuckerman [1]. For a scale $\alpha>0$ common to all inputs, the one-sided conditions on acceptance probability $p$ are

$$
\begin{aligned}
 F(x,y)=1 &\implies (1-\varepsilon)\alpha\le p\le \alpha,\\
 F(x,y)=0 &\implies 0\le p\le \varepsilon\alpha.
\end{aligned}
$$

The two-sided protocol outputs $0$, $1$, or an abort symbol. Writing $p_b$ for the probability of label $b$, it must satisfy

$$
 p_{F(x,y)}\ge (1-\varepsilon)\alpha,
 \qquad p_0+p_1\le\alpha.
$$

In particular, the no-input bound in the one-sided definition is $\varepsilon\alpha$. The [Complexity Zoo entry for WAPP communication](https://complexityzoo.net/Complexity_Zoo%3AW) prints $[0,\alpha]$ there, which would admit the always-accept protocol at scale one for every function. The [unrestricted entry](https://complexityzoo.net/Complexity_Zoo%3AU) points to the comparison in [1].

For either model, let $C_\varepsilon(F)$ denote the public-coin cost, minimizing the communication $d$ plus $\log(1/\alpha)$. Let $U_\varepsilon(F)$ denote the private-coin cost, minimizing $d$ alone. The two pairs of measures are denoted by $\mathrm{WAPP}^{cc},\mathrm{UWAPP}^{cc}$ and $\mathrm{2WAPP}^{cc},\mathrm{U2WAPP}^{cc}$, respectively. Their classes consist of families of polylogarithmic cost in $n$.

For the empty promise, or a one-sided problem with no yes-input, use cost zero. Otherwise $\alpha\le 1/(1-\varepsilon)<2$. Allowing scales above one can reduce the public cost by less than one bit compared with restricting to $\alpha\le1$. Indeed, one can thin every counted output by the same factor to bring the scale down to one. A counted output means acceptance in the one-sided model and either non-abort label in the two-sided model.

**Theorem 1.** For both pairs of measures, uniformly over $0<\varepsilon<1/2$,

$$
\begin{aligned}
 C_\varepsilon(F)&\le O\bigl(1+U_\varepsilon(F)+\log(1/\varepsilon)\bigr),\\
 U_\varepsilon(F)&\le O\left(1+C_\varepsilon(F)+\log(n+1)
       +\log\frac{1}{\varepsilon(1-2\varepsilon)}\right).
\end{aligned}
$$

The constants are absolute. Consequently, for each fixed error in this interval,

$$
\mathrm{WAPP}^{cc}_{\varepsilon}=\mathrm{UWAPP}^{cc}_{\varepsilon},
\qquad
\mathrm{2WAPP}^{cc}_{\varepsilon}=\mathrm{U2WAPP}^{cc}_{\varepsilon}
$$

as classes. At $\varepsilon=0$, both pairs still satisfy $C_0(F)\le 2U_0(F)+O(1)$.

Theorem 9 of [1] gives the one-sided private-to-public simulation for partial functions with a larger error $\delta>\varepsilon$ and an additive term of order $\log(n/(\delta-\varepsilon))$. Remark 45 already gives a lossless simulation for total functions. The discussion following Definition 26 gives the reverse simulation with increased error for both models. Theorem 1 keeps the same parameter in both directions. It does not turn one fixed positive error into a smaller fixed error. Theorem 6 of [1] rules out such a general efficient reduction on partial functions.

## 2. Rectangles and a collision experiment

A rectangle is a product of a set of rows and a set of columns. A nonnegative combination of rectangle indicators has **weight** equal to the sum of its coefficients. Weight refers to the chosen representation. A combination of weight at most $L>0$ divided by $L$ is the acceptance probability of a public protocol using at most two bits. Sample a rectangle with probability equal to its coefficient divided by $L$, reject on leftover probability, and test membership. Rectangles may also carry output labels, with abort on a miss.

Pointwise products of combinations have weight at most the product of their weights, since intersections of rectangles are rectangles. Integrating nonnegative coefficients is allowed. On finite input sets only finitely many distinct rectangles occur.

Conversely, a public protocol communicating $d$ bits gives a rectangle combination of weight at most $2^d$ for its acceptance probability. Fix the public coins, take the accepting leaves, and average. A private protocol gives a sum of at most $2^d$ nonnegative rank-one terms for the counted outputs. Indeed, the event of following a fixed transcript imposes separate conditions on the private coins of the two parties when their respective inputs are fixed. Independence gives the product formula, as in Fact 44 of [1].

Divide these private terms by $\alpha$ and write them as

$$
 M_i(x,y)=a_i(x)b_i(y),\qquad 1\le i\le r,\qquad 1\le r\le 2^d.
$$

Each term has its output label. Let $t_b$ be the sum for label $b$. In the one-sided case use just the counted label $1$ and set $t_0=0$. The normalized conditions are those of Section 1 at scale one. In particular, each $M_i\le 1$ on the promise. For all pairs put

$$
 B_i=\mathbf{1}_{\{M_i>0\}},\qquad k=\sum_{i=1}^r B_i.
$$

Each $B_i$ is a rectangle indicator, and its complement is a disjoint union of at most two rectangles.

**Lemma 2.** For any integer $q\ge2$ and each $i$, there is a public test using $\lceil\log q\rceil+O(1)$ bits whose acceptance probability $P_i$ vanishes outside $B_i$ and satisfies

$$
 P_i=\frac{(q-1)M_i+B_i}{q}
$$

on promised pairs. It admits a rectangle representation of weight at most $q$.

**Proof.** Form the ordered list of all distinct positive values of $a_i(x)$ and of $1/b_i(y)$ for positive $b_i(y)$. Reject if either relevant factor is zero. Colour the least value uniformly from $q$ colours. At consecutive values $v<w$, keep the preceding colour with probability $v/w$ and otherwise draw a fresh uniform colour. The decisions and fresh draws are independent across steps.

For two list entries $u\le v$, the probability of no redraw between them is $u/v$ by telescoping. If any redraw occurs, their colours agree with probability $1/q$. On the promise, $a_i(x)\le 1/b_i(y)$ when both factors are positive. The no-redraw probability for these entries is therefore $M_i$. Alice sends her colour and Bob tests agreement. For every fixed colouring, agreement on positive factors is the union of at most $q$ disjoint rectangles, one per colour. Averaging proves the weight bound. $\square$

This test uses the order of the two entries only in the analysis. Its behaviour when $M_i>1$ is unconstrained. This is why the lower bound for simulating a fully truncated matrix in Remark 43 of [1] does not apply.

## 3. A transformation using three independent trials

For $0<s\le1$ define

$$
 H_s(p)=\frac p2\left(1+\frac{(p-s/2)(s-p)}4\right),
 \qquad
 G_s(u)=\frac{H_s(su)}{s/2}
       =\frac12+\left(u-\frac12\right)
          \left(1+\frac{s^2 u(1-u)}4\right).
$$

The function $H_s$ is increasing on $[0,1]$. In fact, with $A=1-s^2/8$,

$$
 H'_s(p)=\frac12\left(A+\frac{3sp}{4}-\frac{3p^2}{4}\right)\ge\frac1{16}.
$$

We have $G_s(0)=0$, $G_s(1)=1$ and $G_s(u)+G_s(1-u)=1$. Thus if $u_0+u_1\le1$ with both arguments nonnegative, the transformed values also sum to at most one.

The map $p\mapsto H_s(p)$ can be applied simultaneously to the probabilities of the counted labels. Run the protocol independently three times. For a label seen $j$ times, give it output probability $h_j$, where

$$
 (h_0,h_1,h_2,h_3)
 =\left(0,\frac A6,\frac A3+\frac{s}{16},
              \frac A2+\frac{3s}{16}-\frac18\right).
$$

Each number lies in $[0,1/2]$, so these probabilities are jointly feasible for at most two labels. Reject or abort with the remaining probability. The binomial expansion gives

$$
 \sum_{j=0}^3 \binom3j p^j(1-p)^{3-j}h_j=H_s(p).
$$

## 4. From private coins to public coins

Assume $0<\varepsilon<1/2$. Choose

$$
 q=1+\left\lceil 256r^3/\varepsilon\right\rceil,\qquad
 a=(q-1)/2.
$$

First choose $i$ uniformly from the $r$ terms. With probability $q/(q+1)$ use Lemma 2 and return the term's label on success. On the other branch, return the opposite label if $B_i=1$. Otherwise abort. For a one-sided protocol keep only output $1$ and interpret everything else as rejection.

On the promise the probability of each counted label $b$ is

$$
 \frac{(q-1)t_b+k}{r(q+1)}.
$$

Indeed, a positive term of label $b$ contributes one unit to the constant part of the numerator through the collision test. A positive term of the other label contributes the same unit through the other branch.

The common offset can be made into a contraction about $1/2$ without communicating $k$. The function

$$
 D(k)=\frac{q-1}{q-1+2k}
     =\int_0^1 a z^{a-1}\prod_{i=1}^r
        \bigl(1-(1-z)B_i\bigr)\,dz
$$

has a rectangle representation of weight at most two. Indeed, each factor is $z\cdot 1+(1-z)(1-B_i)$, of weight at most $2-z$. Using $z(2-z)\le1$ and $a\ge2r$ gives the bound

$$
 \int_0^1 a z^{a-1}(2-z)^r\,dz
 \le\int_0^1 a z^{a-r-1}\,dz
 =\frac a{a-r}\le2.
$$

Independently test a rectangle for $D(k)/2$ and retain the tentative label only on success. The new probabilities are $su_b$, where

$$
 s=\frac{q-1}{2r(q+1)}\ge\frac1{4r},
 \qquad
 u_b=\frac{(q-1)t_b+k}{q-1+2k}.
$$

Each $u_b$ lies in $[0,1]$, and in the two-sided case $u_0+u_1\le1$. For fixed $k$ the affine map $t\mapsto u$ fixes $1/2$ and scales distances from it by $(q-1)/(q-1+2k)$.

Apply Section 3 with this $s$. At either $t=\varepsilon$ or $t=1-\varepsilon$, the contracted value satisfies $u(1-u)\ge\varepsilon(1-\varepsilon)\ge\varepsilon/2$. Therefore

$$
 1+\frac{s^2u(1-u)}4
 \ge 1+\frac{\varepsilon}{128r^2}
 \ge 1+\frac{2k}{q-1}.
$$

The factor in $G_s$ restores at least the distance lost in the contraction at both thresholds. By monotonicity, the final protocol satisfies the original error bounds at scale $s/2$. The sum condition follows from Section 3. Its communication is $O(1+\log q)$ and the scale costs at most $\log(8r)$, proving the first inequality of Theorem 1.

## 5. From public coins to private coins

Start with a public protocol of communication $d$ and scale $\alpha$. Retain each counted output with probability $1/2$, giving scale $s=\alpha/2\le1$, and apply Section 3. Define

$$
 h=\frac{s^3}{8}\varepsilon(1-\varepsilon)(1/2-\varepsilon)>0.
$$

At the lower and upper classification thresholds one has

$$
 H_s(s\varepsilon)=\frac{s\varepsilon}{2}-h,
 \qquad
 H_s(s(1-\varepsilon))=\frac{s(1-\varepsilon)}2+h.
$$

Consequently, a correct label in the two-sided model or an acceptance on a yes-input in the one-sided model has probability at least $s(1-\varepsilon)/2+h$. One-sided no-inputs have acceptance probability at most $s\varepsilon/2-h$. The total counted probability is at most $s/2$.

Sample $m$ independent public seeds for this transformed protocol, including all its random choices. For any fixed input and label, Hoeffding's inequality bounds the probability of an empirical error exceeding $h/8$ by $2\exp(-mh^2/32)$. There are at most $2\cdot4^n$ input-label pairs. A power of two $m=O((n+1)/h^2)$ therefore suffices for a list of seeds with all errors at most $h/8$.

Fix such a list. Alice privately samples a uniform index and sends it to Bob. Running the deterministic protocol at that index costs another $3d+O(1)$ bits. The empirical probabilities satisfy the required inequalities at scale

$$
 \beta=s/2+h/2.
$$

Indeed, the total increases by at most $h/4$, and the lower bound for a required label retains a surplus of at least $7h/8$ over $s(1-\varepsilon)/2$. The one-sided no-input probability remains below $s\varepsilon/2$.

Since $\log(1/s)=1+\log(1/\alpha)$, the resulting communication $3d+\log m+O(1)$ gives the second inequality of Theorem 1. The margin used here decreases with the scale. This dependence permits exact preservation of $\varepsilon$ through sampling.

## 6. Zero error and exact rectangle weights

At $\varepsilon=0$, every promised pair with a required output has normalized sum one, and all positive terms carry the required label. On a one-sided no-input every term vanishes.

Use Lemma 2 with $q=2r$. For each $i$ keep its label and form the weighted rectangle combination

$$
 R_i=q\int_0^1 z^{q-1}P_i
        \prod_{j\ne i}\bigl(1-(1-z)B_j\bigr)\,dz.
$$

When $B_i=1$, the product equals $z^{k-1}$. When $B_i=0$, $P_i$ vanishes. Thus

$$
 \sum_i R_i=\frac{q\sum_i P_i}{q-1+k}.
$$

This is one whenever an output is required, because $q\sum_i P_i=(q-1)\sum_i M_i+k$. Only the correct label contributes. On one-sided no-inputs the sum is zero.

The combined weight is at most

$$
 r q^2\int_0^1 z^{q-1}(2-z)^{r-1}\,dz
 \le \frac{r q^2}{q-r+1}<4r^2,
$$

again by $z(2-z)\le1$. Sampling a labelled rectangle with normalization $4r^2$ gives an exact public protocol of scale $1/(4r^2)$ with at most two communication bits. Since $r\le2^d$, this proves the zero-error claim of Theorem 1.

In matrix terms, if a partial Boolean matrix has a nonnegative completion of nonnegative rank $r\ge1$, then it has a fractional rectangle partition of its specified ones of weight at most $4r^2$. Here every specified one is covered with weight exactly one, every specified zero with weight zero, and unspecified entries have no constraints. The proof uses the rank-one summands of the completion directly as the $M_i$.

## 7. Sharp distinctions between error regimes

The following examples concern the one-sided model. Put $N=2^n$ and identify the inputs with $[N]$.

### A triangular promise

Let $T_N(i,j)=1$ for $i=j$, let $T_N(i,j)=0$ for $i<j$, and leave $i>j$ unspecified. For $0<\varepsilon<1/2$, Alice and Bob independently succeed with probabilities $\varepsilon^{N-i}$ and $\varepsilon^{j-1}$. Accepting on joint success gives scale $\varepsilon^{N-1}$, with normalized probability $\varepsilon^{j-i}$ on the promise. Thus $U_\varepsilon(T_N)=O(1)$.

For a public protocol of cost $C$, its acceptance matrix divided by its scale has a rectangle representation of weight $L\le 2^C$. Write $w_R$ for the weights and $d_R$ for the number of diagonal entries in $R$. Each such rectangle contains at least $\binom{d_R}{2}$ specified zeros. Hence

$$
 \sum_R w_R d_R\ge N(1-\varepsilon),
 \qquad
 \sum_R w_R d_R^2
 \le N+\varepsilon N(N-1).
$$

Weighted Cauchy–Schwarz now yields

$$
 2^C\ge L\ge
 \frac{N(1-\varepsilon)^2}{1+\varepsilon(N-1)}.
$$

In particular, $C_\varepsilon(T_N)\ge\log\min(N,1/\varepsilon)-O(1)$. Theorem 1 and the option of sending the full input give a matching order of growth when this minimum grows. The forward dependence on $\log(1/\varepsilon)$ is therefore necessary.

### Inequality

Let $\mathrm{NEQ}_N(i,j)$ be one exactly when $i\ne j$. Publicly assign independent fair bits to the $N$ elements. Accept if the two assigned bits differ. This is exact at scale $1/2$, with constant public cost.

Let $M$ be the normalized acceptance matrix of a private protocol, and let $D$ be its real rank. Its $N$ columns lie in the unit ball of the column space with the maximum norm. Any two columns have distance at least $1-2\varepsilon$, by inspecting a diagonal row. The open balls of radius $\rho=(1-2\varepsilon)/2$ around the columns are disjoint and lie in the ball of radius $1+\rho$. Comparing $D$-dimensional volumes gives

$$
 N\le \left(1+\frac{2}{1-2\varepsilon}\right)^D.
$$

Since a $d$-bit private protocol gives $D\le 2^d$, this requires $d\ge\log n-O_\varepsilon(1)$ for fixed positive error. The reverse logarithmic overhead in Theorem 1 is necessary.

At zero error, $M=J-I$, with $J$ the all-ones matrix and $I$ the identity. This matrix is invertible. More generally, if $\varepsilon\le N^{-2}$ then $M=J-I+E$ where each entry of $E$ has absolute value at most $\varepsilon$. For the induced maximum row-sum norm,

$$
 (J-I)^{-1}=-I+\frac{J}{N-1},\qquad
 \|(J-I)^{-1}E\|_\infty
 \le\left(2-\frac1{N-1}\right)N\varepsilon<1.
$$

Thus $M$ is invertible, so $d\ge\log N=n$.

### Class consequences

The exact simulation of Section 6 and the inequality example give the strict inclusion

$$
 \mathrm{UWAPP}^{cc}_0\subsetneq \mathrm{WAPP}^{cc}_0.
$$

For an error schedule, define the corresponding classes by imposing the indicated parameter at each input length and still requiring polylogarithmic cost. With $\varepsilon_n=2^{-2n}$, the triangular promise belongs to the private class and requires public cost at least $n-O(1)$. Inequality belongs to the public class and requires private communication at least $n$. Thus the one-sided classes for this positive, vanishing error schedule are incomparable.

## Reference

[1] Mika Göös, Shachar Lovett, Raghu Meka, Thomas Watson and David Zuckerman. [Rectangles Are Nonnegative Juntas](https://doi.org/10.1137/15M103145X). *SIAM Journal on Computing* **45** (2016), 1835–1869. [Full text](https://www.cs.utexas.edu/~diz/Sub%20Websites/Research/rectangles_are_nonnegative_juntas.pdf).
