# The exact price of simultaneous block and metric decoding

In *Optimal Bit- and Block-Error Detection for Gaussian MIMO at Every SNR in Sub-Cubic Time*, anadim studies simultaneous asymptotic optimality averaged over a Gaussian ensemble. Here we ask what one decision can guarantee on **every posterior**, at a fixed block length, without a distributional model. We use a weighted sum of the two losses to certify sharpness against every randomized rule. For related work on additive regret between Hamming and subset zero-one loss, see [Dembczyński, Waegeman, Cheng and Hüllermeier (2010)](https://www.mathematik.uni-marburg.de/~eyke/publications/dembczynski_762.pdf).

Let $p$ be any posterior on a finite nonempty alphabet $A$, with all letters available as decisions. Let $d$ be a pseudometric on $A$. Define block risk $E(y)=1-p(y)$ and metric risk $L(y)=\sum_x p(x)d(y,x)$. Write $E_*,L_*$ for their separate minima. A randomized decision averages these risks over its draw independently of the truth given the observation. For binary words, Hamming distance divided by the word length gives bit-error rate.

**Theorem.** Fix $0<B\le 1$. Under the constraint $E\le(1+B)E_*$, the smallest universal factor $K$ guaranteeing $L\le K L_*$ is

| Decision rule | Optimal $K$ | Smallest common factor on both risks |
|---|---|---|
| Deterministic | $1/B$ | $(1+\sqrt{5})/2$ |
| Randomized | $1+(1-B)^2/(4B)$ | $4/3$ |

The upper bounds hold simultaneously at every posterior and therefore also after averaging over observations. Both frontiers are sharp already on ordinary binary Hamming cubes of unbounded dimension, even with a constant observation. Each common factor is obtained by equating $K$ with $1+B$, since $K$ decreases and $1+B$ increases. A block factor of $2$ permits an exact metric minimizer. An exact block optimum admits no finite universal metric factor, by taking $B$ down to zero. We make no claim about the computational cost of obtaining Bayes actions or an improvement to the Gaussian ensemble theorem.

### Proof of the upper bounds

Choose a mode $m$ and a metric minimizer $a$. Set $u=p(m)$, $q=1-u$ and $D=d(m,a)$. Then $E_*=q$, $L_*=L(a)\ge uD$. Applying the triangle inequality at all letters **except** $m$ gives

$$ L(m)-L(a)\le(q-u)D. $$

At $m$ the difference contributes $-uD$. This negative term makes the constants sharp. Use the mode with probability $w$ and $a$ otherwise. The excesses over the two optima are bounded by $(1-w)u$ and $w(q-u)D$, respectively.

If $u\le Bq$, use $a$ alone. Otherwise the deterministic choice $m$ works since $q-u\le (1/B-1)u$. For the randomized rule take $w=1-Bq/u$ in this latter case. The block excess is at most $Bq$, and writing $r=q/u$ gives

$$ w(q-u)D=(1-Br)(r-1)uD
  =\left(\frac{(1-B)^2}{4B}-B\left(r-\frac{1+B}{2B}\right)^2\right)uD
  \le \frac{(1-B)^2}{4B}L_* . $$

These inequalities also cover zero optimal risks.

### Sharpness on binary words

Fix $r\ge 1$ and $n>\max(2,r)$. Give the all-ones word mass $1$ and each of the $n$ words with a single one mass $r/n$. Omit the common normalizer $1+r$ and use unnormalized Hamming distance. The mode has block cost $r$ and Hamming cost $r(n-1)$. All other words have block cost at least $1+r-r/n$. The all-zeros word has Hamming cost $n+r$. Every word $z$ has Hamming cost at least $n-1$, since

$$ d(z,\mathbf 1)+\frac r n\sum_i d(z,e_i)
   \ge \frac1n\sum_i \left(d(z,\mathbf 1)+d(z,e_i)\right)\ge n-1. $$

For deterministic rules choose $1\le r<1/B$. For all sufficiently large $n$, $1-r/n>Br$, forcing the mode. Thus $K\ge r(n-1)/(n+r)$, which gives $K\ge 1/B$ after taking $n\to\infty$ and then $r\uparrow 1/B$. For $B=1$ the bound $K\ge 1$ follows directly on any instance with $L_*>0$.

For randomized rules, the two cases above give a common linear inequality for every word and hence for every mixture,

$$ L+n(r-1)E\ge (n-1)r^2. $$

Indeed the left side exceeds or equals the right side by at least $r(r-1)$ at the mode and $r-1$ elsewhere. Any successful simultaneous approximation consequently satisfies

$$ K(n+r)+n(r-1)(1+B)r\ge(n-1)r^2. $$

Dividing by $n$ and taking the limit yields $K\ge 1+(r-1)(1-Br)$. Taking $r=(1+B)/(2B)$ gives the claimed randomized frontier. This proof allows every binary output, including words of zero posterior mass.

### Sharpness inside the Gaussian MIMO model

**Corollary.** Fix any positive SNR $\rho$ in the square Gaussian model with independent uniform input signs. Each strictly smaller metric factor, at the same block allowance, fails in some dimension on an open set of observed pairs $(H,y)$ of positive probability. On this set no decision of the stipulated type can meet both guarantees. This is a statement about conditional risks. The exceptional sets may be very rare under the ensemble.

First add one selector bit $t$ to the construction. Give $(\mathbf 1,1)$ mass $1$ and $(e_i,0)$ mass $r/n$ for each $i$. The earlier block costs remain unchanged for these words and any other output has full block cost $1+r$. Projecting away the selector can only decrease Hamming distances. Hence both lower bounds remain valid, and the comparison action $(\mathbf 0,0)$ has cost $n+1+r$ in place of $n+r$. The extra unit vanishes after dividing by $n$. Thus for any proposed improvement there is a **finite** $n$ at which the two constraints are infeasible. For a factor below $1$ one can simply use the positivity of the optimal Hamming risk.

For $x\in\{0,1\}^n$ and $t\in\{0,1\}$ consider the quadratic energy

$$ F_\lambda(x,t)=\lambda\left(\sum_i x_i-1-(n-1)t\right)^2+t\log(r/n). $$

As $\lambda\to\infty$, the distribution proportional to $\exp(-F_\lambda)$ converges to the selector construction. Indeed the square vanishes exactly at those $n+1$ words, and the linear term gives the desired ratio of masses. Feasibility of the two weak risk inequalities is closed in the posterior. The two optimal risks are minima of finitely many continuous functions. Along any convergent sequence of feasible posteriors we may take a convergent subsequence of their decisions in the compact probability simplex, or in its finite set of vertices for deterministic rules. The limit decision is feasible. Consequently infeasibility persists for sufficiently large finite $\lambda$.

Finally, **every** finite quadratic energy on the binary cube occurs as a Gaussian MIMO posterior energy up to an additive constant. To see this, put $N=n+1$ and change variables to signs $s=2(x,t)-\mathbf 1$. Write the energy as $\tfrac12 s^\top Qs-b^\top s+c$ with $Q$ symmetric. Adding a sufficiently large scalar multiple of the identity to $Q$ changes only the constant since $\|s\|^2=N$. Factor the resulting positive definite matrix as $A^\top A$ with $A$ invertible, and take $H=\sqrt{N/\rho}\,A$ and $y=A^{-\top}b$. Then the negative log likelihood $\tfrac12\|y-\sqrt{\rho/N}\,Hs\|^2$ is the required energy up to a constant. Uniform signs give the desired posterior. It depends continuously on $(H,y)$, whose joint density is positive everywhere by the independent Gaussian channel and noise laws. The open neighborhood of infeasibility therefore has positive probability.

The same conclusion holds under the additional restriction $\kappa_2(H)<1+\delta$ for any $\delta>0$. Indeed, with diagonal shift $a$ the squared condition number is $(a+\lambda_{\max}(Q))/(a+\lambda_{\min}(Q))$, tending to $1$ as $a$ grows. The strict inequality persists on a smaller open neighborhood. This argument allows the norm of $H$ to grow.
